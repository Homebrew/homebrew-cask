cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.61"
  sha256 arm:   "75ebb943d3aee0972819aae9193fff52774d180c06ce0e30d69936523fd11eef",
         intel: "80c2c001d48d8312b150e277a2d73523a7c9ef3e2608ac739e8c49fa88ae8a99"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
