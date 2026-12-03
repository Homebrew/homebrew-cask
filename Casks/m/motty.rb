cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.58"
  sha256 arm:   "a7a3a1832f4ccdbd2f5cf6cb2cbc8218a5a17771df2ca042607a7e9a39a59114",
         intel: "8744cae3cb0cd180be36a40f9016bda07fb3678c4c666d192626f20c6a9381ce"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
