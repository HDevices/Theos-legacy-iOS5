ifeq ($(_THEOS_TARGET_LOADED),)
_THEOS_TARGET_LOADED := 1
THEOS_TARGET_NAME := iphone

# --- TARGET CONFIG ---
TARGET = iphone:clang:latest
SDKVERSION = 5.1
ARCHS = armv7
TARGET_SDK_ROOT = /home/dev/theos-legacy/sdks/iPhoneOS5.1.sdk

# Toolchain binaries are in custom paths
TARGET_CC ?= clang
TARGET_CXX ?= clang++
TARGET_LD  = /home/dev/cctools/bin/armv7-apple-darwin11-ld
TARGET_AS  = /home/dev/cctools/bin/armv7-apple-darwin11-as
TARGET_STRIP ?= $(PREFIX)strip
TARGET_STRIP_FLAGS ?= -x
TARGET_CODESIGN_ALLOCATE ?= $(PREFIX)codesign_allocate
TARGET_CODESIGN ?= ldid
TARGET_CODESIGN_FLAGS ?= -S

include $(THEOS_MAKE_PATH)/targets/_common/darwin.mk
include $(THEOS_MAKE_PATH)/targets/_common/darwin_flat_bundle.mk

TARGET_PRIVATE_FRAMEWORK_PATH = $(TARGET_SDK_ROOT)/System/Library/PrivateFrameworks

# --- CLANG CROSS FLAGS ---
_THEOS_TARGET_CFLAGS := -target armv7-apple-darwin11 \
                            --sysroot=$(TARGET_SDK_ROOT) \
                            -I$(TARGET_SDK_ROOT)/usr/include \
                            -F$(TARGET_SDK_ROOT)/System/Library/Frameworks \
                            -miphoneos-version-min=5.1

_THEOS_TARGET_LDFLAGS := $(TARGET_SDK_ROOT)/usr/lib/crt1.o \
                             -L$(TARGET_SDK_ROOT)/usr/lib \
                             -L$(TARGET_SDK_ROOT)/usr/lib/system \
                             $(TARGET_SDK_ROOT)/System/Library/Frameworks/Foundation.framework/Foundation \
                             $(TARGET_SDK_ROOT)/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation \
                             $(TARGET_SDK_ROOT)/System/Library/Frameworks/UIKit.framework/UIKit \
                             $(TARGET_SDK_ROOT)/System/Library/Frameworks/CoreVideo.framework/CoreVideo \
                             $(TARGET_SDK_ROOT)/System/Library/Frameworks/CoreMedia.framework/CoreMedia \
                             -lobjc -lc -lSystem -multiply_defined suppress

TARGET_INSTALL_REMOTE := $(_THEOS_TRUE)
_THEOS_TARGET_DEFAULT_PACKAGE_FORMAT := deb
endif
