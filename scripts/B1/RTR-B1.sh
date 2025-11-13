
!VLAN-114 - BOYD-CUSTOMERS 73.0.129.128/(255.255.255.192)26
!VLAN-115 - MANAGEMENT 73.0.129.192/(255.255.255.224)27
!VLAN-113 - BOYD-STAFF 73.0.130.64/(255.255.255.224)27
!VLAN-111 - CUSTOMERS 73.0.130.0/(255.255.255.224)27
!VLAN-112 - RECEPTION  73.0.130.128/(255.255.255.240)28
!VLAN-116 - VOIP 73.0.130.144/(255.255.255.240)28


!RTR-B1

enable

conf terminal

hostname RTR-B1

no ip domain-lookup

interf f0/1
	no shutdown
	exit

interf f0/1.114
	description GWT: VLAN 114
	encaps dot1q 114
	ip add 73.0.129.129 255.255.255.192
	exit

interf f0/1.115
	description GWT: VLAN 115
	encaps dot1q 115 native
	ip add 73.0.129.193 255.255.255.224
	exit

interf f0/1.113
	description GWT: VLAN 113
	encaps dot1q 113
	ip add 73.0.130.65 255.255.255.224
	exit

interf f0/1.111
	description GWT: VLAN 111
	encaps dot1q 111
	ip add 73.0.130.1 255.255.255.224
	exit


interf f0/1.112
	description GWT: VLAN 112
	encaps dot1q 112
	ip add 73.0.130.129 255.255.255.240
	exit

interf f0/1.116
	description GWT: VLAN 116
	encaps dot1q 116
	ip add 73.0.130.145 255.255.255.240
	exit


ip dhcp excluded-address 73.0.129.129 73.0.129.131
ip dhcp pool VLAN114
    network  73.0.129.128 255.255.255.192
    dns-server 73.0.128.3
    default-router 73.0.129.129
    exit


ip dhcp excluded-address 73.0.130.65  73.0.130.67
ip dhcp pool VLAN113
    network 73.0.130.64 255.255.255.224
    dns-server 73.0.128.3
    default-router 73.0.130.65
    exit

ip dhcp excluded-address 73.0.130.129
ip dhcp pool VLAN112
    network 73.0.130.128 255.255.255.240
    dns-server 73.0.128.3
    default-router 73.0.130.129
    exit


ip dhcp excluded-address 73.0.130.1
ip dhcp pool VLAN111
    network 73.0.130.0 255.255.255.224
    dns-server 73.0.128.3
    default-router 73.0.130.1
    exit


ip dhcp excluded-address 73.0.130.145
ip dhcp pool VLAN116
    network 73.0.130.144 255.255.255.240
    default-router 73.0.130.145
    option 150 ip 73.0.130.145
    exit

telephony-service 
    max-ephone 4
    max-dn 4
    ip source-address 73.0.130.145 port 2000
    auto assign 1 to 4
    exit

ephone-dn 1
    number 11001
    exit

ephone-dn 2
    number 11002
    exit

ephone-dn 3
    number 11003
    exit

ephone-dn 4
    number 11004
    exit

dial-peer voice 1 voip
    destination-pattern 2200.
    session target ipv4:10.10.10.2
    exit

router ospf 1
    network 73.0.129.128 0.0.0.63 area 0
    network 73.0.129.192 0.0.0.31 area 0
    network 73.0.130.64 0.0.0.31 area 0
    network 73.0.130.0 0.0.0.31 area 0
    network 73.0.130.128 0.0.0.15 area 0
    network 73.0.130.144 0.0.0.15 area 0
    network 10.10.10.4 0.0.0.3 area 0
    passive-interf f0/1.114
    passive-interf f0/1.115
    passive-interf f0/1.113
    passive-interf f0/1.111
    passive-interf f0/1.112
    passive-interf f0/1.116
    exit

!Secuirty

banner motd #
      .-"      "-.
     /            \
    |,  .-.  .-.  ,|
    | )(_o/  \o_)( |
    |/     /\     \|
    (_     ^^     _)
     \__|IIIIII|__/
      | \IIIIII/ |
      \          /
       `--------`

!!!  Unauthorized Access is Forbidden !!!
#

enable secret admin

! Configuration of Console Mode/User Mode
line console 0
logging synchronous
exec-timeout 6
password admin
login
exit

!Initial Configuration for a Secure Remote Access
username intern privilege 1 password admin
username admin privilege 15 secret admin

crypto key generate rsa
ip domain-name library.com.au
crypto key generate rsa general-keys modulus 1024
ip ssh version 2

line vty 0 4
logging synchronous
exec-timeout 5 30
login local
transport input ssh
exit

service password-encryption

!VLAN 115 to all VLAN to the B1(VLAN214,VLAN215,VLAN213,VLAN211,VLAN212,VLAN216)
!Access List Creation


ip access-list extended B1toB2
 remark VLAN 115 to All VLAN on the B2
 permit ip 73.0.129.192 0.0.0.31 73.0.129.0 0.0.0.127
 permit ip 73.0.129.192 0.0.0.31 73.0.129.224 0.0.0.31
 permit ip 73.0.129.192 0.0.0.31 73.0.130.96 0.0.0.31
 permit ip 73.0.129.192 0.0.0.31 73.0.130.32 0.0.0.31
 permit ip 73.0.129.192 0.0.0.31 73.0.130.160 0.0.0.15
 permit ip 73.0.129.192 0.0.0.31 73.0.130.176 0.0.0.15
 exit

ip access-list extended B1toB2
 remark VLAN 114 to All VLAN on the B2
 permit ip 73.0.129.128 0.0.0.63 73.0.129.0 0.0.0.127
 permit ip 73.0.129.128 0.0.0.63 73.0.129.224 0.0.0.31
 permit ip 73.0.129.128 0.0.0.63 73.0.130.96 0.0.0.31
 permit ip 73.0.129.128 0.0.0.63 73.0.130.32 0.0.0.31
 permit ip 73.0.129.128 0.0.0.63 73.0.130.160 0.0.0.15
 permit ip 73.0.129.128 0.0.0.63 73.0.130.176 0.0.0.15
 exit
 
 ip access-list extended B1toB2
 remark VLAN 113 to All VLAN on the B2
 permit ip 73.0.130.64 0.0.0.31 73.0.129.0 0.0.0.127
 permit ip 73.0.130.64 0.0.0.31 73.0.129.224 0.0.0.31
 permit ip 73.0.130.64 0.0.0.31 73.0.130.96 0.0.0.31
 permit ip 73.0.130.64 0.0.0.31 73.0.130.32 0.0.0.31
 permit ip 73.0.130.64 0.0.0.31 73.0.130.160 0.0.0.15
 permit ip 73.0.130.64 0.0.0.31 73.0.130.176 0.0.0.15
 exit

 ip access-list extended B1toB2
 remark VLAN 111 to All VLAN on the B2
 permit ip 73.0.130.0 0.0.0.31 73.0.129.0 0.0.0.127
 permit ip 73.0.130.0 0.0.0.31 73.0.129.224 0.0.0.31
 permit ip 73.0.130.0 0.0.0.31 73.0.130.96 0.0.0.31
 permit ip 73.0.130.0 0.0.0.31 73.0.130.32 0.0.0.31
 permit ip 73.0.130.0 0.0.0.31 73.0.130.160 0.0.0.15
 permit ip 73.0.130.0 0.0.0.31 73.0.130.176 0.0.0.15
 exit

 ip access-list extended B1toB2
 remark VLAN 112 to All VLAN on the B2
 permit ip 73.0.130.128 0.0.0.15 73.0.129.0 0.0.0.127
 permit ip 73.0.130.128 0.0.0.15 73.0.129.224 0.0.0.31
 permit ip 73.0.130.128 0.0.0.15 73.0.130.96 0.0.0.31
 permit ip 73.0.130.128 0.0.0.15 73.0.130.32 0.0.0.31
 permit ip 73.0.130.128 0.0.0.15 73.0.130.160 0.0.0.15
 permit ip 73.0.130.128 0.0.0.15 73.0.130.176 0.0.0.15
 exit

 ip access-list extended B1toB2
 remark VLAN 116 to All VLAN on the B2
 permit ip 73.0.130.144 0.0.0.15 73.0.129.0 0.0.0.127
 permit ip 73.0.130.144 0.0.0.15 73.0.129.224 0.0.0.31
 permit ip 73.0.130.144 0.0.0.15 73.0.130.96 0.0.0.31
 permit ip 73.0.130.144 0.0.0.15 73.0.130.32 0.0.0.31
 permit ip 73.0.130.144 0.0.0.15 73.0.130.160 0.0.0.15
 permit ip 73.0.130.144 0.0.0.15 73.0.130.176 0.0.0.15
 exit

ip access-list extended B1toDMZ
 remark VLAN All VLAN to DMZ
 permit ip 73.0.129.192 0.0.0.31 73.0.128.0 0.0.0.255
 permit ip 73.0.129.128 0.0.0.63 73.0.128.0 0.0.0.255
 permit ip 73.0.130.64 0.0.0.31 73.0.128.0 0.0.0.255
 permit ip 73.0.130.0 0.0.0.31 73.0.128.0 0.0.0.255
 permit ip 73.0.130.128 0.0.0.15 73.0.128.0 0.0.0.255
 permit ip 73.0.130.144 0.0.0.15 73.0.128.0 0.0.0.255
 exit

ip access-list extended BLOCK_FACEBOOK
 remark Block Facebook (lab server at 10.10.10.26)
 deny ip any host 10.10.10.26
 exit


interface s0/0/0
 crypto map VPN-MAP-LAB
 exit                                                           
 
!to check the vpn encryption
sh crypto ipsec sa  