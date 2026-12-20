cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.96"
  sha256 arm:   "47a5535478ca34f1795f938358e0f7a2726f2aaeb68a14b0deb9abbb089e9787",
         intel: "89d5b743dc04f874e4363cac830a0f748324076d89a906abef390c62c70a7ef4"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
