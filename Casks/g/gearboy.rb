cask "gearboy" do
  arch arm: "arm64", intel: "intel"

  version "3.8.23"
  sha256 arm:   "1a06b499a70c5e2a7da59b05c9ee470de1721aca21c5bc09397ce98d3d9c1955",
         intel: "fe12fc0582ea1b8c32d9d3a95c3964ac5b255e6cfbe990e83e78308dd7dc7fa1"

  url "https://github.com/drhelius/Gearboy/releases/download/#{version}/Gearboy-#{version}-desktop-macos-#{arch}.zip"
  name "Gearboy"
  desc "Game Boy and Game Boy Color emulator"
  homepage "https://github.com/drhelius/Gearboy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos
  container nested: "Gearboy.app.zip"

  app "Gearboy.app"

  uninstall quit: "com.drhelius.Gearboy"

  zap trash: "~/Library/Saved Application State/me.ignaciosanchez.Gearboy.savedState"
end
