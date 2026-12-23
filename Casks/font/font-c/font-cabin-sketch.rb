cask "font-cabin-sketch" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/cabinsketch"
  name "Cabin Sketch"
  desc "Distressed display typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Cabin+Sketch"

  font "CabinSketch-Bold.ttf"
  font "CabinSketch-Regular.ttf"

  zap :not_required
end
