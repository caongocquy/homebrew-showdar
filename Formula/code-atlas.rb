class CodeAtlas < Formula
  desc "Local-first code intelligence engine with optional AI"
  homepage "https://github.com/caongocquy/code-atlas"
  version "1.10.0"
  license "ISC"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.10.0/code-atlas-darwin-arm64.tar.gz"
    sha256 "ff9073b9a60342aa8392eef4928bf5308958fd4904e66e692f240909833d86c7"
  end

  on_intel do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.10.0/code-atlas-darwin-x64.tar.gz"
    sha256 "5cf05bd5a1b70c0b4fa7868886cd21dc095aeccb3530e911f4f6787546ee345c"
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
