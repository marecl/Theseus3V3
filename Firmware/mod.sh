
### First our mods
mv -n /etc/init.d/S01hostname /etc/init.d/disabled.S01hostname
cp etc/init.d/* /etc/init.d/

### Block web access immediately
mv -n /etc/hosts /etc/hosts.old
cp etc/hosts /etc/hosts

### Disable bloat
mv /usr/bin/app-server /usr/bin/app-server.old
mv /usr/bin/audio-server /usr/bin/audio-server.old
mv /usr/bin/Monitor /usr/bin/Monitor.old
mv /usr/bin/upgrade-server /usr/bin/upgrade-server.old
mv /usr/bin/web-server /usr/bin/web-server.old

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
mv /usr/lib/libalibabacloud-oss-cpp-sdk.so /usr/lib/libalibabacloud-oss-cpp-sdk.so.disabled
mv /usr/lib/libai_capture.so /usr/lib/libai_capture.so.disabled
mv /usr/lib/libai_engine.so /usr/lib/libai_engine.so.disabled
mv /usr/lib/libalibabacloud-oss-cpp-sdk.so /usr/lib/libalibabacloud-oss-cpp-sdk.so.disabled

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

### Hostname
echo "Theseus" > /etc/hostname

### End
echo "Reboot for all changes to take effect!"