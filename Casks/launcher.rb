cask "launcher" do
  version "0.1.1"
  sha256 "990f979a41e1426f8a25efc7b9ee9c89606afb43f367e82fce0d83f0cc68df4a"

  url "https://github.com/garthdw/launcher/releases/download/v#{version}/launcher-v#{version}-aarch64-apple-darwin.zip"
  name "Launcher"
  desc "Keyboard launcher with a calculator, unit conversion and window management"
  homepage "https://github.com/garthdw/launcher"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Launcher.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Launcher.app"]
  end

  uninstall quit: "dev.dewet.launcher"

  zap trash: [
    "~/.config/launcher",
    "~/Library/Caches/dev.dewet.launcher",
    "~/Library/Logs/launcher.log",
    "~/Library/Logs/launcher.log.1",
  ]
end
