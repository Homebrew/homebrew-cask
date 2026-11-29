cask "font-send-flowers" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sendflowers/SendFlowers-Regular.ttf"
  name "Send Flowers"
  desc "Monoline cursive typeface with joined strokes"
  homepage "https://fonts.google.com/specimen/Send+Flowers"

  font "SendFlowers-Regular.ttf"

  zap :not_required
end
