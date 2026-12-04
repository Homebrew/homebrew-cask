cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.59"
  sha256 arm:   "dcbc9bd6e507ec69cf3df856605fbff7d527f26c33aa288dac8dda3f2f580929",
         intel: "bd5acbeefe38ea71cafd5c1bb00147b1ed3965a1ff485bf08dd5e3b29d0c3e6a"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
