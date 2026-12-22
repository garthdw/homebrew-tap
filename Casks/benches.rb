cask "benches" do
  version "0.7.0"
  sha256 "c88b0b0a3298bbba142a7885fb64272d7787422bbc4f4298cbd969a7c3830c4f"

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
