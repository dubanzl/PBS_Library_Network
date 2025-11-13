!VLAN 116 - VOIP 73.0.130.144/(255.255.255.240)28
!VLAN 115 - MANAGEMENT 73.0.129.192/(255.255.255.224)27
!VLAN 114 - BOYD-CUSTOMERS 73.0.129.128/(255.255.255.192)26
!VLAN 113 - BOYD-STAFF 73.0.130.64/(255.255.255.224)27
!VLAN 112 - RECEPTION  73.0.130.128/(255.255.255.240)28
!VLAN 111 - CUSTOMERS 73.0.130.0/(255.255.255.224)27

!CORE-SWT-B1
 
enable

conf terminal
 
hostname CORE-SWT-B1

no ip domain-lookup

vlan 116
    name VOIP
    exit

vlan 115
    name MANAGEMENT
    exit

vlan 114
    name BOYD-CUSTOMERS
    exit

vlan 113
    name BOYD-STAFF
    exit

vlan 112
    name RECEPTION
    exit

vlan 111
    name CUSTOMERS
    exit

 interf range g1/0/1-3
	switchport mode trunk
	switchport trunk native vlan 115
	switchport trunk allow vlan 116,113,114,111,112,115
	exit

interf vlan 115
    desc ip for remote MANAGEMENT
    ip add 73.0.129.200 255.255.255.224
    no shutdown
    exit

interf range g1/0/4-24,g1/1/1-4 
    switchport mode access 
    switchport access vlan 115
    shutdown
    exit
