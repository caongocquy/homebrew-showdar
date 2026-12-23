class CodeAtlas < Formula
  desc "Local-first code intelligence engine with optional AI"
  homepage "https://github.com/caongocquy/code-atlas"
  version "1.7.0"
  license "ISC"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.7.0/code-atlas-darwin-arm64.tar.gz"
    sha256 "2936e44465393e76770a3fe07c9f29a593c5a71c2b81c37247a48f963c0d6fc7"
  end

  on_intel do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.7.0/code-atlas-darwin-x64.tar.gz"
    sha256 "bd7afc517e38f4c8d32cd64b184a634f3716e5dfb0434591e68c9b705ba611a3"
  end

  def install
    libexec.install Dir["*"]

    (bin/"code-atlas").write <<~SH
      #!/bin/sh
      exec "#{libexec}/runtime/node" "#{libexec}/node_modules/@showdar2112/code-atlas/dist/cli.js" "$@"
    SH
    (bin/"code-atlas").chmod 0755
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/code-atlas --version")
  end
end
