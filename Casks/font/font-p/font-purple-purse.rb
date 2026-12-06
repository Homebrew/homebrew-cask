cask "font-purple-purse" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/purplepurse/PurplePurse-Regular.ttf"
  name "Purple Purse"
  desc "Didone serif display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Purple+Purse"

  font "PurplePurse-Regular.ttf"

  zap :not_required
end
