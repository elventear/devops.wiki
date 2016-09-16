## Automatic merging

When the differences between two branches do not conflict, git will be able to finish a branch merge without the user intervention. Given the repo state shown below:

<img src="Git/Git-Merge-Repo-Before.png" width="400px" alt="Example Git Tree">

```sh
master> git status
On branch master
nothing to commit, working tree clean

master> git show
commit 7d7d0a244a58a95c4017c497199305011010a335
Author: Pepe Barbe <pepe@radiasoft.net>
Date:   Fri Sep 16 11:40:14 2016 -0500

    add b

diff --git a/b b/b
new file mode 100644
index 0000000..e69de29

master> ls -lah
a b

master> git merge branch
Merge made by the 'recursive' strategy.
 c | 0
 1 file changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 c
 
master> git show
commit 44dfdec394e518d8fd58bfe37bde14c896f4ba0a
Merge: 7d7d0a2 153740e
Author: Pepe Barbe <pepe@radiasoft.net>
Date:   Fri Sep 16 11:49:43 2016 -0500

    Merge branch 'branch'
```

The state of the repo after the operation will be:

<img src="Git/Git-Merge-Repo-After.png" width="400px" alt="Example Git Tree">