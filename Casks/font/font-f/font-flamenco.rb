cask "font-flamenco" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/flamenco"
  name "Flamenco"
  desc "Humanist slab serif display typeface by LatinoType"
  homepage "https://fonts.google.com/specimen/Flamenco"

  font "Flamenco-Light.ttf"
  font "Flamenco-Regular.ttf"

  zap :not_required
end
