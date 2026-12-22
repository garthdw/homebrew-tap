cask "benches" do
  version "0.6.1"
  sha256 "da2f77c872c55f99ee4aacd96cf3717929155141f0c177e79b53a26d7e385710"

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
