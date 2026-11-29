cask "font-bevan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/bevan"
  name "Bevan"
  desc "Humanist slab serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Bevan"

  font "Bevan-Italic.ttf"
  font "Bevan-Regular.ttf"

  zap :not_required
end
