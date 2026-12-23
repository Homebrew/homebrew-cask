cask "kotlin-native" do
  version "2.5.0"
  sha256 "70c5e9fd067b3f687ab9f176842b353972cbd675945cf2ed4a1f298c21112d19"

  url "https://github.com/JetBrains/kotlin/releases/download/v#{version}/kotlin-native-prebuilt-macos-aarch64-#{version}.tar.gz"
  name "Kotlin Native"
  desc "LLVM backend for Kotlin"
  homepage "https://kotlinlang.org/docs/reference/native-overview.html"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/cinterop"
  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/generate-platform"
  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/klib"
  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/konan-lldb"
  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/konanc"
  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/kotlinc-native"
  binary "kotlin-native-prebuilt-macos-aarch64-#{version}/bin/run_konan"

  zap :not_required

  caveats do
    depends_on_java "6+"
  end
end
