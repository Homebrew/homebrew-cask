cask "font-miranda-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/mirandasans"
  name "Miranda Sans"
  desc "Neo-grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Miranda+Sans"

  font "MirandaSans-Italic[wght].ttf"
  font "MirandaSans[wght].ttf"

  zap :not_required
end
