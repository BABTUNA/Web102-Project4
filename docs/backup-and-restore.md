# Backup and restore lab

Set `DATABASE_URL` and run `scripts/backup.sh` to create a custom-format logical
backup. Restore into a separate database by setting `RESTORE_DATABASE_URL` and
passing the dump to `scripts/restore.sh`.

Never test a backup by restoring over the source database. A successful dump
command is not proof that the file is usable; the restore and verification
queries are part of the exercise.
