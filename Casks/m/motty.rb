cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.16"
  sha256 arm:   "0a69f062f85091de31eda45f8e3f97e4e9f08d6e34131ad6afc9f44119159d3d",
         intel: "8e853adc0c4c303b3115b038ffca8487e28f06e4fa9305509ef9874f71e009a9"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
