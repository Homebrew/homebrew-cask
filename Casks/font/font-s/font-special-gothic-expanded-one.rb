cask "font-special-gothic-expanded-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/specialgothicexpandedone/SpecialGothicExpandedOne-Regular.ttf"
  name "Special Gothic Expanded One"
  desc "Expanded grotesque sans serif typeface by Alistair McCready"
  homepage "https://fonts.google.com/specimen/Special+Gothic+Expanded+One"

  font "SpecialGothicExpandedOne-Regular.ttf"

  zap :not_required
end
