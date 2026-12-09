cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.71"
  sha256 arm:   "5127cd1ca1e39a26c8af667db880d3ebffa02b5a4a8307ef7918e79b0d07d549",
         intel: "18eb3945f2d953e24a59a39d24700d3bb418f4f81b6b1dc34d16bb0ce4ef939b"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
