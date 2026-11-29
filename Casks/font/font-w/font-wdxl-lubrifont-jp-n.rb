cask "font-wdxl-lubrifont-jp-n" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wdxllubrifontjpn/WDXLLubrifontJPN-Regular.ttf"
  name "WDXL Lubrifont JP N"
  desc "Sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/WDXL+Lubrifont+JP+N"

  font "WDXLLubrifontJPN-Regular.ttf"

  zap :not_required
end
