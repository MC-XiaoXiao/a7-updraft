/* Apple Inc., N51 H4 inactive branch of program_hardware_gated (81e3f5c).
 * A power packet programs no surfaces and owns no DMA mappings.
 */
#pragma once
#include "FrameOutput.h"

namespace N51H4 {
struct PowerPacket {
    Command commands[11];
    uint32_t values[11]={};
    size_t count=0;
    uint16_t token=0;
    bool special=false,continuation=false,continuationFlag=false;

    bool reserve(size_t extra) const { return count+extra<=11; }
    int32_t stage(uint32_t offset,uint32_t value) {
        values[count]=value;commands[count]={offset,1,values+count};++count;
        return Success;
    }
    void prepare(bool controller,bool display,uint32_t offColor,bool pending,uint32_t width,uint32_t height,
                 bool specialMode,const FrameOutputPolicy &output) {
        if (continuation) return;
        count=0;special=specialMode;
        if (pending) stage(FrameSize,((width&4095U)<<16)|(height&4095U));
        stage(Background,!controller && !display ? offColor&0xffffffU : 0);
        stage(PipeControl,1);
        stage(0x2040,0);stage(0x2044,0);stage(0x2048,0);
        (void)stagePrefetch(*this,output.width,output.prefetch);
    }
    template<class Bus> int32_t submit(Registers &fifo,Bus &bus,bool flag,bool &committed) {
        committed=false;
        if (!continuation) {
            const int32_t result=fifo.transmit(bus,commands,count,uint32_t(2*count),uint32_t(count),
                                             special ? false : flag,true,0);
            if (result) return result;
            committed=true;count=0;token=fifo.lastFrame;
            if (!special) return Success;
            token=uint16_t(token+1);continuationFlag=flag;continuation=true;
            stage(PipeControl,1);
        }
        const int32_t result=fifo.transmit(bus,commands,count,uint32_t(2*count),uint32_t(count),
                                         continuationFlag,false,token);
        if (result) return result;
        committed=true;count=0;continuation=false;
        return Success;
    }
    void reset() { count=0;continuation=false; }
};
}
