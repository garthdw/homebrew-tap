cask "benches" do
  version "0.8.0"
  sha256 "183af943b3e44aea3412531f8453b71c64136a6cb131b90510924dc6a823ced3"

  url "https://github.com/garthdw/benches/releases/download/v#{version}/benches-v#{version}-aarch64-apple-darwin.zip"
  name "Benches"
  desc "Workspace where each project is a group of terminals"
  homepage "https://github.com/garthdw/benches"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Benches.app"
  binary "#{appdir}/Benches.app/Contents/MacOS/Benches", target: "benches"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Benches.app"]
  end

  zap trash: [
    "~/.config/benches",
    "~/Library/Logs/benches.log",
  ]
end
