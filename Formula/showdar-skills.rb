class ShowdarSkills < Formula
  desc "Software engineering lifecycle skills for coding agents"
  homepage "https://github.com/caongocquy/showdar-skills"
  version "0.19.4"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.4/showdar-skills-darwin-arm64.tar.gz"
    sha256 "6c3d2f5f9f5a9f44ece65f74ca4c9a7b088e7ff5275554eaa0f35a5127c413da"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.4/showdar-skills-darwin-x64.tar.gz"
    sha256 "89b35329125a2b97600e96bbdc1b99679911004252126bd118eb7c279d6173a5"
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
