# alma

## Architecture

![Diagram](alma.drawio.png)

| **Server** | **Service** | **Internal IP**  |
|------------|-------------|------------------|
| lb         | HAProxy     | 192.168.0.10     |
| web1, web2 | nginx, php  | 192.168.0.1{1,2} |
| db         | postgres    | 192.168.0.13     |

## Prerequisites

Proxmox VE9:
  - Prepared Ubuntu 24.04 image with installed qemu-guest-agent, for this purpose named "ubuntu-2404-agent-template"

Local machine:
  - Ubuntu 24.04
  - Created ssh key pair
  - Clone this repo
  - Check variables in variables.tf and change them accordingly to your environment (e.g. IPs, node name of proxmox, etc.)

## Installation
After cloning this repo, in it's directory run:
```
./install.sh
```
and follow instructions for required information.

## Possible improvements

Almost everything
  - Security, secrets, hardening
  - Hardcoded variables
  - Bulletproofing, especially installation script
  - Monitoring, SIEM
  - More functions, e.g. better healthcheck
  - Clean repository system - this is mess