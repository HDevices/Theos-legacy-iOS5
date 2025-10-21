// /home/dev/theos-legacy/include/VideoToolbox/VideoToolbox.h

#pragma once
#include <CoreFoundation/CoreFoundation.h>
#include <CoreVideo/CoreVideo.h>
#include <CoreMedia/CoreMedia.h>

typedef struct OpaqueVTDecompressionSession* VTDecompressionSessionRef;
typedef struct OpaqueVTCompressionSession* VTCompressionSessionRef;
typedef CFTypeRef VTFormatDescriptionRef;



typedef struct {
    void* decompressionOutputCallback;
    void* decompressionOutputRefCon;
} VTDecompressionOutputCallbackRecord;

// --- Funciones clave (enlazadas dinámicamente) ---
OSStatus VTDecompressionSessionCreate(
    CFAllocatorRef allocator,
    CMVideoFormatDescriptionRef videoFormatDescription,
    CFDictionaryRef videoDecoderSpecification,
    CFDictionaryRef destinationImageBufferAttributes,
    const VTDecompressionOutputCallbackRecord* outputCallback,
    VTDecompressionSessionRef* decompressionSessionOut);

OSStatus VTDecompressionSessionDecodeFrame(
    VTDecompressionSessionRef session,
    CMSampleBufferRef sampleBuffer,
    uint32_t decodeFlags,
    void* sourceFrameRefCon,
    uint32_t* infoFlagsOut);