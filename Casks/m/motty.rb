cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.79"
  sha256 arm:   "cebff2e91bf2d0da4dbf46d299bcf85f4dc4db4c8c133160c79a51c045aad0ed",
         intel: "9de0a7fcd07abfb488dd7bb8618915cefc246e91a44f108613f7ef68b19618eb"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
