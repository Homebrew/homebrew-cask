cask "font-freehand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/freehand/Freehand-Regular.ttf"
  name "Freehand"
  desc "Handwritten display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Freehand"

  font "Freehand-Regular.ttf"

  zap :not_required
end
