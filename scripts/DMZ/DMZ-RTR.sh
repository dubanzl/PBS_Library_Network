
!VLAN-300 - MANAGEMENT 73.0.128.0/(255.255.255.0 )24

!DMZ-RTR

enable

conf terminal
 
hostname DMZ-RTR

no ip domain-lookup 


interf  g0/1
	no shutdown
	description GWT: VLAN 300
	ip add 73.0.128.1 255.255.255.0
	exit

router ospf 1
    network 73.0.128.0 0.0.0.255 area 0
	network 10.10.10.16 0.0.0.3 area 0
    passive-interf g0/1
    exit

ip access-list extended DMZtoB1
 permit ip 73.0.128.0 0.0.0.255 73.0.129.192 0.0.0.31
 permit ip 73.0.128.0 0.0.0.255 73.0.129.128 0.0.0.63
 permit ip 73.0.128.0 0.0.0.255 73.0.130.64 0.0.0.31
 permit ip 73.0.128.0 0.0.0.255 73.0.130.0 0.0.0.31
 permit ip 73.0.128.0 0.0.0.255 73.0.130.128 0.0.0.15
 permit ip 73.0.128.0 0.0.0.255 73.0.130.144 0.0.0.15
exit

ip access-list extended DMZtoB2
 permit ip 73.0.128.0 0.0.0.255 73.0.130.176 0.0.0.15
 permit ip 73.0.128.0 0.0.0.255 73.0.130.160 0.0.0.15
 permit ip 73.0.128.0 0.0.0.255 73.0.130.32 0.0.0.31
 permit ip 73.0.128.0 0.0.0.255 73.0.130.96 0.0.0.31
 permit ip 73.0.128.0 0.0.0.255 73.0.129.0 0.0.0.127
 permit ip 73.0.128.0 0.0.0.255 73.0.129.224 0.0.0.31
exit

interface g0/0
 crypto map VPN-MAP-LAB
 exit