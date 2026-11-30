cask "font-kokoro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kokoro/Kokoro-Regular.ttf"
  name "Kokoro"
  desc "Japanese Mincho typeface with low contrast and rounded terminals"
  homepage "https://fonts.google.com/specimen/Kokoro"

  font "Kokoro-Regular.ttf"

  zap :not_required
end
