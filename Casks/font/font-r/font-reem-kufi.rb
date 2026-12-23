cask "font-reem-kufi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/reemkufi/ReemKufi%5Bwght%5D.ttf"
  name "Reem Kufi"
  desc "Geometric sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Reem+Kufi"

  font "ReemKufi[wght].ttf"

  zap :not_required
end
