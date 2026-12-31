class CodeAtlas < Formula
  desc "Local-first code intelligence engine with optional AI"
  homepage "https://github.com/caongocquy/code-atlas"
  version "1.10.1"
  license "ISC"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.10.1/code-atlas-darwin-arm64.tar.gz"
    sha256 "248d9b6d45383947d3f9ac79d1349f078104b8e51e568789c5c6d93da10931ef"
  end

  on_intel do
    url "https://github.com/caongocquy/code-atlas/releases/download/v1.10.1/code-atlas-darwin-x64.tar.gz"
    sha256 "245fb5cbb889a27e3844bf7d7f59d622e52dcb281c4ecba00d57a045ab96f334"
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
