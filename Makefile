TARGET := iphone:clang:latest:14.0
ARCHS := arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := SimpleAutoClicker
SimpleAutoClicker_FILES := Tweak.xm
SimpleAutoClicker_FRAMEWORKS := UIKit Foundation
SimpleAutoClicker_CFLAGS := -fobjc-arc
SimpleAutoClicker_LIBRARIES := substrate

include $(THEOS_MAKE_PATH)/tweak.mk
