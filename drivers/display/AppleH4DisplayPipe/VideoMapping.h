/* Transactional plane preparation shared by runtime and host verification. */
#pragma once
#include "Registers.h"

namespace N51H4 {
template<class Owner,class Plane> class VideoMapping {
    Owner &owner;
    const Plane (&planes)[2];
    unsigned counts[2],planesUsed,total;
    Command commands[48];
    bool ready=false;
    bool replay=false;
public:
    VideoMapping(Owner &value,const Plane (&metadata)[2],const unsigned (&sizes)[2],unsigned used,bool repeat=false)
        :owner(value),planes(metadata),counts{sizes[0],sizes[1]},planesUsed(used),total(sizes[0]+sizes[1]),replay(repeat) {}
    size_t commandCount() const { return total; }
    int32_t prepare(Registers &r) {
        if (ready || planesUsed>2 || counts[0]>32 || counts[1]>16
            || (!planesUsed && total) || (planesUsed<2 && counts[1])) return BadArgument;
        if (!r.reserve(total)) return NoSpace;
        const size_t start=r.count;
        uint32_t previous[56];
        auto *shadow=r.shadow(0x3d70,56);
        for (unsigned i=0;i<56;++i) previous[i]=shadow[i];
        for (unsigned i=0;i<planesUsed;++i) {
            const auto &p=planes[i];
            const size_t before=r.count;
            int32_t result=owner.prepareMapping(p.memory,p.offset,p.bytes,2,i,r,replay);
            if (!result && r.count-before!=counts[i]) result=BadArgument;
            if (result) {
                if (!replay) owner.abortFrame(4);
                r.count=start;
                for (unsigned j=0;j<56;++j) shadow[j]=previous[j];
                return result;
            }
        }
        for (unsigned i=0;i<total;++i) commands[i]=r.commands[start+i];
        r.count=start;ready=true;return Success;
    }
    int32_t stage(Registers &r,unsigned plane) {
        if (!ready || plane>=planesUsed) return BadArgument;
        if (!r.reserve(counts[plane])) return NoSpace;
        const unsigned first=plane ? counts[0] : 0;
        for (unsigned i=0;i<counts[plane];++i) r.commands[r.count++]=commands[first+i];
        return Success;
    }
};
}
