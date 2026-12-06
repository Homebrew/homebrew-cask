cask "font-berkshire-swash" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/berkshireswash/BerkshireSwash-Regular.ttf"
  name "Berkshire Swash"
  desc "Upright script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Berkshire+Swash"

  font "BerkshireSwash-Regular.ttf"

  zap :not_required
end
