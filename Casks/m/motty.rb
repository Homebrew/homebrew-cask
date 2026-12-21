cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.99"
  sha256 arm:   "cfeb3140c6b088bc5d4616e06d2dadda3e8424a8411597323259fbd7456e5e45",
         intel: "4c499a6a20444173313498c73db8ef95c8f0869826087deb6d38be31b53ef561"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
