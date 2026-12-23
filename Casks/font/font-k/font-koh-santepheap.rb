cask "font-koh-santepheap" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kohsantepheap"
  name "Koh Santepheap"
  desc "Scotch Roman serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Koh+Santepheap"

  font "KohSantepheap-Black.ttf"
  font "KohSantepheap-Bold.ttf"
  font "KohSantepheap-Light.ttf"
  font "KohSantepheap-Regular.ttf"
  font "KohSantepheap-Thin.ttf"

  zap :not_required
end
