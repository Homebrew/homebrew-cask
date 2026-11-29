cask "font-nanum-brush-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nanumbrushscript/NanumBrushScript-Regular.ttf"
  name "Nanum Brush Script"
  desc "Handwritten typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Nanum+Brush+Script"

  font "NanumBrushScript-Regular.ttf"

  zap :not_required
end
