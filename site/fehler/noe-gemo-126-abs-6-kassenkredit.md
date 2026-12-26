---
titel: NÖ Gemeindeordnung: § 126 Abs 6 lässt die höheren Sätze für Kassenkredite Ende 2026 auslaufen
bestimmung: § 126 Abs 6 NÖ Gemeindeordnung 1973
art: Widerspruch zwischen zwei Bestimmungen (Außerkrafttreten nicht angepasst)
issue: keines
modul: AustrianLawLean/NOeGO/Haushalt.lean
kurz: § 79 Abs 1a nennt Sätze für Kassenkredite bis 2030, nach § 126 Abs 6 tritt er aber mit Ende 2026 außer Kraft.
---

## Wortlaut vorher und nachher

§ 126 Abs 6 stammt aus LGBl. Nr. 18/2021. Damals nannte § 79 Abs 1a Sätze bis Ende 2026 und ab 2027 wieder 10 %. Dazu passte das Außerkrafttreten.

> § 79 Abs. 1a in der Fassung LGBl. Nr. 18/2021: „[…] vom 1.1.2026 bis zum 31.12.2026 12 % und ab dem 1.1.2027 sodann wieder 10 %. […]“

> § 126 Abs. 6: „§ 79 Abs. 1a tritt mit Ablauf des 31. Dezember 2026 außer Kraft.“

LGBl. Nr. 10/2026 hat in Z 32 den Abs 1a neu gefasst und mit § 126 Abs 15 rückwirkend ab 1. Jänner 2025 gelten lassen. Abs 6 blieb unverändert.

> § 79 Abs. 1a heute (`LNO40085260`): „[…] vom 1.1.2024 bis 31.12.2027 16 %, vom 1.1.2028 bis 31.12.2028 14 %, vom 1.1.2029 bis zum 31.12.2029 12 % und ab dem 1.1.2030 sodann wieder 10 %. […]“

## Was ungereimt ist

Abs 1a nennt Sätze für die Jahre 2027 bis 2030 und danach. Nach Abs 6 gibt es Abs 1a ab 2027 aber nicht mehr. Dann gälten nur die 10 % des Abs 1. Auch das Verbot, Kassenkredite für Investitionen zu verwenden, steht nur in Abs 1a.

Das Rechtsinformationssystem führt deshalb ab 1. Jänner 2027 zwei Fassungen des § 79: eine mit Abs 1a (`LNO40085260`) und eine ohne (`LNO40055284`). Die Ursache liegt im Gesetzblatt selbst, nicht in der Wiedergabe.

## Aussage der Materialien

Der Motivenbericht zur Novelle (Ltg.-839/XX-2025) sagt zu § 79 Abs 1a: „Um kurzfristig Ausfälle aus Ertragsanteilen ausgleichen zu können wird der Kassenkreditrahmen verlängert.“ Zu § 126 Abs 6 sagt er nichts. Dass der Absatz übersehen wurde, ist daher ein Schluss aus dem Zusammenhang.

## Was das Modell tut

`NOeGO.Haushalt` rechnet ab 2027 beide Lesarten. Ja oder Nein kommt nur heraus, wo beide übereinstimmen, sonst `offen`.
