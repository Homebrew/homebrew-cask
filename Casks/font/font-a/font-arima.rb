cask "font-arima" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/arima/Arima%5Bwght%5D.ttf"
  name "Arima"
  desc "Display typeface for Latin and Greek"
  homepage "https://fonts.google.com/specimen/Arima"

  font "Arima[wght].ttf"

  zap :not_required
end
