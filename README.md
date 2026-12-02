# libnfc Homebrew tap

Install the [v1.8.1 fork](https://github.com/krisxia0506/libnfc/releases/tag/v1.8.1) of libnfc. That tag is libnfc 1.8.0 plus the PN532 / CH340 fixes. It is not an [nfc-tools](https://github.com/nfc-tools/libnfc) release.

The library stays under the LGPL-3.0-or-later terms in its `COPYING` file. This tap builds that published source. It does not replace the source notices.

```sh
brew tap krisxia0506/libnfc
brew trust --formula krisxia0506/libnfc/libnfc
brew uninstall --ignore-dependencies libnfc
brew install krisxia0506/libnfc/libnfc
```

`brew trust` is required by current Homebrew before it will load a third-party formula. `brew install libnfc` without the tap name installs the official 1.8.0 formula from homebrew-core. Use the full name above.

On macOS, a PN532 on a CH340 adapter is `/dev/cu.usbserial-*`. If the reader is not found, set it in `$(brew --prefix)/etc/nfc/libnfc.conf`:

```
allow_intrusive_scan = true
device.name = "PN532"
device.connstring = "pn532_uart:/dev/cu.usbserial-XXXX"
```

Use the `cu` device, not `tty`.
