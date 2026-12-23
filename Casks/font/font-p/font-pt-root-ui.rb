cask "font-pt-root-ui" do
  version :latest
  sha256 :no_check

  url "https://api.paratype.com/api/download/ofl/pack/3758",
      referer: "https://www.paratype.com/"
  name "PT Root UI"
  desc "Sans serif family for interface text with matching metrics across weights"
  homepage "https://www.paratype.com/fonts/pt/pt-root-ui"

  font "PT/PT/PT-Root-UI/pt-root-ui_vf.ttf"

  zap :not_required
end
