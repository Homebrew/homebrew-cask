cask "font-pt-sans-caption" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/ptsanscaption"
  name "PT Sans Caption"
  desc "Humanist sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/PT+Sans+Caption"

  font "PT_Sans-Caption-Web-Bold.ttf"
  font "PT_Sans-Caption-Web-Regular.ttf"

  zap :not_required
end
