cask "font-righteous" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/righteous/Righteous-Regular.ttf"
  name "Righteous"
  desc "Geometric sans serif display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Righteous"

  font "Righteous-Regular.ttf"

  zap :not_required
end
