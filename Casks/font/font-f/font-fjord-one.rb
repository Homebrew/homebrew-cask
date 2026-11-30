cask "font-fjord-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fjordone/FjordOne-Regular.ttf"
  name "Fjord One"
  desc "Scotch Roman serif typeface by Viktoriya Grabowska"
  homepage "https://fonts.google.com/specimen/Fjord+One"

  font "FjordOne-Regular.ttf"

  zap :not_required
end
