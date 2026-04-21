Vagrant.configure("2") do |config|
  config.vm.box = "generic/debian12"

  config.vm.hostname = "docker-lab"

  config.vm.network "private_network", ip: "192.168.56.10"

  # Явно монтуємо каталог проєкту в /vagrant
  config.vm.synced_folder ".", "/vagrant", type: "rsync"

  config.vm.provider :libvirt do |lv|
    lv.memory = 6144
    lv.cpus = 4
  end

  config.vm.provision "shell", path: "provision/bootstrap.sh"
end