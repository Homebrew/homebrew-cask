cask "font-henny-penny" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hennypenny/HennyPenny-Regular.ttf"
  name "Henny Penny"
  desc "Display typeface by Brownfox"
  homepage "https://fonts.google.com/specimen/Henny+Penny"

  font "HennyPenny-Regular.ttf"

  zap :not_required
end
