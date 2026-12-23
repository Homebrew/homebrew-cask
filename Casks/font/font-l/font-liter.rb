cask "font-liter" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/liter/Liter-Regular.ttf"
  name "Liter"
  desc "Grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Liter"

  font "Liter-Regular.ttf"

  zap :not_required
end
