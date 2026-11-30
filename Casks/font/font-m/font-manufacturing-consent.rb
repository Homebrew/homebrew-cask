cask "font-manufacturing-consent" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/manufacturingconsent/ManufacturingConsent-Regular.ttf"
  name "Manufacturing Consent"
  desc "Blackletter typeface by Fredrick Brennan"
  homepage "https://fonts.google.com/specimen/Manufacturing+Consent"

  font "ManufacturingConsent-Regular.ttf"

  zap :not_required
end
