cask "font-oldenburg" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/oldenburg/Oldenburg-Regular.ttf"
  name "Oldenburg"
  desc "Humanist slab serif display typeface by Nicole Fally"
  homepage "https://fonts.google.com/specimen/Oldenburg"

  font "Oldenburg-Regular.ttf"

  zap :not_required
end
