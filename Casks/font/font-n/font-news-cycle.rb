cask "font-news-cycle" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/newscycle"
  name "News Cycle"
  desc "Humanist sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/News+Cycle"

  font "NewsCycle-Bold.ttf"
  font "NewsCycle-Regular.ttf"

  zap :not_required
end
