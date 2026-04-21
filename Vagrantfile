Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"

  config.vm.hostname = "docker-lab"

  config.vm.network "private_network", ip: "192.168.56.10"

  config.vm.provider "virtualbox" do |vb|
    vb.name = "docker-lab"
    vb.memory = 6144
    vb.cpus = 4
  end

  config.vm.provision "shell", path: "provision/bootstrap.sh"
end
