
!VLAN-214 - BOYD-CUSTOMERS 73.0.129.0/(255.255.255.128)25
!VLAN-215 - MANAGEMENT 73.0.129.224/(255.255.255.224)27
!VLAN-213 - BOYD-STAFF 73.0.130.96/(255.255.255.224)27
!VLAN-211 - CUSTOMERS 73.0.130.32/(255.255.255.224)27
!VLAN-212 - RECEPTION 73.0.130.160/(255.255.255.240)28
!VLAN-216 - VOIP 73.0.130.176/(255.255.255.240)28

!CORE-SWT-B1
 
enable

conf terminal
 
hostname CORE-SWT-B2

no ip domain-lookup

vlan 216
    name VOIP
    exit

vlan 215
    name MANAGEMENT
    exit

vlan 214
    name BOYD-CUSTOMERS
    exit

vlan 213
    name BOYD-STAFF
    exit

vlan 212
    name RECEPTION
    exit

vlan 211
    name CUSTOMERS
    exit

 interf range g1/0/1-3
	switchport mode trunk
	switchport trunk native vlan 215
	switchport trunk allow vlan 216,214,213,212,211,215
	exit

interf vlan 215
    desc ip for remote MANAGEMENT
    ip add 73.0.129.231 255.255.255.224
    no shutdown
    exit

interf range g1/0/4-24,g1/1/1-4 
    switchport mode access 
    switchport access vlan 215
    shutdown
    exit

ip default-gateway 73.0.129.225