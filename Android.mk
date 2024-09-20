LOCAL_PATH:= $(call my-dir)

FW_BINARY=aucpu_fw
FW_EXPORT_DIR := $(PRODUCT_OUT)/vendor/lib/firmware

ifeq ($(shell test -d $(LOCAL_PATH)/$(BOARD_AML_SOC_TYPE) && echo OK), OK)
	LOCAL_FW := $(BOARD_AML_SOC_TYPE)/aucpu_fw.bin.signed
$(warning "aucpu_fw use $(BOARD_AML_SOC_TYPE) fw")
else
	LOCAL_FW := DUMMY/aucpu_fw.bin.signed
$(warning "aucpu_fw use dummy, not $(BOARD_AML_SOC_TYPE) fw")
endif

include $(CLEAR_VARS)

LOCAL_PROPRIETARY_MODULE := true
LOCAL_MODULE := aucpu_fw
LOCAL_SRC_FILES := $(LOCAL_FW)
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_SUFFIX := .bin
LOCAL_MODULE_PATH := $(FW_EXPORT_DIR)
LOCAL_STRIP_MODULE := false
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0 legacy_by_exception_only
LOCAL_LICENSE_CONDITIONS := by_exception_only notice restricted
include $(BUILD_PREBUILT)
