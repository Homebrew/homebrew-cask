cask "font-momo-trust-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/momotrustsans/MomoTrustSans%5Bwght%5D.ttf"
  name "Momo Trust Sans"
  desc "Geometric sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Momo+Trust+Sans"

  font "MomoTrustSans[wght].ttf"

  zap :not_required
end
