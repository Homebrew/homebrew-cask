cask "font-cal-sans-text-ui" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/calsanstextui"
  name "Cal Sans Text UI"
  desc "Sans serif variant of Cal Sans for interface text"
  homepage "https://github.com/calcom/sans"

  font "CalSansTextUI-Italic[wght].ttf"
  font "CalSansTextUI[wght].ttf"

  zap :not_required
end
