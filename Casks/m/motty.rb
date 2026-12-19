cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.94"
  sha256 arm:   "95952578116072e9116d50e66aed281486cfe4fec9be4f6f90c63b6d976a00ad",
         intel: "221322a8de410bcf20671345ca1db3744280249572211e03349a82c4a465a3c8"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
