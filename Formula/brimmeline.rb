class Brimmeline < Formula
  desc "Cognitive warm-up tool for the terminal"
  homepage "https://brimmeline.com"
  url "https://github.com/brimmeline/brimmeline/releases/download/v0.6.1/brimmeline-cli-v0.6.1.zip"
  sha256 "90043be7d5114e686916ef2f5502498686dde6b05cd73e8aef44795cd7ca45e8"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "brimmeline.mjs", "glove-dat.bin"
    prefix.install "LICENSE", "READING_CREDITS.md"
    (bin/"brimmeline").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/brimmeline.mjs" "$@"
    SH
    chmod 0755, bin/"brimmeline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brimmeline --version")
    assert_match "brimmeline #{version}", shell_output("#{bin}/brimmeline --help")
    assert_match "preset 0", shell_output("#{bin}/brimmeline --plate-demo=0 --no-color")
  end
end
