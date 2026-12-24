class CodeAtlas < Formula
  desc "Local-first code intelligence engine with optional AI"
  homepage "https://github.com/caongocquy/code-atlas"
  version "1.8.0"
  license "ISC"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.8.0/code-atlas-darwin-arm64.tar.gz"
    sha256 "9a566b7e10c9cc29acdc476cf741d22177bcffca8dd64ea2173cb78ef390a084"
  end

  on_intel do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.8.0/code-atlas-darwin-x64.tar.gz"
    sha256 "ed6ce0f9eacdf425684a09b894308f805341e8761a1a612280aca26b88e92b94"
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
