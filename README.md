launchd-utils
=============

Two wrappers to make `LaunchDaemons` better usable.

Setup
-----

Create a `config.toml` like this:

```toml
[[daemon]]
label = "de.jochenklar.foo"
user = "jochen"
cmd = "echo foo"
time = "2:00"

[[daemon]]
label = "de.jochenklar.bar"
user = "jochen"
cmd = "echo bar"
time = "2:00"
```

Run `make` in order to run:

```bash
sudo bin/ctl plist      # create plist files in /Library/LaunchAgents
sudo bin/ctl bootstrap  # runs launchctl bootstrap system <plist>
```

to install the daemons.

The `cmd` is wrapped into `bin/run` to capture the logs and write them to `~/Library/Log/<label>/`
for the user given in the config.
