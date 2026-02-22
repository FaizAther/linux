#!/bin/bash
if [ $1 = 'm' ]; then
	make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- menuconfig
fi
echo "Building kernel"
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- -j$(nproc)
make ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf- dtbs
echo "Copy zImage"
sudo cp arch/arm/boot/zImage /srv/tftp/
echo "Copy dtb"
sudo cp arch/arm/boot/dts/ti/omap/am335x-boneblack-custom.dtb /srv/tftp/am335x-boneblack.dtb
sudo chown tftp:tftpusers /srv/tftp/zImage /srv/tftp/am335x-boneblack.dtb
echo "TFTP updated: $(date)"
