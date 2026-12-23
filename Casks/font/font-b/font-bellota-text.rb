cask "font-bellota-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bellotatext"
  name "Bellota Text"
  desc "Humanist sans serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Bellota+Text"

  font "BellotaText-Bold.ttf"
  font "BellotaText-BoldItalic.ttf"
  font "BellotaText-Italic.ttf"
  font "BellotaText-Light.ttf"
  font "BellotaText-LightItalic.ttf"
  font "BellotaText-Regular.ttf"

  zap :not_required
end
