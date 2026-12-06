cask "font-wdxl-lubrifont-tc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wdxllubrifonttc/WDXLLubrifontTC-Regular.ttf"
  name "WDXL Lubrifont TC"
  desc "Sans serif typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/WDXL+Lubrifont+TC"

  font "WDXLLubrifontTC-Regular.ttf"

  zap :not_required
end
