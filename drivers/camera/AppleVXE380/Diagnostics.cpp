/* Original VXE380 diagnostic reads and formatting, N51 16H88. */
#include "InterruptInternal.h"
#include <libkern/libkern.h>

// 16H88 0xfffffff0086e8098.
void AppleVXE380DumpExchangeRegisters(AppleVXE380Driver *driver) {
    if (VXEField<UInt8>(driver, 201) != 1) {
        printf("VXE380D ERROR: DEBUG_PrintRegisters with driver not powered\n"); return;
    }
    if (VXEField<UInt8>(driver, 202) != 1) {
        printf("VXE380D ERROR: DEBUG_PrintRegisters with driver not ClockedOn\n"); return;
    }
    struct Entry { UInt32 offset; const char *format; };
    static const Entry pipe[] = {
        {0x100u, "VXE380: TOPAZHP_CR_SEQ_CUR_PIC_LUMA_BASE_ADDR 0x%08x\n"},
        {0x104u, "VXE380: TOPAZHP_CR_SEQ_CUR_PIC_CB_BASE_ADDR 0x%08x\n"},
        {0x108u, "VXE380: TOPAZHP_CR_SEQ_CUR_PIC_CR_BASE_ADDR 0x%08x\n"},
        {0x10Cu, "VXE380: TOPAZHP_CR_SEQ_CUR_PIC_ROW_STRIDE 0x%08x\n"},
        {0x280u, "VXE380: QP %d\n"},
        {0x280u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_0 frame qp 0x%08x\n"},
        {0x284u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_1 LambdaQP decided for this frame 0x%08x\n"},
        {0x288u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_2 H5 did we pass wait on trigger 0x%08x\n"},
        {0x28Cu, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_3 LambdaQP overflow 0x%08x\n"},
        {0x290u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_4 H5 PollRegEq 0x%08x\n"},
        {0x294u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_5 H5 WaitForDMADone 0x%08x\n"},
        {0x298u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_6 LambdaQP min max 0x%08x\n"},
        {0x29Cu, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_7 H5 FetchViaDMA 0x%08x\n"},
        {0x2A0u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_8 LambdaQP clip 0x%08x\n"},
        {0x2A4u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_9 H6 WaitForRegFlags 0x%08x\n"},
        {0x2A8u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_10 lmin 0x%08x\n"},
        {0x2ACu, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_11 lmax 0x%08x\n"},
        {0x2B0u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_12 LambdaQP intra 0x%08x\n"},
        {0x2B4u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_13 H6 aui32ESBWrite[3] 0x%08x\n"},
        {0x2B8u, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_14 H6 ui32SendednValue from mtxcom_SendWbMsg 0x%08x\n"},
        {0x2BCu, "VXE380: TOPAZHP_CR_JMCOMP_LUMA_QUANTISER_15 address 0x%08x\n"},
        {0x2C0u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_0  GLOBALS(g_ui8ReconIdx) MV_out_index 0x%08x\n"},
        {0x2C4u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_1 total COST intra 0x%08x\n"},
        {0x2C8u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_2 total COST inter 0x%08x\n"},
        {0x2CCu, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_3 total SATD intra 0x%08x\n"},
        {0x2D0u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_4 total SATD inter 0x%08x\n"},
        {0x2D4u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_5 total intra COST inter COST intra SATD inter SATD high 0x%08x\n"},
        {0x2D8u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_6 ui32CmdID 0x%08x\n"},
        {0x2DCu, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_7 overflow received 0x%08x\n"},
        {0x2E0u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_8 LambdaQP received 0x%08x\n"},
        {0x2E4u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_9 H5 wait_on_trigger 0x%08x\n"},
        {0x2E8u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_10 current CARC 0x%08x\n"},
        {0x2ECu, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_11 CARC baseline 0x%08x\n"},
        {0x2F0u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_12 CARC neg scale 0x%08x\n"},
        {0x2F4u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_13 CARC pos scale 0x%08x\n"},
        {0x2F8u, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_14 CARC neg limit qp 0x%08x\n"},
        {0x2FCu, "VXE380: TOPAZHP_CR_JMCOMP_CHROMA_QUANTISER_15 CARC pos limit 0x%08x\n"},
    };
    UInt32 value;
    UInt32 index = 0;
    for (const auto &entry : pipe) {
        driver->readRegister(0x1000, entry.offset, &value);
        printf(entry.format, value);
        if (index == 4 || index == 20 || index == 36) printf("\n");
        ++index;
    }
    static const Entry exchange[] = {
        {0x108u, "VXE380: COMM_GetConsumer TOPAZHP_TOP_CR_FIRMWARE_REG_1 + (MTX_SCRATCHREG_TOMTX << 2) 0x%08x\n"},
        {0x104u, "VXE380: COMM_GetProducer TOPAZHP_TOP_CR_FIRMWARE_REG_1 + (MTX_SCRATCHREG_TOHOST << 2) 0x%08x\n"},
        {0x60u, "VXE380: TOPAZHP_TOP_CR_MULTICORE_CMD_FIFO_WRITE 0x%08x\n"},
        {0x64u, "VXE380: TOPAZHP_TOP_CR_MULTICORE_CMD_FIFO_WRITE_SPACE 0x%08x\n"},
        {0x74u, "VXE380: TOPAZHP_TOP_CR_TOPAZ_CMD_FIFO_READ_AVAILABLE 0x%08x\n"},
        {0x78u, "VXE380: TOPAZHP_TOP_CR_TOPAZ_CMD_FIFO_FLUSH 0x%08x\n"},
    };
    for (const auto &entry : exchange) {
        driver->readRegister(VXEField<UInt32>(driver, 648), entry.offset, &value);
        printf(entry.format, value);
    }
    printf("\n");
}

// 16H88 0xfffffff0086e8cdc. The final two arguments are reference counts.
void AppleVXE380DumpClientInfo(void *client, UInt32 references, UInt32 dpbReferences) {
    if (!client) { printf("VXE380 ERROR: FindUserClientInfo CreateContext failed\n"); return; }
    auto byte = [client](UInt32 offset) { return VXEField<UInt8>(client, offset); };
    auto half = [client](UInt32 offset) { return VXEField<UInt16>(client, offset); };
    auto word = [client](UInt32 offset) { return VXEField<UInt32>(client, offset); };
    printf("VXE380: %dx%d ref %d refDPB %d B %d cGOP %d slice %d slicesFIG %d pipes %d pipesFIG %d bitrate %d\n",
        half(9320), half(9322), references, dpbReferences, half(8828), byte(8864), byte(9312),
        word(9316), word(9728), word(9732), word(8776));
    printf("VXE380: RC %d (usage %d poster %d bIntraWasInter %d PulsingInter %d AverageNonDroppableFrameRate %d bRCEnableApple %d)\n",
        word(8844), word(9076), byte(8865), byte(8866), word(8868), word(8888), byte(9297));
    printf("VXE380: (slBoundary %d slBoundaryQpLT %d slBoundaryQpHT %d H6SlNumberVariationQp %d)\n",
        word(9736), word(9740), word(9744), word(9748));
    printf("VXE380: LTR %d max_num_ref_frames %d bMultiReferenceP %d Re-Enc %d FPS_hint %d Dup_Hint %d\n",
        byte(9080), byte(9915), byte(9552), byte(9144), byte(9152), byte(9153));
    printf("VXE380: SoftMinH264QuantizationParameter %d Fdrop %d FRatio %d MaxConsecFdrop %d\n",
        word(8872), byte(9154), word(8876), word(9156));
    printf("VXE380: %s - debl %d - QP %d (I %d P %d B %d)- I %d - IDR %d - refDPB %d (RVRA %d)\n",
        byte(9344) == 1 ? "CABAC" : "CAVLC", byte(9356), word(8784), word(8852), word(8856), word(8860),
        word(9376), word(9372), dpbReferences, word(8844) == 6 ? byte(9132) : 0);
    printf("VXE380: CARC is %s base %d cutoff %d thres %d Divider %d POSscale %d NEGscale %d NegRange %d PosRange %d PosRangeB %d\n",
        half(9490) ? "ON" : "OFF", word(9496), word(9504), word(9500), word(9492), word(9524),
        word(9512), word(9508), word(9516), word(9520));
    static const char *profiles[] = {"BASELINE", "MAIN", "HIGH"};
    UInt32 profile = word(9904);
    printf("VXE380: profile %s level %d fps %d FORMAT %d nmb %d BU %d LOSSLESS %s\n",
        profile < 3 ? profiles[profile] : profile == 3 ? "HIGH444" : "UNRECOGNIZED",
        word(9908), word(8792), word(9308), (half(9322) >> 4) * (half(9320) >> 4), word(8788),
        byte(9771) == 1 ? "TRUE" : "FALSE");
    printf("VXE380: EnableStats %d InpCtrl %d HostBias %d HostQP %d ConstrainedIntra %d ui8EnableSelStatsFlags 0x%x\n",
        byte(9409), byte(9410), byte(9411), byte(9412), byte(9333), byte(9408));
    printf("VXE380: ZeroDetectionDisable %d VertMVLimit %d LimitNumVectors %d H2648x8 %d\n",
        half(9872), word(9480), half(9484), byte(9334));
    printf("VXE380: SAD %d SATD %d InterIntra %d InterIntraB %d Direct %d DirectB %d Intra8Scale %d Intra16Bias %d Intra8Bias %d\n",
        word(9796), word(9792), word(9876), word(9880), word(9884), word(9888), word(9892), word(9896), word(9900));
    printf("VXE380: CodedSkippedIndex %d InterIntraIndex %d uZeroBlock4x4ThresholdP %d uZeroBlock4x4ThresholdB %d uZeroBlock8x8Threshold %d uZeroBlock8x8ThresholdB %d\n",
        byte(9488), byte(9489), word(9820), word(9824), word(9828), word(9832));
    // The literal at 0xfffffff007042f70 is exactly 100.0.
    printf("VXE380: bVariableBFrames %d ui32BFramesMVaveThresholdX %d ui32BFramesMVaveThresholdY %d ui32BFramesIntraMBThresholdP %d ui32BFramesIntraMBThresholdB %d i_p_ratio %d d_i_b_ratio %d\n",
        byte(9572), word(9556), word(9560), word(9564), word(9568),
        UInt32(VXEField<double>(client, 8896) * 100.0), UInt32(VXEField<double>(client, 8904) * 100.0));
    printf("VXE380: i32UsePreInit %d iMinQPDriver %d iMaxQPDriver %d ui32MaxNumLTR %d\n",
        word(9756), word(8808), word(8812), word(8920));
    printf("VXE380: seq_parameter_set_id %d log2_max_frame_num_minus4 %d log2_max_pic_order_cnt_lsb_minus4 %d u32BUFFER_FULL_TRIES %d\n",
        byte(9912), word(10032), word(10036), word(9764));
    printf("VXE380: bDEBUGisGoldeVideo %d\n", byte(9753));
    void *context = VXEField<void *>(client, 8504);
    if (!context) { printf("VXE380 WARNING: psMtxEncContext == NULL\n"); return; }
    printf("VXE380 FW: YStride %d UVStride %d BUSize %d\n", VXEField<UInt16>(context, 644),
        VXEField<UInt16>(context, 646), VXEField<UInt32>(context, 740));
    printf("VXE380 FW: MVClip_Config 0x%08x PredCombControl 0x%08x\n",
        VXEField<UInt32>(context, 932), VXEField<UInt32>(context, 936));
    printf("VXE380 FW: LRITC_Tile_Use_Config 0x%08x LRITC_Cache_Chunk_Config 0x%08x\n",
        VXEField<UInt32>(context, 940), VXEField<UInt32>(context, 944));
    printf("VXE380 FW: IPEVectorClipping 0x%08x SPEMvdClipRange 0x%08x\n",
        VXEField<UInt32>(context, 948), VXEField<UInt32>(context, 968));
    printf("VXE380 FW: H264CompControl 0x%08x H264CompIntraPredModes 0x%08x\n",
        VXEField<UInt32>(context, 952), VXEField<UInt32>(context, 956));
    printf("VXE380 FW: MBHostCtrl 0x%08x DeblockCtrl 0x%08x SkipCodedInterIntra 0x%08x\n",
        VXEField<UInt32>(context, 976), VXEField<UInt32>(context, 980), VXEField<UInt32>(context, 984));
    static const char *sliceFormats[] = {
        "VXE380 IDR  : Flags 0x%08x SliceConfig 0x%08x IPEControl 0x%08x SeqConfig 0x%08x\n",
        "VXE380 INTRA: Flags 0x%08x SliceConfig 0x%08x IPEControl 0x%08x SeqConfig 0x%08x\n",
        "VXE380 INTER: Flags 0x%08x SliceConfig 0x%08x IPEControl 0x%08x SeqConfig 0x%08x\n",
        "VXE380 B    : Flags 0x%08x SliceConfig 0x%08x IPEControl 0x%08x SeqConfig 0x%08x\n"
    };
    for (UInt32 i = 0; i != 4; ++i) {
        auto *slice = VXEField<UInt32 *>(client, 3016 + 40 * i);
        if (!slice) { printf("VXE380 WARNING: psSliceParams == NULL\n"); return; }
        printf(sliceFormats[i], slice[0], slice[1], slice[2], slice[3]);
    }
}

// 16H88 0xfffffff0086f7e90. The dump consumes the packed firmware context.
void AppleVXE380DumpEncoderContext(void *context) {
    if (!context) return;
    auto word = [context](UInt32 offset) { return VXEField<UInt32>(context, offset); };
    auto half = [context](UInt32 offset) { return VXEField<UInt16>(context, offset); };
    auto byte = [context](UInt32 offset) { return VXEField<UInt8>(context, offset); };
    auto dump = [context](const char *name, UInt32 offset) {
        UInt32 value = VXEField<UInt32>(context, offset);
        printf("IMG_V: %s 0x%08x (%d)\n", name, value, value);
    };
    printf("--- IMG_V: IMG_V_DEBUG_PrintMtxEncContext --- \n");
    printf("IMG_V: ui64ClockDivBitrate %lld\n", VXEField<UInt64>(context, 0));
    printf("IMG_V: ui16Width 0x%08x (%d)\n", half(8), half(8));
    printf("IMG_V: ui16FrameHeight 0x%08x (%d)\n", half(10), half(10));
    dump("ui32WidthInMbs", 12); dump("ui32PictureHeightInMbs", 16);
    static const char *const groups[] = {
        "apTmpReconstructured", "apReconstructured", "apColocated", "apMV", "apInterViewMV",
        "DEBUG_storage", "ui32DebugCRCs", "apWritebackRegions", "ui32InitialCPBremovaldelayoffset",
        "ui32MaxBufferMultClockDivBitrate", "pSEIBufferingPeriodTemplate", "pSEIPictureTimingTemplate",
        "b16EnableMvc", "ui16MvcViewIdx", "apSliceParamsTemplates", "apPicHdrTemplates", "aui32SliceMap",
        "ui32FlatGopStruct", "apSeqHeader", "apSubSetSeqHeader", "b8WeightedPredictionEnabled",
        "ui8MTXWeightedImplicitBiPred", "aui32WeightedPredictionVirtAddr", "ui32HierarGopStruct",
        "pFirstPassOutParamAddr", "pFirstPassOutBestMultipassParamAddr", "pMBCtrlInParamsAddr",
        "ui32InterIntraScale", "ui32SkippedCodedScale", "ui32PicRowStride", "apCodedBufferBase",
        "aui32BytesCodedAddr", "apAboveParams", "ui32IdrPeriod", "ui32IntraLoopCnt", "ui32BFrameCount",
        "b8Hierarchical", "ui8MPEG2IntraDCPrecision", "aui8PicOnLevel", "ui32VopTimeResolution",
        "ui32InitialQp", "ui32BUSize", "sMVSettingsIdr.ui32MVCalc_Below", "sMVSettingsIdr.ui32MVCalc_Colocated",
        "sMVSettingsIdr.ui32MVCalc_Config", "sMVSettingsNonB.ui32MVCalc_Below", "sMVSettingsNonB.ui32MVCalc_Colocated",
        "sMVSettingsNonB.ui32MVCalc_Config", "ui32MVSettingsBTable", "ui32MVSettingsHierarchical", "eFormat",
        "eStandard", "eRCMode", "b16FirstPic", "b16IsInterlaced", "b16IsInterleaved", "b16TopFieldFirst",
        "b16ArbitrarySO", "b16EnabledDynamicBPic", "b16DisableBitStuffing", "b8FirstPic", "b8IsInterlaced",
        "b8TopFieldFirst", "b8ArbitrarySO", "bOutputReconstructed", "b8DisableBitStuffing", "b8InsertHRDparams",
        "ui8MaxSlicesPerPicture", "ui8MaxSlicesPerField", "ui8NumPipes", "bCARC", "iCARCBaseline",
        "uCARCThreshold", "uCARCCutoff", "uCARCNegRange", "uCARCNegScale", "uCARCPosRange", "uCARCPosScale",
        "uCARCShift", "ui32MVClip_Config", "ui32PredCombControl", "ui32LRITC_Tile_Use_Config",
        "ui32LRITC_Cache_Chunk_Config", "ui32IPEVectorClipping", "ui32H264CompControl",
        "ui32H264CompIntraPredModes", "ui32IPCM_0_Config", "ui32IPCM_1_Config", "ui32SPEMvdClipRange",
        "ui32JMCompControl", "ui32MBHostCtrl", "ui32DeblockCtrl", "ui32SkipCodedInterIntra", "ui32VLCControl",
        "ui32VLCSliceControl", "ui32VLCSliceMBControl", "ui16CQPOffset", "ui32FirstPicFlags", "ui32NonFirstPicFlags",
        "bPatchRefAddress", "bPatchReconAddress", "ui32PatchedReconAddress", "ui32PatchedRefAddress",
        "bMCAdaptiveRoundingDisable", "ui32PatchedRef0Address", "ui32PatchedRef1Address", "aui32LTRefHeader",
        "bPatchRefHeader", "i8SliceHeaderSlotNum", "b8ReconIsLongTerm", "b8Ref0IsLongTerm", "b8Ref1IsLongTerm",
        "ui8RefSpacing", "ui8FirstPipe", "ui8LastPipe", "ui8PipesToUseFlags"
    };
    static const UInt32 offsets[] = {
        20,52,84,116,180,188,192,196,324,328,332,336,340,342,344,364,380,416,420,424,
        430,431,432,468,472,508,544,580,612,648,652,676,700,712,716,720,724,725,728,732,736,740,
        744,748,752,756,760,764,768,852,856,860,864,868,872,874,876,878,880,882,884,886,887,888,
        889,890,891,892,893,894,895,896,900,904,908,912,916,920,924,928,932,936,940,944,948,952,
        956,960,964,968,972,976,980,984,988,992,996,1000,1004,1008,1012,1014,1016,1020,1024,1172,
        1176,1180,1216,1218,1219,1220,1221,1222,1223,1224,1225
    };
    for (UInt32 i = 0; i != sizeof(offsets) / sizeof(offsets[0]); ++i) dump(groups[i], offsets[i]);
    static const char *const inputNames[] = {
        "sInParams.ui16MBPerFrm", "sInParams.ui16MBPerBU", "sInParams.ui16BUPerFrm", "sInParams.ui16IntraPeriod",
        "sInParams.ui16BFrames", "sInParams.bHierarchicalMode", "sInParams.i32BitsPerFrm", "sInParams.i32BitsPerBU",
        "sInParams.i32BitsPerMB", "sInParams.i32BitRate", "sInParams.i32BufferSize", "sInParams.i32InitialLevel",
        "sInParams.i32InitialDelay", "sInParams.i32BitsPerGOP", "sInParams.ui16AvQPVal", "sInParams.ui16MyInitQP",
        "sInParams.ui32RCScaleFactor", "sInParams.bScDetectDisable", "sInParams.bFrmSkipDisable", "sInParams.bBUSkipDisable",
        "sInParams.bRCIsH264VBR", "sInParams.ui8SeInitQP", "sInParams.ui8MinQPVal", "sInParams.ui8MaxQPVal",
        "sInParams.ui8MBPerRow", "sInParams.ui8ScaleFactor", "sInParams.ui8HalfFrameRate", "sInParams.ui8FCode",
        "sInParams.ui8VCMBitrateMargin", "sInParams.i32ForceSkipMargin", "sInParams.i32TransferRate"
    };
    static const UInt32 inputOffsets[] = {
        1228,1230,1232,1234,1236,1238,1240,1244,1248,1252,1256,1260,1264,1268,1272,1274,
        1276,1280,1282,1284,1286,1288,1289,1290,1291,1292,1293,1294,1295,1296,1300
    };
    static const UInt8 inputSizes[] = {2,2,2,2,2,2,4,4,4,4,4,4,4,4,2,2,4,2,2,2,2,1,1,1,1,1,1,1,1,4,4};
    for (UInt32 i = 0; i != sizeof(inputOffsets) / sizeof(inputOffsets[0]); ++i) {
        UInt32 value = inputSizes[i] == 1 ? byte(inputOffsets[i]) :
            inputSizes[i] == 2 ? half(inputOffsets[i]) : word(inputOffsets[i]);
        printf("IMG_V: %s 0x%08x (%d)\n", inputNames[i], value, value);
    }
    printf("--- IMG_V: IMG_V_DEBUG_PrintMtxEncContext DONE --- \n");
}
