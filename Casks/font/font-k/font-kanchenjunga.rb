cask "font-kanchenjunga" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kanchenjunga"
  name "Kanchenjunga"
  desc "Glyphic sans serif typeface for Kirat Rai and Latin"
  homepage "https://fonts.google.com/specimen/Kanchenjunga"

  font "Kanchenjunga-Bold.ttf"
  font "Kanchenjunga-Medium.ttf"
  font "Kanchenjunga-Regular.ttf"
  font "Kanchenjunga-SemiBold.ttf"

  zap :not_required
end
