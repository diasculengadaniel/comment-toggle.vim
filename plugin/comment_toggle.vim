" =========================================================
" Comment Toggle - Versão inteligente
" Autor: Dias Daniel & ChatGPT
" Licença: MIT
" =========================================================

if exists('g:loaded_comment_toggle')
  finish
endif
let g:loaded_comment_toggle = 1

function! ToggleComment() range
    " Detectar estilo baseado no filetype
    if &filetype =~# '\v^(c|cpp|java|javascript|typescript|go|rust)$'
        let l:line_comment = '//'
        let l:block_start = '/*'
        let l:block_end   = '*/'
    elseif &filetype =~# '\v^(python)$'
        let l:line_comment = '#'
        let l:block_start = '"""'
        let l:block_end   = '"""'
    elseif &filetype =~# '\v^(ruby|perl|sh|bash)$'
        let l:line_comment = '#'
        let l:block_start = ''
        let l:block_end   = ''
    elseif &filetype =~# '\v^(lua)$'
        let l:line_comment = '--'
        let l:block_start = '--[['
        let l:block_end   = ']]'
    else
        " Padrão genérico
        let l:line_comment = '//'
        let l:block_start = '/*'
        let l:block_end   = '*/'
    endif

    let l:line_count = a:lastline - a:firstline + 1

    " Função auxiliar: verifica se todas as linhas já têm comentário de linha
    function! s:all_line_commented(start, end, marker) abort
        for lnum in range(a:start, a:end)
            if getline(lnum) !~ '^\s*' . escape(a:marker, '/-*#')
                return 0
            endif
        endfor
        return 1
    endfunction

    " --- Caso 1: comentário de linha ---
    if l:line_count == 1 || l:block_start == ''
        if s:all_line_commented(a:firstline, a:lastline, l:line_comment)
            " Descomentar
            for lnum in range(a:firstline, a:lastline)
                call setline(lnum, substitute(getline(lnum), '^\s*' . escape(l:line_comment, '/-*#') . '\s*', '', ''))
            endfor
        else
            " Comentar
            for lnum in range(a:firstline, a:lastline)
                call setline(lnum, l:line_comment . ' ' . getline(lnum))
            endfor
        endif
        return
    endif

    " --- Caso 2: comentário de bloco ---
    let l:first_text = getline(a:firstline)
    let l:last_text  = getline(a:lastline)

    if l:first_text =~ '^\s*' . escape(l:block_start, '/-*[]') && l:last_text =~ escape(l:block_end, '/-*[]') . '\s*$'
        " Remover bloco
        call setline(a:firstline, substitute(l:first_text, '^\s*' . escape(l:block_start, '/-*[]') . '\s*', '', ''))
        call setline(a:lastline, substitute(l:last_text, '\s*' . escape(l:block_end, '/-*[]') . '\s*$', '', ''))
    else
        " Adicionar bloco
        call setline(a:firstline, l:block_start . ' ' . l:first_text)
        call setline(a:lastline, l:last_text . ' ' . l:block_end)
    endif
endfunction

" Mapear para uso rápido
xnoremap <leader>t :<C-u>call ToggleComment()<CR>
nnoremap <leader>t :call ToggleComment()<CR>
