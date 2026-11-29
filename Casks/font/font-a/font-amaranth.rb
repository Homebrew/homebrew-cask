cask "font-amaranth" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/amaranth"
  name "Amaranth"
  desc "Humanist sans serif typeface by Gesine Todt"
  homepage "https://fonts.google.com/specimen/Amaranth"

  font "Amaranth-Bold.ttf"
  font "Amaranth-BoldItalic.ttf"
  font "Amaranth-Italic.ttf"
  font "Amaranth-Regular.ttf"

  zap :not_required
end
