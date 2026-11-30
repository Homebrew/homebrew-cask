cask "font-erica-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ericaone/EricaOne-Regular.ttf"
  name "Erica One"
  desc "Wood type-inspired display typeface by Miguel Hernandez"
  homepage "https://fonts.google.com/specimen/Erica+One"

  font "EricaOne-Regular.ttf"

  zap :not_required
end
