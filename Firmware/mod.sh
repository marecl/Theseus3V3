
### /etc mods
mv -n /etc/init.d/S01hostname /etc/init.d/disabled.S01hostname
mv -n /etc/hosts /etc/hosts.old
cp -rf etc/* /etc/

### /usr/bin mods
# Private mDNS service name
mv -n /usr/bin/get_sn_mac.sh /usr/bin/get_sn_mac.sh.old
cp -rf usr/bin/* /usr/bin/

### Disable bloat
mv /usr/bin/app-server /usr/bin/app-server.old
mv /usr/bin/aserver /usr/bin/aserver.old
mv /usr/bin/burn-server /usr/bin/burn-server.old
mv /usr/bin/audio-server /usr/bin/audio-server.old
mv /usr/bin/Monitor /usr/bin/Monitor.old
mv /usr/bin/upgrade-server /usr/bin/upgrade-server.old
mv /usr/bin/web-server /usr/bin/web-server.old

### Better file organization
# Moved to "user" folder in case we create a bare-minimum user
mkdir /usr/data/home
mkdir /usr/data/home/user
echo Moving klipper...
mv /usr/share/klipper /usr/data/home/user/klipper
mv /usr/share/klippy-env /usr/data/home/user/klippy-env
echo Moving moonraker...
mv /usr/share/moonraker /usr/data/home/user/moonraker
mv /usr/share/moonraker-env /usr/data/home/user/moonraker-env
ln -s /usr/data/home/user/klipper /usr/share/klipper
ln -s /usr/data/home/user/klippy-env /usr/share/klippy-env
ln -s /usr/data/home/user/moonraker /usr/share/moonraker
ln -s /usr/data/home/user/moonraker-env /usr/share/moonraker-env

### Disable logging
# mv /usr/bin/report.sh /usr/bin/report.sh.old
mv /usr/bin/log_main /usr/bin/log_main.old
killall log_main

### Disable unused services
/etc/init.d/S97webrtc stop
/etc/init.d/S70cx_ai_middleware stop
/etc/init.d/S45ifplugd stop
mv /etc/init.d/S97webrtc /etc/init.d/disabled.S97webrtc
mv /etc/init.d/S70cx_ai_middleware /etc/init.d/disabled.S70cx_ai_middleware
mv /etc/init.d/S45ifplugd /etc/init.d/disabled.S45ifplugd

### Disable unwanted kernel modules
mv /usr/lib/libalibabacloud-oss-cpp-sdk.so /usr/lib/libalibabacloud-oss-cpp-sdk.so.old
mv /usr/lib/libai_capture.so /usr/lib/libai_capture.so.old
mv /usr/lib/libai_engine.so /usr/lib/libai_engine.so.old
mv /usr/lib/libalibabacloud-oss-cpp-sdk.so /usr/lib/libalibabacloud-oss-cpp-sdk.so.old

### Add alias to ll and la
grep -qxF "alias ll='ls -lp'" /etc/profile || echo "alias ll='ls -lp'" | tee -a /etc/profile
grep -qxF "alias la='ls -lpa'" /etc/profile || echo "alias la='ls -lpa'" | tee -a /etc/profile

### Dumb down logging
PATH_LOG_CONFIG_DIR=/usr/data/creality/userdata/log/
PATH_LOG_CONFIG=$PATH_LOG_CONFIG_DIR/log_config.json
find "$PATH_LOG_CONFIG_DIR" -type f ! -name '*.json' -exec rm {} +
cp "$PATH_LOG_CONFIG" "$PATH_LOG_CONFIG.old"

. /usr/share/libubox/jshn.sh

json_load_file $PATH_LOG_CONFIG
json_add_int log_level 4
json_dump > $PATH_LOG_CONFIG

### Skip first selftest

PATH_SYSTEM_CONFIG=/usr/data/creality/userdata/config/system_config.json

json_load_file $PATH_SYSTEM_CONFIG
json_select user_info
json_add_int sound_size 0
json_add_int sound_sw 0
json_add_int sounde_ffect 0
json_add_int self_test_sw 0
json_add_int upgrade_remind 0
json_add_string host_name Theseus

json_dump > $PATH_SYSTEM_CONFIG

### End
echo "Reboot for all changes to take effect!"