cask "iloader" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "iloader-darwin-universal.dmg", linux: "iloader-linux-#{arch}.AppImage"

  version "2.4.9"
  sha256 arm:          "a189853f6fc0817206e702ab84552c7c7641192915df8ddaf2fd4cea50fbe7d1",
         intel:        "a189853f6fc0817206e702ab84552c7c7641192915df8ddaf2fd4cea50fbe7d1",
         arm64_linux:  "e911aa255a6166fe7f01d4869e7ddab6defc9fbe6589c4ad640ee9af84feef46",
         x86_64_linux: "38ba0b4ae3b07f7ddbdcc324b08cde808e43f0087a3c668c1a3b841cf50ac96d"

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
