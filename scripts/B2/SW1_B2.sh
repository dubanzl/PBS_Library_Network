
!VLAN-214 - BOYD-CUSTOMERS 73.0.129.0/(255.255.255.128)25
!VLAN-215 - MANAGEMENT 73.0.129.224/(255.255.255.224)27
!VLAN-213 - BOYD-STAFF 73.0.130.96/(255.255.255.224)27
!VLAN-211 - CUSTOMERS 73.0.130.32/(255.255.255.224)27
!VLAN-212 - RECEPTION 73.0.130.160/(255.255.255.240)28
!VLAN-216 - VOIP 73.0.130.176/(255.255.255.240)28

!SW1_B2
 
enable

conf terminal
 
hostname SW1_B2

no ip domain-lookup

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

 interf range g0/1,f0/23-24
	switchport mode trunk
	switchport trunk native vlan 215
	switchport trunk allow vlan 214,213,212,211,215
	exit

interf range f0/1-5
	switchport mode access
	switchport access vlan 211
	exit

interf range f0/10-11
	switchport mode access
	switchport access vlan 212
	exit

interf range f0/20-24
	switchport mode access
	switchport access vlan 215
	exit

interf vlan 215
    desc ip for remote MANAGEMENT
    ip add 73.0.129.233 255.255.255.224
    no shutdown
    exit

interf range f0/1-5,f0/10-11
  switchport port-security
  switchport port-security mac-add stick
  switchport port-security maximum 4
  switchport port-security violation shutdown
  exit