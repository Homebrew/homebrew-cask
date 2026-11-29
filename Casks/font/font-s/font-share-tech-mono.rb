cask "font-share-tech-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sharetechmono/ShareTechMono-Regular.ttf"
  name "Share Tech Mono"
  desc "Monospaced typeface by Carrois Apostrophe"
  homepage "https://fonts.google.com/specimen/Share+Tech+Mono"

  font "ShareTechMono-Regular.ttf"

  zap :not_required
end
