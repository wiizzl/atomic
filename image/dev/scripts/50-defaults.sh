#!/bin/bash

sed -i 's|^SHELL=.*|SHELL=/usr/bin/fish|' /etc/default/useradd
