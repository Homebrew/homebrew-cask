cask "font-im-fell-great-primer-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imfellgreatprimersc/IMFeGPsc28P.ttf"
  name "IM Fell Great Primer SC"
  desc "Small capitals based on the Great Primer size of the historic Fell types"
  homepage "https://fonts.google.com/specimen/IM+Fell+Great+Primer+SC"

  font "IMFeGPsc28P.ttf"

  zap :not_required
end
