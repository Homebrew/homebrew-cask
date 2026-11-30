cask "font-economica" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/economica"
  name "Economica"
  desc "Squarish sans serif typeface by Vicente Lamónaca"
  homepage "https://fonts.google.com/specimen/Economica"

  font "Economica-Bold.ttf"
  font "Economica-BoldItalic.ttf"
  font "Economica-Italic.ttf"
  font "Economica-Regular.ttf"

  zap :not_required
end
