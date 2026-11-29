cask "font-julee" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/julee/Julee-Regular.ttf"
  name "Julee"
  desc "Handwritten typeface by Julián Tunni"
  homepage "https://fonts.google.com/specimen/Julee"

  font "Julee-Regular.ttf"

  zap :not_required
end
