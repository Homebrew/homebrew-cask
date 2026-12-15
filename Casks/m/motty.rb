cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.82"
  sha256 arm:   "02e8d0e7bacef4e1ac87206acbcfad2008b68a7cb48afa0dcfdcf34ae1f3b8d8",
         intel: "81be7e91a0e554524ba35308e00779272b3429907a01e9c0791e4705cd6d7c51"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
