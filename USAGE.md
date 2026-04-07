# Usage

This document explains how to use the sudo-buddy scripts.

All commands can be run **without entering sudo password** after installation.

---

# System Update

Update system packages:

```id="8a4jri"
update.sh
```

This runs:

* apt update
* apt upgrade
* apt autoremove

Logs stored in:

```id="dth42o"
~/.local/logs/update.log
```

---

# System Cleanup

Clean packages and logs:

```id="mcx8uz"
cleanup.sh
```

This runs:

* apt clean
* journalctl vacuum (time based)
* journalctl vacuum (size based)

Log file:

```id="x9jr4c"
~/.local/logs/cleanup.log
```

---

# Restart Services

Restart allowed services:

```id="w35wsf"
service-restart docker
```

```id="ppv2m3"
service-restart NetworkManager
```

Only these services are permitted:

* docker
* NetworkManager

If another service is requested, script will refuse.

---

# Development Reset

Reset development environment:

```id="8q2b4l"
dev-reset.sh
```

This performs:

1. system update
2. restart docker
3. cleanup logs

Useful when:

* docker misbehaves
* system packages updated
* logs too large
* quick dev reset needed

---

# Logs

All logs stored in:

```id="xprxyh"
~/.local/logs/
```

Files:

* update.log
* cleanup.log

View logs:

```id="4oc0io"
cat ~/.local/logs/update.log
```

or

```id="kqiw1k"
less ~/.local/logs/update.log
```

---

# Run Commands From Anywhere

Scripts installed to:

```id="dy60q3"
~/.local/bin
```

Verify:

```id="c8ue9o"
which update.sh
```

Expected:

```id="u1vwx4"
/home/user/.local/bin/update.sh
```

---

# Combine Commands

You can chain commands:

```id="g1pnm2"
update.sh && cleanup.sh
```

or:

```id="yavf0j"
dev-reset.sh && update.sh
```

---

# Use With Cron (Optional)

Automate weekly cleanup:

```id="wkpwbj"
crontab -e
```

Add:

```id="nlhjbq"
0 3 * * 0 cleanup.sh
```

Runs every Sunday at 3 AM.

---

# Create Aliases (Optional)

Add to ~/.bashrc:

```id="gg4f5s"
alias update='update.sh'
alias cleanup='cleanup.sh'
alias devreset='dev-reset.sh'
```

Reload shell:

```id="6o4r2o"
source ~/.bashrc
```

---

# Example Workflow

Typical usage:

Morning:

```id="3ymn9n"
update.sh
```

After heavy development:

```id="5rqxjz"
cleanup.sh
```

Docker issues:

```id="ycx07x"
dev-reset.sh
```

Restart networking:

```id="80y7y3"
service-restart NetworkManager
```

