cask "font-golos-ui" do
  version :latest
  sha256 :no_check

  url "https://api.paratype.com/api/editions/ofl/download/66961",
      referer: "https://www.paratype.com/"
  name "Golos UI"
  desc "Sans serif typeface for Cyrillic and Latin interface text"
  homepage "https://www.paratype.com/fonts/pt/golos-ui"

  disable! date: "2026-08-07", because: "requires a login to download"

  font "PT/PT/Golos-UI/golos-ui_vf.ttf"

  zap :not_required
end
