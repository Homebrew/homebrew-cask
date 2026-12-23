cask "font-kaisei-opti" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/kaiseiopti"
  name "Kaisei Opti"
  desc "Serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Kaisei+Opti"

  font "KaiseiOpti-Bold.ttf"
  font "KaiseiOpti-Medium.ttf"
  font "KaiseiOpti-Regular.ttf"

  zap :not_required
end
