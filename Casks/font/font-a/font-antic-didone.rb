cask "font-antic-didone" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/anticdidone/AnticDidone-Regular.ttf"
  name "Antic Didone"
  desc "Modern-face serif typeface by Santiago Orozco"
  homepage "https://fonts.google.com/specimen/Antic+Didone"

  font "AnticDidone-Regular.ttf"

  zap :not_required
end
