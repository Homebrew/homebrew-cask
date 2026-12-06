cask "font-tilt-neon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tiltneon/TiltNeon%5BXROT%2CYROT%5D.ttf"
  name "Tilt Neon"
  desc "Geometric sans serif display typeface by Andy Clymer"
  homepage "https://fonts.google.com/specimen/Tilt+Neon"

  font "TiltNeon[XROT,YROT].ttf"

  zap :not_required
end
