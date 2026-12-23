cask "filebot" do
  arch arm: "arm64", intel: "x64"

  version "5.3.1"
  sha256 arm:   "ad9fa43a0f21b4616e3614b5fd769626eb8df1a3d2787bf7b931e826ca2b5dec",
         intel: "0b53abc6c89c7a24e5fc767f2d4d880d9bf2ad4a6ed6733ca5a611d35061a08a"

  url "https://get.filebot.net/filebot/FileBot_#{version}/FileBot_#{version}_#{arch}.pkg"
  name "FileBot"
  desc "Tool for organising and renaming movies, TV shows, anime or music"
  homepage "https://www.filebot.net/"

  livecheck do
    url "https://www.filebot.net/download.html"
    regex(/href=.*?FileBot[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.pkg/i)
  end

  depends_on :macos

  pkg "FileBot_#{version}_#{arch}.pkg"
  bash_completion "#{appdir}/FileBot.app/Contents/Resources/bash_completion.d/filebot_completion", target: "filebot"

  uninstall pkgutil: "net.filebot.FileBot.pkg",
            delete:  "/Applications/FileBot.app"

  zap trash: [
    "~/Library/Application Scripts/net.filebot.FileBot",
    "~/Library/Containers/net.filebot.FileBot",
    "~/Library/Preferences/net.filebot.FileBot.app.plist",
    "~/Library/Preferences/net.filebot.ui.plist",
    "~/Library/Saved Application State/net.filebot.FileBot.app.savedState",
    "~/Library/Saved Application State/net.filebot.FileBot.savedState",
  ]
end
