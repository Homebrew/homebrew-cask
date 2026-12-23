cask "writer" do
  version "0.9.0"
  sha256 "32742c05a16006273d8456b8d5d636a86a4c6b611bac063c893c1cb89b3da64c"

  url "https://github.com/joelbqz/writer-computer/releases/download/v#{version}/Writer_#{version}_aarch64.dmg"
  name "Writer"
  desc "Local-first Markdown editor"
  homepage "https://writer.computer/"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Writer.app"
  binary "#{appdir}/Writer.app/Contents/MacOS/desktop", target: "writer"

  zap trash: [
    "~/Library/Application Support/com.writer-computer",
    "~/Library/Caches/com.writer-computer",
    "~/Library/WebKit/com.writer-computer",
  ]
end
