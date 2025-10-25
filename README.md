# Theos Legacy for iOS 5

This project is a modified version of the **Theos** build system, specifically adapted to enable cross-compilation of applications and tools for **iOS 5.x** on a modern Linux environment.

The primary motivation was to revive the capability of targeting older iOS devices, like the first-generation iPad, by using a modern Clang/LLVM toolchain instead of relying on obsolete and hard-to-compile legacy tools.

## Key Features

*   **iOS 5.x Compatibility:** The makefiles and tool configurations have been patched to work with the iOS 5.1 SDK.
*   **Modern Toolchain:** Relies on a modern `clang` compiler and `cctools-port` (assembler/linker) that can run on current Linux distributions.
*   **ARMv7 Target:** Capable of producing `armv7` Mach-O binaries, compatible with devices like the iPad 1 (A4 CPU).
*   **Example Project:** Includes a test project (`VideoToolboxTest`) demonstrating the compilation of a command-line tool that links against private frameworks (`VideoToolbox`).

## Getting Started

### 1. Toolchain Setup

To use this modified Theos, you must first set up a specific cross-compilation toolchain on your Linux machine. This involves installing a compatible version of Clang, the `cctools-port`, and the iOS 5.1 SDK.

A complete step-by-step guide is available in the documentation:
*   **[iOS 5.x Toolchain Setup Guide](./docs/iOS5_Toolchain_Setup.md)**

### 2. Using Theos

Once your toolchain is configured, you can use this framework just like the standard Theos to build your iOS projects.

## Example: `VideoToolboxTest`

This repository includes a sample project located in the `VideoToolboxTest/` directory. The goal of this project was to test the toolchain's ability to compile and link a tool that uses the private `VideoToolbox` framework on iOS 5.

For a detailed explanation of the decoding process and how `VideoToolbox` is intended to be used, please refer to the guide below:
*   **[VideoToolbox Decoding Process Guide](./docs/VideoToolbox_Decoding_Process.md)**

## Development and Debugging History

This version of Theos is the result of a significant debugging effort to overcome numerous compilation and linking challenges. The detailed log of errors, discoveries, and solutions has been preserved for reference.

This document is highly technical and recommended for those interested in the internals of iOS toolchains and the Theos build system.
*   **[Compilation Fix Log](./docs/COMPILATION_LOG.md)**
