#!/bin/sh

sample_panel --panel=LT9611_720x576_50 --show-pattern=6
if i2cdetect -y -r 1 0x3b 0x3b 2>/dev/null | grep -q "3b"; then
    lt9611 --resolution=720x576_50HZ &
fi

if [ -f "/root/sample_tracker" ];then
   cd /root || exit 1
   ./sample_tracker
else
   exit 1
fi

