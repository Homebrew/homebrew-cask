cask "font-sevillana" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sevillana/Sevillana-Regular.ttf"
  name "Sevillana"
  desc "Display typeface by Brownfox"
  homepage "https://fonts.google.com/specimen/Sevillana"

  font "Sevillana-Regular.ttf"

  zap :not_required
end
