cask "font-jacquard-24" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquard24/Jacquard24-Regular.ttf"
  name "Jacquard 24"
  desc "Blackletter on a 24-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jacquard+24"

  font "Jacquard24-Regular.ttf"

  zap :not_required
end
