# Ariel-OS Devenv.nix

This repository is a template to set up a development enviroment for `Ariel-OS` on an `Espressif ESP32 C3 Devkit` with `devenv.nix`.

This is a work in progress. Setup, building, flashing, and running works for the demo project. It might have slightly more tooling than necessary, but for now I am just happy that it works.

## How to use

1. Install `nix` and `devenv`.
2. Place the devenv.nix and the devenv.yaml in your project directory.
3. Run `devenv shell`
4. Create a new project from the starter template with `cargo generate --git https://github.com/ariel-os/ariel-os-template --name first-project`
5. Go into the generated directory `cd first-project/`
6. Connect your board to your device via USB.
7. Run `laze build -b <your-board-name> run` (board name like `espressif-esp32-c3-devkit-rust-1`). Make sure that your OS user is allowed to connect to the USB and is in the `dialout` group.

## License

MIT or Apache 2.0 at your choice. All contributed code is assumed to be published under these licenses unless explicitly stated otherwise.
