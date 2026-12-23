cask "font-reddit-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/redditmono/RedditMono%5Bwght%5D.ttf"
  name "Reddit Mono"
  desc "Monospaced typeface by Stephen Hutchings"
  homepage "https://fonts.google.com/specimen/Reddit+Mono"

  font "RedditMono[wght].ttf"

  zap :not_required
end
