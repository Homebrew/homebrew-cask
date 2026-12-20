cask "plugdata" do
  version "0.9.4"
  sha256 "00b5127cbe56b479d49adf5039d1a0edac081c153635529749220723496034d9"

  url "https://github.com/plugdata-team/plugdata/releases/download/v#{version}/plugdata-macOS-Universal.pkg"
  name "PlugData"
  desc "Plugin wrapper for PureData"
  homepage "https://plugdata.org/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  conflicts_with cask: "plugdata@nightly"
  depends_on :macos

  pkg "plugdata-macOS-Universal.pkg"

  uninstall pkgutil: [
              "com.plugdata.app.pkg.plugdata",
              "com.plugdata.au.pkg.plugdata",
              "com.plugdata.clap.pkg.plugdata",
              "com.plugdata.lv2.pkg.plugdata",
              "com.plugdata.sharedlibs.pkg.plugdata",
              "com.plugdata.vst3.pkg.plugdata",
            ],
            delete:  "/Applications/plugdata.app"

  zap trash: [
    "~/Library/Application Support/PlugData.settings",
    "~/Library/Caches/com.PlugData.PlugDataStandalone",
    "~/Library/Caches/PlugData",
    "~/Library/HTTPStorages/com.PlugData.PlugDataStandalone",
    "~/Library/PlugData",
    "~/Library/Preferences/com.PlugData.PlugDataStandalone.plist",
  ]
end
