cask "rustgis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:          "c457f3f75236c543ff71f38e6f98d19eede7e13a7bcdf5f51c4789a742a7a3df",
         intel:        "fae50d396c29d9dd53357d11c2a57cfa029cc954b64a07846a9e7cd0fbdefbfd",
         arm64_linux:  "7b0a6e8b35b6ee83d9144b47e03b4f71dd8677dced586445beadd5c5d75511dd",
         x86_64_linux: "b38f9d9c14cf50bdd02af643b4b33b2858c9e7f0860ef091e903194c117d4b07"

  on_macos do
    url "https://github.com/opengeos/RustGIS/releases/download/v#{version}/RustGIS-#{version}-macos-#{arch}.dmg"

    app "RustGIS.app"

    zap trash: [
      "~/Library/Application Support/RustGIS",
      "~/Library/Caches/RustGIS",
      "~/Library/Saved Application State/org.rustgis.RustGIS.savedState",
    ]
  end
  on_linux do
    url "https://github.com/opengeos/RustGIS/releases/download/v#{version}/RustGIS-#{version}-linux-#{arch}.AppImage"

    app_image "RustGIS-#{version}-linux-#{arch}.AppImage", target: "RustGIS.AppImage"

    zap trash: [
      "~/.cache/rustgis",
      "~/.config/rustgis",
      "~/.local/share/rustgis",
    ]
  end

  name "RustGIS"
  desc "GIS platform"
  homepage "https://rustgis.app/"
end
