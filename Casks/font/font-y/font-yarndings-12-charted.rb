cask "font-yarndings-12-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yarndings12charted/Yarndings12Charted-Regular.ttf"
  name "Yarndings 12 Charted"
  desc "Knitting symbols on a 12-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Yarndings+12+Charted"

  font "Yarndings12Charted-Regular.ttf"

  zap :not_required
end
