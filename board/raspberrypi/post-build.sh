#!/bin/sh

set -u
set -e

# Add a console on tty1
if [ -e ${TARGET_DIR}/etc/inittab ]; then
    grep -qE '^tty1::' ${TARGET_DIR}/etc/inittab || \
	sed -i '/GENERIC_SERIAL/a\
tty1::respawn:/sbin/getty -L  tty1 0 vt100 # HDMI console' ${TARGET_DIR}/etc/inittab
# systemd doesn't use /etc/inittab, enable getty.tty1.service instead
elif [ -d ${TARGET_DIR}/etc/systemd ]; then
    mkdir -p "${TARGET_DIR}/etc/systemd/system/getty.target.wants"
    ln -sf /lib/systemd/system/getty@.service \
       "${TARGET_DIR}/etc/systemd/system/getty.target.wants/getty@tty1.service"
fi
cp package/busybox/S10mdev ${TARGET_DIR}/etc/init.d/S10mdev
chmod 755 ${TARGET_DIR}/etc/init.d/S10mdev
cp package/busybox/mdev.conf ${TARGET_DIR}/etc/mdev.conf
cp -af board/raspberrypi/rootfs_overlay/* output/target
mkdir -p output/target/opt/mpd/music/
mkdir -p output/target/opt/mpd/playlists/
touch output/target/opt/mpd/database
cat <<EOT > ${TARGET_DIR}/etc/init.d/S35audio
#!/bin/sh
modprobe snd_bcm2835
EOT
# need to also make this executable
chmod +x ${TARGET_DIR}/etc/init.d/S35audio

cat <<EOT > ${TARGET_DIR}/etc/asound.conf
pcm.!default {
	type hw
	card 0
	device 0
}

ctl.!default {
	type hw
	card 0
	device 0
}
EOT

