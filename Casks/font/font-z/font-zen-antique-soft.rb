cask "font-zen-antique-soft" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/zenantiquesoft/ZenAntiqueSoft-Regular.ttf"
  name "Zen Antique Soft"
  desc "Transitional serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Zen+Antique+Soft"

  font "ZenAntiqueSoft-Regular.ttf"

  zap :not_required
end
