cask "font-bruno-ace-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/brunoacesc/BrunoAceSC-Regular.ttf"
  name "Bruno Ace SC"
  desc "Squarish sans serif display typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Bruno+Ace+SC"

  font "BrunoAceSC-Regular.ttf"

  zap :not_required
end
