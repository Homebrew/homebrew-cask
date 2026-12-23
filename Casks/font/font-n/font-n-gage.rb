cask "font-n-gage" do
  version :latest
  sha256 :no_check

  url "https://dl.dafont.com/dl/?f=n_gage"
  name "N-Gage"
  desc "Display typeface inspired by Nokia N-Gage lettering"
  homepage "https://www.dafont.com/n-gage.font"

  font "N-Gage.ttf"

  zap :not_required
end
