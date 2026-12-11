FROM archlinux:latest
# Arch host with password auth (user docker, password docker).
# Replaces yantis/archlinux-small-ssh-hpn: its glibc 2.24 is too old for
# the numpy/pandas wheels of the Python bundled in xxh-shell-xonsh, which
# need glibc >= 2.27.

RUN pacman -Syu --noconfirm openssh && pacman -Scc --noconfirm
RUN useradd -m -s /bin/bash docker && echo 'docker:docker' | chpasswd && \
    ssh-keygen -A && \
    printf 'PasswordAuthentication yes\n' > /etc/ssh/sshd_config.d/10-password.conf

ENTRYPOINT ["/usr/sbin/sshd", "-D", "-e"]
