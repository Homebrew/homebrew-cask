cask "font-metrophobic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/metrophobic/Metrophobic-Regular.ttf"
  name "Metrophobic"
  desc "Squarish sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Metrophobic"

  font "Metrophobic-Regular.ttf"

  zap :not_required
end
