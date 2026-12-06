cask "font-baloo-bhai-2" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/baloobhai2/BalooBhai2%5Bwght%5D.ttf"
  name "Baloo Bhai 2"
  desc "Rounded sans serif display typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Baloo+Bhai+2"

  font "BalooBhai2[wght].ttf"

  zap :not_required
end
