cask "launcher" do
  version "0.2.0"
  sha256 "463045662097a44cfaf9cd5bfe74cc2b8ad3ac4c751688dacb65611c81316de1"

  url "https://github.com/garthdw/launcher/releases/download/v#{version}/launcher-v#{version}-aarch64-apple-darwin.zip"
  name "Launcher"
  desc "Keyboard launcher with a calculator, unit conversion and window management"
  homepage "https://github.com/garthdw/launcher"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Launcher.app"
  binary "#{appdir}/Launcher.app/Contents/MacOS/Launcher", target: "launcher"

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
