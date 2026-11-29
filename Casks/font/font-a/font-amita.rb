cask "font-amita" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/amita"
  name "Amita"
  desc "Handwritten typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Amita"

  font "Amita-Bold.ttf"
  font "Amita-Regular.ttf"

  zap :not_required
end
