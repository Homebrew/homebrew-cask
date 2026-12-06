cask "font-chiayi-city" do
  version :latest
  sha256 :no_check

  url "https://www.chiayi.gov.tw/download/logo/ChiayiCityFont.zip"
  name "ChiaYiCityFont"
  desc "Chinese typeface commissioned for Chiayi City"
  homepage "https://www.chiayi.gov.tw/News_Content.aspx?n=8407&s=641274"

  font "ChiayiCity.ttf"

  zap :not_required
end
