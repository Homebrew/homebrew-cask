cask "font-ceviche-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cevicheone/CevicheOne-Regular.ttf"
  name "Ceviche One"
  desc "Informal script display typeface by Miguel Hernandez"
  homepage "https://fonts.google.com/specimen/Ceviche+One"

  font "CevicheOne-Regular.ttf"

  zap :not_required
end
