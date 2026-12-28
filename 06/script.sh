#!/bin/bash

# Comment section to explain what this script does. 
# Comments can be multiline or single-line 

LOG=./output.log

log(){
echo $1 >> $LOG
}

# Check for logfile existance. -f checks if it is a file
if [ -f $LOG ];
	then 
		echo "Logfile EXists"
	else
		echo "Creating a logfile"
		touch $LOG
	fi


for i in {1..5}; do
	log "$i $1"
done

echo "You were running the script $0 with the argument $1"