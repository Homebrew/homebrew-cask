cask "font-bona-nova" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bonanova"
  name "Bona Nova"
  desc "Venetian serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Bona+Nova"

  font "BonaNova-Bold.ttf"
  font "BonaNova-Italic.ttf"
  font "BonaNova-Regular.ttf"

  zap :not_required
end
