cask "font-lemonada-vf-beta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lemonadavfbeta/LemonadaVFBeta.ttf"
  name "Lemonada VF Beta"
  desc "Variable typeface for Arabic and Latin text"
  homepage "https://fonts.google.com/specimen/Lemonada+VF+Beta"

  font "LemonadaVFBeta.ttf"

  zap :not_required
end
