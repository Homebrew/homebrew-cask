cask "gearboy" do
  arch arm: "arm64", intel: "intel"

  version "3.8.24"
  sha256 arm:   "10324eb27ddaeb98b17c6e0982abc9dd47c5fd3c40ffe9488a989c0289d05108",
         intel: "e7559a2dc2f9037745a163d2e38376433d50ae8fd2e31741b0be96551a9509cf"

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
