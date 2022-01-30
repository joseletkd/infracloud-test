#!/usr/bin/env bash

read -p "Enter the number of times you want the number:" n

num=10

if [ -z "$n" ] 
then
	for (( i=0;i<=10;i++ ))
	do
		echo $i, $RANDOM | cat >> inputFile
	done
else
	for (( i=0;i<=n;i++ ))
	do
		echo $i, $RANDOM | cat >> inputFile
	done
fi

chmod o+r inputFile
