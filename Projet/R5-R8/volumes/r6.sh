#!/bin/bash
# Les regles r5 mis en code

IPT=iptables
EXT="10.9.0.0/24"
INT="192.168.60.0/24"
SRV="192.168.60.5"


#On remets la chaine forward a zero

$IPT -F FORWARD

#P4 
$IPT -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

#P6
$IPT -A FORWARD -m conntrack --ctstate INVALID -j LOG --log-prefix "DENY-P6"
$IPT -A FORWARD -m conntrack --ctstate INVALID -j DROP

#P2
$IPT -A FORWARD -p tcp -s $EXT -d $SRV --dport 23 -m conntrack --ctstate NEW -j ACCEPT

#P3
$IPT -A FORWARD -s $INT -d $EXT -m conntrack --ctstate NEW -j ACCEPT

#P5 on log les entres
$IPT -A FORWARD -s $EXT -d $INT -m conntrack --ctstate NEW -j LOG --log-prefix "DENY-P5"
$IPT -A FORWARD -s $EXT -d $INT -m conntrack --ctstate NEW -j DROP

#P1 default drop
$IPT -A FORWARD -j LOG --log-prefix "DENY-P1"
$IPT -P FORWARD DROP
