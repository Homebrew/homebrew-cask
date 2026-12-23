cask "font-libertinus-serif-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/libertinusserifdisplay/LibertinusSerifDisplay-Regular.ttf"
  name "Libertinus Serif Display"
  desc "Transitional serif display typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Libertinus+Serif+Display"

  font "LibertinusSerifDisplay-Regular.ttf"

  zap :not_required
end
