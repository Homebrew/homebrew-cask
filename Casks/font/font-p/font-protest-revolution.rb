cask "font-protest-revolution" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/protestrevolution/ProtestRevolution-Regular.ttf"
  name "Protest Revolution"
  desc "Brush script display typeface by Octavio Pardo"
  homepage "https://fonts.google.com/specimen/Protest+Revolution"

  font "ProtestRevolution-Regular.ttf"

  zap :not_required
end
