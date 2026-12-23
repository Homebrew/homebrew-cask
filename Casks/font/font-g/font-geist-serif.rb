cask "font-geist-serif" do
  version "1.10.0"
  sha256 "d1d0044f445342e257e83689207d38c0ebb027906b37f353d31ffb773af13232"

  url "https://github.com/vercel/geist-font/releases/download/v#{version}/geist-font-v#{version}.zip"
  name "Geist Serif"
  desc "Serif companion to Vercel’s Geist type family"
  homepage "https://vercel.com/font"

  livecheck do
    url :url
    strategy :github_latest
  end

  font "geist-font/GeistSerif/ttf/GeistSerif-Heart.ttf"
  font "geist-font/GeistSerif/ttf/GeistSerif-Regular.ttf"
  font "geist-font/GeistSerif/ttf/GeistSerif-Square.ttf"
  font "geist-font/GeistSerif/ttf/GeistSerif-Triangle.ttf"
  font "geist-font/GeistSerif/variable/GeistSerif[ELSH].ttf"

  zap :not_required
end
