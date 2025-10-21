TARGET = iphone:clang:latest:5.1
ARCHS = armv7

include $(THEOS)/makefiles/common.mk

TOOL_NAME = VideoToolboxTest
VideoToolboxTest_FRAMEWORKS = UIKit CoreFoundation
VideoToolboxTest_PRIVATE_FRAMEWORKS = CoreVideo CoreMedia

VideoToolboxTest_FILES = main.m
VideoToolboxTest_CFLAGS =
DEBUG = 1
VideoToolboxTest_CODESIGN_FLAGS = -Sentitlements.plist
VideoToolboxTest_INSTALL_PATH = /usr/local/bin

VideoToolboxTest_CFLAGS += -I/home/dev/theos-legacy/include

include $(THEOS_MAKE_PATH)/tool.mk