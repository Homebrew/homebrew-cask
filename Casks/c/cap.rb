cask "cap" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  sha256 arm:          "54c6df26a20a715d3f94c4ea36531d8b63c668b2db29b463ce89e70c667a1469",
         intel:        "27cb068b5c9eb5d45176e59b9034c8d69113d0817897224b22627c49236ae74f",
         x86_64_linux: "2b98532355571822935eacb0e2d8f355189f65982b0e3d78f3a00f42f9933381"

  on_macos do
    on_arm do
      version "0.7.1,01M9QZT5708FF35KMFS34QKJ8V"
    end
    on_intel do
      version "0.7.1,01M9QZRXEXX05086QARD8YQG5Y"
    end

    depends_on macos: :monterey

    app "Cap.app"

    zap trash: [
      "~/Library/Application Support/cap",
      "~/Library/Application Support/so.cap.desktop",
      "~/Library/Caches/com.cap.desktop",
      "~/Library/Logs/so.cap.desktop",
      "~/Library/Preferences/com.cap.desktop.plist",
      "~/Library/Preferences/so.cap.desktop.plist",
      "~/Library/Saved Application State/com.cap.desktop.savedState",
      "~/Library/WebKit/com.cap.desktop",
    ]
  end
  on_linux do
    version "0.7.1,01M9R0KMF9MWE2RKT0W6CCK4V0"

    depends_on arch: :x86_64

    app_image "Cap_#{version.csv.first}_amd64.AppImage", target: "Cap.AppImage"

    zap trash: [
      "~/.cap",
      "~/.local/share/applications/so.cap.Cap.desktop",
      "~/.local/share/Cap",
      "~/.local/share/so.cap.desktop",
    ]
  end

  url "https://cdn.crabnebula.app/asset/#{version.csv.second}"
  name "Cap"
  desc "Screen recording software"
  homepage "https://cap.so/"

  livecheck do
    url "https://cdn.crabnebula.app/update/cap/cap/#{os}-#{arch}/0.0.0"
    regex(%r{/asset/([^?/]+)}i)
    strategy :json do |json, regex|
      asset_id = json["url"]&.[](regex, 1)
      version = json["version"]
      next if asset_id.blank? || version.blank?

      "#{version},#{asset_id}"
    end
  end

  auto_updates true
end
