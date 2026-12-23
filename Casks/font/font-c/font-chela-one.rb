cask "font-chela-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/chelaone/ChelaOne-Regular.ttf"
  name "Chela One"
  desc "Brush script display typeface by Miguel Hernandez"
  homepage "https://fonts.google.com/specimen/Chela+One"

  font "ChelaOne-Regular.ttf"

  zap :not_required
end
