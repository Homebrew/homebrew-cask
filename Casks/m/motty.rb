cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.69"
  sha256 arm:   "783fbbd6b3cbaccaf331910a650573d66e7bdc6f2c437dd7c2decae3e3be7fb8",
         intel: "bcae2398a7e337236e84216ce35d841a51ecf862a6f6112ce7e0b28300813d92"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
