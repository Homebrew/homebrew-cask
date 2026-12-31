cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.23"
  sha256 arm:   "9e1d6815244749b3d98797278f01ce164ac1dc3070a9a1089af99413fee22c36",
         intel: "37d0c91725877adb363dc34107cc93c0e6e94ab6f2dd276bf0ead84109c276be"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
