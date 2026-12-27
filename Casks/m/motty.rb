cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.11"
  sha256 arm:   "8a64c76b243911099761d2988841ac4db4812d84281facd6ad1e5c4b411c2004",
         intel: "a5fa63f3b3aa12e2cea16ac632e4567a5e7b5939fd06ff301a0e553bbf2ab37b"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
