cask "font-hibur-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/hiburmono/HiburMono-Regular.ttf"
  name "Hibur Mono"
  desc "Monospaced typeface for Ethiopic and Latin"
  homepage "https://fonts.google.com/specimen/Hibur+Mono"

  font "HiburMono-Regular.ttf"

  zap :not_required
end
