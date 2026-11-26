# dendriticWillowispll
Willowispll's flake-based NixOS/finix configurations for personal devices.

## this repository uses:
- flakes
- dendritic pattern
- wrappers for dotfile management
- custom `lib.nix` with helpers for:
  - switching between NixOS and finix

## repository structure
```sh
[willowispll@ebrietas:~/dendriticWillowispll]$ tree -d
.
├── hjemOld
├── hosts
│   ├── ebrietas
│   │   ├── features
│   │   ├── programs
│   │   ├── services
│   │   └── system
│   └── micolash
│       ├── features
│       ├── programs
│       ├── services
│       └── system
├── options
├── overlays
└── packages

16 directories

[willowispll@ebrietas:~/dendriticWillowispll]$ 
```

## hosts
| host     | os    | init  | wm   | bootloader | description       |
|----------|-------|-------|------|------------|-------------------|
| ebrietas | finix | finit | niri | limine     | main device       |
| micolash | finix | finit | niri | limine     | laptop            |

> all host names are inspired by [bloodborne](https://en.wikipedia.org/wiki/Bloodborne).
