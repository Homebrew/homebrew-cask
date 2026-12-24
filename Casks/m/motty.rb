cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.5"
  sha256 arm:   "eb3a6e4e48dc3af7c166bd035abfb5906bf63361810c6e5415ec00a71aa80edf",
         intel: "15cf5ac7607da35595096c1a36d1c21158ddd9d309a119188b374256733da40d"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
