!VLAN-216 - VOIP 73.0.130.176/(255.255.255.240)28
!VLAN-215 - MANAGEMENT 73.0.129.224/(255.255.255.224)27

!SWT-B2-VOIP
 
enable

conf terminal
 
hostname SWT-B2-VOIP

no ip domain-lookup

vlan 216
    name VOIP
    exit

vlan 215
    name MANAGEMENT
    exit


 interf g1/0/1
	switchport mode trunk
	switchport trunk native vlan 215
	switchport trunk allow vlan 216,215
	exit

    
interf  g1/0/13
    switchport mode access 
    switchport voice vlan 216
    no shutdown
    exit
  
interf vlan 215
    desc ip for remote MANAGEMENT
    ip add 73.0.129.232 255.255.255.224
    no shutdown
    exit

interf range g1/0/2-9,g1/0/14-24,g1/1/1-4 
    switchport mode access 
    switchport access vlan 215
    shutdown
    exit

interf range g1/0/10-13
  switchport port-security
  switchport port-security mac-add stick
  switchport port-security maximum 4
  switchport port-security violation shutdown
  exit