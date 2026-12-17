cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.90"
  sha256 arm:   "6f1b6e7c26923dfd4d8ca1ea14d76051839500cdf3ab685ae3369c546d93dd43",
         intel: "a8f71995df243cbc5db0ddf9fc67242d0604b3b1fda010ed5b0d7b4f21652a12"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
