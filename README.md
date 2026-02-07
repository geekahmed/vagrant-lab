# vagrant-lab

Two Ubuntu 22.04 VMs (vm1, vm2) on VirtualBox with bridged networking. Provisioning adds a user and turns on password SSH so you can log in from the host.

**Requirements:** Vagrant, VirtualBox.

**Bring up both VMs:**
```bash
vagrant up
```

If you don’t set a bridge, Vagrant will ask which interface to use. To skip the prompt:
```bash
VAGRANT_BRIDGE="en0: Wi-Fi (AirPort)" vagrant up   # macOS, adjust en0 to your interface
```

**SSH (after the VMs are up):**
- User: `devuser`
- Password: `devpass123`
- Use the IP Vagrant shows for each VM (e.g. `ssh devuser@192.168.1.x`).

**Vagrant commands:** `vagrant halt` to stop, `vagrant destroy` to remove the VMs.
