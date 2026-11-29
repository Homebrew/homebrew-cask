cask "font-lxgw-wenkai-mono-tc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lxgwwenkaimonotc"
  name "LXGW WenKai Mono TC"
  desc "Monospaced typeface for Traditional Chinese and Latin"
  homepage "https://fonts.google.com/specimen/LXGW+WenKai+Mono+TC"

  font "LXGWWenKaiMonoTC-Bold.ttf"
  font "LXGWWenKaiMonoTC-Light.ttf"
  font "LXGWWenKaiMonoTC-Regular.ttf"

  zap :not_required
end
