# Package research notes

Reserved for package experiments and upgrade notes.

## Questions to investigate

- Can `oatmeal-bin-debug` be removed safely? It is an orphan debug package.
- Are `dunst` and `mako` needed at all if Noctalia owns notifications? Removing
  them would reduce duplicate daemons.
- Should `lightdm` be removed now that greetd is the display manager?
- `brightnessctl` is missing but referenced by Hyprland keybinds. Install it or
  change the binds to `ddcutil`/`brightnessctl` alternatives.
- `acpi` is missing but referenced by the fish prompt battery segment.
- Which AUR packages could move to the official repos? `zen-browser-bin` and
  `aseprite` are the likely long-term AUR residents.
- Is `flatpak` + Sober worth keeping alongside Steam?

## Useful commands

```sh
pacman -Qe
pacman -Qm
pacman -Qdt
pacman -Qi <pkg>
pacman -Qo <file>
pacman -Fy && pacman -F <file>
yay -Ss <query>
yay -Si <pkg>
flatpak list --app --columns=application,origin,runtime
```

## Upgrade checklist

1. Read Arch news before a large `pacman -Syu`.
2. Snapshot or back up `/etc` and `~/.config` if a major upgrade is planned.
3. Update official packages, then AUR (`yay -Sua`), then Flatpak.
4. Re-check NVIDIA module rebuilds after kernel updates.
5. Re-run `mkinitcpio -P` if hooks/modules/firmware changed.
