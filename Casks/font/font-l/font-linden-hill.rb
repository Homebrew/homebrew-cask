cask "font-linden-hill" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lindenhill"
  name "Linden Hill"
  desc "Old-style serif typeface by Barry Schwartz"
  homepage "https://fonts.google.com/specimen/Linden+Hill"

  font "LindenHill-Italic.ttf"
  font "LindenHill-Regular.ttf"

  zap :not_required
end
