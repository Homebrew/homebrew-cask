cask "font-tilt-warp" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tiltwarp/TiltWarp%5BXROT%2CYROT%5D.ttf"
  name "Tilt Warp"
  desc "Geometric sans serif display typeface by Andy Clymer"
  homepage "https://fonts.google.com/specimen/Tilt+Warp"

  font "TiltWarp[XROT,YROT].ttf"

  zap :not_required
end
