# ============================================================
# Vagrantfile
#
# Purpose:
#   - Create two Ubuntu VMs
#   - Attach them to the local network (bridged networking)
#   - Allow SSH access using username/password
#
# Compatibility:
#   - Provider: VirtualBox
#   - Host OS: macOS / Linux / Windows
#
# ============================================================

Vagrant.configure("2") do |config|

    # ------------------------------------------------------------
    # Base box
    # Official Ubuntu LTS image maintained by Canonical
    # ------------------------------------------------------------
    config.vm.box = "ubuntu/jammy64"
  
    # ------------------------------------------------------------
    # SSH behavior
    # Keep Vagrant SSH working, but do not replace keys
    # (important when you manage SSH yourself)
    # ------------------------------------------------------------
    config.ssh.insert_key = false
  
    # ------------------------------------------------------------
    # Optional: allow passing bridge interface via environment
    #
    # Example:
    #   VAGRANT_BRIDGE="en0: Wi-Fi (AirPort)" vagrant up
    #
    # If not set, Vagrant will prompt interactively.
    # ------------------------------------------------------------
    bridge_iface = ENV["VAGRANT_BRIDGE"]
  
    # ------------------------------------------------------------
    # VM 1 definition
    # ------------------------------------------------------------
    config.vm.define "vm1" do |vm|
      vm.vm.hostname = "vm1"
  
      if bridge_iface
        vm.vm.network "public_network", bridge: bridge_iface
      else
        vm.vm.network "public_network"
      end
  
      vm.vm.provider "virtualbox" do |vb|
        vb.name   = "vm1"
        vb.memory = 1024
        vb.cpus  = 1
      end
  
      vm.vm.provision "shell", path: "provision.sh"
    end
  
    # ------------------------------------------------------------
    # VM 2 definition
    # ------------------------------------------------------------
    config.vm.define "vm2" do |vm|
      vm.vm.hostname = "vm2"
  
      if bridge_iface
        vm.vm.network "public_network", bridge: bridge_iface
      else
        vm.vm.network "public_network"
      end
  
      vm.vm.provider "virtualbox" do |vb|
        vb.name   = "vm2"
        vb.memory = 1024
        vb.cpus  = 1
      end
  
      vm.vm.provision "shell", path: "provision.sh"
    end
  
  end
  