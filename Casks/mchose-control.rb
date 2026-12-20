cask "mchose-control" do
  version "1.0.0"
  sha256 "0c78da5fbd20116415d79be694dc76520be91a5e50cb4db89b9e4301668e57ef"

  url "https://github.com/MD-KAMRAAN-AJMAL/Mchose-Control/releases/download/v#{version}/mchose-control-macos-arm64.zip"
  name "MCHOSE Control"
  desc "Native desktop configurator for MCHOSE keyboards"
  homepage "https://github.com/MD-KAMRAAN-AJMAL/Mchose-Control"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :catalina"

  app "MCHOSE Control.app"

  caveats <<~EOS
    MCHOSE Control is not notarized by Apple. If macOS blocks the first launch,
    allow it under System Settings -> Privacy & Security, or run:
      xattr -dr com.apple.quarantine "/Applications/MCHOSE Control.app"

    On macOS, grant Input Monitoring permission in System Settings -> Privacy & Security.
  EOS
end
