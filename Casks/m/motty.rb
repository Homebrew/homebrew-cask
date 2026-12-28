cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.12"
  sha256 arm:   "39aa37f856945fdb2f27bccb963d790dbbda3ccaa74ac89b896cf616df716cdd",
         intel: "1c74d232574fe5d648040402e83e7d5f18f9025f63a5f0871197bb13635b00e0"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
