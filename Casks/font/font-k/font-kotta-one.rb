cask "font-kotta-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kottaone/KottaOne-Regular.ttf"
  name "Kotta One"
  desc "Serif typeface by Ania Kruk"
  homepage "https://fonts.google.com/specimen/Kotta+One"

  font "KottaOne-Regular.ttf"

  zap :not_required
end
