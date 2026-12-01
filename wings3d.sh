#!/bin/sh
# Wings and its bundled cl binding live as OTP applications under @WINGSLIB@
ERL_LIBS=@WINGSLIB@
export ERL_LIBS
# Wings re-centers the pointer during camera and tool drags, which native
# Wayland doesn't allow; run through XWayland instead. No effect under X11.
GDK_BACKEND=x11
export GDK_BACKEND
exec erl -noinput -run wings_start start_halt "$@"
