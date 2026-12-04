#!/bin/sh
#
# A stand-in for a GOG installer: installs "Fake Game" into GOG Games/ with a
# start.sh that writes "launched" into the folder it was installed from.

mkdir -p "GOG Games/Fake Game"
cat > "GOG Games/Fake Game/start.sh" <<START
#!/bin/sh
echo launched >> "$PWD/launched"
START
chmod +x "GOG Games/Fake Game/start.sh"
echo installed >> installed
