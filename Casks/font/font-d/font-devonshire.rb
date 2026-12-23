cask "font-devonshire" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/devonshire/Devonshire-Regular.ttf"
  name "Devonshire"
  desc "Informal script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Devonshire"

  font "Devonshire-Regular.ttf"

  zap :not_required
end
