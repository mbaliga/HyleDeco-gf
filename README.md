# Hyle Deco

Hyle Deco is a single-weight display face drawn from the way architects letter their drawings.

![Hyle Deco](documentation/image1.png)

Every stroke is 44 units wide on a 1000 unit em. Slopes keep to 22 degrees. The crossbars sit low, at the waist of the letter, and the full stop is a small wedge. The letters are deliberately uneven: C, G and U lean in from the top left, W and M are lopsided, and the single and double quotes have their own tails. The aim is that each letter stays recognisable when a drawing is worn or badly copied.

The lowercase takes its structure from the designer's own hand lettering and its curves from the capitals. The sweep of N becomes the shoulder of n, h, m and r. The bow of D becomes the bowl of a, b, d, p and q. The leaning stroke of U begins u and w.

![Letters and their capitals](documentation/image2.png)

## Character set

GF Latin Core, with proportional figures by default and tabular figures under `tnum`. Marks attach by anchor, so combining accents work as well as the precomposed letters.

## Building

```
make build
make test
```

`make build` uses [gftools builder](https://github.com/googlefonts/gftools) and `sources/config.yaml`. `make test` needs [fontspector](https://github.com/fonttools/fontspector).

The UFO in `sources/` is the working source.

## Changelog

**Version 3.007.** The euro, pound, dollar and rupee signs return to the designer's own drawing, a little lower than the figures. Single and double quotes keep different tails, the upper dot of the colon and semicolon stands on its head, and the inverted exclamation mark sits at cap height. Cleaner corners in €, ß and Ą.

**Version 3.006.** Larger full stop, comma, quotes and dots. The euro, pound, dollar and rupee signs stand at the height of the figures. Smoother joins in C, G, 6, 9 and the question mark. W at the full stroke weight. Slanting pairs such as AV and LT kerned closer, and accents kept clear of their neighbours. Overlapping strokes share their corner points, so no short steps are left.

**Version 3.005.** A comma below for Romanian and Latvian, in place of the cedilla. Œ in one piece. Cleaner corner on ẞ.

**Version 3.004.** Capitals given the same even room. The slant and bar of the 4 meet in one corner.

**Version 3.003.** Figures given even room, and the feet of 3 and 5 set on the baseline.

**Version 3.002.** Redrawn from clean outlines. New lowercase, accents, spacing and kerning. Regular only; the earlier slanted Italic is withdrawn.

## License

SIL Open Font License, Version 1.1. See [OFL.txt](OFL.txt).
