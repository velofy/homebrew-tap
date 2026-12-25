cask "fastdive" do
  version "1.9.0"
  sha256 "0591f037a3f307c650481e486f959ebd0ba388c1d255dea0d038cb7b67433bea"

  url "https://github.com/velofy/fastdive/releases/download/v#{version}/Fastdive-mac.dmg"
  name "Fastdive"
  desc "Voice companion that sees your screen and does what you say"
  homepage "https://fastdive.velofy.co/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Fastdive.app"

  # Fastdive is signed with its own key but not notarised, so Gatekeeper would
  # otherwise refuse the first launch. Installing through this tap is already
  # an explicit act of trust in the source, so the quarantine flag is cleared
  # here instead, as for the other apps.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Fastdive.app"]
  end

  uninstall quit: "co.velofy.fastdive"

  zap trash: [
    "~/Library/Application Support/Fastdive",
    "~/Library/Preferences/co.velofy.fastdive.plist",
  ]
end
