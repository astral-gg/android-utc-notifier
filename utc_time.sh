#!/bin/bash

while [[ true ]]
do
	time=($(python time.py))
	utc_time="${time[0]} UTC"
	seconds=${time[1]}
	termux-notification --id 101 -t "UTC Time" --content "$utc_time" --priority high --ongoing
	delay=$((60-seconds))
	#echo $seconds
	#echo $delay
	sleep $delay
done
