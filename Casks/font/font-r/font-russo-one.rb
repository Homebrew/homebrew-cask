cask "font-russo-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/russoone/RussoOne-Regular.ttf"
  name "Russo One"
  desc "Squarish sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Russo+One"

  font "RussoOne-Regular.ttf"

  zap :not_required
end
