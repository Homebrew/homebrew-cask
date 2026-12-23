cask "font-braah-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/braahone/BraahOne-Regular.ttf"
  name "Braah One"
  desc "Display typeface for Gurmukhi and Latin"
  homepage "https://fonts.google.com/specimen/Braah+One"

  font "BraahOne-Regular.ttf"

  zap :not_required
end
