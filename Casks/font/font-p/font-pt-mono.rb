cask "font-pt-mono" do
  version :latest
  sha256 :no_check

  url "https://api.paratype.com/api/download/ofl/pack/3763",
      referer: "https://www.paratype.com/"
  name "PT Mono"
  desc "Monospaced typeface for Latin and Cyrillic"
  homepage "https://www.paratype.com/fonts/pt/pt-mono"

  font "PT/PT/PT-Mono/pt-mono_bold.ttf"
  font "PT/PT/PT-Mono/pt-mono_regular.ttf"

  zap :not_required
end
