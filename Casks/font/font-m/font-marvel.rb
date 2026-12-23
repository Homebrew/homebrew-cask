cask "font-marvel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/marvel"
  name "Marvel"
  desc "Squarish sans serif typeface by Carolina Trebol"
  homepage "https://fonts.google.com/specimen/Marvel"

  font "Marvel-Bold.ttf"
  font "Marvel-BoldItalic.ttf"
  font "Marvel-Italic.ttf"
  font "Marvel-Regular.ttf"

  zap :not_required
end
