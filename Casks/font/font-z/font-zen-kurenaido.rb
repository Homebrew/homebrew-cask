cask "font-zen-kurenaido" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zenkurenaido/ZenKurenaido-Regular.ttf"
  name "Zen Kurenaido"
  desc "Rounded sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Zen+Kurenaido"

  font "ZenKurenaido-Regular.ttf"

  zap :not_required
end
