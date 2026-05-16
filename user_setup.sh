#!/bin/bash

for user in $(cat users.txt)
do
    useradd $user
    echo "$user@123" | passwd --stdin $user
    chage -M 30 $user
done
