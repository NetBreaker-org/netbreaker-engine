<h1>Installation</h1>

<p>Clone the repository and run the installer with root privileges:</p>

```bash
git clone https://github.com/NetBreaker-org/netbreaker-engine.git
cd netbreaker-engine
sudo ./install.sh
```

<p>The installer builds the NetBreaker binary and installs it to <code>/usr/local/bin/netbreaker</code>. Configuration files are stored in <code>/etc/netbreaker</code>, and logs are stored in <code>/var/log/netbreaker</code>.</p>

```bash
netbreaker --help
```

<h2>Uninstallation</h2>

<p>Remove NetBreaker, including its configuration and logs:</p>

```bash
sudo ./uninstall.sh
```
