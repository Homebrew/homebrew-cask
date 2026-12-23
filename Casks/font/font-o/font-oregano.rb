cask "font-oregano" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/oregano"
  name "Oregano"
  desc "Brush script display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Oregano"

  font "Oregano-Italic.ttf"
  font "Oregano-Regular.ttf"

  zap :not_required
end
