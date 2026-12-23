cask "font-akatab" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/akatab"
  name "Akatab"
  desc "Humanist sans serif typeface for Tifinagh and Latin"
  homepage "https://fonts.google.com/specimen/Akatab"

  font "Akatab-Black.ttf"
  font "Akatab-Bold.ttf"
  font "Akatab-ExtraBold.ttf"
  font "Akatab-Medium.ttf"
  font "Akatab-Regular.ttf"
  font "Akatab-SemiBold.ttf"

  zap :not_required
end
