class ShowdarSkills < Formula
  desc "Software engineering lifecycle skills for coding agents"
  homepage "https://github.com/caongocquy/showdar-skills"
  version "0.19.5"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.5/showdar-skills-darwin-arm64.tar.gz"
    sha256 "27ff698fb9a28c950f64938159074a39bfa6c14ac9fef42a6c409bc9f506a9d3"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.5/showdar-skills-darwin-x64.tar.gz"
    sha256 "d04a23a60f239c8da053cd3d87f7dee005eebe190211f5cac5db46e6fdbbb4cd"
  end

  def install
    libexec.install Dir["*"]

    (bin/"showdar").write <<~SH
      #!/bin/sh
      exec "#{libexec}/runtime/node" "#{libexec}/node_modules/showdar-skills/bin/showdar.js" "$@"
    SH
    (bin/"showdar").chmod 0755
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showdar --version")
  end
end
