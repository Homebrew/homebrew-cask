cask "font-six-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sixcaps/SixCaps.ttf"
  name "Six Caps"
  desc "Grotesque sans serif typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Six+Caps"

  font "SixCaps.ttf"

  zap :not_required
end
