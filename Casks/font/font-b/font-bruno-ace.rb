cask "font-bruno-ace" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/brunoace/BrunoAce-Regular.ttf"
  name "Bruno Ace"
  desc "Squarish sans serif display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Bruno+Ace"

  font "BrunoAce-Regular.ttf"

  zap :not_required
end
