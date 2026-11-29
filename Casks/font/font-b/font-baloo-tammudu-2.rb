cask "font-baloo-tammudu-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/balootammudu2/BalooTammudu2%5Bwght%5D.ttf"
  name "Baloo Tammudu 2"
  desc "Rounded sans serif display typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Baloo+Tammudu+2"

  font "BalooTammudu2[wght].ttf"

  zap :not_required
end
