cask "font-wdxl-lubrifont-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wdxllubrifontsc/WDXLLubrifontSC-Regular.ttf"
  name "WDXL Lubrifont SC"
  desc "Sans serif typeface for Simplified Chinese and Latin"
  homepage "https://fonts.google.com/specimen/WDXL+Lubrifont+SC"

  font "WDXLLubrifontSC-Regular.ttf"

  zap :not_required
end
