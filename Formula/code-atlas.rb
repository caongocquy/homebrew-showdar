class CodeAtlas < Formula
  desc "Local-first code intelligence engine with optional AI"
  homepage "https://github.com/caongocquy/code-atlas"
  version "1.11.0"
  license "ISC"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.11.0/code-atlas-darwin-arm64.tar.gz"
    sha256 "54c55ca71f5196bcf289b185bd43577842f787574ac8540aed17723974cc98fb"
  end

  on_intel do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.11.0/code-atlas-darwin-x64.tar.gz"
    sha256 "18697de7ef98e74c7a9df75ca11b42ca2c5702d5577118bda66713e60508b71e"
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
