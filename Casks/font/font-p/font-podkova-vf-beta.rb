cask "font-podkova-vf-beta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/podkovavfbeta/PodkovaVFBeta.ttf"
  name "Podkova VF Beta"
  desc "Variable slab serif typeface by Ilya Yudin"
  homepage "https://fonts.google.com/earlyaccess"

  font "PodkovaVFBeta.ttf"

  zap :not_required
end
