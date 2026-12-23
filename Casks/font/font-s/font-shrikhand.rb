cask "font-shrikhand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/shrikhand/Shrikhand-Regular.ttf"
  name "Shrikhand"
  desc "Transitional serif display typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Shrikhand"

  font "Shrikhand-Regular.ttf"

  zap :not_required
end
