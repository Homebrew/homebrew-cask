cask "font-grenze" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/grenze"
  name "Grenze"
  desc "Serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Grenze"

  font "Grenze-Italic[wght].ttf"
  font "Grenze[wght].ttf"

  zap :not_required
end
