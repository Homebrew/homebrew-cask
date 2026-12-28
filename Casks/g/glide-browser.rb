cask "glide-browser" do
  arch arm: "aarch64", intel: "x86_64"

  sha256 arm:   "6322b9a3b2b48ff13f37fb8e94a04aa9f9b05a11d25ad436e9a845524d6aca74",
         intel: "8e1b533b94c060e9c173f69e2cd6bf4345c0754de52bf1c39bb1c66c849ac89c"

  on_arm do
    version "0.1.68a"
  end
  on_intel do
    version "0.1.67a"
  end

  url "https://github.com/glide-browser/glide/releases/download/#{version}/glide.macos-#{arch}.dmg"
  name "Glide Browser"
  desc "Extensible, firefox-based web browser"
  homepage "https://glide-browser.app/"

  livecheck do
    url "https://updates.glide-browser.app/versions/latest/browser/Darwin_#{arch}-gcc3/glide/update.xml"
    strategy :xml do |xml|
      xml.get_elements("//update").map { |item| item.attributes["appVersion"] }
    end
  end

  auto_updates true
  conflicts_with cask: "glide"
  depends_on :macos

  app "Glide.app"
  binary "#{appdir}/Glide.app/Contents/MacOS/glide"

  zap trash: [
        "~/Library/Application Support/Glide Browser",
        "~/Library/Application Support/glide",
        "~/Library/Caches/Glide Browser",
        "~/Library/Caches/glide",
        "~/Library/Caches/Mozilla/updates/Applications/Glide Browser",
        "~/Library/Caches/Mozilla/updates/Applications/Glide",
        "~/Library/Preferences/app.glide-browser.glide.plist",
        "~/Library/Preferences/org.mozilla.com.glide.browser.plist",
        "~/Library/Saved Application State/app.glide-browser.glide.savedState",
        "~/Library/Saved Application State/org.mozilla.com.glide.browser.savedState",
      ],
      rmdir: "~/Library/Caches/Mozilla"
end
