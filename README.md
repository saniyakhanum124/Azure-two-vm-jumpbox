# Secure Two-VM Network on Azure (Jump Box) with Terraform
 
A small Azure environment built with Terraform, where a private Linux server can be administered only through a Windows jump box.
 
## Architecture
 
```
Local laptop
    |  RDP (3389), one public IP (/32) only
    v
Windows Server 2022 jump box   10.20.1.0/24   public IP
    |  SSH (22), jump box private IP only
    v
Ubuntu 22.04 server            10.20.2.0/24   no public IP
```
 
## What gets deployed
 
13 Terraform resources, including:
 
- A resource group in Central India
- A virtual network (`10.20.0.0/16`) with two subnets
- A network security group (NSG) for each subnet
- A Windows jump box with a static public IP
- A private Ubuntu VM
 
## Security controls
 
- The Ubuntu VM has no public IP.
- RDP is allowed only from the administrator's IP address.
- SSH to Ubuntu is allowed only from the jump box's private IP.
- A deny rule overrides Azure's default rule that allows all traffic inside a VNet.
- The password is a sensitive variable and is not stored in the code.
 
## Prerequisites
 
- An Azure subscription
- Terraform and Azure CLI
- Remote Desktop client
 
## Deploy
 
1. Sign in to Azure:
   ```bash
   az login
   ```
2. Find your public IP address (PowerShell or Command Prompt):
   ```powershell
   curl.exe -4 https://ifconfig.me
   ```
3. Create a `terraform.tfvars` file (it is ignored by Git) with that address followed by `/32`:
   ```hcl
   admin_source_ip = "<your-public-ip>/32"
   ```
4. Deploy. Terraform will ask for an administrator password:
   ```bash
   terraform init
   terraform validate
   terraform plan
   terraform apply
   ```
5. Note the two IP addresses:
   ```bash
   terraform output
   ```
 
## Connect and test
 
### Step 1: Laptop to Windows jump box (RDP)
 
1. On your laptop, press `Win + R`, type `mstsc` and press Enter. Or run:
   ```powershell
   mstsc /v:<jumpbox_public_ip>
   ```
2. Sign in with the username `azureuser` and the password you set.
3. Accept the certificate warning after checking that the address is your jump box.
 
### Step 2: Jump box to Ubuntu (SSH)
 
1. Inside the Windows VM, open PowerShell or Command Prompt.
2. Connect to the private server:
   ```bash
   ssh azureuser@<ubuntu_private_ip>
   ```
3. Type `yes` to accept the host key, then enter the password. The password is not shown as you type.
4. Check that you are on the Ubuntu server:
   ```bash
   whoami
   hostname
   ip addr
   ```
   Type `exit` to return to Windows.
 
### Step 3: Confirm that direct access fails
 
Run this on your laptop, not inside the VM:
```powershell
Test-NetConnection <ubuntu_private_ip> -Port 22
```
`TcpTestSucceeded : False` is the expected result.
 
### If RDP does not connect
 
Your public IP may have changed. Check it again, update `terraform.tfvars`, then run `terraform plan` and `terraform apply`.
 
## Clean up
 
```bash
terraform destroy
```
 
## Project structure
 
| Path | Contents |
|---|---|
| `main.tf` | Provider and resource group |
| `variables.tf` | Input variables |
| `network.tf` | VNet, subnets, NSGs, public IP, network interfaces |
| `compute.tf` | Virtual machines |
| `outputs.tf` | Output values |
| `report/` | Project report |
| `evidence/` | Deployment and test screenshots |
 
## Lessons learned
 
- Referencing `azurerm_resource_group.rg.name` lets Terraform create resources in the correct order, which fixed a `ResourceGroupNotFound` error.
- A `/32` RDP rule must be updated when your public IP changes.
- A private IP alone does not restrict traffic inside a VNet; NSG rules do.
 
