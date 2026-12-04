#!/bin/bash
# Version fautive de r6

IPT=iptables
EXT="10.9.0.0/24"
INT="192.168.60.0/24"
SRV="192.168.60.5"

$IPT -F FORWARD
$IPT -P FORWARD DROP

$IPT -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT          # P4
$IPT -A FORWARD -m conntrack --ctstate INVALID -j LOG --log-prefix "DENY-P6 " # P6
$IPT -A FORWARD -m conntrack --ctstate INVALID -j DROP                        # P6

# P2 FAUTIF : « -d $SRV » oublié → tout hôte interne devient joignable sur le port 23
$IPT -A FORWARD -p tcp -s $EXT --dport 23 -m conntrack --ctstate NEW -j ACCEPT  # P2 (BUG)

$IPT -A FORWARD -s $INT -d $EXT -m conntrack --ctstate NEW -j ACCEPT          # P3
$IPT -A FORWARD -s $EXT -d $INT -m conntrack --ctstate NEW -j LOG --log-prefix "DENY-P5 " # P5
$IPT -A FORWARD -s $EXT -d $INT -m conntrack --ctstate NEW -j DROP            # P5
$IPT -A FORWARD -j LOG --log-prefix "DENY-P1 "                                # P1
$IPT -A FORWARD -j DROP                                                       # P1

echo "Pare-feu FAUTIF chargé (demo T7). Recharger load-rules.sh pour corriger."
