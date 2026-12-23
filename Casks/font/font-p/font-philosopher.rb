cask "font-philosopher" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/philosopher"
  name "Philosopher"
  desc "Sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Philosopher"

  font "Philosopher-Bold.ttf"
  font "Philosopher-BoldItalic.ttf"
  font "Philosopher-Italic.ttf"
  font "Philosopher-Regular.ttf"

  zap :not_required
end
