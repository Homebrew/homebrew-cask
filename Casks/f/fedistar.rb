cask "fedistar" do
  url_end = on_system_conditional macos: "universal.dmg", linux: "amd64.AppImage"

  version "1.13.5"
  sha256 arm:          "9f5a433b076144995772750cc4c7559fbf44e83dd38390c1b50ac636ee1932ac",
         intel:        "9f5a433b076144995772750cc4c7559fbf44e83dd38390c1b50ac636ee1932ac",
         x86_64_linux: "7334355e253662cfc8fa9d3d78b151d007a209a1103d07e27674eaaacf442480"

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
