cask "font-unica-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/unicaone/UnicaOne-Regular.ttf"
  name "Unica One"
  desc "Geometric sans serif display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Unica+One"

  font "UnicaOne-Regular.ttf"

  zap :not_required
end
