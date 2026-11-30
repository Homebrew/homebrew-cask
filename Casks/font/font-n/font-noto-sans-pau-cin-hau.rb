cask "font-noto-sans-pau-cin-hau" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanspaucinhau/NotoSansPauCinHau-Regular.ttf"
  name "Noto Sans Pau Cin Hau"
  desc "Sans serif typeface for Pau Cin Hau"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Pau+Cin+Hau"

  font "NotoSansPauCinHau-Regular.ttf"

  zap :not_required
end
