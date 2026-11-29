cask "font-imprima" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/imprima/Imprima-Regular.ttf"
  name "Imprima"
  desc "Humanist sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Imprima"

  font "Imprima-Regular.ttf"

  zap :not_required
end
