cask "rustgis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.13.0"
  sha256 arm:          "375c9bc4ea18446db30a1805bfb96a333d08f18f59a38417727e39dc0e45a337",
         intel:        "b6634be6140a5bb674446510954d949c2d5a5140f2db9329ff7aa07cd63a4972",
         arm64_linux:  "498b22eb5a6fa9a7ca01f818f74111181e8f91ce74a12a61b7da36c37ae275f1",
         x86_64_linux: "4fb600bb90fa0712d8347bbcbeb2757955b9da7864ca43460d848c409eff9400"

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
