NESASM=/d/ldsmith/tools/nesasm/nesasm.exe

nes_audio.nes: nes_audio.asm
	mkdir -p ./out
	${NESASM} nes_audio.asm -o out/nes_audio.nes
clean:
	rm out/nes_audio.nes
