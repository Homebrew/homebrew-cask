cask "structuredlogviewer" do
  arch arm: "arm64", intel: "x64"

  version "2.3.285"
  sha256 arm:   "e2b2b529fdae725be54f20dd2d1c0db11ed6fc030f09150cc4c8eb981f25a985",
         intel: "19b3d7336eef08b9eb68bebab5c7565d31a888b8854a160669664168359dc299"

  url "https://github.com/KirillOsenkov/MSBuildStructuredLog/releases/download/v#{version}/StructuredLogViewer-#{arch}.dmg"
  name "Structured Log Viewer"
  desc "Interactive log viewer for MSBuild structured logs (*.binlog)"
  homepage "https://msbuildlog.com/"

  depends_on macos: :monterey

  app "StructuredLogViewer.app"

  zap :not_required
end
