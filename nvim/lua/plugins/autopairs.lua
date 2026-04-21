-- plugin to automatically complete structures that come in pairs (quotes, braces) 
return {
    'windwp/nvim-autopairs',
    event = "InsertEnter",
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
        require("nvim-autopairs").setup({
            check_ts = true, -- Tells autopairs to use Treesitter
            ts_config = {
                lua = {'string'},-- don't add pairs in lua string treesitter nodes
                javascript = {'template_string'},
            }
        })
    end
}
