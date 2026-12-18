cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.92"
  sha256 arm:   "62f3597ab9b6d4f16262592cbb30e44e9300cc0f866017d28265bc444e4a63ba",
         intel: "5ade8562bdd3eebf08fc5c6b692218d587b53282b7992aab2c9ce7adc95b42d9"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
