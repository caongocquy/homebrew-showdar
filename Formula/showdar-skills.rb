class ShowdarSkills < Formula
  desc "Software engineering lifecycle skills for coding agents"
  homepage "https://github.com/caongocquy/showdar-skills"
  version "0.19.1"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.1/showdar-skills-darwin-arm64.tar.gz"
    sha256 "1db88a776bc416a6b66304d28794fddf714081d1c1d186a9ab04a251e99426bd"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.1/showdar-skills-darwin-x64.tar.gz"
    sha256 "4f364fd8ffce5bd837ac988042db3470c05cc00277093e2fc58a5128b98ad9b2"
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
