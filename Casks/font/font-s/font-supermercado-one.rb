cask "font-supermercado-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/supermercadoone/SupermercadoOne-Regular.ttf"
  name "Supermercado One"
  desc "Rounded sans serif display typeface by James Grieshaber"
  homepage "https://fonts.google.com/specimen/Supermercado+One"

  font "SupermercadoOne-Regular.ttf"

  zap :not_required
end
