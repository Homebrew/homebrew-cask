cask "font-oi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/oi/Oi-Regular.ttf"
  name "Oi"
  desc "Clarendon-style slab serif display typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Oi"

  font "Oi-Regular.ttf"

  zap :not_required
end
