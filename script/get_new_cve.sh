#!/usr/bin/bash

export LANG=C

YESTERDAY=`date +%Y-%m-%d --date '1 day ago'`
TODAY=`date +%Y-%m-%d`
WORK_DIR=/var/tmp/CVE_Daily/work
RESULT_DIR=/var/tmp/CVE_Daily/result
if [ ! -d $WORK_DIR ]; then
	mkdir -p $WORK_DIR
fi
if [ ! -d $RESULT_DIR ]; then
	mkdir -p $RESULT_DIR
fi

wget -P $WORK_DIR https://raw.githubusercontent.com/CVEProject/cvelistV5/refs/heads/main/cves/deltaLog.json

jq .[].new[].cveId $WORK_DIR/deltaLog.json > $WORK_DIR/CVE_ALL_$TODAY
jq .[].new[].cveId $WORK_DIR/deltaLog.json.yesterday > $WORK_DIR/CVE_ALL_$YESTERDAY

diff -Nru $WORK_DIR/CVE_ALL_$YESTERDAY $WORK_DIR/CVE_ALL_$TODAY |grep "+"|grep "CVE-"|grep -v "diff"|sed s/"+"//g |sed s/"\""//g|sort|uniq > $RESULT_DIR/CVE_diff_$TODAY

rm -f $WORK_DIR/CVE_ALL_*
mv -f $WORK_DIR/deltaLog.json $WORK_DIR/deltaLog.json.yesterday
