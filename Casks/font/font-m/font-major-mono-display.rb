cask "font-major-mono-display" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/majormonodisplay/MajorMonoDisplay-Regular.ttf"
  name "Major Mono Display"
  desc "Monospaced typeface by Emre Parlak"
  homepage "https://fonts.google.com/specimen/Major+Mono+Display"

  font "MajorMonoDisplay-Regular.ttf"

  zap :not_required
end
