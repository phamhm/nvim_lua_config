local F = require("utils.functions")
local alt_key = F.alt_key
local map = F.map

local function opts(desc_text, bufnr)
  return {desc="Markdown "..desc_text, buffer = bufnr or true, noremap = false, silent = true}
end

local help = function(cmd)
  return function()
    vim.cmd('h '..cmd)
  end
end

local mkdn_commands = {
  { text = 'MkdnEnter', fn = help('MkdnEnter') },
  { text = 'MkdnNextLink', fn = help('MkdnNextLink') },
  { text = 'MkdnPrevLink', fn = help('MkdnPrevLink') },
  { text = 'MkdnNextHeading', fn = help('MkdnNextHeading') },
  { text = 'MkdnPrevHeading', fn = help('MkdnPrevHeading') },
  { text = 'MkdnNextHeadingSame', fn = help('MkdnNextHeadingSame') },
  { text = 'MkdnPrevHeadingSame', fn = help('MkdnPrevHeadingSame') },
  { text = 'MkdnGoBack', fn = help('MkdnGoBack') },
  { text = 'MkdnGoForward', fn = help('MkdnGoForward') },
  { text = 'MkdnCreateLink', fn = help('MkdnCreateLink') },
  { text = 'MkdnCreateLinkFromClipboard', fn = help('MkdnCreateLinkFromClipboard') },
  { text = 'MkdnCreateFootnote', fn = help('MkdnCreateFootnote') },
  { text = 'MkdnRenumberFootnotes', fn = help('MkdnRenumberFootnotes') },
  { text = 'MkdnRefreshFootnotes', fn = help('MkdnRefreshFootnotes') },
  { text = 'MkdnFollowLink', fn = help('MkdnFollowLink') },
  { text = 'MkdnDestroyLink', fn = help('MkdnDestroyLink') },
  { text = 'MkdnTagSpan', fn = help('MkdnTagSpan') },
  { text = 'MkdnMoveSource', fn = help('MkdnMoveSource') },
  { text = 'MkdnDeadLinks', fn = help('MkdnDeadLinks') },
  { text = 'MkdnBacklinks', fn = help('MkdnBacklinks') },
  { text = 'MkdnBacklinksRefresh', fn = help('MkdnBacklinksRefresh') },
  { text = 'MkdnYankAnchorLink', fn = help('MkdnYankAnchorLink') },
  { text = 'MkdnYankFileAnchorLink', fn = help('MkdnYankFileAnchorLink') },
  { text = 'MkdnIncreaseHeading', fn = help('MkdnIncreaseHeading') },
  { text = 'MkdnDecreaseHeading', fn = help('MkdnDecreaseHeading') },
  { text = 'MkdnIncreaseHeadingOp', fn = help('MkdnIncreaseHeadingOp') },
  { text = 'MkdnDecreaseHeadingOp', fn = help('MkdnDecreaseHeadingOp') },
  { text = 'MkdnToggleToDo', fn = help('MkdnToggleToDo') },
  { text = 'MkdnSortToDoList', fn = help('MkdnSortToDoList') },
  { text = 'MkdnUpdateNumbering', fn = help('MkdnUpdateNumbering') },
  { text = 'MkdnChangeListType', fn = help('MkdnChangeListType') },
  { text = 'MkdnNewListItem', fn = help('MkdnNewListItem') },
  { text = 'MkdnNewListItemBelowInsert', fn = help('MkdnNewListItemBelowInsert') },
  { text = 'MkdnNewListItemAboveInsert', fn = help('MkdnNewListItemAboveInsert') },
  { text = 'MkdnExtendList', fn = help('MkdnExtendList') },
  { text = 'MkdnTable', fn = help('MkdnTable') },
  { text = 'MkdnTableFormat', fn = help('MkdnTableFormat') },
  { text = 'MkdnTableNextCell', fn = help('MkdnTableNextCell') },
  { text = 'MkdnTablePrevCell', fn = help('MkdnTablePrevCell') },
  { text = 'MkdnTableCellNewLine', fn = help('MkdnTableCellNewLine') },
  { text = 'MkdnTableNextRow', fn = help('MkdnTableNextRow') },
  { text = 'MkdnTablePrevRow', fn = help('MkdnTablePrevRow') },
  { text = 'MkdnTableNewRowBelow', fn = help('MkdnTableNewRowBelow') },
  { text = 'MkdnTableNewRowAbove', fn = help('MkdnTableNewRowAbove') },
  { text = 'MkdnTableNewColAfter', fn = help('MkdnTableNewColAfter') },
  { text = 'MkdnTableNewColBefore', fn = help('MkdnTableNewColBefore') },
  { text = 'MkdnTableDeleteRow', fn = help('MkdnTableDeleteRow') },
  { text = 'MkdnTableDeleteCol', fn = help('MkdnTableDeleteCol') },
  { text = 'MkdnTableAlignLeft', fn = help('MkdnTableAlignLeft') },
  { text = 'MkdnTableAlignRight', fn = help('MkdnTableAlignRight') },
  { text = 'MkdnTableAlignCenter', fn = help('MkdnTableAlignCenter') },
  { text = 'MkdnTableAlignDefault', fn = help('MkdnTableAlignDefault') },
  { text = 'MkdnTablePaste', fn = help('MkdnTablePaste') },
  { text = 'MkdnTableFromSelection', fn = help('MkdnTableFromSelection') },
  { text = 'MkdnIndentListItem', fn = help('MkdnIndentListItem') },
  { text = 'MkdnDedentListItem', fn = help('MkdnDedentListItem') },
  { text = 'MkdnTab', fn = help('MkdnTab') },
  { text = 'MkdnSTab', fn = help('MkdnSTab') },
  { text = 'MkdnFoldSection', fn = help('MkdnFoldSection') },
  { text = 'MkdnUnfoldSection', fn = help('MkdnUnfoldSection') },
  { text = 'MkdnCleanConfig', fn = help('MkdnCleanConfig') },
  { text = 'Mkdnflow', fn = help('Mkdnflow') },
}

return {
  { -- https://github.com/hakonharnes/img-clip.nvim
    "HakonHarnes/img-clip.nvim",
    event = "VeryLazy",
    opts = {
      filetypes = {
        markdown = {
          dir_path = string.format("%s/%s",vim.g.m_notes_path, "assets/images/"),
          use_absolute_path = true,
          template = "![$LABEL]($FILE_PATH)\n\n$CURSOR",
        },
      },
    },
    keys = { },
  },
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = "cd app && npm install",
  },
  {
    'jedi-knights/yaml.nvim',
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      enabled = false,
      anti_conceal = {enabled = false},
    }
  },
  { -- https://github.com/jakewvincent/mkdnflow.nvim#statusline-components
    "jakewvincent/mkdnflow.nvim",
    ft = "markdown", -- or 'event = "VeryLazy"'
    config = function()
      require('mkdnflow').setup({
        modules = {
          links    = true,
          yaml     = true,
          conceal  = true,
          folds    = false,
          foldtext = false,
        },
        cursor = {
          jump_patterns = { "%[%[" },
        },
        mappings = {
          MkdnToggleToDo = {{'n', 'v'}, '<leader>tt'} -- Remaps to <leader>tt
        },
        on_attach = function(bufnr)
          map({"n", "i" }, alt_key("<%s-t>"), "<cmd>MkdnTableFormat<CR>", opts("format table", bufnr))
          map("n", alt_key("<%s-f>"), "gwap", opts("format pagraph", bufnr))
          map("n", alt_key("<%s-m>"), "<cmd>RenderMarkdown toggle<CR>", opts("Render Markdown Toggle", bufnr))

          map({'n', 'i'}, '>>', "<cmd>MkdnIndentListItem<CR>" , opts("Markdown indent list", bufnr))
          map({'n', 'i'}, '<<', "<cmd>MkdnDedentListItem<CR>", opts("Markdown deindent list", bufnr))
          map({'n'}, '<leader>fl',
            function()
              local path = vim.fn.expand("%:p")
              F.snacks_grep_markdown(path)
            end, opts("markdown headers", bufnr))

          map("n", "<leader>mq", function()
            local reg = string.format("```text\n%s\n```",vim.fn.getreg("+"))
            local lines = vim.split(reg, "\n")

            vim.api.nvim_put(lines, "l", true, false)
          end, opts("markdown quote from register @+", bufnr))

          map("n", "<leader>m?", 
            function() 
              F.menu_commands(mkdn_commands, "Mkdn Flow Commands", "")
            end,
            opts( "open help file for mkdn flow" ))

          map("n", "gF", function()
            local line = vim.api.nvim_get_current_line()
            -- Match markdown link syntax: [text](path_or_url)
            local link = line:match("%[.-%]%((.-)%)")

            if link then
              local md_link_item = {text = line, link = link}
              F.open_md_link(md_link_item)
            else
              -- Fallback to default gF behavior if no markdown link is under cursor
              vim.cmd("normal! gF")
            end
          end, opts("Open markdown link or fallback to gF"))

          -- append to end of header
          -- pass in a count for how many hashes
          -- TODO: determine most used case. Add sibling/children or just a line
          map("n", "<leader>ma",
            function()
              local line = vim.api.nvim_get_current_line()

              local levels = vim.v.count
              local fn = function(heading)
                local default = levels > 0 and string.rep("#", levels) .. " " or ""
                vim.ui.input({prompt = "Enter a line: ", default = default}, function(new_header)
                  if new_header and new_header ~= "" then
                    vim.api.nvim_buf_set_lines(0, heading.end_line, heading.end_line, false, {"", new_header, ""})
                    vim.api.nvim_win_set_cursor(0, {heading.end_line+1, 0})
                  end
                end)
              end

              F.append_to_heading(line, fn)
            end,
            opts("Append to end of header"))

          map("n", "<leader>mn",
            function()
              local line = vim.api.nvim_get_current_line()

              local append_line = function(row)
                local new_header = string.format("- %s", os.date("%Y-%m-%d %I:%M%p: "))
                vim.api.nvim_buf_set_lines(0, row, row, false, {new_header})
                vim.api.nvim_win_set_cursor(0, {row+1, 0})
                vim.api.nvim_feedkeys('A', 'n', false)
              end

              if not vim.startswith(line, "#")  then
                local row = vim.api.nvim_win_get_cursor(0)[1]
                append_line(row)
                return
              end

              local fn = function(heading)
                append_line(heading.end_line)
              end

              F.append_to_heading(line, fn)
            end,
            opts("markdown append dated * to heading"))

          vim.opt_local.wrap           = true
          vim.opt_local.linebreak      = true
          vim.opt_local.breakindent    = true
          vim.opt_local.breakindentopt = "list:-1"
          vim.opt_local.colorcolumn    = ""
          vim.opt_local.conceallevel   = 0
          vim.opt_local.number         = true
          vim.opt_local.relativenumber = true
        end,
      })
    end,
  }
}
