---
titel: Kärntner Weinbaugesetz 2020 § 14 Abs 4 Z 1 verneint doppelt: bestraft wäre wörtlich, wer „nicht … nicht vollständig umsetzt“
bestimmung: § 14 Abs 4 Z 1 Kärntner Weinbaugesetz 2020 (K-WG 2020)
art: Redaktionsversehen (mutmaßlich ein „nicht“ zu viel)
issue: keines
modul: AustrianLawLean/KrntKWG2020/Weinbau.lean
kurz: Die Bestimmung sagt „nicht binnen vier Monaten … nicht vollständig umsetzt“; wörtlich verneint sie zweimal.
---

## Wortlaut vorher und nachher

Der Wortlaut steht so im kundgemachten LGBl. Nr. 105/2020 und in der konsolidierten Fassung (`LKT40015119`, in Kraft seit 15. Dezember 2020).
Im RIS gibt es keine andere Fassung dieser Bestimmung; ein „vorher“ und „nachher“ gibt es daher nicht.

> § 14 Abs. 4 Z 1: „den Auftrag zur Rodung gemäß § 13 Z 1 nicht binnen vier Monaten nach Ablauf der gesetzten Frist **nicht** vollständig umsetzt, begeht eine Verwaltungsstrafe und ist mit einer Geldstrafe von 0,60 Euro je m² zu rodender Fläche zu bestrafen.“

## Was ungereimt ist

Das erste „nicht“ steht vor der Frist, das zweite vor „vollständig umsetzt“. Wörtlich genommen hieße das: Bestraft wird, wer den Auftrag
nicht erst spät oder gar nicht, sondern „nicht … nicht vollständig“ umsetzt, also binnen der Frist vollständig umsetzt. Das kann nicht gemeint
sein. Mutmaßlich ist ein „nicht“ zu viel geschrieben worden. Der nächste Satz (Z 2) knüpft an die Rodung an, die „nicht vollständig erfolgt“.

## Aussage der Materialien

Nicht gelesen.

## Was das Modell tut

`KrntKWG2020.Weinbau` liest die Bestimmung nach ihrem Sinn: strafbar ist, wer nach vier Monaten nicht vollständig gerodet hat
(`KrntKWG2020.Weinbau.rodungsStrafbar`). Das ist eine Lesart, keine Entscheidung; der Wortlaut des Gesetzes bleibt unverändert.
