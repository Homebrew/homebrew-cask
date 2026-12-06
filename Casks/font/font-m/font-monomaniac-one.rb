cask "font-monomaniac-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/monomaniacone/MonomaniacOne-Regular.ttf"
  name "Monomaniac One"
  desc "Squarish sans serif typeface for Japanese kana and Latin"
  homepage "https://fonts.google.com/specimen/Monomaniac+One"

  font "MonomaniacOne-Regular.ttf"

  zap :not_required
end
