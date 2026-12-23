cask "openzfs" do
  version "2.4.1p3"

  on_big_sur :or_older do
    arch intel: "Big.Sur-11"

    sha256 "cd616337bd78bd58d22279c77825812423347f827cf2846aac7699c0a96a91e4"

    depends_on arch: :x86_64
  end
  on_monterey do
    arch arm: "Monterey-12-arm64", intel: "Monterey-12"

    sha256 arm:   "d32296288d0e3f446cd33d5fa89c323e13df11d5e93253ec6ffcc44fcf8780a4",
           intel: "9419af1ead08022de4510f6119f01e2d9d050ec4c5ae5a4b6eaee25871bc913a"
  end
  on_ventura do
    arch arm: "Ventura-13-arm64", intel: "Ventura-13"

    sha256 arm:   "2f95c28abb257832b5e32161563082e449028d87410a0adf84ce0be038fb5624",
           intel: "4639d0a8ea8206860097ace6fbff2beb6c928e350781cecbbdf662aeab1f15ed"
  end
  on_sonoma do
    arch arm: "Sonoma-14-arm64", intel: "Sonoma-14"

    sha256 arm:   "7b7c27bdb0ce145f99e24e23bb76e35b6b5e4037402fb22338aaf30a2c349d14",
           intel: "efa2bc69a9c3398dabd9bd790e95363d35f7e833bef20e677d0721fa5bec54be"
  end
  on_sequoia do
    arch arm: "Sequoia-15-arm64", intel: "Sequoia-15"

    sha256 arm:   "ad2a8c7c652b2b6258a9ddd1c95562f6667a70beacb596043a24d4c2c903ab86",
           intel: "aac176c0127ca14ca880c6a4570e658de014d591b6fb3ba9a9ab2db99214bb80"
  end
  on_tahoe do
    arch arm: "Tahoe.26-26-arm64", intel: "Tahoe.26-26"

    sha256 arm:   "d1a703a8fe582378f8459c4ba4b8ed48d6b721703487066d0f90c3e59a1bdf3d",
           intel: "aed31a1a8410818708e2bc5bf221eefc3fd4e295c06047bc21f229496a2282d3"
  end
  on_golden_gate :or_newer do
    arch arm: "GoldenGate-27-arm64"

    sha256 "d69fbbc656d558c7ff9b8d4f9a10205115f061d8c478ec6085891904e6979130"

    depends_on arch: :arm64
  end

  url "https://github.com/openzfsonosx/openzfs-fork/releases/download/zfs-macOS-#{version}/OpenZFSonOsX-#{version}-#{arch}.pkg"
  name "OpenZFS on OS X"
  desc "ZFS driver and utilities"
  homepage "https://openzfsonosx.org/"

  livecheck do
    url :url
    # Tags look like `zfs-macOS-2.4.1p3`: keep the `pN` patch suffix,
    # which the default regex drops.
    regex(/^zfs-macOS[._-]v?(\d+(?:\.\d+)+(?:p\d+)?)$/i)
    strategy :github_latest
  end

  depends_on :macos

  pkg "OpenZFSonOsX-#{version}-#{arch}.pkg"
  bash_completion "/etc/bash_completion.d/zfs"
  bash_completion "/etc/bash_completion.d/zpool"

  postflight_steps do
    set_ownership "/usr/local/zfs"
  end

  uninstall_preflight_steps do
    # Only try to export the pools if zfs module is loaded
    if_path_exists "/dev/zfs" do
      run "/usr/local/zfs/bin/zpool", args: ["export", "-af"], sudo: true
    end
  end

  uninstall launchctl: [
              "org.openzfsonosx.InvariantDisks",
              "org.openzfsonosx.zconfigd",
              "org.openzfsonosx.zed",
              "org.openzfsonosx.zpool-import",
              "org.openzfsonosx.zpool-import-all",
            ],
            pkgutil:   "org.openzfsonosx.zfs"

  zap trash: [
    "~/Library/LaunchDaemons/org.openzfsonosx.InvariantDisks.plist",
    "~/Library/LaunchDaemons/org.openzfsonosx.zconfigd.plist",
    "~/Library/LaunchDaemons/org.openzfsonosx.zed.plist",
    "~/Library/LaunchDaemons/org.openzfsonosx.zpool-import-all.plist",
    "~/Library/LaunchDaemons/org.openzfsonosx.zpool-import.plist",
  ]

  caveats do
    kext
  end
end
