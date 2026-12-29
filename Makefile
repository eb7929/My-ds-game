TARGET   := my-ds-game
BUILD    := build
SOURCES  := source
INCLUDES := include

ARCH     := -mthumb -mthumb-interwork
CFLAGS   := -g -Wall -O2 -march=armv5te -mtune=arm946e-s $(ARCH) -D__NDS__ -DARM9 -I$(DEVKITPRO)/libnds/include -I$(DEVKITPRO)/calico/include
LDFLAGS  := -specs=ds_arm9.specs -g $(ARCH) -Wl,-Map,$(TARGET).map -L$(DEVKITPRO)/libnds/lib -L$(DEVKITPRO)/calico/lib
LIBS     := -Wl,--start-group -lnds9 -lcalico_ds9 -Wl,--end-group

include $(DEVKITARM)/ds_rules

.PHONY: all clean

all: $(TARGET).nds

$(TARGET).nds: $(TARGET).elf
	ndstool -c $@ -9 $<

$(TARGET).elf: $(SOURCES)/main.c
	$(CC) $(CFLAGS) $(SOURCES)/main.c $(LDFLAGS) $(LIBS) -o $@

clean:
	rm -f $(TARGET).elf $(TARGET).nds $(TARGET).map
