cask "font-mukti-narrow" do
  version :latest
  sha256 :no_check

  url "https://www.omicronlab.com/download/fonts/muktinarrow.ttf"
  name "Mukti Narrow"
  desc "Narrow typeface for Bengali text"
  homepage "https://www.omicronlab.com/bangla-fonts.html"

  font "muktinarrow.ttf"

  zap :not_required
end
