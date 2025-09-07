FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && \
    apt-get install -y software-properties-common sshpass openssh-client && \
    add-apt-repository --yes --update ppa:ansible/ansible && \
    apt-get install -y ansible && \
    apt-get clean

WORKDIR /ansible

CMD ["bash"]
