cask "font-batangche" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/batangche/BatangChe-Regular.ttf"
  name "BatangChe"
  desc "Korean Myeongjo text face with monospaced Latin letters"
  homepage "https://github.com/googlefonts/batang"

  font "BatangChe-Regular.ttf"

  zap :not_required
end
