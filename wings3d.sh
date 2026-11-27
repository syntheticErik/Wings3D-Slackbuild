#!/bin/sh
# Wings and its bundled cl binding live as OTP applications under @WINGSLIB@
ERL_LIBS=@WINGSLIB@
export ERL_LIBS
exec erl -noinput -run wings_start start_halt "$@"
