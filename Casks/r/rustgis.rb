cask "rustgis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:          "bc33215888ac11aa030889678a6553030dd1d1ee666a809d8068a658feff7878",
         intel:        "44c8bcd738b0099744d5c1ab6fb7f9830bb55aef1142eb464bce15098922b73e",
         arm64_linux:  "6aa4f46a7f1df6815c89585940ed9b7537fa0446a6ca9c7d32b3adc2613f6daa",
         x86_64_linux: "c8aeb0911ee9194bdb225eb499c74c921f6a20a451973b5231179616239e1e0e"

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
