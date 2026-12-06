cask "font-noto-sans-sogdian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssogdian/NotoSansSogdian-Regular.ttf"
  name "Noto Sans Sogdian"
  desc "Sans serif typeface for Sogdian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Sogdian"

  font "NotoSansSogdian-Regular.ttf"

  zap :not_required
end
