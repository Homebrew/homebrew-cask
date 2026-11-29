cask "font-gungsuhche" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gungsuhche/GungsuhChe-Regular.ttf"
  name "GungsuhChe"
  desc "Korean brush-style typeface with monospaced Latin letters"
  homepage "https://github.com/googlefonts/batang"

  font "GungsuhChe-Regular.ttf"

  zap :not_required
end
