cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.7"
  sha256 arm:   "799f4a8f5c5c9e0178311e1f9870bf17e99d2de61705330187f5221d18c7ec6f",
         intel: "6c38a723827d506cf4454b382ac46407db17cc631a0bd8dae93d59020f719364"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
