cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.24"
  sha256 arm:   "0d6c21cb6cfacb3772b649848834af0264ede618b8f20fd2dc032c495f9a928c",
         intel: "a3f71e5afe304c07421c515407845b8c575854aed4ade3544a270f20492ff9fb"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
