cask "font-cardo" do
  version "1.04"
  sha256 "9401db6357cb71fa1f8791323679f81d6b0473d6280a7ec8abdf11b5e52f455f"

  url "https://scholarsfonts.net/cardo#{version.no_dots}.zip"
  name "Cardo"
  desc "Old-style serif typeface for Latin and Greek"
  homepage "https://scholarsfonts.net/cardofnt.html"

  livecheck do
    url :homepage
    regex(/Cardo\s+v?(\d+(?:\.\d+)+)/i)
  end

  font "Cardo104s.ttf"
  font "Cardob101.ttf"
  font "Cardoi99.ttf"

  zap :not_required
end
