cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.57"
  sha256 arm:   "cb0e421356aa73013592796af673f9c28a6ac613983be7494a1e39340b8127ac",
         intel: "644cf62f5bbf5be92f8d8ca169bf39b8d4169456b3573743b73c82942c370614"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
