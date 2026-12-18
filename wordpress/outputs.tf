output "adresses" {
  description = "Adresses des machines web"
  value = {
    for machine in opennebula_virtual_machine.wordpress : machine.name => machine.ip
  }
}

output "inventaire" {
  description = "Inventaire Ansible, une ligne par machine"
  value = join("\n", [
    for machine in opennebula_virtual_machine.wordpress : "${machine.name} ansible_host=${machine.ip}"
  ])
}