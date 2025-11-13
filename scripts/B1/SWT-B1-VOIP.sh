!VLAN 116 - VOIP 73.0.130.144/(255.255.255.240)28
!VLAN 115 - MANAGEMENT 73.0.129.192/(255.255.255.224)27

!SWT-B1-VOIP
 
enable

conf terminal
 
hostname SWT-B1-VOIP

no ip domain-lookup

vlan 116
    name VOIP
    exit

vlan 115
    name MANAGEMENT
    exit


 interf g1/0/1
	switchport mode trunk
	switchport trunk native vlan 115
	switchport trunk allow vlan 116,115
	exit

    
interf range g1/0/10-13
    switchport mode access 
    switchport voice vlan 116
    exit
  
interf range g1/0/2-9,g1/0/14-24,g1/1/1-4 
    switchport mode access 
    switchport access vlan 115
    shutdown
    exit

interf vlan 115
    desc ip for remote MANAGEMENT
    ip add 73.0.129.20 255.255.255.224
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

interf range g1/0/10-13
  switchport port-security
  switchport port-security mac-add stick
  switchport port-security maximum 4
  switchport port-security violation shutdown
  exit