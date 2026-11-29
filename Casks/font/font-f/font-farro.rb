cask "font-farro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/farro"
  name "Farro"
  desc "Glyphic sans serif typeface by Grayscale"
  homepage "https://fonts.google.com/specimen/Farro"

  font "Farro-Bold.ttf"
  font "Farro-Light.ttf"
  font "Farro-Medium.ttf"
  font "Farro-Regular.ttf"

  zap :not_required
end
