cask "tnas-pc" do
  arch arm: "arm64", intel: "amd64"
  folder = on_arch_conditional arm: "arm", intel: "X86"

  version "5.2.570"
  sha256 arm:   "5a70a1c470291dafcf82ef12913fb51b04d21f5fb8e284c70bd5087d75720791",
         intel: "2895e40fa0d1079c1d5b72ae7170f98e2862ee9bd9e015b316fc70a192414e24"

  url "https://download3.terra-master.com/Apps/TNAS%20PC/macOS/#{folder}/TNAS%20PC-#{arch}-#{version}.pkg"
  name "TNAS PC"
  desc "Desktop client for TerraMaster TNAS network storage devices"
  homepage "https://help.terra-master.com/docs/TOS7/application/tnas-pc"

  livecheck do
    url "https://help.terra-master.com/v2/api/download/packages?product=F4-425+Pro&lang=en-us"
    regex(/TNAS(?:%20|\s)PC[._-]#{arch}[._-]v?(\d+(?:\.\d+)+)\.pkg/i)
  end

  depends_on :macos

  pkg "TNAS PC-#{arch}-#{version}.pkg"

  uninstall launchctl: [
              "com.terra-master.online2.uninstall",
              "com.terra-master.online2.vtunc",
            ],
            quit:      "com.terramaster.tnaspc*",
            pkgutil:   "com.terramaster.tnaspc*",
            delete:    [
              "/usr/local/bin/twmonline2uninstall.sh",
              "/usr/local/bin/twmonline2vtunc",
            ]

  zap trash: [
    "~/Library/Application Scripts/com.terramaster.tnaspc#{version.major}.native.NativeHelperHost.NativeHelperProvider",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.terramaster.tnaspc*.sfl*",
    "~/Library/Application Support/TerraSync",
    "~/Library/Application Support/TNAS PC",
    "~/Library/Containers/com.terramaster.tnaspc#{version.major}.native.NativeHelperHost.NativeHelperProvider",
    "~/Library/Preferences/com.terramaster.tnaspc*.plist",
  ]
end
