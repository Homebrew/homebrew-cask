cask "font-reddit-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/redditsans"
  name "Reddit Sans"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Reddit+Sans"

  font "RedditSans-Italic[wght].ttf"
  font "RedditSans[wght].ttf"

  zap :not_required
end
