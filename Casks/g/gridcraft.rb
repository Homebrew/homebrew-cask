cask "gridcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.20.0"
  sha256 arm:          "219bb77ca8dcd1a32d05db241c3ffef5dcfa263740c53dbdd44a235e4c59a098",
         intel:        "219bb77ca8dcd1a32d05db241c3ffef5dcfa263740c53dbdd44a235e4c59a098",
         arm64_linux:  "28444fb0f0ab3bc6e511abf53e15d38f442c53f1f77c740ea2d7c012deec34af",
         x86_64_linux: "1dbbf8f11a7a3af6dff2b7d094107a26e2ff2a5014d5fb9a9553707c0f1d2235"

  on_macos do
    app "GridCraft.app"

    zap trash: [
      "~/Library/Application Support/GridCraft",
      "~/Library/Preferences/ai.storyteller.gridcraft.plist",
    ]
  end
  on_linux do
    app_image "gridcraft-#{version}-linux-#{arch}.AppImage", target: "GridCraft.AppImage"

    zap trash: "~/.config/gridcraft"
  end

  url "https://github.com/storytold/gridcraft/releases/download/v#{version}/gridcraft-#{version}-#{url_end}"
  name "GridCraft"
  desc "Spreadsheet editor"
  homepage "https://github.com/storytold/gridcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
