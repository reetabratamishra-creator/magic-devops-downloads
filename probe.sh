set -x
sw_vers; spctl --status || true
mk() { # dir, flags
  A="$1/Probe App.app"; mkdir -p "$A/Contents/MacOS"
  cat > "$A/Contents/Info.plist" <<P
<?xml version="1.0" encoding="UTF-8"?><!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict><key>CFBundleExecutable</key><string>run</string><key>CFBundleIdentifier</key><string>com.example.probe$3</string><key>CFBundleName</key><string>Probe App</string><key>CFBundlePackageType</key><string>APPL</string><key>CFBundleVersion</key><string>1</string></dict></plist>
P
  printf '#!/bin/sh\nO=/tmp/probe-out-%s\necho "$0" > $O\n/sbin/mount | grep -i transloc >> $O\nsleep 8\n' "$3" > "$A/Contents/MacOS/run"; chmod +x "$A/Contents/MacOS/run"
  [ -n "$2" ] && xattr -w com.apple.quarantine "$2;$(printf %x $(date +%s));Safari;" "$A"
  xattr -l "$A"
}
for t in "none: " "c3:00c3" "83:0083" "1c3:01c3"; do n=${t%%:*}; f=${t#*:}; d="$HOME/Downloads/p $n"; mkdir -p "$d"; mk "$d" "$f" "$n"; open "$d/Probe App.app" || true; done
sleep 12
for n in none c3 83 1c3; do echo "== $n"; cat /tmp/probe-out-$n || echo "(did not run)"; done
# the original of a translocated one: may it be changed, and does it run in place once the mark is gone?
d="$HOME/Downloads/p c3"; touch "$d/Probe App.app/Contents/x" && echo "original writable"; xattr -d com.apple.quarantine "$d/Probe App.app"; rm -f /tmp/probe-out-c3; sleep 9; open "$d/Probe App.app"; sleep 4; echo "== c3 after the mark is gone"; cat /tmp/probe-out-c3
mv "$d/Probe App.app" "$d/old.app" && echo "moved while mounted"; /sbin/mount | grep -i transloc
