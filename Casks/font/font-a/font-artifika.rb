cask "font-artifika" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/artifika/Artifika-Regular.ttf"
  name "Artifika"
  desc "Serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Artifika"

  font "Artifika-Regular.ttf"

  zap :not_required
end
