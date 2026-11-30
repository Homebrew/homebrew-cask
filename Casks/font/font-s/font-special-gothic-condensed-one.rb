cask "font-special-gothic-condensed-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/specialgothiccondensedone/SpecialGothicCondensedOne-Regular.ttf"
  name "Special Gothic Condensed One"
  desc "Condensed grotesque sans serif typeface by Alistair McCready"
  homepage "https://fonts.google.com/specimen/Special+Gothic+Condensed+One"

  font "SpecialGothicCondensedOne-Regular.ttf"

  zap :not_required
end
