#!/bin/bash

# Start SSH
/usr/sbin/sshd

mkdir -p /root/.ssh/
chmod 700 /root/.ssh

# Copy the key of the master into the authorized keys of the other nodes
if [ "$HOSTNAME" = "master" ]; then

    # Then create SSH key
    if [ ! -f /root/.ssh/id_rsa ]; then
        ssh-keygen -t rsa -N "" -f /root/.ssh/id_rsa
    fi

    # We add the nodes to the known hosts of the master
    ssh-keyscan node01 >> /root/.ssh/known_hosts
    ssh-keyscan node02 >> /root/.ssh/known_hosts

    # Get IPs and add them too
    node01_ip=$(getent hosts node01 | awk '{print $1}')
    node02_ip=$(getent hosts node02 | awk '{print $1}')
    ssh-keyscan $node01_ip >> /root/.ssh/known_hosts
    ssh-keyscan $node02_ip >> /root/.ssh/known_hosts

    # We copy the public key of the master to the other nodes
    until sshpass -p root scp  /root/.ssh/id_rsa.pub root@node01:/root/.ssh/master_pub_key; do
        sleep 2
    done

    until sshpass -p root scp /root/.ssh/id_rsa.pub root@node02:/root/.ssh/master_pub_key; do
        sleep 2
    done

else

    # I wait that the master copies his key here
    while ! [ -f /root/.ssh/master_pub_key ]; do
        sleep 2
    done

    # We now add the key to the authorized keys

    # Prepare the file
    if ! [ -f /root/.ssh/authorized_keys ]; then
        touch /root/.ssh/authorized_keys
    fi
    chmod 600 /root/.ssh/authorized_keys
    chown root:root /root/.ssh -R
    
    # If it is not inside, concatenate
    key=$(cat "/root/.ssh/master_pub_key")
    grep -Fxq "$key" /root/.ssh/authorized_keys || echo "$key" >> /root/.ssh/authorized_keys

fi

# Necessary for ceeping the container running
tail -f /dev/null