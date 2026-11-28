# Ansible: automate setting up servers over SSH (ansible, ansible-playbook, ansible-galaxy, …),
# plus ansible-lint to check playbooks for mistakes.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    ansible
    ansible-lint
  ];
}
