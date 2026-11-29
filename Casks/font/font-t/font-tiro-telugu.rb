cask "font-tiro-telugu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/tirotelugu"
  name "Tiro Telugu"
  desc "Transitional serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Tiro+Telugu"

  font "TiroTelugu-Italic.ttf"
  font "TiroTelugu-Regular.ttf"

  zap :not_required
end
