" Place this file in $HOME/.vim/plugin

" ----- .his -----
" Method
hi IRONGATEHisHttpMethod             guifg=Green

" Protocol
hi IRONGATEHisProtocolHttps          guifg=Blue
hi IRONGATEHisProtocolHttp           guifg=Red

" Status Code
hi IRONGATEHisScodeSwitch            guifg=Blue
hi IRONGATEHisScodeSuccess           guifg=Green
hi IRONGATEHisScodeRedirect          guifg=Yellow
hi IRONGATEHisScodeClientError       guifg=Red
hi IRONGATEHisScodeServerError       guifg=Red

" Content Length
hi IRONGATEhttpContentLength         guifg=Blue

" Host
hi IRONGATEHost                      guifg=Grey

" Uri
hi IRONGATEUri                       guifg=Yellow

" ----- .req -----
" Method
hi IRONGATEReqMethod                 guifg=Green

" URI
hi IRONGATEReqUri                    guifg=Orange

" Version
hi IRONGATEReqHttpVersion            guifg=Blue

" Header Key
hi IRONGATEReqHeaderKey              guifg=Yellow

" Header Value
hi IRONGATEReqHeaderValue            guifg=Orange

" ----- .res -----
" Status Code
hi IRONGATEResScodeSwitch            guifg=Blue
hi IRONGATEResScodeSuccess           guifg=Green
hi IRONGATEResScodeRedirect          guifg=Yellow 
hi IRONGATEResScodeClientError       guifg=Red
hi IRONGATEResScodeServerError       guifg=Red

" Http version
hi IRONGATEResHttpVersion            guifg=Blue

" Header Key
hi IRONGATEResHeaderKey              guifg=Orange

" Header Value
hi IRONGATEResHeaderValue            guifg=Yellow

" ----- Interceptor -----
hi IRONGATEIStatusLineOn             guibg=red
hi IRONGATEIStatusLineOff            guibg=black
