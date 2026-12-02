cask "android-platform-tools" do
  os macos: "darwin", linux: "linux"

  version "37.0.3"
  sha256 arm:          "df21339b9371fef9b19264404338dc686f59a88a1dce634b963da344909001d6",
         intel:        "df21339b9371fef9b19264404338dc686f59a88a1dce634b963da344909001d6",
         x86_64_linux: "214548146cadb2ca3508143d8a1d4be4c59de5bb837253e3ede89ed74cf450d1"

  on_linux do
    depends_on arch: :x86_64
  end

  url "https://dl.google.com/android/repository/platform-tools_r#{version}-#{os}.zip"
  name "Android SDK Platform-Tools"
  desc "Android SDK component"
  homepage "https://developer.android.com/tools/releases/platform-tools"

  # This `livecheck` block naively splits the HTML text on headings as a way of
  # trying to identify which releases are Canary. This relies on the existing
  # HTML structure, where the canary text (e.g. "Canary: November 2026",
  # "Never released past Canary due to issue #123") appears after the version
  # heading and before any other heading (e.g. another version or a subheading
  # for a specific tool). This is fragile and may break in the future if the
  # release note text format doesn't remain consistent.
  livecheck do
    url :homepage
    regex(/data-text=["']?[^"' >]*?v?(\d+(?:\.\d+)+)["'> (]/i)
    strategy :page_match do |page, regex|
      page.split(/<h\d+/i).filter_map do |section|
        next if section.match?(/Canary/i)

        section[regex, 1]
      end
    end
  end

  binary "#{staged_path}/platform-tools/adb"
  binary "#{staged_path}/platform-tools/etc1tool"
  binary "#{staged_path}/platform-tools/fastboot"
  binary "#{staged_path}/platform-tools/hprof-conv"
  binary "#{staged_path}/platform-tools/make_f2fs"
  binary "#{staged_path}/platform-tools/make_f2fs_casefold"
  binary "#{staged_path}/platform-tools/mke2fs"

  zap :not_required
end
