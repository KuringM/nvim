import vim


def math():
    """Exclude Markdown code blocks before checking VimTeX math zones."""
    if vim.eval("&filetype") == "markdown":
        group = vim.eval("synIDattr(synID(line('.'), col('.'), 1), 'name')")
        if "mkdNonListItemBlock" in group:
            return False
    return vim.eval("vimtex#syntax#in_mathzone()") == "1"


def text():
    return vim.eval("vimtex#syntax#in_mathzone()") == "0"


def html_text():
    return vim.eval("&filetype") == "html" and text()
