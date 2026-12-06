cask "font-ruwudu" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ruwudu"
  name "Ruwudu"
  desc "Old-style serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Ruwudu"

  font "Ruwudu-Bold.ttf"
  font "Ruwudu-Medium.ttf"
  font "Ruwudu-Regular.ttf"
  font "Ruwudu-SemiBold.ttf"

  zap :not_required
end
