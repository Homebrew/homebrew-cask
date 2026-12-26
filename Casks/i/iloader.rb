cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.8"
  sha256 arm:          "c01ab13a86bbbb81541a955eb25b685260d8ef08091420957129f77982a4b3da",
         intel:        "c01ab13a86bbbb81541a955eb25b685260d8ef08091420957129f77982a4b3da",
         arm64_linux:  "e0a04bb814705231053094c49798bcc5ef32cdf8cd21ff00d2dd440c1943128a",
         x86_64_linux: "defd8f32c07871890f3cd07e8565b6434e2c5a995283390910763b8279d8cbbe"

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
