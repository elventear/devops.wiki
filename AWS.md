# Amazon Web Services


### Debug

#### AuthFailure

If you see this:

```text
An error occurred (AuthFailure) when calling the DescribeInstances operation: AWS was not able to validate the provided access credentials
```

Check your system time. If you are using Vagrant, then you'll want to
check your
[timesyncd config](https://github.com/radiasoft/devops/wiki/Vagrant#timesyncd).
