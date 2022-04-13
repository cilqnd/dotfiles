local M = {}

function M.setup()
  require('skkeleton_indicator').setup({
    eijiHlName = 'LineNr',
    hiraHlName = 'String',
    kataHlName = 'Todo',
    hankataHlName = 'Special',
    zenkakuHlName = 'LineNr',
  })
end

return M
