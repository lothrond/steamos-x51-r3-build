#!/bin/bash
#
# Fix gpg-agent before building package.

# Set options for new gpg-agent instance:
GPG_AGENT_OPTS=(--daemon --enable-ssh-support)

echo "Fixing gpg-agent ..."

# Stop systemd from doing this.
systemctl --user stop gpg-agent.socket
systemctl --user stop gpg-agent.service

# Identitify running gpg-agent instance.
running_agent=$(ps aux | grep "gpg-agent" | grep -v "grep" | grep -v "fix" | cut -d " " -f 8)

# Stop running gpg-agent instance.
#kill "${running_agent}" || gpg-connect-agent --no-autostart /bye
gpgconf --kill gpg-agent

# Start a new instance with new options:
gpg-agent "${GPG_AGENT_OPTS[@]}"

echo "Done."
exit $?
