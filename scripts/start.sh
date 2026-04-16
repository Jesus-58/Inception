#!/bin/bash

su -l jesumore -c "cd ~/inception && make"

echo 'vagrant ssh -- -X -t "firefox"'
