cask "font-petemoss" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/petemoss/Petemoss-Regular.ttf"
  name "Petemoss"
  desc "Brush script based on strokes made with a Pentel colour brush"
  homepage "https://fonts.google.com/specimen/Petemoss"

  font "Petemoss-Regular.ttf"

  zap :not_required
end
