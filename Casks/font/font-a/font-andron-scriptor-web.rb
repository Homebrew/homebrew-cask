cask "font-andron-scriptor-web" do
  version "3.0"
  sha256 "19071b0d58e0d53c852d3f8e3b056205046236ccc33d8c185a9d4a0044644930"

  url "https://folk.uib.no/hnooh/mufi/fonts/Andron/AND_SCR_WEB_#{version}.zip"
  name "Andron Scriptor Web"
  desc "Typeface for medieval texts with Medieval Unicode Font Initiative characters"
  homepage "https://folk.uib.no/hnooh/mufi/fonts/"

  disable! date: "2026-01-24", because: :no_longer_available

  font "AND_SCR_WEB_#{version}/Andron Scriptor Web.ttf"

  zap :not_required
end
