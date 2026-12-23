cask "font-commit-mono" do
  version "1.143"
  sha256 "f7d1f26a7c7554800a996f76f5d706bf0648b936ca2a66b5bc4d46e3a2c49ed0"

  url "https://github.com/eigilnikolajsen/commit-mono/releases/download/v#{version}/CommitMono-#{version}.zip"
  name "Commit Mono"
  desc "Monospaced programming typeface with optical spacing adjustments"
  homepage "https://commitmono.com/"

  font "CommitMono-#{version}/CommitMono-400-Italic.otf"
  font "CommitMono-#{version}/CommitMono-400-Regular.otf"
  font "CommitMono-#{version}/CommitMono-700-Italic.otf"
  font "CommitMono-#{version}/CommitMono-700-Regular.otf"

  zap :not_required
end
