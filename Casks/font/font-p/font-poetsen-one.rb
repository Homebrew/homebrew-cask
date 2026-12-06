cask "font-poetsen-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/poetsenone/PoetsenOne-Regular.ttf"
  name "Poetsen One"
  desc "Rounded sans serif display typeface by Rodrigo Fuenzalida and Pablo Impallari"
  homepage "https://fonts.google.com/specimen/Poetsen+One"

  font "PoetsenOne-Regular.ttf"

  zap :not_required
end
