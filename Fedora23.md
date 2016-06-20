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
curl radia.run | bash -s fedora-post <hostname> <salt-master>
```

Follow the instructions for what to do on the salt master.
