cask "font-tharlon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tharlon/Tharlon-Regular.ttf"
  name "Tharlon"
  desc "Myanmar typeface with coverage for Burmese, Mon, Shan and Karen"
  homepage "https://fonts.google.com/earlyaccess"

  font "Tharlon-Regular.ttf"

  zap :not_required
end
