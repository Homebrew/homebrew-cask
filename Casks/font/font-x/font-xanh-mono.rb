cask "font-xanh-mono" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/xanhmono"
  name "Xanh Mono"
  desc "Monospaced typeface by Yellow Type"
  homepage "https://fonts.google.com/specimen/Xanh+Mono"

  font "XanhMono-Italic.ttf"
  font "XanhMono-Regular.ttf"

  zap :not_required
end
