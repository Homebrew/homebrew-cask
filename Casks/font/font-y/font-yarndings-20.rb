cask "font-yarndings-20" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yarndings20/Yarndings20-Regular.ttf"
  name "Yarndings 20"
  desc "Knitting symbols on a 20-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Yarndings+20"

  font "Yarndings20-Regular.ttf"

  zap :not_required
end
