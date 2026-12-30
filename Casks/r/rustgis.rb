cask "rustgis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.14.0"
  sha256 arm:          "bad86d123220d88ab5d1075d823707a05943554d3de226c98714d9c8372c5dd6",
         intel:        "bcb065f36300878e579a72e884c53e92578a436823af5bd151d95f467774e3af",
         arm64_linux:  "52803dd20bbbc9937ed212c45de17562884e7c6f804c815870d3ed0affb93e94",
         x86_64_linux: "fc4c5741b40eb70de20c5491ac91b0269ecf4c316da427fecb9dbdf7ec1ef950"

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
