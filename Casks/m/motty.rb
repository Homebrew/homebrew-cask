cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.15"
  sha256 arm:   "8d32307d8df2ec077edcb7536f1e20c7c4d73f29e606e300e735067b1fb14a83",
         intel: "e9c5243be1ceb1db12c91681bef6cf8d2b5bee5db4a030f0a1d1998e1cc41bec"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
