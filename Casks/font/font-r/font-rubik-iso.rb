cask "font-rubik-iso" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rubikiso/RubikIso-Regular.ttf"
  name "Rubik Iso"
  desc "Distressed display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Rubik+Iso"

  font "RubikIso-Regular.ttf"

  zap :not_required
end
