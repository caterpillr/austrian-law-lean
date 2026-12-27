---
titel: SPG § 58 Abs 1 nennt keine Sperrfrist für gerichtliche Verfügungen zum Wohl eines Menschen
bestimmung: § 58 Abs 1 Sicherheitspolizeigesetz (SPG), im Zusammenhang mit § 57 Abs 1 Z 8a
art: Fehlende Anpassung (neue Ziffer ohne zugehörige Frist)
issue: keines
modul: AustrianLawLean/SPG/Informationssammlung.lean
kurz: Seit der Novelle BGBl. I Nr. 206/2021 gibt es in § 57 Abs 1 den Speichergrund Z 8a; die Liste der Sperrfristen in § 58 Abs 1 nennt ihn nicht.
---

## Wortlaut

> § 57 Abs. 1 Z 8a: „zur Sicherung des Wohls des Betroffenen eine gerichtliche Verfügung gemäß § 259 Abs. 4 ABGB vorliegt;“

> § 58 Abs. 1 Z 7: „in den Fällen der **Z 7, 8 und 9** fünf Jahre nach Auffinden des Gesuchten;“

## Was ungereimt ist

§ 57 zählt auf, wen die Polizei in ihre Zentrale Informationssammlung eintragen darf. § 58 Abs 1 sagt für diese Gründe, wann der Eintrag zu sperren und zwei Jahre später zu löschen ist. [BGBl. I Nr. 206/2021](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2021_I_206/BGBLA_2021_I_206.html) hat Z 8a eingefügt und § 58 nicht geändert. Ziffer 8a fehlt daher in der Liste.

Die [Erläuterungen zur Regierungsvorlage](https://www.parlament.gv.at/dokument/XXVII/I/1103/fname_1002441.pdf) (1103 der Beilagen, XXVII. GP) begründen den neuen Eintrag damit, dass auch das Schengener Informationssystem solche Ausschreibungen kennt. Zur Sperre sagen sie nichts. Ob das Fehlen gewollt war, ist offen.

## Folge

Für den Eintrag eines Menschen, zu dessen Schutz ein Pflegschaftsgericht etwas verfügt hat, gibt es keine feste Frist. Unbegrenzt darf er trotzdem nicht bleiben: Nach § 63 Abs 1 SPG sind Daten zu löschen, sobald sie nicht mehr benötigt werden.

## Was das Modell tut

`SPG.Informationssammlung` gibt für diesen Grund weder einen Tag der Sperre noch einen der Löschung an (`spg_ekis_luecke`). Beim VwGH und beim VfGH fand sich nach § 58 SPG keine Entscheidung dazu.
