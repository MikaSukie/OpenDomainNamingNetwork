#!/bin/bash
./rosaline odnn.ros -o odnn.ll &&
clang -mllvm -opaque-pointers odnn.ll -o odnn -lcurl &&
sudo install -m 755 odnn /opt/odnn/odnn &&
sudo systemctl restart odnn &&
sleep 1 &&
curl -s -o /dev/null -w '%{http_code}\n' "http://127.0.0.1:8080/dns-query?dns=AAABAAABAAAAAAAAB2V4YW1wbGUDY29tAAABAAE"
