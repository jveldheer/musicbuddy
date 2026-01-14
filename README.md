# MusicBuddy Claude Pack

This zip is a starter documentation and ops pack for Claude Code.

What you get
1. CLAUDE.md project memory and rules
2. docs folder with architecture and bring up notes
3. .claude commands for fast workflows
4. scripts folder with practical checks and helpers
5. services folder with systemd unit templates
6. .env.example and .gitignore starter

Recommended flow
1. Copy these files into the root of your repo
2. Fill in .env on your laptop and /etc/musicbuddy/musicbuddy.env on the Pi
3. Pair and trust your Bluetooth devices once
4. Enable the systemd units
5. Run scripts/doctor.sh after every change
