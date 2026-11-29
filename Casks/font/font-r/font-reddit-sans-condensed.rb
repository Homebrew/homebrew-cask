cask "font-reddit-sans-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/redditsanscondensed/RedditSansCondensed%5Bwght%5D.ttf"
  name "Reddit Sans Condensed"
  desc "Condensed humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Reddit+Sans+Condensed"

  font "RedditSansCondensed[wght].ttf"

  zap :not_required
end
