# dendriticWillowispll
willowispll's flake-based NixOS/finix configurations for personal devices.

## repository structure
```sh
[willowispll@ebrietas:~/dendriticWillowispll]$ tree -d
.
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

[willowispll@ebrietas:~/dendriticWillowispll]$ 
```

## hosts
| host     | os    | init  | wm   | description       |
|----------|-------|-------|------|-------------------|
| ebrietas | finix | finit | niri | main device       |
| micolash | finix | finit | niri | laptop            |

> all hostnames are inspired by [bloodborne](https://en.wikipedia.org/wiki/Bloodborne).
