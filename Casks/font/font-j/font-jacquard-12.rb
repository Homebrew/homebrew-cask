cask "font-jacquard-12" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquard12/Jacquard12-Regular.ttf"
  name "Jacquard 12"
  desc "Blackletter on a 12-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jacquard+12"

  font "Jacquard12-Regular.ttf"

  zap :not_required
end
