cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.98"
  sha256 arm:   "583a6ecd103cf7cd55aaf4267a0c637a6c21a5d5b2ed719d94256415a3d1d980",
         intel: "f01c61fe63daf43ac4e9ce03c7a1a7278d4db6a2c12367061ab5f7e9fcad15be"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
