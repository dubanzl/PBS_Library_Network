
!VLAN-214 - BOYD-CUSTOMERS 73.0.129.0/(255.255.255.128)25
!VLAN-215 - MANAGEMENT 73.0.129.224/(255.255.255.224)27
!VLAN-213 - BOYD-STAFF 73.0.130.96/(255.255.255.224)27
!VLAN-211 - CUSTOMERS 73.0.130.32/(255.255.255.224)27
!VLAN-212 - RECEPTION 73.0.130.160/(255.255.255.240)28
!VLAN-216 - VOIP 73.0.130.176/(255.255.255.240)28


!RTR-B2

enable

conf terminal

hostname RTR-B2

no ip domain-lookup

interf f0/0
	no shutdown
	exit

interf f0/0.214
	description GWT: VLAN 214
	encaps dot1q 214
	ip add 73.0.129.1 255.255.255.128
	exit

interf f0/0.215
	description GWT: VLAN 215
	encaps dot1q 215 native
	ip add 73.0.129.225 255.255.255.224
	exit

interf f0/0.213
	description GWT: VLAN 213
	encaps dot1q 213
	ip add 73.0.130.97 255.255.255.224
	exit

interf f0/0.211
	description GWT: VLAN 211
	encaps dot1q 211
	ip add 73.0.130.33 255.255.255.224
	exit


interf f0/0.212
	description GWT: VLAN 212
	encaps dot1q 212
	ip add 73.0.130.161 255.255.255.240
	exit

interf f0/0.216
	description GWT: VLAN 216
	encaps dot1q 216
	ip add 73.0.130.177 255.255.255.240
	exit


ip dhcp excluded-address 73.0.129.1  73.0.129.3
ip dhcp pool VLAN214
    network 73.0.129.0 255.255.255.128
    dns-server 73.0.128.3
    default-router 73.0.129.1
    exit


ip dhcp excluded-address 73.0.130.97 73.0.130.99
ip dhcp pool VLAN213
    network 73.0.130.96  255.255.255.224
    dns-server 73.0.128.3
    default-router 73.0.130.97
    exit

ip dhcp excluded-address 73.0.130.33
ip dhcp pool VLAN211
    network 73.0.130.32 255.255.255.224
    dns-server 73.0.128.3
    default-router 73.0.130.33
    exit


ip dhcp excluded-address 73.0.130.161
ip dhcp pool VLAN212
    network 73.0.130.160 255.255.255.240
    dns-server 73.0.128.3
    default-router 73.0.130.161
    exit


ip dhcp excluded-address 73.0.130.177
ip dhcp pool VLAN216
    network 73.0.130.176 255.255.255.240
    default-router 73.0.130.177
    option 150 ip 73.0.130.177
    exit

telephony-service 
    max-ephone 4
    max-dn 4
    ip source-address 73.0.130.177 port 2000
    auto assign 1 to 4
    exit

ephone-dn 1
    number 22001
    exit

ephone-dn 2
    number 22002
    exit

ephone-dn 3
    number 22003
    exit

ephone-dn 4
    number 22004
    exit

dial-peer voice 1 voip
    destination-pattern 1100.
    session target ipv4:10.10.10.6
    exit

router ospf 1
    network 73.0.129.0 0.0.0.127 area 0
    network 73.0.129.224 0.0.0.31 area 0
    network 73.0.130.96 0.0.0.31 area 0
    network 73.0.130.32 0.0.0.31 area 0
    network 73.0.130.160 0.0.0.15 area 0
    network 73.0.130.176 0.0.0.15 area 0
    passive-interf f0/0.214
    passive-interf f0/0.215
    passive-interf f0/0.213
    passive-interf f0/0.211
    passive-interf f0/0.212
    passive-interf f0/0.216
    exit

ip access-list extended B2toB1
 remark VLAN 215 to All VLAN on the B1
 permit ip 73.0.129.224 0.0.0.31 73.0.129.192 0.0.0.31
 permit ip 73.0.129.224 0.0.0.31 73.0.129.128 0.0.0.63
 permit ip 73.0.129.224 0.0.0.31 73.0.130.64 0.0.0.31
 permit ip 73.0.129.224 0.0.0.31 73.0.130.0 0.0.0.31
 permit ip 73.0.129.224 0.0.0.31 73.0.130.128 0.0.0.15
 permit ip 73.0.129.224 0.0.0.31 73.0.130.144 0.0.0.15
 exit

ip access-list extended B2toB1
 remark VLAN 214 to All VLAN on the B1
 permit ip 73.0.129.0 0.0.0.127 73.0.129.192 0.0.0.31
 permit ip 73.0.129.0 0.0.0.127 73.0.129.128 0.0.0.63
 permit ip 73.0.129.0 0.0.0.127 73.0.130.64 0.0.0.31
 permit ip 73.0.129.0 0.0.0.127 73.0.130.0 0.0.0.31
 permit ip 73.0.129.0 0.0.0.127 73.0.130.128 0.0.0.15
 permit ip 73.0.129.0 0.0.0.127 73.0.130.144 0.0.0.15
 exit


ip access-list extended B2toB1
 remark VLAN 213 to All VLAN on the B1
 permit ip 73.0.130.96 0.0.0.31 73.0.129.192 0.0.0.31
 permit ip 73.0.130.96 0.0.0.31 73.0.129.128 0.0.0.63
 permit ip 73.0.130.96 0.0.0.31 73.0.130.64 0.0.0.31
 permit ip 73.0.130.96 0.0.0.31 73.0.130.0 0.0.0.31
 permit ip 73.0.130.96 0.0.0.31 73.0.130.128 0.0.0.15
 permit ip 73.0.130.96 0.0.0.31 73.0.130.144 0.0.0.15
 exit


ip access-list extended B2toB1
 remark VLAN 211 to All VLAN on the B1
 permit ip 73.0.130.32 0.0.0.31 73.0.129.192 0.0.0.31
 permit ip 73.0.130.32 0.0.0.31 73.0.129.128 0.0.0.63
 permit ip 73.0.130.32 0.0.0.31 73.0.130.64 0.0.0.31
 permit ip 73.0.130.32 0.0.0.31 73.0.130.0 0.0.0.31
 permit ip 73.0.130.32 0.0.0.31 73.0.130.128 0.0.0.15
 permit ip 73.0.130.32 0.0.0.31 73.0.130.144 0.0.0.15
 exit

ip access-list extended B2toB1
remark VLAN 212 to All VLAN on the B1
permit ip 73.0.130.160 0.0.0.15 73.0.129.192 0.0.0.31
permit ip 73.0.130.160 0.0.0.15 73.0.129.128 0.0.0.63
permit ip 73.0.130.160 0.0.0.15 73.0.130.64 0.0.0.31
permit ip 73.0.130.160 0.0.0.15 73.0.130.0 0.0.0.31
permit ip 73.0.130.160 0.0.0.15 73.0.130.128 0.0.0.15
permit ip 73.0.130.160 0.0.0.15 73.0.130.144 0.0.0.15
exit


 ip access-list extended B2toB1
 remark VLAN 216 to All VLAN on the B1
 permit ip 73.0.130.176 0.0.0.15 73.0.129.192 0.0.0.31
 permit ip 73.0.130.176 0.0.0.15 73.0.129.128 0.0.0.63
 permit ip 73.0.130.176 0.0.0.15 73.0.130.64 0.0.0.31
 permit ip 73.0.130.176 0.0.0.15 73.0.130.0 0.0.0.31
 permit ip 73.0.130.176 0.0.0.15 73.0.130.128 0.0.0.15
 permit ip 73.0.130.176 0.0.0.15 73.0.130.144 0.0.0.15
 exit


ip access-list extended B2toDMZ
permit ip 73.0.130.176 0.0.0.15 73.0.128.0 0.0.0.255
permit ip 73.0.130.160 0.0.0.15 73.0.128.0 0.0.0.255
permit ip 73.0.130.32 0.0.0.31 73.0.128.0 0.0.0.255
permit ip 73.0.130.96 0.0.0.31 73.0.128.0 0.0.0.255
permit ip 73.0.129.0 0.0.0.127 73.0.128.0 0.0.0.255
permit ip 73.0.129.224 0.0.0.31 73.0.128.0 0.0.0.255
exit


ip access-list extended BLOCK_FACEBOOK
 remark Block Facebook (lab server at 10.10.10.26)
 deny ip any host 10.10.10.26
 exit


interface s0/0/0
 ip access-group B2toDMZ out
 exit




interface s0/0/0
 ip access-group B2toDMZ in
 exit
 

interface s0/0/0
 crypto map VPN-MAP-LAB
 exit
 