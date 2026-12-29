# Absolute path of this jni folder, used by the sub-makefiles
HATAROID_JNI_ROOT	:= $(call my-dir)

# Always optimise, even in debug builds: the emulator is too slow otherwise
MY_LOCAL_CFLAGS		:= -ffast-math -O3 -funroll-loops

ifeq ($(TARGET_ARCH),arm)
	MY_LOCAL_ARM_MODE	:= arm
	MY_LOCAL_CFLAGS		+= -marm
endif

# android-ndk-profiler is left out on purpose: it is ARM 32-bit assembly only
include $(foreach m,SDL fluidsynth glib hatari hataroid,$(HATAROID_JNI_ROOT)/$(m)/Android.mk)
