class Dml < Formula
  desc "Custom DSL for data definition like JSON, with Kotlin & ANTLR"
  homepage "https://github.com/tree-software-company/DML"
  url "https://github.com/tree-software-company/DML/releases/download/0.9.1/DML-all.jar"
  sha256 "a75cd629d607a12e440b75f9e42bee8afff7232d1af4612a7ed7c4f76a65b83c"
  license "Apache-2.0"

  depends_on "openjdk@17"

  def install
    libexec.install "DML-all.jar"
    (bin/"dml").write <<~EOS
      #!/bin/bash
      exec "#{formula_opt_bin("openjdk@17")}/java" -jar "#{libexec}/DML-all.jar" "$@"
    EOS
  end

  test do
    assert_match "DML version", shell_output("#{bin}/dml --version")
  end
end
