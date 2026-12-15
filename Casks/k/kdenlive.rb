cask "kdenlive" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macOS", linux: "linux"
  file_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "26.12.0"
  sha256 arm:          "cce81689424ecc5a8b70ba442d4c8bdb7e7842724f3675dd4b7ec690fa860b65",
         intel:        "914bca6397b898dd7eec632bc7be4e55bf8dcfdaf754a84f269c114a3c5b82cc",
         x86_64_linux: "a0efae4698e10fff8dbbeba62c233ef0a401274ead6f66d09a205a014d32ae94"

  version_suffix = "-#{version.csv.second}" if version.csv.second
  on_macos do
    depends_on macos: :ventura

    app "kdenlive.app"

    zap trash: [
      "~/Library/Application Support/kdenlive",
      "~/Library/Caches/kdenlive",
      "~/Library/Preferences/kdenlive-layoutsrc",
      "~/Library/Preferences/kdenliverc",
      "~/Library/Preferences/org.kde.Kdenlive.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "kdenlive-#{version.csv.first}#{version_suffix}-#{arch}.AppImage",
              target: "Kdenlive.AppImage"

    zap trash: [
      "~/.cache/audioCache.kcache",
      "~/.cache/kdenlive",
      "~/.config/kdenlive-appimagerc",
      "~/.local/share/kdenlive",
      "~/.local/share/knewstuff3/kdenlive_*.knsregistry",
      "~/.local/share/kxmlgui5/kdenlive",
      "~/.local/state/kdenlivestaterc",
    ]
  end

  url "https://cdn.download.kde.org/stable/kdenlive/#{version.csv.first.major_minor}/#{os}/kdenlive-#{version.csv.first}#{version_suffix}-#{arch}.#{file_ext}"
  name "Kdenlive"
  desc "Free and Open Source Video Editor"
  homepage "https://kdenlive.org/"

  livecheck do
    url "https://kdenlive.org/download/"
    regex(/href=.*?kdenlive[._-]v?(\d+(?:[.-]\d+)+)(?:[._-]([A-Z]?))?[._-]#{arch}\.#{file_ext}/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match.values_at(0, 1).compact.join(",") }
    end
  end
end
