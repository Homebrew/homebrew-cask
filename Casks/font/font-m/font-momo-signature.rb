cask "font-momo-signature" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/momosignature/MomoSignature-Regular.ttf"
  name "Momo Signature"
  desc "Sans serif typeface by Type Associates"
  homepage "https://fonts.google.com/specimen/Momo+Signature"

  font "MomoSignature-Regular.ttf"

  zap :not_required
end
