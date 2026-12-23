NESASM=/d/ldsmith/tools/nesasm/nesasm.exe

nes_demo.nes: nes_main.asm nes_audio.asm nes_controller.asm nes_data.asm nes_init.asm nes_nmi.asm
	mkdir -p ./out
	${NESASM} nes_main.asm -o out/nes_demo.nes
clean:
	rm out/nes_demo.nes
