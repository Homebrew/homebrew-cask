cask "font-kay-pho-du" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kayphodu"
  name "Kay Pho Du"
  desc "Geometric slab serif typeface for Kayah Li and Latin"
  homepage "https://fonts.google.com/specimen/Kay+Pho+Du"

  font "KayPhoDu-Bold.ttf"
  font "KayPhoDu-Medium.ttf"
  font "KayPhoDu-Regular.ttf"
  font "KayPhoDu-SemiBold.ttf"

  zap :not_required
end
