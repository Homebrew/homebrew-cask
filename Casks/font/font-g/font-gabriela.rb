cask "font-gabriela" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gabriela/Gabriela-Regular.ttf"
  name "Gabriela"
  desc "Old-style serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Gabriela"

  font "Gabriela-Regular.ttf"

  zap :not_required
end
