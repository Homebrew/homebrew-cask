cask "font-rokkitt-vf-beta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rokkittvfbeta/RokkittVFBeta.ttf"
  name "Rokkitt VF Beta"
  desc "Variable geometric slab serif typeface"
  homepage "https://fonts.google.com/specimen/Rokkitt+VF+Beta"

  font "RokkittVFBeta.ttf"

  zap :not_required
end
