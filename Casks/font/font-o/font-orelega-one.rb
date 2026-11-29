cask "font-orelega-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/orelegaone/OrelegaOne-Regular.ttf"
  name "Orelega One"
  desc "Clarendon-style slab serif display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Orelega+One"

  font "OrelegaOne-Regular.ttf"

  zap :not_required
end
