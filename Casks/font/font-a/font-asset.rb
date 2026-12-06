cask "font-asset" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/asset/Asset-Regular.ttf"
  name "Asset"
  desc "Fat-face serif display typeface by Riccardo De Franceschi and Eben Sorkin"
  homepage "https://fonts.google.com/specimen/Asset"

  font "Asset-Regular.ttf"

  zap :not_required
end
