cask "font-jacquard-24-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquard24charted/Jacquard24Charted-Regular.ttf"
  name "Jacquard 24 Charted"
  desc "Blackletter on a 24-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jacquard+24+Charted"

  font "Jacquard24Charted-Regular.ttf"

  zap :not_required
end
