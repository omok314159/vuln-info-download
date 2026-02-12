#!/usr/bin/bash

export LANG=C

YESTERDAY=`date +%Y-%m-%d --date '1 day ago'`
TODAY=`date +%Y-%m-%d`
RESULT_DIR=/var/tmp/CVE_Daily_NVD/result
if [ ! -d $RESULT_DIR ]; then
	mkdir -p $RESULT_DIR
fi

curl -H "Accept: application/json" -v "https://services.nvd.nist.gov/rest/json/cves/2.0/?pubStartDate=${YESTERDAY}T00:00:00.000&pubEndDate=${TODAY}T00:00:00.000"|jq . > $RESULT_DIR/published_$TODAY.json
