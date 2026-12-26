cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.6"
  sha256 arm:          "627c616deb4977e37336094e1616dc211a10ade434173d00c1330e3fc18b43d3",
         intel:        "627c616deb4977e37336094e1616dc211a10ade434173d00c1330e3fc18b43d3",
         arm64_linux:  "293749310a8774cec004580af1f35f480fb309d06beeae94f5031c7ea9eb9fa0",
         x86_64_linux: "b891fdf177c88c1f724f32a0ca8d3aa66c0bf511b7e422fa512fc68e0c4bbe46"

  on_macos do
    auto_updates true

    app "iloader.app"

    zap trash: [
      "~/Library/Application Support/me.nabdev.iloader",
      "~/Library/Caches/me.nabdev.iloader",
      "~/Library/WebKit/me.nabdev.iloader",
    ]
  end
  on_linux do
    app_image "iloader-linux-#{arch}.AppImage", target: "iloader.AppImage"

    zap trash: "~/.local/share/me.nabdev.iloader"
  end

  url "https://github.com/nab138/iloader/releases/download/v#{version}/#{os}"
  name "iloader"
  desc "iOS Sideloading Companion"
  homepage "https://iloader.app/"
end
