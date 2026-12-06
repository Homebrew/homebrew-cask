cask "fedistar" do
  url_end = on_system_conditional macos: "universal.dmg", linux: "amd64.AppImage"

  version "1.13.4"
  sha256 arm:          "f0dadba664235e5aa5c85357dc776db8817b143becb2c697d4a99d06e8515266",
         intel:        "f0dadba664235e5aa5c85357dc776db8817b143becb2c697d4a99d06e8515266",
         x86_64_linux: "6a8831af8430c709f54c50f6801f540d04731479f1a643a0d1de49f65b057c12"

  on_macos do
    depends_on macos: :sonoma

    app "fedistar.app"

    zap trash: [
      "~/Library/Application Scripts/*.net.fedistar",
      "~/Library/Application Scripts/net.fedistar",
      "~/Library/Containers/net.fedistar",
      "~/Library/Group Containers/*.net.fedistar",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "fedistar_#{version}_amd64.AppImage", target: "Fedistar.AppImage"

    zap trash: [
      "~/.cache/net.fedistar",
      "~/.local/share/fedistar",
      "~/.local/share/net.fedistar",
    ]
  end

  url "https://github.com/h3poteto/fedistar/releases/download/v#{version}/fedistar_#{version}_#{url_end}"
  name "fedistar"
  desc "Multi-column Mastodon, Pleroma, and Friendica client for desktop"
  homepage "https://fedistar.net/"
end
