# Lab environment and application setup

I set up a local Snipe-IT installation for a fictional game studio. The application runs in Docker on an Ubuntu VM with MariaDB, and I access it from a Windows host on the private lab network. My focus was on administering the application rather than building a production infrastructure platform.

| Component | Lab environment |
| --- | --- |
| Virtualization | VMware Workstation, Ubuntu VM |
| Application | Snipe-IT v8.8.4 (build 26735) |
| Database | MariaDB |
| Reporting client | Windows PowerShell 5.1 |
| Access | Private lab network; HTTP |

![Application system information (internal addresses redacted)](../screenshots/system-information.png)

I configured CAD localization and verified the resulting currency setting. I also kept application backup checkpoints before making larger changes, including the CSV asset import. The final backup verification is covered in [Backup verification](08-backup-verification.md).

[Saved CAD localization setting](../screenshots/cad-localization.png)

The application is a local training installation, not an internet-facing service. HTTP is not encrypted; production deployment, TLS and infrastructure hardening are outside this lab's scope.

[Back to project](../README.md)
