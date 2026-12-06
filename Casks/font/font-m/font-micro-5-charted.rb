cask "font-micro-5-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/micro5charted/Micro5Charted-Regular.ttf"
  name "Micro 5 Charted"
  desc "Block letters on a 5-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Micro+5+Charted"

  font "Micro5Charted-Regular.ttf"

  zap :not_required
end
