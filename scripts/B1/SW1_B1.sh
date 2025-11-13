!VLAN 115 - MANAGEMENT 73.0.129.192/(255.255.255.224)27
!VLAN 114 - BOYD-CUSTOMERS 73.0.129.128/(255.255.255.192)26
!VLAN 113 - BOYD-STAFF 73.0.130.64/(255.255.255.224)27
!VLAN 112 - RECEPTION  73.0.130.128/(255.255.255.240)28
!VLAN 111 - CUSTOMERS 73.0.130.0/(255.255.255.224)27

!SW1_B1
 
enable

conf terminal
 
hostname SW1_B1

no ip domain-lookup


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

 interf range g0/1,f0/23-24
	switchport mode trunk
	switchport trunk native vlan 115
	switchport trunk allow vlan 113,114,111,112,115
	exit

interf range f0/1-4
	switchport mode access
	switchport access vlan 111
	exit

interf range f0/20-22
	switchport mode access
	switchport access vlan 115
	exit

interf range f0/10-11
	switchport mode access
	switchport access vlan 112
	exit

  
interf range f0/5-9,f0/12-19,g0/2
    switchport mode access 
    switchport access vlan 115
    shutdown
    exit

interf vlan 115
    desc ip for remote MANAGEMENT
    ip add 73.0.129.202 255.255.255.224
    no shutdown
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

interf range f0/1-4,f0/10-11
  switchport port-security
  switchport port-security mac-add stick
  switchport port-security maximum 4
  switchport port-security violation shutdown
  exit