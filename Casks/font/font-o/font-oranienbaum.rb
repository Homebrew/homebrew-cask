cask "font-oranienbaum" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/oranienbaum/Oranienbaum-Regular.ttf"
  name "Oranienbaum"
  desc "Modern-face serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Oranienbaum"

  font "Oranienbaum-Regular.ttf"

  zap :not_required
end
