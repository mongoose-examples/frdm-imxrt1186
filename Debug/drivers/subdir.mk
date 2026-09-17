################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../drivers/fsl_cache.c \
../drivers/fsl_clock.c \
../drivers/fsl_common.c \
../drivers/fsl_common_arm.c \
../drivers/fsl_dcdc.c \
../drivers/fsl_ele_base_api.c \
../drivers/fsl_gpc.c \
../drivers/fsl_lpuart.c \
../drivers/fsl_memory.c \
../drivers/fsl_pmu.c \
../drivers/fsl_rgpio.c \
../drivers/fsl_s3mu.c \
../drivers/fsl_soc_src.c \
../drivers/fsl_trdc.c 

C_DEPS += \
./drivers/fsl_cache.d \
./drivers/fsl_clock.d \
./drivers/fsl_common.d \
./drivers/fsl_common_arm.d \
./drivers/fsl_dcdc.d \
./drivers/fsl_ele_base_api.d \
./drivers/fsl_gpc.d \
./drivers/fsl_lpuart.d \
./drivers/fsl_memory.d \
./drivers/fsl_pmu.d \
./drivers/fsl_rgpio.d \
./drivers/fsl_s3mu.d \
./drivers/fsl_soc_src.d \
./drivers/fsl_trdc.d 

OBJS += \
./drivers/fsl_cache.o \
./drivers/fsl_clock.o \
./drivers/fsl_common.o \
./drivers/fsl_common_arm.o \
./drivers/fsl_dcdc.o \
./drivers/fsl_ele_base_api.o \
./drivers/fsl_gpc.o \
./drivers/fsl_lpuart.o \
./drivers/fsl_memory.o \
./drivers/fsl_pmu.o \
./drivers/fsl_rgpio.o \
./drivers/fsl_s3mu.o \
./drivers/fsl_soc_src.o \
./drivers/fsl_trdc.o 


# Each subdirectory must supply rules for building sources it contributes
drivers/%.o: ../drivers/%.c drivers/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -DCPU_MIMXRT1186CVJ8C -DMG_HAL_DISABLE_RANDOM -DMG_HAL_SBRK_NONE -DMG_HAL_DISABLE_SYSTEM_INIT -DMG_HAL_DISABLE_CLOCK -DCPU_MIMXRT1186CVJ8C_cm33 -DSDK_OS_BAREMETAL -DMCUXPRESSO_SDK -DXIP_EXTERNAL_FLASH=1 -DXIP_BOOT_HEADER_ENABLE=1 -DSDK_DEBUGCONSOLE=1 -DSDK_DEBUGCONSOLE_UART -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -DCACHE_MODE_WRITE_THROUGH=1 -I"I:\Work\Workspace\rt1186-mcuxpresso\drivers" -I"I:\Work\Workspace\rt1186-mcuxpresso\component\uart" -I"I:\Work\Workspace\rt1186-mcuxpresso\utilities" -I"I:\Work\Workspace\rt1186-mcuxpresso\device" -I"I:\Work\Workspace\rt1186-mcuxpresso\utilities\debug_console_lite" -I"I:\Work\Workspace\rt1186-mcuxpresso\utilities\str" -I"I:\Work\Workspace\rt1186-mcuxpresso\CMSIS" -I"I:\Work\Workspace\rt1186-mcuxpresso\CMSIS\m-profile" -I"I:\Work\Workspace\rt1186-mcuxpresso\xip" -I"I:\Work\Workspace\rt1186-mcuxpresso\device\periph" -I"I:\Work\Workspace\rt1186-mcuxpresso\component\ele_crypto" -I"I:\Work\Workspace\rt1186-mcuxpresso\board" -I"I:\Work\Workspace\rt1186-mcuxpresso\source" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m33 -mfpu=fpv5-sp-d16 -mfloat-abi=hard -mthumb -D__NEWLIB__ -fstack-usage -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-drivers

clean-drivers:
	-$(RM) ./drivers/fsl_cache.d ./drivers/fsl_cache.o ./drivers/fsl_clock.d ./drivers/fsl_clock.o ./drivers/fsl_common.d ./drivers/fsl_common.o ./drivers/fsl_common_arm.d ./drivers/fsl_common_arm.o ./drivers/fsl_dcdc.d ./drivers/fsl_dcdc.o ./drivers/fsl_ele_base_api.d ./drivers/fsl_ele_base_api.o ./drivers/fsl_gpc.d ./drivers/fsl_gpc.o ./drivers/fsl_lpuart.d ./drivers/fsl_lpuart.o ./drivers/fsl_memory.d ./drivers/fsl_memory.o ./drivers/fsl_pmu.d ./drivers/fsl_pmu.o ./drivers/fsl_rgpio.d ./drivers/fsl_rgpio.o ./drivers/fsl_s3mu.d ./drivers/fsl_s3mu.o ./drivers/fsl_soc_src.d ./drivers/fsl_soc_src.o ./drivers/fsl_trdc.d ./drivers/fsl_trdc.o

.PHONY: clean-drivers

