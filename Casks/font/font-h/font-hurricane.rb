cask "font-hurricane" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hurricane/Hurricane-Regular.ttf"
  name "Hurricane"
  desc "Brush script with sweeping strokes"
  homepage "https://fonts.google.com/specimen/Hurricane"

  font "Hurricane-Regular.ttf"

  zap :not_required
end
