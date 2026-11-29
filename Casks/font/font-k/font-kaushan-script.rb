cask "font-kaushan-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kaushanscript/KaushanScript-Regular.ttf"
  name "Kaushan Script"
  desc "Informal script typeface by Impallari Type"
  homepage "https://fonts.google.com/specimen/Kaushan+Script"

  font "KaushanScript-Regular.ttf"

  zap :not_required
end
