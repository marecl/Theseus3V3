#!/bin/sh

if [ ! $# -eq 1 ]; then
        echo "without parameter(sn or mac)."
        exit 1
fi

PARAM=$(echo $1 | tr 'A-Z' 'a-z')

BLK_NUM=$(fdisk -l | grep 'sn_mac' | awk '{print $1}')
BLK=/dev/mmcblk0p${BLK_NUM}

tmp=$(dd if=${BLK} count=1 2>/dev/null)

SN=${tmp%%;*}
tmp=${tmp#*;}
MAC=${tmp%%;*}
tmp=${tmp#*;}
MODEL=${tmp%%;*}
tmp=${tmp#*;}
BOARD=${tmp%%;*}
tmp=${tmp#*;}
PCBA_TEST=${tmp%%;*}
tmp=${tmp#*;}
MACHINE_SN=${tmp%%;*}
tmp=${tmp#*;}
STRUCTURE_VERSION=${tmp%%;*}
tmp=${tmp#*;}
ic_lc=${tmp%%;*}

SPOOF_DIR=/usr/share/spoof
SPOOF_MAC_FILE="$SPOOF_DIR/mac.txt"
SPOOF_SN_FILE="$SPOOF_DIR/sn.txt"
SPOOF_MSN_FILE="$SPOOF_DIR/msn.txt"

SPOOF_MAC=$(cat "$SPOOF_MAC_FILE")
SPOOF_SN=$(cat "$SPOOF_SN_FILE")
SPOOF_MACHINE_SN=$(cat "$SPOOF_MSN_FILE")

if [ $PARAM = "sn" ]; then
    echo ${SPOOF_SN}
elif [ $PARAM = "mac" ]; then
    echo ${SPOOF_MAC}
elif [ $PARAM = "model" ]; then
    echo ${MODEL}
elif [ $PARAM = "board" ]; then
    echo ${BOARD}
elif [ $PARAM = "pcba_test" ]; then
    if [ "x$PCBA_TEST" = "x1" ]; then
        echo "1"
    else
        echo "0"
    fi
elif [ $PARAM = "machine_sn" ]; then
    echo "$SPOOF_MACHINE_SN"
elif [ $PARAM = "structure_version" ]; then
    if [ "x$STRUCTURE_VERSION" = "x1" ]; then
        echo "1"
    else
        echo "0"
    fi
elif [ $PARAM = "ic_lc" ]; then
    echo "$ic_lc"
else
    echo "parameter only \"sn\", \"mac\", \"model\", \"board\""
    echo "Case-insensitive"
    exit 1
fi
 