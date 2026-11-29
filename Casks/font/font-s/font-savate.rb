cask "font-savate" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/savate"
  name "Savate"
  desc "Sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Savate"

  font "Savate-Italic[wght].ttf"
  font "Savate[wght].ttf"

  zap :not_required
end
