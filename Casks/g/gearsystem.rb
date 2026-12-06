cask "gearsystem" do
  arch arm: "arm64", intel: "intel"

  version "3.9.27"
  sha256 arm:   "29dfe025c62160ddf8163d6669f8a3636e85054ad92d0d9c83e25baf796b83ce",
         intel: "8a17b0333cf5345652c4b29d93c7ede143d880d2c2d5cd46c88e8e4e0d5d3284"

  url "https://github.com/drhelius/Gearsystem/releases/download/#{version}/Gearsystem-#{version}-desktop-macos-#{arch}.zip"
  name "Gearsystem"
  desc "Sega Master System, Game Gear and SG-1000 emulator"
  homepage "https://github.com/drhelius/Gearsystem"

  depends_on :macos
  container nested: "Gearsystem.app.zip"

  app "Gearsystem.app"

  uninstall quit: "com.drhelius.Gearsystem"

  zap trash: "~/Library/Saved Application State/me.ignaciosanchez.Gearsystem.savedState"
end
