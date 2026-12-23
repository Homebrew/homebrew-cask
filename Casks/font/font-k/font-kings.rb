cask "font-kings" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kings/Kings-Regular.ttf"
  name "Kings"
  desc "Formal script typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Kings"

  font "Kings-Regular.ttf"

  zap :not_required
end
