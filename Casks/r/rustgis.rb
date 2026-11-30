cask "rustgis" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.9.0"
  sha256 arm:          "768ed7343ee2bc15491b68f5a7a2403e6f678561f1a079ac3d8032d0e9e4f231",
         intel:        "227282cb025bca1ea607bec05b9791ade988b69da647d52b1db0e2ba68552bd5",
         arm64_linux:  "6312bf44891efb0bbb296799dfd891ec17d928bd046cefb1f56e7d98db892f9d",
         x86_64_linux: "10f9f1dfc79fcdbb5bed6c6247a5519f1ce4f13aba2a4486f15000858c2019c8"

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
