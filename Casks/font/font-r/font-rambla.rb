cask "font-rambla" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rambla"
  name "Rambla"
  desc "Humanist sans serif typeface by Martin Sommaruga"
  homepage "https://fonts.google.com/specimen/Rambla"

  font "Rambla-Bold.ttf"
  font "Rambla-BoldItalic.ttf"
  font "Rambla-Italic.ttf"
  font "Rambla-Regular.ttf"

  zap :not_required
end
