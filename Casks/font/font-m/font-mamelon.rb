cask "font-mamelon" do
  version :latest
  sha256 :no_check

  url "https://moji-waku.com/download/mamelon_hireg.zip"
  name "Mamelon"
  desc "Japanese text typeface designed for reading on digital displays"
  homepage "https://moji-waku.com/mamelon/index.html"

  font "mamelon_hireg/Mamelon-3-Hi-Regular.otf"
  font "mamelon_hireg/Mamelon-3.5-Hi-Regular.otf"
  font "mamelon_hireg/Mamelon-4-Hi-Regular.otf"
  font "mamelon_hireg/Mamelon-5-Hi-Regular.otf"

  zap :not_required
end
