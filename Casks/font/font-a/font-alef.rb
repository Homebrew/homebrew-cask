cask "font-alef" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alef"
  name "Alef"
  desc "Humanist sans serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Alef"

  font "Alef-Bold.ttf"
  font "Alef-Regular.ttf"

  zap :not_required
end
