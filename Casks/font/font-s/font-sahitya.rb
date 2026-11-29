cask "font-sahitya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sahitya"
  name "Sahitya"
  desc "Venetian serif typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Sahitya"

  font "Sahitya-Bold.ttf"
  font "Sahitya-Regular.ttf"

  zap :not_required
end
