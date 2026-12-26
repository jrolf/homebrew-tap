class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/a8/58/45a0de7339a0110f5d605fe6e00f4cf5992a192b2545b29f1042fc92c8d2/hotfix_coder-0.16.4.tar.gz"
  sha256 "f7be066c49deb7d3b9531897b5eb03309b521f5d393ba330d756f62316ea9ffe"
  license "MIT"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    ENV["UV_TOOL_DIR"] = libexec.to_s
    ENV["UV_TOOL_BIN_DIR"] = bin.to_s
    ENV["UV_PYTHON_INSTALL_DIR"] = (libexec/"python").to_s
    system "uv", "tool", "install", "--python", python, buildpath
    tool_python = libexec/"hotfix-coder/bin/python"
    system "uv", "pip", "install", "--python", tool_python, "tzdata"
  end

  test do
    assert_match "0.16.4", shell_output("#{bin}/hotfix --version")
  end
end
