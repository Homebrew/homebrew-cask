cask "font-frijole" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/frijole/Frijole-Regular.ttf"
  name "Frijole"
  desc "Humanist sans serif display typeface by Sideshow"
  homepage "https://fonts.google.com/specimen/Frijole"

  font "Frijole-Regular.ttf"

  zap :not_required
end
