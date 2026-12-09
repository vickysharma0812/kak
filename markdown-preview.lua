-- Pandoc filter for :markdown-preview (see kakrc).
--
-- Skylighting reads ```fortran as fixed-form source, where a C in column 1
-- starts a comment, so free-form code such as CALL lines shows as comments.
-- Map fortran (and f90/F90 aliases) to the fortranfree highlighter.

local free = { fortran = true, f90 = true, F90 = true, f95 = true, f03 = true, f08 = true }

local function remap(el)
  for i, class in ipairs(el.classes) do
    if free[class] then
      el.classes[i] = "fortranfree"
    end
  end
  return el
end

return {
  { CodeBlock = remap, Code = remap },
}
