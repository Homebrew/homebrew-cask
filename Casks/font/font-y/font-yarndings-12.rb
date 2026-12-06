cask "font-yarndings-12" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yarndings12/Yarndings12-Regular.ttf"
  name "Yarndings 12"
  desc "Knitting symbols on a 12-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Yarndings+12"

  font "Yarndings12-Regular.ttf"

  zap :not_required
end
