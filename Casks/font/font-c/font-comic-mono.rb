cask "font-comic-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/dtinth/comic-mono-font/archive/refs/heads/master.tar.gz"
  name "Comic Mono"
  desc "Monospaced typeface with comic-style lettering"
  homepage "https://dtinth.github.io/comic-mono-font/"

  font "comic-mono-font-master/ComicMono-Bold.ttf"
  font "comic-mono-font-master/ComicMono.ttf"

  zap :not_required
end
