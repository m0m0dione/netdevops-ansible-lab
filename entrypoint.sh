#!/bin/bash
/usr/lib/frr/frrinit.sh start
exec /usr/sbin/sshd -D
