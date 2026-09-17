################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../source/frdm_imxrt1186_baremetal.c \
../source/hal.c \
../source/mongoose.c \
../source/semihost_hardfault.c 

C_DEPS += \
./source/frdm_imxrt1186_baremetal.d \
./source/hal.d \
./source/mongoose.d \
./source/semihost_hardfault.d 

OBJS += \
./source/frdm_imxrt1186_baremetal.o \
./source/hal.o \
./source/mongoose.o \
./source/semihost_hardfault.o 


# Each subdirectory must supply rules for building sources it contributes
source/%.o: ../source/%.c source/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -DCPU_MIMXRT1186CVJ8C -DMG_HAL_DISABLE_RANDOM -DMG_HAL_SBRK_NONE -DMG_HAL_DISABLE_SYSTEM_INIT -DMG_HAL_DISABLE_CLOCK -DCPU_MIMXRT1186CVJ8C_cm33 -DSDK_OS_BAREMETAL -DMCUXPRESSO_SDK -DXIP_EXTERNAL_FLASH=1 -DXIP_BOOT_HEADER_ENABLE=1 -DSDK_DEBUGCONSOLE=1 -DSDK_DEBUGCONSOLE_UART -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -D__NEWLIB__ -DCACHE_MODE_WRITE_THROUGH=1 -I"I:\Work\Workspace\rt1186-mcuxpresso\drivers" -I"I:\Work\Workspace\rt1186-mcuxpresso\component\uart" -I"I:\Work\Workspace\rt1186-mcuxpresso\utilities" -I"I:\Work\Workspace\rt1186-mcuxpresso\device" -I"I:\Work\Workspace\rt1186-mcuxpresso\utilities\debug_console_lite" -I"I:\Work\Workspace\rt1186-mcuxpresso\utilities\str" -I"I:\Work\Workspace\rt1186-mcuxpresso\CMSIS" -I"I:\Work\Workspace\rt1186-mcuxpresso\CMSIS\m-profile" -I"I:\Work\Workspace\rt1186-mcuxpresso\xip" -I"I:\Work\Workspace\rt1186-mcuxpresso\device\periph" -I"I:\Work\Workspace\rt1186-mcuxpresso\component\ele_crypto" -I"I:\Work\Workspace\rt1186-mcuxpresso\board" -I"I:\Work\Workspace\rt1186-mcuxpresso\source" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m33 -mfpu=fpv5-sp-d16 -mfloat-abi=hard -mthumb -D__NEWLIB__ -fstack-usage -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-source

clean-source:
	-$(RM) ./source/frdm_imxrt1186_baremetal.d ./source/frdm_imxrt1186_baremetal.o ./source/hal.d ./source/hal.o ./source/mongoose.d ./source/mongoose.o ./source/semihost_hardfault.d ./source/semihost_hardfault.o

.PHONY: clean-source

