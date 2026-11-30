cask "font-nanum-pen-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nanumpenscript/NanumPenScript-Regular.ttf"
  name "Nanum Pen Script"
  desc "Handwritten typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Nanum+Pen+Script"

  font "NanumPenScript-Regular.ttf"

  zap :not_required
end
