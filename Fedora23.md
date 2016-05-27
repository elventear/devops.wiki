### Setting up Fedora 23

#### Install

You need to setup the following:

* Network: Set IPv4 manually. Use 8.8.8.8 and 8.8.4.4 for DNS. (Do not set hostname.)
* Time: Turn on network time
* Software: Minimal install
* Disk: Maybe need to reclaim space if machine was installed already. Use default install.
* Root: set password. Do not create any users.

After the install, set the hostname:

```bash
HOST=XXX.bivio.biz
echo $HOST > /etc/hostname
hostname $HOST
```
We do this so that we
don't get funky Volume Group name with the hostname in it. Rather have the VG
be `fedora`.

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

New system (MINION)

```bash
curl radia.run | bash -s salt <salt-master>
```

Master:

```bash
service salt-master exec_bash
salt-key -A
salt state.apply
salt state.apply
```

Minion:

```bash
salt-call -l debug state.apply 2>&1 | tee err
```

You may need to update iptables on the master with the new minion's IP.
