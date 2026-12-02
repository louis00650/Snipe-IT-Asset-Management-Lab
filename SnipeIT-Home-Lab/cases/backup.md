# Backup verification

I generated a native Snipe-IT backup after finishing the API reporting exercise. The application displayed a successful backup of approximately 715 KB, but the first local ZIP was only 3,362 bytes and extracted to 29 empty folders. I rejected that copy instead of assuming the success message meant it was usable.

![Initial empty extraction](../screenshots/failed-backup.png)

I downloaded the same backup again without changing the server. The second download was 732,158 bytes, consistent with the server listing. I recorded its SHA-256 checksum and used PowerShell to extract it and inspect the file counts and database dump metadata.

![Corrected backup size](../screenshots/corrected-backup.png)

| Check | Result |
| --- | --- |
| Local archive size | 732,158 bytes |
| SHA-256 | Recorded |
| Extracted files | 53 |
| Total extracted bytes | 1,127,157 |
| Database dump | `mariadb-snipeit.sql`, 392,951 bytes |
| Application storage, public files, environment configuration | Present |
| Database restore | Not tested |

[Checksum output](../screenshots/backup-checksum.png)

![Successful extraction and content verification](../screenshots/backup-contents.png)

The final dashboard counts matched the previous checkpoint. The initial bad copy's root cause was not established, and the checksum was calculated locally rather than compared with a server-side hash. I did not restore the database because I wanted to preserve the working lab. Successful extraction is not the same as a successful restore.

The backup contains private configuration and database contents. None of those files are included in this repository.

[Back to project](../README.md)
