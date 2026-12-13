cask "cap" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "darwin", linux: "linux"

  sha256 arm:          "abec01df9f51b2f92e8385a22bb5c7e2aa3f17d9c144d8a12c1f149d39fe8d10",
         intel:        "d2a213c94af95c96bbbe11a8bea013c9159882c5ea60c32f9179c580b1b48be3",
         x86_64_linux: "be4779d34513d927c6959fbc07d08242cf24df1213dbdc3f5f3c4ecccc48258d"

  on_macos do
    on_arm do
      version "0.7.0,01M9P3CMTHE5H1KYPCR1GTNBZ6"
    end
    on_intel do
      version "0.7.0,01M9P3D9NG13DDMEG918QR22JX"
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
    version "0.7.0,01M9P45SKX2P571ZRMBAVFM55H"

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
