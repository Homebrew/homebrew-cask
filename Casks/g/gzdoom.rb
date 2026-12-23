cask "gzdoom" do
  version "4.14.2"
  sha256 "0f2e638574ce2a2b5adec3613cf3fc1c66f63468019d412bb8dc8787ee78fb05"

  release_version = version.csv.second || version.csv.first
  url "https://github.com/ZDoom/gzdoom/releases/download/g#{release_version}/gzdoom-#{version.csv.first.dots_to_hyphens}-macOS.zip"
  name "GZDoom"
  desc "Adds an OpenGL renderer to the ZDoom source port"
  homepage "https://github.com/ZDoom/gzdoom"

  deprecate! date: "2026-12-16", because: :discontinued

  depends_on :macos

  app "GZDoom.app"

  uninstall quit: "org.drdteam.gzdoom"

  zap trash: "~/Library/Preferences/gzdoom.ini"
end
