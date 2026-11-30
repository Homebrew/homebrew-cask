cask "font-dotum" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dotum/Dotum-Regular.ttf"
  name "Dotum"
  desc "Korean sans serif text face with proportional Latin letters"
  homepage "https://github.com/googlefonts/gulim"

  font "Dotum-Regular.ttf"

  zap :not_required
end
