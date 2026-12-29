cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.18"
  sha256 arm:   "74a7001383506b647f70119a9e6d5d73ce88e696ae20c75a7a7140c86b2793f2",
         intel: "e3e1a29623fd7b7e5019a9ce96223387e7d6a52c9e04f9ec9d573e2614ff2b44"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
