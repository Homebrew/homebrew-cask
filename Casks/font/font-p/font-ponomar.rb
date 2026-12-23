cask "font-ponomar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ponomar/Ponomar-Regular.ttf"
  name "Ponomar"
  desc "Display typeface for Cyrillic and Latin"
  homepage "https://fonts.google.com/specimen/Ponomar"

  font "Ponomar-Regular.ttf"

  zap :not_required
end
