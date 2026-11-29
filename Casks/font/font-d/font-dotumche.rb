cask "font-dotumche" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dotumche/DotumChe-Regular.ttf"
  name "DotumChe"
  desc "Korean sans serif text face with monospaced Latin letters"
  homepage "https://github.com/googlefonts/gulim"

  font "DotumChe-Regular.ttf"

  zap :not_required
end
