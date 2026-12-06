cask "font-rubik-broken-fax" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikbrokenfax/RubikBrokenFax-Regular.ttf"
  name "Rubik Broken Fax"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Broken+Fax"

  font "RubikBrokenFax-Regular.ttf"

  zap :not_required
end
