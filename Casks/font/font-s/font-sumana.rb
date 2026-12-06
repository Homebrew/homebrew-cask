cask "font-sumana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sumana"
  name "Sumana"
  desc "Transitional serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Sumana"

  font "Sumana-Bold.ttf"
  font "Sumana-Regular.ttf"

  zap :not_required
end
