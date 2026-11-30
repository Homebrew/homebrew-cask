cask "font-corben" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/corben"
  name "Corben"
  desc "Modern-face serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Corben"

  font "Corben-Bold.ttf"
  font "Corben-Regular.ttf"

  zap :not_required
end
