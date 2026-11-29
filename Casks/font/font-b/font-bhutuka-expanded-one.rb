cask "font-bhutuka-expanded-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bhutukaexpandedone/BhuTukaExpandedOne-Regular.ttf"
  name "BhuTuka Expanded One"
  desc "Expanded humanist slab serif typeface for Gurmukhi and Latin"
  homepage "https://fonts.google.com/specimen/BhuTuka+Expanded+One"

  font "BhuTukaExpandedOne-Regular.ttf"

  zap :not_required
end
