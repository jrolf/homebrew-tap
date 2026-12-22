class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/11/d4/221eb159854aef6313ed2cc3f05a6d17d85fbd73b95d4032965619961aec/hotfix_coder-0.16.1.tar.gz"
  sha256 "14c24de562ca787237f0809015b300b82c6b706778cf0156322c196c90361840"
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
    assert_match "0.16.1", shell_output("#{bin}/hotfix --version")
  end
end
