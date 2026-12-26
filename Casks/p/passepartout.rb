cask "passepartout" do
  arch arm: "arm64", intel: "x86_64"

  version "3.12.12"
  sha256 arm:   "9246e6ead5a619eb21482ad380d959a7eaf8e6231cce110159df54df96cf0a41",
         intel: "bbf17e2d57a1814172ecc05eb3c22c29b2a3f827b8cec372ed90b41f25b8ebad"

  url "https://github.com/partout-io/passepartout/releases/download/v#{version}/Passepartout.#{arch}.dmg"
  name "Passepartout"
  desc "OpenVPN and WireGuard client"
  homepage "https://partout.io/passepartout/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Passepartout.app"

  uninstall quit: "com.algoritmico.mac.Passepartout"

  zap trash: [
    "~/Library/Application Scripts/com.algoritmico.mac.Passepartout",
    "~/Library/Application Scripts/DTDYD63ZX9.group.com.algoritmico.Passepartout",
    "~/Library/Containers/com.algoritmico.mac.Passepartout",
    "~/Library/Group Containers/DTDYD63ZX9.group.com.algoritmico.Passepartout",
  ]
end
