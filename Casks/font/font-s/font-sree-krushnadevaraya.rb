cask "font-sree-krushnadevaraya" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sreekrushnadevaraya/SreeKrushnadevaraya-Regular.ttf"
  name "Sree Krushnadevaraya"
  desc "Modern-face serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Sree+Krushnadevaraya"

  font "SreeKrushnadevaraya-Regular.ttf"

  zap :not_required
end
