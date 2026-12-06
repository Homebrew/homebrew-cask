cask "font-sedan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sedan"
  name "Sedan"
  desc "Old-style serif typeface by Sebastián Salazar"
  homepage "https://fonts.google.com/specimen/Sedan"

  font "Sedan-Italic.ttf"
  font "Sedan-Regular.ttf"

  zap :not_required
end
