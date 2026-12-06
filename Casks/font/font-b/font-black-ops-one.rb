cask "font-black-ops-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/blackopsone/BlackOpsOne-Regular.ttf"
  name "Black Ops One"
  desc "Stencil typeface by James Grieshaber and Eben Sorkin"
  homepage "https://fonts.google.com/specimen/Black+Ops+One"

  font "BlackOpsOne-Regular.ttf"

  zap :not_required
end
