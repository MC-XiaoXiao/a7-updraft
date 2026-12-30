#include <stdint.h>
#include <string.h>

extern "C" {

void *IOMalloc(size_t size);
void IOFree(void *address, size_t size);
int proc_selfpid(void);

int n51_wifi_copyin(void *ctrl, uint64_t uaddr, void *kaddr, uint32_t len);
int n51_wifi_copyout(void *ctrl, const void *kaddr, uint64_t uaddr, uint32_t len);
int n51_wifi_virtual_request(void *ctrl, uint32_t cmd, uint32_t type, void *vif, void *data);
int n51_wifi_primary_request(void *ctrl, uint32_t cmd, uint32_t type, void *intf, void *data);
void *n51_wifi_scan_manager(void *ctrl);
int n51_wifi_start_scan(void *mgr, void *req);
int n51_wifi_start_multiple(void *mgr, void *req);
int n51_wifi_primary_locked(void *intf);
int n51_wifi_skywalk_locked(void *skw);

struct apple80211req_hdr {
    uint8_t if_name[0x10];
    uint32_t req_type;
    uint32_t req_val;
    uint32_t req_len;
    uint32_t pad1;
    uint64_t req_data;
};

static constexpr uint32_t kCmdGet = 0xc03069c9u;
static constexpr uint32_t kCmdSet = 0x803069c8u;
static constexpr int kErrNoMem = 12;
static constexpr int kErrInval = 22;
static constexpr int kErrOpNotSupp = 102;
static constexpr int kErrScanBase = static_cast<int>(0xe0820441u);

static int dispatch_req(void *ctrl, uint32_t cmd, uint32_t type,
                        void *intf, void *vif, void *skw, void *data) {
    if (vif) {
        return n51_wifi_virtual_request(ctrl, cmd, type, vif, data);
    }
    if (skw) {
        using fn_t = int (*)(void *, uint32_t, uint32_t, void *, void *);
        auto vtbl = *reinterpret_cast<void ***>(ctrl);
        return reinterpret_cast<fn_t>(vtbl[0x840 / sizeof(void *)])(ctrl, cmd, type, skw, data);
    }
    return n51_wifi_primary_request(ctrl, cmd, type, intf, data);
}

int n51_wifi_get_attributes22(void *ctrl, void *intf, void *vif, void *skw,
                              apple80211req_hdr *req) {
    if (req->req_len == 0 || req->req_data == 0) {
        return kErrInval;
    }
    uint8_t buf[24];
    bzero(buf, sizeof(buf));
    int err = dispatch_req(ctrl, kCmdGet, req->req_type, intf, vif, skw, buf);
    if (err != 0) {
        return err;
    }
    if (req->req_type == 12) {
        uint32_t out_len = req->req_len < 0xd ? req->req_len : 0xd;
        req->req_len = out_len;
        return n51_wifi_copyout(ctrl, buf + 4, req->req_data, out_len);
    }
    uint32_t out_len = req->req_len < 0x10 ? req->req_len : 0x10;
    return n51_wifi_copyout(ctrl, buf, req->req_data, out_len);
}

int n51_wifi_get_channels22(void *ctrl, void *intf, void *vif, void *skw,
                            apple80211req_hdr *req) {
    const uint32_t type = req->req_type;
    if (type == 207) {
        constexpr uint32_t kOldSize = 0x810;
        constexpr uint32_t kNewSize = 0x2720;
        if (req->req_len > kNewSize) {
            return kErrInval;
        }
        auto *old_buf = static_cast<uint8_t *>(IOMalloc(kOldSize));
        auto *new_buf = static_cast<uint8_t *>(IOMalloc(kNewSize));
        if (!old_buf || !new_buf) {
            if (old_buf) IOFree(old_buf, kOldSize);
            if (new_buf) IOFree(new_buf, kNewSize);
            return kErrNoMem;
        }
        bzero(old_buf, kOldSize);
        bzero(new_buf, kNewSize);
        *reinterpret_cast<uint32_t *>(old_buf) = 1;
        int err = dispatch_req(ctrl, kCmdGet, type, intf, vif, skw, old_buf);
        if (err == 0) {
            memcpy(new_buf + 0x00, old_buf + 0x00, 4);
            memcpy(new_buf + 0x08, old_buf + 0x04, 3);
            memcpy(new_buf + 0x0c, old_buf + 0x08, 2);
            memcpy(new_buf + 0x0e, old_buf + 0x0a, 128 * 2);
            memcpy(new_buf + 0x32e, old_buf + 0x10a, 128);
            memcpy(new_buf + 0x4be, old_buf + 0x18a, 128);
            memcpy(new_buf + 0x64e, old_buf + 0x20a, 128);
            memcpy(new_buf + 0x7de, old_buf + 0x28a, 128);
            memcpy(new_buf + 0x96e, old_buf + 0x30a, 128);
            memcpy(new_buf + 0xafe, old_buf + 0x38a, 128);
            memcpy(new_buf + 0xc90, old_buf + 0x40c, 128 * 4);
            memcpy(new_buf + 0x12d0, old_buf + 0x60c, 128 * 4);
            uint32_t out_len = req->req_len < kNewSize ? req->req_len : kNewSize;
            req->req_len = out_len;
            err = n51_wifi_copyout(ctrl, new_buf, req->req_data, out_len);
        }
        IOFree(new_buf, kNewSize);
        IOFree(old_buf, kOldSize);
        return err;
    }

    constexpr uint32_t kOldSize = 0x618;
    constexpr uint32_t kNewSize = 0x12d8;
    if (req->req_len > kNewSize) {
        return kErrInval;
    }
    auto *old_buf = static_cast<uint8_t *>(IOMalloc(kOldSize));
    auto *new_buf = static_cast<uint8_t *>(IOMalloc(kNewSize));
    if (!old_buf || !new_buf) {
        if (old_buf) IOFree(old_buf, kOldSize);
        if (new_buf) IOFree(new_buf, kNewSize);
        return kErrNoMem;
    }
    bzero(old_buf, kOldSize);
    bzero(new_buf, kNewSize);
    *reinterpret_cast<uint32_t *>(old_buf) = 1;
    uint32_t in_len = req->req_len < kOldSize ? req->req_len : kOldSize;
    int err = n51_wifi_copyin(ctrl, req->req_data, old_buf, in_len);
    if (err == 0) {
        err = dispatch_req(ctrl, kCmdGet, type, intf, vif, skw, old_buf);
    }
    if (err == 0) {
        memcpy(new_buf, old_buf, kOldSize);
        uint32_t out_len = req->req_len < kNewSize ? req->req_len : kNewSize;
        req->req_len = out_len;
        err = n51_wifi_copyout(ctrl, new_buf, req->req_data, out_len);
    }
    IOFree(new_buf, kNewSize);
    IOFree(old_buf, kOldSize);
    return err;
}

int n51_wifi_scan22(void *ctrl, void *intf, void *vif, void *skw,
                    apple80211req_hdr *req) {
    (void)vif;
    if (req->req_type == 86) {
        constexpr uint32_t kOldSize = 0x820;
        constexpr uint32_t kNewSize = 0x14e0;
        if (!intf && !skw) {
            return kErrOpNotSupp;
        }
        if (req->req_len != kNewSize || req->req_data == 0) {
            return kErrInval;
        }
        auto *old_buf = static_cast<uint8_t *>(IOMalloc(kOldSize));
        auto *new_buf = static_cast<uint8_t *>(IOMalloc(kNewSize));
        if (!old_buf || !new_buf) {
            if (old_buf) IOFree(old_buf, kOldSize);
            if (new_buf) IOFree(new_buf, kNewSize);
            return kErrNoMem;
        }
        bzero(old_buf, kOldSize);
        bzero(new_buf, kNewSize);
        int err = n51_wifi_copyin(ctrl, req->req_data, new_buf, kNewSize);
        if (err == 0) {
            memcpy(old_buf, new_buf, 0x814);
            memcpy(old_buf + 0x814, new_buf + 0x14d4, 0xc);
            if (*reinterpret_cast<uint32_t *>(old_buf + 0x200) != 3) {
                if (intf) {
                    if (n51_wifi_primary_locked(intf) &&
                        *reinterpret_cast<uint32_t *>(static_cast<uint8_t *>(intf) + 0x2e4) !=
                            static_cast<uint32_t>(proc_selfpid())) {
                        err = kErrScanBase + 1;
                    }
                } else if (n51_wifi_skywalk_locked(skw)) {
                    auto *inner = *reinterpret_cast<uint8_t **>(static_cast<uint8_t *>(skw) + 0x108);
                    if (*reinterpret_cast<uint32_t *>(inner + 0x1e0) !=
                        static_cast<uint32_t>(proc_selfpid())) {
                        err = kErrScanBase + 1;
                    }
                }
            }
            if (err == 0) {
                void *mgr = n51_wifi_scan_manager(ctrl);
                err = mgr ? n51_wifi_start_multiple(mgr, old_buf) : kErrScanBase;
            }
        }
        IOFree(new_buf, kNewSize);
        IOFree(old_buf, kOldSize);
        return err;
    }

    constexpr uint32_t kOldSize = 0x888;
    constexpr uint32_t kNewSize = 0x1550;
    if (!intf && !skw) {
        return kErrOpNotSupp;
    }
    if (req->req_len == 0 || req->req_data == 0) {
        return kErrInval;
    }
    auto *old_buf = static_cast<uint8_t *>(IOMalloc(kOldSize));
    auto *new_buf = static_cast<uint8_t *>(IOMalloc(kNewSize));
    if (!old_buf || !new_buf) {
        if (old_buf) IOFree(old_buf, kOldSize);
        if (new_buf) IOFree(new_buf, kNewSize);
        return kErrNoMem;
    }
    bzero(old_buf, kOldSize);
    bzero(new_buf, kNewSize);
    *reinterpret_cast<uint32_t *>(new_buf) = 1;
    uint32_t in_len = req->req_len < kNewSize ? req->req_len : kNewSize;
    int err = n51_wifi_copyin(ctrl, req->req_data, new_buf, in_len);
    if (err == 0) {
        memcpy(old_buf, new_buf, 0x648);
        memcpy(old_buf + 0x648, new_buf + 0x1308, 0x240);
        if (*reinterpret_cast<uint32_t *>(old_buf + 0x34) != 3 && intf &&
            n51_wifi_primary_locked(intf) &&
            *reinterpret_cast<uint32_t *>(static_cast<uint8_t *>(intf) + 0x2e4) !=
                static_cast<uint32_t>(proc_selfpid())) {
            err = kErrScanBase + 1;
        }
        if (err == 0) {
            void *mgr = n51_wifi_scan_manager(ctrl);
            err = mgr ? n51_wifi_start_scan(mgr, old_buf) : kErrScanBase;
        }
    }
    IOFree(new_buf, kNewSize);
    IOFree(old_buf, kOldSize);
    return err;
}

int n51_wifi_roam22(void *ctrl, void *intf, void *vif, void *skw,
                    apple80211req_hdr *req) {
    if (req->req_len != 0x14 || req->req_data == 0) {
        return kErrInval;
    }
    uint8_t buf[0x14];
    bzero(buf, sizeof(buf));
    int err = n51_wifi_copyin(ctrl, req->req_data, buf, sizeof(buf));
    if (err != 0) {
        return err;
    }
    return dispatch_req(ctrl, kCmdSet, 107, intf, vif, skw, buf);
}

}
