cask "rustgis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.10.0"
  sha256 arm:          "2fa685b7bcebfad66910d9d6a9312bae802c1bd30099929c2f2e6dfb1d7477be",
         intel:        "bbd8299782c92a0e332923950646fea3ed8c35e29fd7aa9409792fb5e722727b",
         arm64_linux:  "f8604e85391d25671dfa37ef1e3582dd0ddc56a47bdc729622dd6bf25ded9d9e",
         x86_64_linux: "a20a54e7f769ff906c60d41b45f0393c1805256659b466df4eda4a020f34ea4a"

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
