cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.4"
  sha256 arm:   "1d1c126df98e20cce43cd7883684e7d450d39f9f1aaa5016b4f303929684d41a",
         intel: "471f733a5929ab2f4de3b28e31f615cf645e59382f45065ecb1439821b7f5c8a"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
