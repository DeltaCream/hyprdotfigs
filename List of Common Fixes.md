Problem:
On an Acer Nitro V with an AD107 High Definition Audio Controller, and Alder Lake PCH-P High Definition Audio Controller, on Hyprland, the sound on headphones after restart become all muffled unless the headphones are manually disconnected and reconnected again.

Fix:
At /etc/modprobe.d/alc287-fix.conf, put this:

```conf
options snd-hda-intel model=alc295-acer,dell-headset-multi
```

Problem:
Screenshare is not working on Discord/Vesktop/Equibop on Linux, it includes both watching others sharing their screen (the screen hangs and freezes but interaction is still possible, screen contents are just not rendered properly), and it also includes not being able to share one's own screen.

Fix: Use `--ozone-platform=x11` as a launch flag or add that exact flag on ${XDG_CONFIG_HOME}/equibop_flags.conf (which is commonly ~/.config/equibop_flags.conf), it makes Equibop use XWayland instead of native Wayland. It probably works because I'm using a laptop with a hybrid GPU (Intel integrated GPU or iGPU with an Nvidia discrete GPU or dGPU)o

Problem: Microphone keeps lowering when Discord is active

Solution: See https://wiki.archlinux.org/title/Discord#Microphone_volume_keeps_lowering_when_Discord_is_active_using_Wireplumber

~/.config/pipewire/pipewire-pulse.conf.d/99-stop-microphone-auto-adjust.conf

```conf
pulse.rules = [
  {
    matches = [
            { application.process.binary = "Discord" }
    ]
    actions = { quirks = [
      block-source-volume
      block-sink-volume
    ]}
  }
]
```

Modified Solution:
Same file name, different contents, now includes Equibop:

```conf
pulse.rules = [
  {
    matches = [
            { application.process.binary = "Discord" }
            { application.name = "equibop" }
    ]
    actions = { quirks = [
      block-source-volume
      block-sink-volume
    ]}
  }
]
```
