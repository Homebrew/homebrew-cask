cask "font-jacquarda-bastarda-9" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jacquardabastarda9/JacquardaBastarda9-Regular.ttf"
  name "Jacquarda Bastarda 9"
  desc "Blackletter on a 9-row grid for knitted lettering"
  homepage "https://fonts.google.com/specimen/Jacquarda+Bastarda+9"

  font "JacquardaBastarda9-Regular.ttf"

  zap :not_required
end
