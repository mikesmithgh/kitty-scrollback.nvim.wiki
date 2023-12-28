#!/usr/bin/env bash

printf 'upload all videos to github and replace uploaded_movs array with new urls'
read -r

mapfile -t movs < <(find assets/ -name '*.mov' |
	grep -o 'kitty_scrollback.*mov' |
	rev | cut -c5- | rev | sort | cut -c35-)

uploaded_movs=(
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d5ef0bd1-adba-4302-b05d-b01df53c8c28
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/95b51e35-cbd1-41ca-ba08-2cd8e77bd516
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/ec54b0f5-cc7e-44de-9670-3c1c730adcdf
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d0cbed06-f859-43d9-8af8-de0bf475945f
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/460cc0c4-0ef4-45d9-a65f-586e038fb1be
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/27f7dfde-39c3-4b2b-875b-dbc46e91defb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/59281b17-5181-4d1b-8ab9-388daadfd83f
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/fef12de2-813e-4ad7-8f2e-a65070b90ae9
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/5eb06791-b9e7-415a-a2ab-de47e0b0be5c
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/53f866a3-9963-489f-b84a-4337b72d7a33
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/7274d1ce-08c8-4b76-96fb-55c77386aaa3
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/458edccb-93ba-45e4-a700-ced2e735b75b
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/14a683d8-3a8d-487a-ae71-a906f6b29eeb
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c5d2c454-d3aa-4d4a-a75e-21f870135e69
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/98e429e5-6d59-4833-972a-e51568267cde
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/40c9efe6-0af5-4bf8-9e7e-99f2e0b660ce
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2f4616ca-9f9d-45e3-8df8-7cec25ee0d00
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/86435f52-1181-434e-abb3-1a97e502bd89
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c3d3e134-535b-4a62-8c39-c1e67053ba36
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/50e15f6b-8cff-49c8-b981-81c6912558ea
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/8eb15700-4529-4df1-8c82-88fd448b30cf
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/86704813-997b-4306-95ea-6ec29c06539e
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/83cb38e8-f1c3-4edd-ab50-a9e20f8527a2
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/1f9dd21e-7bb3-4d0c-b3ef-3ec5a54167fd
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/810dd3a0-5b0e-4e0f-bf05-f51355b6121a
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/b7a36f6f-7823-4f96-8491-00f9ddee3ff5
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/f02dc31f-6372-4e77-99aa-71b6c0d1be39
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/46f3a5cf-9434-47d7-8878-1bddb689da52
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/353d884e-98bd-4fdf-bbe7-a1cfc3866d29
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2b5fd6d7-e8a4-4db2-9a41-3f36d7e0287c
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/c772b9d8-ba35-4333-8c7d-eeee2d5a7870
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d2036358-9190-40d7-b1ce-55cba361fc93
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/2c85e581-8e51-404a-8ad9-4478bbe1900a
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/afb70728-4ab4-4c17-a4cb-06b6abd1f7b2
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/d18ed51e-7ebb-4280-b7ee-660bb84d557a
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/4f086eea-da05-42fb-8e5c-dd69ea76ba01
https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/31a291e5-c689-4768-97dc-e7bdb5ae6c32
)

idx=0

for mov in "${movs[@]}"; do
	mdfile="videos/$mov.md"
	{
		echo "<p align='center'><b>$mov</b></p>"
		echo ""
		echo "${uploaded_movs[$idx]}"
		echo ""
		echo ""
	} >"$mdfile"
	idx=$((idx + 1))
done
