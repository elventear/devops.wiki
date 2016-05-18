### Configuring Dell RAID Controller (PERC)

Our RAID disks are really Just a Bunch of Disks (JBOD) as
it is easier to manage disks from the file system. ZFS
and Linux RAID want to talk to the disks directly, and
it's easier to move such disks around.

The [[ra command|iDRAC#ra-command]] is a convenient shell
function to call idracadm7. We've also encapsulated all the m620 setup code
in [idrac-m620-setup.sh](https://raw.githubusercontent.com/biviosoftware/utilities/master/bin/idrac-m620-setup.sh), which is a sequence of
functions you can selectively execute, including `ra`.

[RAID And Storage Configuration using RACADM Commands in iDRAC7](manuals/dell-drac7-command-line.pdf)
is a simple manual documenting the raid commands.
[RACADM Command Line Reference Guide for iDRAC7 1.50.50 and CMC 4.5 (p106)](manuals/dell-drac7-command-line.pdf)
is the complete reference.

### Configure JBOD

We first have to reset the RAID config:

```bash
$ ra 1 storage resetconfig:RAID.Integrated.1-1
$ ra 1 jobqueue create RAID.Integrated.1-1 -r pwrcycle -s TIME_NOW -e TIME_NA
```

After this completes, we'll follow
[ThornLabs instructions](http://thornelabs.net/2014/09/03/reconfigure-a-dell-raid-perc-controller-through-the-dell-idrac-using-racadm.html):

```bash
$ for p in $(ra 1 get pdisks); do
    ra 1 raid createvd:RAID.Integrated.1-1 -rl r0 -wp wt -rp nra -ss 64k "-pdkey:$p"
done
$ ra 1 job RAID.Integrated.1-1
```

This sets up all the physical disks (pdisks) as independent virtual disks with
RAID0 (r0), write through (wt), no read ahead (nra), and 64k strip size (seems
what people recommend for SSDs).

Wait a bit and verify that the vdisks have been created:

```bash
$ ra 1 raid get vdisks -o
Disk.Virtual.0:RAID.Integrated.1-1
   Status                           = Ok
   DeviceDescription                = Virtual Disk 0 on Integrated RAID Controller 1
   Name                             = Virtual Disk 0
   RollupStatus                     = Ok
   State                            = Online
   OperationalState                 = Not applicable
   Layout                           = Raid-0
   Size                             = 931.00 GB
   SpanDepth                        = 1
   AvailableProtocols               = SATA
   MediaType                        = SSD
   ReadPolicy                       = No Read Ahead
   WritePolicy                      = Write Through
   StripeSize                       = 64K
   DiskCachePolicy                  = Enabled
   BadBlocksFound                   = NO
   Secured                          = NO
   RemainingRedundancy              = 0
   EnhancedCache                    = Not Applicable
   T10PIStatus                      = Disabled
   BlockSizeInBytes                 = 512
```
