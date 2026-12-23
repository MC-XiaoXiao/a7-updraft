/* Stage a signed dyld-cache patch through an APFS clone over USB.
 * Staging preserves the live vnode. Installing atomically exchanges paths and
 * retains the old file at STAGED. Existing process mappings remain unchanged.
 */
#import <Foundation/Foundation.h>
#include <sys/clonefile.h>
#include <sys/stat.h>
#include <sys/stdio.h>
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
#include <stdio.h>
#include <string.h>
#include <stdint.h>

static void fail(NSString *message) {fprintf(stderr,"%s (errno=%d)\n",message.UTF8String,errno);exit(1);}
static NSData *hex(NSString *text) {
    if(![text isKindOfClass:NSString.class]||text.length%2)fail(@"Invalid hexadecimal patch field");
    NSMutableData *data=[NSMutableData dataWithLength:text.length/2];unsigned char *bytes=data.mutableBytes;
    for(NSUInteger i=0;i<text.length;i+=2) {
        char pair[3]={(char)[text characterAtIndex:i],(char)[text characterAtIndex:i+1],0};char *end=NULL;
        unsigned long value=strtoul(pair,&end,16);if(end!=pair+2||value>255)fail(@"Invalid hexadecimal patch byte");
        bytes[i/2]=(unsigned char)value;
    }return data;
}
static void readExact(int fd,void *buffer,size_t length,off_t offset) {
    size_t done=0;while(done<length){ssize_t n=pread(fd,(char *)buffer+done,length-done,offset+(off_t)done);
        if(n<0&&errno==EINTR)continue;if(n<=0)fail(@"Truncated cache read");done+=(size_t)n;}
}
static void writeExact(int fd,const void *buffer,size_t length,off_t offset) {
    size_t done=0;while(done<length){ssize_t n=pwrite(fd,(const char *)buffer+done,length-done,offset+(off_t)done);
        if(n<0&&errno==EINTR)continue;if(n<=0)fail(@"Cache write failed");done+=(size_t)n;}
}
static void readStream(void *buffer,size_t length) {
    size_t done=0;while(done<length){ssize_t n=read(STDIN_FILENO,(char *)buffer+done,length-done);
        if(n<0&&errno==EINTR)continue;if(n<=0)fail(@"Truncated cache delta");done+=(size_t)n;}
}
int main(int argc,const char **argv) {
 @autoreleasepool {
    setbuf(stdout,NULL);
    if(argc!=6||(strcmp(argv[1],"stage")&&strcmp(argv[1],"install"))) {
        fprintf(stderr,"usage: %s stage|install SOURCE PROFILE SIGNATURE|- STAGED\n",argv[0]);return 2;
    }
    NSString *source=[NSString stringWithUTF8String:argv[2]],*profilePath=[NSString stringWithUTF8String:argv[3]];
    NSString *signaturePath=[NSString stringWithUTF8String:argv[4]],*staged=[NSString stringWithUTF8String:argv[5]];
    BOOL streamed=!strcmp(argv[4],"-");
    if([source isEqual:staged])fail(@"Source and staged paths must differ");
    NSData *profileData=[NSData dataWithContentsOfFile:profilePath];NSError *error=nil;
    NSDictionary *profile=profileData?[NSJSONSerialization JSONObjectWithData:profileData options:0 error:&error]:nil;
    if(![profile isKindOfClass:NSDictionary.class]||(!streamed&&![profile[@"patches"] isKindOfClass:NSArray.class]))
        fail(@"Invalid signed-cache profile");
    if(streamed&&![profile[@"payload_format"] isEqual:@"offset-length-u64le"])fail(@"Invalid cache delta format");
    struct stat st={0};if(stat(source.fileSystemRepresentation,&st))fail(@"Cannot stat source cache");
    if(!strcmp(argv[1],"install")) {
        if(renamex_np(source.fileSystemRepresentation,staged.fileSystemRepresentation,RENAME_SWAP))fail(@"Cannot atomically exchange cache paths");
        int parent=open(source.stringByDeletingLastPathComponent.fileSystemRepresentation,O_RDONLY);
        if(parent<0||fsync(parent))fail(@"Cannot synchronize cache directory");close(parent);
        printf("INSTALLED old_cache=%s\n",staged.fileSystemRepresentation);return 0;
    }
    if(access(staged.fileSystemRepresentation,F_OK)==0)fail(@"Staged path already exists");
    int input=open(source.fileSystemRepresentation,O_RDONLY);if(input<0)fail(@"Cannot open source cache");
    unsigned char header[104];readExact(input,header,sizeof(header),0);
    if(memcmp(header,"dyld_v1   arm64",15))fail(@"Expected an arm64 dyld cache");
    uint64_t sigOffset,capacity;memcpy(&sigOffset,header+40,8);memcpy(&capacity,header+48,8);
    NSData *signature=nil;
    if(!streamed) {
        signature=[NSData dataWithContentsOfFile:signaturePath];
        if(!signature||signature.length<12||signature.length!=capacity||sigOffset>(uint64_t)st.st_size||capacity>(uint64_t)st.st_size-sigOffset)
            fail(@"Unexpected cache signature allocation");
        const unsigned char *sig=signature.bytes;
        if(memcmp(sig,"\xfa\xde\x0c\xc0",4))fail(@"Invalid signature superblob");
        for(NSDictionary *patch in profile[@"patches"]) {
            NSData *before=hex(patch[@"before"]),*after=hex(patch[@"after"]);uint64_t offset=[patch[@"offset"] unsignedLongLongValue];
            if(!before.length||before.length!=after.length||offset>sigOffset||before.length>sigOffset-offset)fail(@"Invalid patch range");
            NSMutableData *actual=[NSMutableData dataWithLength:before.length];readExact(input,actual.mutableBytes,actual.length,(off_t)offset);
            if(![actual isEqual:before])fail(@"Patch before-bytes do not match");
        }
    }
    close(input);
    if(clonefile(source.fileSystemRepresentation,staged.fileSystemRepresentation,0))fail(@"Cannot clone cache");
    printf("CLONED\n");int output=open(staged.fileSystemRepresentation,O_RDWR);if(output<0)fail(@"Cannot open cloned cache");
    if(streamed) {
        if(ftruncate(output,[profile[@"output_size"] longLongValue]))fail(@"Cannot resize cloned cache");
        unsigned char bytes[65536];
        for(;;) {
            uint64_t offset,length;readStream(&offset,sizeof(offset));readStream(&length,sizeof(length));
            if(!offset&&!length)break;
            while(length) {
                size_t count=length>sizeof(bytes)?sizeof(bytes):(size_t)length;
                readStream(bytes,count);writeExact(output,bytes,count,(off_t)offset);
                offset+=count;length-=count;
            }
        }
    } else {
        for(NSDictionary *patch in profile[@"patches"]) {
            NSData *after=hex(patch[@"after"]);writeExact(output,after.bytes,after.length,[patch[@"offset"] longLongValue]);
        }
        writeExact(output,signature.bytes,signature.length,(off_t)sigOffset);
    }
    if(fsync(output)||close(output))fail(@"Cannot synchronize staged cache");
    printf("STAGED path=%s\n",staged.fileSystemRepresentation);return 0;
 }
}
