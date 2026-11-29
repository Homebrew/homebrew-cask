cask "font-tagesschrift" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tagesschrift/Tagesschrift-Regular.ttf"
  name "Tagesschrift"
  desc "Brush script display typeface by Yanone"
  homepage "https://fonts.google.com/specimen/Tagesschrift"

  font "Tagesschrift-Regular.ttf"

  zap :not_required
end
