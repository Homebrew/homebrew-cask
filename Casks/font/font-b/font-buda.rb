cask "font-buda" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/buda/Buda-Light.ttf"
  name "Buda"
  desc "Venetian serif display typeface by Adèle Antignac"
  homepage "https://fonts.google.com/specimen/Buda"

  font "Buda-Light.ttf"

  zap :not_required
end
