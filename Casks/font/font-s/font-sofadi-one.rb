cask "font-sofadi-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sofadione/SofadiOne-Regular.ttf"
  name "Sofadi One"
  desc "Rounded sans serif display typeface by Botjo Nikoltchev"
  homepage "https://fonts.google.com/specimen/Sofadi+One"

  font "SofadiOne-Regular.ttf"

  zap :not_required
end
