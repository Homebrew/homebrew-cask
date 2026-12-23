cask "font-lancelot" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lancelot/Lancelot-Regular.ttf"
  name "Lancelot"
  desc "Old-style serif display typeface by Marion Kadi"
  homepage "https://fonts.google.com/specimen/Lancelot"

  font "Lancelot-Regular.ttf"

  zap :not_required
end
