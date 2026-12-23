cask "font-astloch" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/astloch"
  name "Astloch"
  desc "Blackletter typeface by Dan Rhatigan"
  homepage "https://fonts.google.com/specimen/Astloch"

  font "Astloch-Bold.ttf"
  font "Astloch-Regular.ttf"

  zap :not_required
end
