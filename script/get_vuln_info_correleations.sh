#!/usr/bin/bash

WORK_DIR=/var/tmp/vulnerability-lookup/work
RESULT_DIR=/var/tmp/vulnerability-lookup/result

FILE=$1
DATE=`echo $1|awk -F "/" '{print $NF}'|awk -F "_" '{print $NF}'`

echo $DATE
echo $RESULT_DIR
echo $FILE

if [ ! -d "$RESULT_DIR/$DATE" ]; then
  mkdir "$RESULT_DIR/$DATE"
fi


while read line
do
	curl --silent "https://vulnerability.circl.lu/api/vulnerability/$line?with_linked=true" | jq '.'> $RESULT_DIR/$DATE/$line.vulnerability-lookup.json
		gzip -9 $RESULT_DIR/$DATE/$line.vulnerability-lookup.json
	sleep 15
done < $FILE
