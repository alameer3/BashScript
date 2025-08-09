#!/bin/bash
html_size=$(wc -c < index.html)
echo -e "HTTP/1.1 200 OK\r"
echo -e "Content-Type: text/html; charset=UTF-8\r"
echo -e "Content-Length: $html_size\r"
echo -e "Connection: close\r"
echo -e "\r"
cat index.html