### Setting up Fedora 23

#### Install

You need to setup the following:

1. Network: IPv4 manual; DNS 8.8.8.8, 8.8.4.4; Search bivio.biz; (Do not set hostname.)
2. Time: Turn on network time
3. Software: Minimal install
4. Disk: Maybe need to reclaim space if machine was installed already. Use default install.
5. Begin installation
6. Root: set password. Do not create any users.

After the install, set the hostname and install salt:

```bash
curl radia.run | bash -s <hostname> <salt-master>
```
After the install, destroy the `/home` logical volume:

```bash
umount /home
vi /etc/fstab
# Remove /home line
lvremove /dev/mapper/*-home
```

We don't use use local space for `/home`, and in others, we need to resize it. We are
using volumes from the docker containers or mounting from NFS.

#### Salt

You'll need to know `MASTER` and `MINION` host names.

Set up minion:

```bash
curl radia.run | bash -s salt <salt-master.bivio.biz>
```

Follow the instructions for what to do on the master.
