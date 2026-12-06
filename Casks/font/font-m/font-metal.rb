cask "font-metal" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/metal/Metal-Regular.ttf"
  name "Metal"
  desc "Old-style serif display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Metal"

  font "Metal-Regular.ttf"

  zap :not_required
end
