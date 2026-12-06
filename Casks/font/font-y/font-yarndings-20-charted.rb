cask "font-yarndings-20-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yarndings20charted/Yarndings20Charted-Regular.ttf"
  name "Yarndings 20 Charted"
  desc "Knitting symbols on a 20-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Yarndings+20+Charted"

  font "Yarndings20Charted-Regular.ttf"

  zap :not_required
end
