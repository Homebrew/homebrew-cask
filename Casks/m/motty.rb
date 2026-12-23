cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.3"
  sha256 arm:   "88701d336b3c3c9d1fd2af284f68911d934f5213797b8354466b9273b490f602",
         intel: "7149aa14b21508d500e58d622c5af341ea114e0ad5b9564d56d47956014fb325"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
