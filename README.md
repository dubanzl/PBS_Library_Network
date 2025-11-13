# PBS Library Network Implementation

## Project Overview

This project implements a comprehensive enterprise network infrastructure for the PBS (Public Broadcasting Service) Library across multiple buildings. The network design includes VLANs, routing, VoIP services, security policies, and a DMZ for public-facing services.

**Course:** ICTNWK529 - Install and Manage Complex ICT Networks  
**Assessment:** Skill Assessment 2 - Network Implementation V1.0  
**Network Type:** Multi-building enterprise network with centralized services

## Network Architecture

The network consists of three main segments:

### Building 1 (B1)
- Router: RTR-B1
- Core Switch: CORE-SWT-B1
- Access Switch: SW1_B1
- VoIP Switch: SWT-B1-VOIP

### Building 2 (B2)
- Router: RTR-B2
- Core Switch: CORE-SWT-B2
- Access Switch: SW1_B2
- VoIP Switch: SWT-B2-VOIP

### DMZ (Demilitarized Zone)
- Router: DMZ-RTR
- Switch: DMZ-SWT

## VLAN Configuration

### Building 1 (B1) VLANs

| VLAN | Name                | Network ID      | CIDR | Subnet Mask     | Usable Range                | Hosts |
|------|---------------------|-----------------|------|-----------------|----------------------------|-------|
| 111  | Customers           | 73.0.130.0      | /27  | 255.255.255.224 | 73.0.130.1 – 73.0.130.30   | 16    |
| 112  | Reception           | 73.0.130.128    | /28  | 255.255.255.240 | 73.0.130.129 – 73.0.130.142| 8     |
| 113  | BYOD Staff          | 73.0.130.64     | /27  | 255.255.255.224 | 73.0.130.65 – 73.0.130.94  | 22    |
| 114  | BYOD Customers      | 73.0.129.128    | /26  | 255.255.255.192 | 73.0.129.129 – 73.0.129.190| 51    |
| 115  | Management          | 73.0.129.192    | /27  | 255.255.255.224 | 73.0.129.193 – 73.0.129.222| 30    |
| 116  | VoIP                | 73.0.130.144    | /28  | 255.255.255.240 | 73.0.130.145 – 73.0.130.158| 8     |

### Building 2 (B2) VLANs

| VLAN | Name                | Network ID      | CIDR | Subnet Mask     | Usable Range                | Hosts |
|------|---------------------|-----------------|------|-----------------|----------------------------|-------|
| 211  | Customers           | 73.0.130.32     | /27  | 255.255.255.224 | 73.0.130.33 – 73.0.130.62  | 16    |
| 212  | Reception           | 73.0.130.160    | /28  | 255.255.255.240 | 73.0.130.161 – 73.0.130.174| 8     |
| 213  | BYOD Staff          | 73.0.130.96     | /27  | 255.255.255.224 | 73.0.130.97 – 73.0.130.126 | 22    |
| 214  | BYOD Customers      | 73.0.129.0      | /25  | 255.255.255.128 | 73.0.129.1 – 73.0.129.126  | 63    |
| 215  | Management          | 73.0.129.224    | /27  | 255.255.255.224 | 73.0.129.225 – 73.0.129.254| 27    |
| 216  | VoIP                | 73.0.130.176    | /28  | 255.255.255.240 | 73.0.130.177 – 73.0.130.190| 8     |

### DMZ

| VLAN | Name | Network ID   | CIDR | Subnet Mask   | Usable Range              | Hosts |
|------|------|--------------|------|---------------|---------------------------|-------|
| 300  | DMZ  | 73.0.128.0   | /24  | 255.255.255.0 | 73.0.128.1 – 73.0.128.254 | 254   |

## Project Structure

```
PBS_Library/
├── pkt/
│   ├── LibraryPBS.pkt          # Cisco Packet Tracer network topology
│   └── SCHEMA.md                # Network schema documentation
├── scripts/
│   ├── B1/
│   │   ├── RTR-B1.sh           # Building 1 router configuration
│   │   ├── CORE-SWT-B1.sh      # Building 1 core switch configuration
│   │   ├── SW1_B1.sh           # Building 1 access switch configuration
│   │   └── SWT-B1-VOIP.sh      # Building 1 VoIP switch configuration
│   ├── B2/
│   │   ├── RTR-B2.sh           # Building 2 router configuration
│   │   ├── CORE-SWT-B2.sh      # Building 2 core switch configuration
│   │   ├── SW1_B2.sh           # Building 2 access switch configuration
│   │   └── SWT-B2-VOIP.sh      # Building 2 VoIP switch configuration
│   └── DMZ/
│       ├── DMZ-RTR.sh          # DMZ router configuration
│       └── DMZ-SWT.sh          # DMZ switch configuration
└── README.md
```

## Key Features Implemented

### 1. **DHCP Services**
- Centralized DHCP configuration on routers
- Separate DHCP pools for each VLAN
- Reserved IP addresses for network devices
- DNS server configuration (73.0.128.3)

### 2. **VoIP Services**
- Telephony services configured on both buildings
- Building 1: Phone numbers 11001-11004
- Building 2: Phone numbers 22001-22004
- Inter-building VoIP connectivity via dial-peer configuration
- Option 150 configured for TFTP server discovery

### 3. **Routing Protocol**
- OSPF (Open Shortest Path First) routing protocol
- Single OSPF area (Area 0)
- Passive interfaces configured for all access VLANs
- Dynamic routing between buildings and DMZ

### 4. **Security Features**

#### Access Control Lists (ACLs)
- **Inter-building access control**: Controlled traffic between B1 and B2
- **DMZ access control**: Restricted access to DMZ resources
- **Facebook blocking**: Content filtering (blocks access to 10.10.10.26)

#### Network Security
- SSH version 2 enabled for secure remote access
- RSA key generation (1024-bit modulus)
- Password encryption enabled
- Privileged EXEC mode password protection
- Console and VTY line security
- User privilege levels (1 and 15)
- Login banners with unauthorized access warnings

#### Authentication
- Local user database:
  - `admin` (privilege 15) - full administrative access
  - `intern` (privilege 1) - limited access
- Password: `admin` (configured on all devices)

### 5. **VPN Configuration**
- IPSec crypto maps configured
- VPN tunnels between sites
- Crypto map: `VPN-MAP-LAB`

### 6. **Network Management**
- Management VLANs (115 for B1, 215 for B2)
- Remote management via SSH
- Syslog synchronization
- Session timeout configuration
- DNS lookup disabled for faster CLI response

### 7. **Trunk Configuration**
- 802.1Q trunk encapsulation
- Native VLAN configuration (VLAN 115/215)
- Allowed VLANs specified on trunk ports
- Inter-switch connectivity

## Network Services

### DNS Server
- IP Address: 73.0.128.3
- Located in DMZ
- Configured in all DHCP pools

### Domain
- Domain Name: `library.com.au`

### Inter-site Connectivity
- Point-to-point links between routers
- OSPF for dynamic routing
- VPN for secure communications

## Device Naming Convention

- **RTR-B1/B2**: Routers for Building 1 and 2
- **CORE-SWT-B1/B2**: Core Layer 3 switches
- **SW1_B1/B2**: Access layer switches
- **SWT-B1/B2-VOIP**: VoIP-specific switches
- **DMZ-RTR**: DMZ router
- **DMZ-SWT**: DMZ switch

## Installation & Usage

### Prerequisites
- Cisco Packet Tracer (for .pkt file)
- Cisco IOS devices or emulator
- Basic understanding of Cisco CLI

### Deployment Steps

1. **Open Network Topology**
   ```bash
   # Open the Packet Tracer file
   cd pkt/
   # Open LibraryPBS.pkt in Cisco Packet Tracer
   ```

2. **Apply Configuration Scripts**
   
   For each device, enter privileged EXEC mode and paste the appropriate script:
   
   ```bash
   # Example for RTR-B1
   enable
   # Copy and paste contents from scripts/B1/RTR-B1.sh
   ```

3. **Verify Configuration**
   ```bash
   # Check OSPF neighbors
   show ip ospf neighbor
   
   # Check routing table
   show ip route
   
   # Verify VLAN configuration
   show vlan brief
   
   # Check DHCP bindings
   show ip dhcp binding
   
   # Verify VoIP configuration
   show telephony-service
   show ephone
   
   # Check IPSec VPN status
   show crypto ipsec sa
   ```

## Network Design Principles

### Scalability
- VLSM (Variable Length Subnet Masking) for efficient IP address utilization
- Hierarchical network design (Core, Distribution, Access layers)
- Modular configuration scripts for easy expansion

### Redundancy
- Multiple paths between buildings
- OSPF for dynamic route failover
- Trunk links for VLAN redundancy

### Security
- Network segmentation via VLANs
- Access control lists between segments
- DMZ isolation for public services
- Encrypted management access (SSH)
- Strong authentication mechanisms

### Performance
- QoS consideration for VoIP traffic
- Optimized OSPF configuration with passive interfaces
- Efficient IP addressing scheme

## Troubleshooting

### Common Commands

```bash
# Connectivity testing
ping <destination_ip>
traceroute <destination_ip>

# Interface status
show ip interface brief
show interfaces status

# VLAN verification
show vlan
show interfaces trunk

# Routing information
show ip route
show ip protocols
show ip ospf interface

# DHCP troubleshooting
show ip dhcp pool
show ip dhcp binding
debug ip dhcp server events

# Security verification
show crypto map
show access-lists
show ip ssh
```

## Access Credentials

### Default Credentials
- **Enable Secret**: `admin`
- **Console Password**: `admin`
- **VTY Password**: SSH with local authentication

### User Accounts
| Username | Password | Privilege Level | Access      |
|----------|----------|-----------------|-------------|
| admin    | admin    | 15              | Full access |
| intern   | admin    | 1               | Limited     |

## Network Diagram

For detailed network topology, refer to:
- `pkt/LibraryPBS.pkt` - Interactive Packet Tracer topology
- `pkt/SCHEMA.md` - VLAN and IP addressing schema

## Testing & Verification

### Connectivity Tests
1. Test inter-VLAN routing within each building
2. Verify connectivity between Building 1 and Building 2
3. Test DMZ accessibility from both buildings
4. Verify VoIP calls between buildings
5. Test DHCP address allocation in all VLANs
6. Verify ACL functionality (allowed and denied traffic)

### Security Tests
1. Verify SSH access (should succeed)
2. Test Telnet access (should fail - only SSH allowed)
3. Verify Facebook blocking (access to 10.10.10.26 should be denied)
4. Test unauthorized access attempts
5. Verify VPN tunnel establishment

## Standards & Compliance

- **IEEE 802.1Q**: VLAN tagging
- **OSPF v2**: Dynamic routing protocol
- **SSH v2**: Secure remote access
- **IPSec**: VPN encryption
- **DHCP**: Dynamic address allocation
- **SIP/SCCP**: VoIP protocols

## Additional Resources

- [Cisco IOS Command Reference](https://www.cisco.com/c/en/us/support/ios-nx-os-software/ios-15-4m-t/products-command-reference-list.html)
- [OSPF Configuration Guide](https://www.cisco.com/c/en/us/support/docs/ip/open-shortest-path-first-ospf/7039-1.html)
- [VoIP Configuration Guide](https://www.cisco.com/c/en/us/td/docs/ios/voice/phone/configuration/guide/12_4t/vp_12_4t_book.html)

## License

This project is part of an academic assessment for ICTNWK529.

## Author

Educational project for network implementation and management training.

---

**Last Updated:** November 2025  
**Version:** 1.0
