cask "font-fanwood-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/fanwoodtext"
  name "Fanwood Text"
  desc "Transitional serif typeface by Barry Schwartz"
  homepage "https://fonts.google.com/specimen/Fanwood+Text"

  font "FanwoodText-Italic.ttf"
  font "FanwoodText-Regular.ttf"

  zap :not_required
end
