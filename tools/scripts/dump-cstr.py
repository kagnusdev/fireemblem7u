#!/usr/bin/env python3

import sys

rom = "baserom.gba"

def read_cstring(rom_data, off):
    array = bytearray(b'')

    while True:
        byte = rom_data[off]

        if byte == 0:
            break

        array.append(byte)
        off += 1

    return array.decode("utf-8")

def main(args):
    try:
        start = eval(args[1])
    except IndexError:
        sys.exit(f"Usage: {args[0]} START")
    off = start & 0x01FFFFFF
    with open(rom, 'rb') as f:
        rom_data = f.read()
        print(f"\"{read_cstring(rom_data, off)}\"")



if __name__ == '__main__':
    main(sys.argv)
