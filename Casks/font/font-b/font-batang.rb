cask "font-batang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/batang/Batang-Regular.ttf"
  name "Batang"
  desc "Korean Myeongjo text face with proportional Latin letters"
  homepage "https://github.com/googlefonts/batang"

  font "Batang-Regular.ttf"

  zap :not_required
end
