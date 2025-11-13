!VLAN-300 - MANAGEMENT 73.0.128.0/(255.255.255.0 )24

!DMZ-SWT

enable

conf terminal 

hostname DMZ-SWT

no ip domain-lookup

vlan 300
	name MANAGEMENT
	exit


 interf range g1/0/1
	switchport mode trunk
	switchport trunk native vlan 300
	switchport trunk allow vlan 300
	exit

interf range g1/0/2-6
    switchport mode access
    switchport access vlan 300
    exit

interf vlan 300
    desc ip for remote MANAGEMENT
    ip add 73.0.128.33 255.255.255.0
    no shutdown
    exit

interf range g1/0/7-24,g1/1/1-4
    switchport mode access 
    switchport access vlan 300
    shutdown
    exit

ip default-gateway 73.0.128.1
