cask "motty" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.6"
  sha256 arm:   "fd0a982713a065506e67463190f8fbe553e53599fcad009d6d04efae57843c72",
         intel: "8bb97b10659fc7771cef810cee71c3634b94a7532c1d06c2f62871b515c8385b"

  url "https://github.com/t8y2/motty/releases/download/v#{version}/motty-#{version}-darwin-#{arch}.dmg"
  name "Motty"
  desc "SSH and SFTP client"
  homepage "https://motty.page/"

  auto_updates true
  depends_on macos: :monterey

  app "Motty.app"

  zap trash: "~/Library/Application Support/motty"
end
