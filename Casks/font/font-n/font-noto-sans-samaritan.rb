cask "font-noto-sans-samaritan" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssamaritan/NotoSansSamaritan-Regular.ttf"
  name "Noto Sans Samaritan"
  desc "Sans serif typeface for Samaritan"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Samaritan"

  font "NotoSansSamaritan-Regular.ttf"

  zap :not_required
end
