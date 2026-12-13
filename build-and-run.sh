tr 'A-Z' 'a-z' < aint.bas | tr -d '\r' > clean.bas
petcat -w2 -o aint.prg -- clean.bas
petcat -2 aint.prg
c1541 -format "aint,01" d64 aint.d64 -attach aint.d64 -write aint.prg aint
x64sc -autostart aint.d64:aint
