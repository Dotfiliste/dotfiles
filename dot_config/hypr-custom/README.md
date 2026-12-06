# ML4W Custom files

You need a custom.lua file inside your hypr config directory to load those custom files.

```
cat << EOF > "$XDG_CONFIG_HOME/hypr/custom.lua"
require(os.getenv("HOME") .. "/.config/hypr-custom/*.lua")
EOF
```
