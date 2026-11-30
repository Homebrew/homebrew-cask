cask "font-momo-trust-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/momotrustdisplay/MomoTrustDisplay-Regular.ttf"
  name "Momo Trust Display"
  desc "Geometric sans serif typeface by Type Associates"
  homepage "https://fonts.google.com/specimen/Momo+Trust+Display"

  font "MomoTrustDisplay-Regular.ttf"

  zap :not_required
end
