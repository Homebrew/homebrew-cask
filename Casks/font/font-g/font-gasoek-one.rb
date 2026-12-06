cask "font-gasoek-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gasoekone/GasoekOne-Regular.ttf"
  name "Gasoek One"
  desc "Neo-grotesque sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Gasoek+One"

  font "GasoekOne-Regular.ttf"

  zap :not_required
end
