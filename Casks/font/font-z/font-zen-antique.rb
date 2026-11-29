cask "font-zen-antique" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zenantique/ZenAntique-Regular.ttf"
  name "Zen Antique"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Zen+Antique"

  font "ZenAntique-Regular.ttf"

  zap :not_required
end
