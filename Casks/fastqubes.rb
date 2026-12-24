# Made by packaging/homebrew/make_cask.py in https://github.com/amadrafi/FastQubes: change it there.
cask "fastqubes" do
  version "0.3.0"
  sha256 "93df5c2f252c02dcc9d639228f14c5cd0404096401c91ac503c369979f591854"

  url "https://github.com/amadrafi/FastQubes/releases/download/v#{version}/FastQubes-#{version}.tar.xz"
  name "FastQubes"
  desc "Speedcubing timer that reads your solves with a webcam"
  homepage "https://github.com/amadrafi/FastQubes"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "FastQubes.app"
  # Opens the app; with arguments it runs the engine itself (fastqubes --help).
  command_wrapper "fastqubes", content: <<~SH
    #!/bin/bash
    app="#{appdir}/FastQubes.app"
    [ $# -eq 0 ] && exec /usr/bin/open "$app"
    export FASTQUBES_MODELS="$app/Contents/Resources/models"
    exec "$app/Contents/Resources/engine/bin/python3" -I -B -m mlcube.web.main "$@"
  SH

  # The app has no paid Apple certificate, so macOS would refuse to open it while it is marked as
  # from the internet. Homebrew has checked that it is the released file (sha256 above).
  postflight_steps do
    run "/usr/bin/xattr", args:           ["-dr", "com.apple.quarantine", "{{appdir}}/FastQubes.app"],
                          writable_paths: ["FastQubes.app"], writable_base: :appdir
  end

  uninstall quit: "dev.amadrafi.fastqubes"

  zap trash: [
    "~/Library/Application Support/dev.amadrafi.fastqubes",
    "~/Library/Caches/dev.amadrafi.fastqubes",
    "~/Library/Logs/FastQubes",
    "~/Library/WebKit/dev.amadrafi.fastqubes",
  ]

  caveats <<~EOS
    FastQubes is in your Applications folder. macOS asks once for the camera.

    Your solves and their videos stay when you uninstall it. They are kept in:
      ~/Library/Application Support/FastQubes
  EOS
end
