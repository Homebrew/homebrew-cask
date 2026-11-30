cask "font-jacquard-12-charted" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquard12charted/Jacquard12Charted-Regular.ttf"
  name "Jacquard 12 Charted"
  desc "Blackletter on a 12-row grid with chart lines for knitting patterns"
  homepage "https://fonts.google.com/specimen/Jacquard+12+Charted"

  font "Jacquard12Charted-Regular.ttf"

  zap :not_required
end
