cask "font-parisienne" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/parisienne/Parisienne-Regular.ttf"
  name "Parisienne"
  desc "Formal script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Parisienne"

  font "Parisienne-Regular.ttf"

  zap :not_required
end
