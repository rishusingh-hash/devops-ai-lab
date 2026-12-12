#!/bin/bash
# this is to test the add.sh will give exit code 0 on successful
result=$(./add.sh 2 3)
[ "$result" -eq 5 ]
