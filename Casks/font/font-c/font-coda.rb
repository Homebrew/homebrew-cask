cask "font-coda" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/coda"
  name "Coda"
  desc "Squarish sans serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Coda"

  font "Coda-ExtraBold.ttf"
  font "Coda-Regular.ttf"

  zap :not_required
end
