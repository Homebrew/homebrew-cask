cask "font-voces" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/voces/Voces-Regular.ttf"
  name "Voces"
  desc "Humanist sans serif typeface by Ana Paula Megda and Pablo Ugerman"
  homepage "https://fonts.google.com/specimen/Voces"

  font "Voces-Regular.ttf"

  zap :not_required
end
