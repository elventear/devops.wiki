### Open Source Cluster Managers

The following is a non-comprehensive list of open source
[cluster managers](https://en.wikipedia.org/wiki/Cluster_manager).

See Wikipedia's
[List of cluster management software](https://en.wikipedia.org/wiki/List_of_cluster_management_software)
and
[Comparison of cluster software](https://en.wikipedia.org/wiki/Comparison_of_cluster_software)
for a more comprehensive list.

We've written this list to give our analysis of cluster managers for our
particular problem described in [[ClusterManager]].

#### Kubernetes

http://kubernetes.io/

> Kubernetes is an open-source system for automating deployment, scaling, and management of containerized applications.

> It groups containers that make up an application into logical units for easy management and discovery. Kubernetes builds upon 15 years of experience of running production workloads at Google, combined with best-of-breed ideas and practices from the community.

There are very few hits on MPI and Kubernetes. Kubernetes model is emphemeral, that is,
it assumes it can kill nodes.

https://github.com/ContinUSE/kubernetes-coreos-cluster

Demonstrates the possibility of running MPI on top of Kubernetes, but the configuration
is complex, and it is not clear it scales.
[Very detailed configuration](https://github.com/ContinUSE/kubernetes-coreos-cluster/blob/master/examples/mpich/images/entrypoint.sh)
of mpi in the docker container.

https://kismatic.com/company/qa-with-malte-schwarzkopf-on-distributed-systems-orchestration-in-the-modern-data-center/

> The second problem is hoarding, which especially affects “gang-scheduled” jobs. These are jobs that must acquire all of the requested resources before any of their tasks can start running. An MPI job is a traditional example of such a computation, but there others, too: stateful stream processing systems also require their entire pipelines to be intact to get started. In a two-level model such as Mesos, this poses a problem: the application-level scheduler can either wait until offered sufficient resources in one offer to get everything started (which may never happen), or accept a series of smaller offers to accumulate sufficient resources. If it does the latter, the resources are uselessly hoarded until sufficiently many offers have been accepted, even though they could have been used productively for other workloads (such as low-priority MapReduce jobs) in the meantime.


#### OpenStack

openstack.org

#### Docker Swarm


#### SLURM

http://slurm.schedmd.com/

> The Simple Linux Utility for Resource Management (Slurm) is an open source, fault-tolerant, and highly scalable cluster management and job scheduling system for large and small Linux clusters. Slurm requires no kernel modifications for its operation and is relatively self-contained. As a cluster workload manager, Slurm has three key functions. First, it allocates exclusive and/or non-exclusive access to resources (compute nodes) to users for some duration of time so they can perform work. Second, it provides a framework for starting, executing, and monitoring work (normally a parallel job) on the set of allocated nodes. Finally, it arbitrates contention for resources by managing a queue of pending work.

http://schedmd.com/slurmdocs/elastic_computing.html

> Slurm has the ability to support a cluster that grows and shrinks on demand, typically relying upon a service such as Amazon Elastic Computing Cloud (Amazon EC2) for resources. These resources can be combined with an existing cluster to process excess workload (cloud bursting) or it can operate as an independent self-contained cluster. Good responsiveness and throughput can be achieved while you only pay for the resources needed.

but

> Slurm's Elastic Computing logic relies heavily upon the existing power save logic. Review of Slurm's Power Saving Guide is strongly recommended. This

Lots of remaining work. SLURM itself is focused on being the manager for the whole cluster,
not invoking multiple independent clusters.

Not designed for user-containers. Unix user is access control.

#### StarCluster

http://star.mit.edu/cluster/

> StarCluster has been designed to automate and simplify the process of building, configuring, and managing clusters of virtual machines on Amazon’s EC2 cloud. StarCluster allows anyone to easily create a cluster computing environment in the cloud suited for distributed and parallel computing applications and systems.

Bound to Unix user IDs. Not designed to create a cluster on demand for each user, rather
to build the cluster than then manage with Grid Engine or other queuing system. Not
design to run user-constainers. Unix users are access control.

Does not seem to be matinained.

Last update of git://github.com/jtriley/StarCluster.git was 11/12/15


#### Torque

http://www.adaptivecomputing.com/products/open-source/torque/
https://github.com/adaptivecomputing/torque

> TORQUE Resource Manager provides control over batch jobs and distributed computing resources. It is an advanced open-source product based on the original PBS project* and incorporates the best of both community and professional development. It incorporates significant advances in the areas of scalability, reliability, and functionality and is currently in use at tens of thousands of leading government, academic, and commercial sites throughout the world. TORQUE may be freely used, modified, and distributed under the constraints of the included license.

Maintained by Adaptive Computing Inc.

It's a basic queuing system built on the idea of static cluster. Does not support user-containers.
Unix users are used for permissioning.

#### xCAT

https://xcat.org/
https://github.com/xcat2/xcat-core

> xCAT is Extreme Cluster/Cloud Administration Toolkit, xCAT offers complete management for HPC clusters, RenderFarms, Grids, WebFarms, Online Gaming Infrastructure, Clouds, Datacenters, and whatever tomorrow's buzzwords may be. It is agile, extensible, and based on years of system administration best practices and experience. It enables you to:
> * Provision Operating Systems on physical or virtual machines: RHEL, CentOS, Fedora, SLES, Ubuntu, AIX, Windows, VMWare, KVM, PowerVM, PowerKVM, zVM.
> * Provision using scripted install, stateless, statelite, iSCSI, or cloning
> * Remotely manage systems: lights-out management, remote console, and distributed shell support
> * Quickly configure and control management node services: DNS, HTTP, DHCP, TFTP, NFS

xCAT is old and hardware-oriented. It ensures your cluster stays running. It can
manage nodes coming and going dynamically. It is not a queuing system.

Does not support user-containers.

#### Celery

http://www.celeryproject.org/

> Celery is an asynchronous task queue/job queue based on distributed message passing. It is focused on real-time operation, but supports scheduling as well.
> The execution units, called tasks, are executed concurrently on a single or more worker servers using multiprocessing, Eventlet, or gevent. Tasks can execute asynchronously (in the background) or synchronously (wait until ready).

We are running Celery inside Docker with user-containers. A Celery worker runs on a single node,
and you can start MPI within that worker. However, there is no concept larger than the worker process
so there's no way to define a cluster within Celery. A cluster, once defined, can start Celery
workers on each of its nodes, but those nodes cannot communicate with each other, because there
is not global registry.

#### Cobbler

http://cobbler.github.io/

> Cobbler is a Linux installation server that allows for rapid setup of network installation environments. It glues together and automates many associated Linux tasks so you do not have to hop between many various commands and applications when deploying new systems, and, in some cases, changing existing ones. Cobbler can help with provisioning, managing DNS and DHCP, package updates, power management, configuration management orchestration, and much more.

Is not a queueing system. Has no concept of "cluster", just nodes.

#### HTCondor

https://research.cs.wisc.edu/htcondor/

https://github.com/htcondor/htcondor

> Our goal is to develop, implement, deploy, and evaluate mechanisms and policies that support High Throughput Computing (HTC) on large collections of distributively owned computing resources. Guided by both the technological and sociological challenges of such a computing environment, the Center for High Throughput Computing at UW-Madison has been building the open source HTCondor distributed computing software (pronounced "aitch-tee-condor") and related technologies to enable scientists and engineers to increase their computing throughput.

http://research.cs.wisc.edu/htcondor/manual/latest/2_12Docker_Universe.html

> A docker universe job instantiates a Docker container from a Docker image, and HTCondor manages the running of that container as an HTCondor job, on an execute machine. This running container can then be managed as any HTCondor job. For example, it can be scheduled, removed, put on hold, or be part of a workflow managed by DAGMan.

https://research.cs.wisc.edu/htcondor/HTCondorWeek2015/presentations/ThainG_Docker.pdf

> Surprises with Docker Universe
> * Condor_ssh_to_job doesn’t work
> * Condor_chirp doesn’t work
> * Suspend doesn’t work
> * Can’t access NFS/shared filesystems
> * Job not a child of the condor_starter:
> * Request_disk doesn’t work
> * resource usage is funky
> * Networking is only NAT

Importantly, it doesn't support inter-node communication.

#### MPI DVM

#### Globus Toolkit

#### Grid Engine

#### PVM

http://www.csm.ornl.gov/pvm/pvm_home.html

http://gridscheduler.sourceforge.net/

#### OpenLava - Teraproc

http://www.openlava.org/
https://github.com/openlava/openlava

http://www.teraproc.com/teraproc-blog/scalability/

Does not dynamically support running in the cloud:

> As is typical in very large environments, three of the hosts provisioned by AWS failed to start. Rather than waste time troubleshooting failed hosts for what were likely AWS transient errors, the test was conducted with a total of 99,620 cores:
>
> 99,600 simulated cores across (999 – 3 = 996) compute hosts each with 100 slots
> 20 available cores on the master host

Unix user permission control:

> OS level login accounts were created for each of the eight users referenced above (u0 through u7) and accounts were configured to source the OpenLava environment on login.


OpenLava is an early fork of LSF. The people who did this started a company called Teraproc to provide support and cluster-as-a-service to enterprises. The community edition seems poorly supported. There's no mention of AWS at all. The enterprise edition costs money.

They allow you to run Docker images as jobs.

There is no support for non-Unix users, that is, they assume a job user is also a Unix user.

There doesn't seem to be any AWS support in the community edition. There is primitive docker support. I suspect the real work is in their web app/backend service that spins up instances. You have to give them your AWS credentials so they can start servers for you. They don't operate like Rescale; they are much more transparent about what's happening, and they don't skim off the billing. This seems like it would hurt their business model. I didn't see pricing right off.

#### OSCAR

http://svn.oscar.openclustergroup.org/trac/oscar

Not maintained last release 6.1.1 on 5/31/2011
