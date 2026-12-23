cask "font-brawler" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/brawler"
  name "Brawler"
  desc "Scotch Roman serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Brawler"

  font "Brawler-Bold.ttf"
  font "Brawler-Regular.ttf"

  zap :not_required
end
