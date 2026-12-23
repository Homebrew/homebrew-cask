cask "font-macondo" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/macondo/Macondo-Regular.ttf"
  name "Macondo"
  desc "Display typeface by John Vargas Beltrán"
  homepage "https://fonts.google.com/specimen/Macondo"

  font "Macondo-Regular.ttf"

  zap :not_required
end
