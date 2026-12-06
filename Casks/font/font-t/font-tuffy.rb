cask "font-tuffy" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tuffy"
  name "Tuffy"
  desc "Grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Tuffy"

  font "Tuffy-Bold.ttf"
  font "Tuffy-BoldItalic.ttf"
  font "Tuffy-Italic.ttf"
  font "Tuffy-Regular.ttf"

  zap :not_required
end
