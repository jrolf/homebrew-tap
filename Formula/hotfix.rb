class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/d1/75/60552ae8251348c37b4b074de8d873b22d37e4c69649991b59ad5692630e/hotfix_coder-0.14.3.tar.gz"
  sha256 "fbc139a014ce4a3b0ffe045060fb56bd1b351304a44a2b283bfbad56d322403b"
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
    assert_match "0.14.3", shell_output("#{bin}/hotfix --version")
  end
end
