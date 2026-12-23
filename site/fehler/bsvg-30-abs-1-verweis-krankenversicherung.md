---
titel: BSVG § 30 Abs 1: Bei Option verweist die Unfallversicherung auf die Mindestgrundlage der Krankenversicherung
bestimmung: § 30 Abs 1 Satz 1 und § 23 Abs 10 lit a sublit bb Bauern-Sozialversicherungsgesetz (BSVG)
art: Verweis, der seit 2020 vermutlich auf den falschen Betrag zeigt
issue: 866
modul: AustrianLawLean/BSVG/Beitrag.lean
kurz: Die sublit. bb nennt seit 2020 einen eigenen Betrag für die Unfallversicherung, § 30 verweist aber weiter auf jenen der Krankenversicherung.
---

## Wortlaut vorher

§ 23 Abs 10 lit a sublit bb in den gelesenen Fassungen 2006 bis 2019 (etwa `NOR40178511`):

> „in der Kranken- und Unfallversicherung 1 096,42 € (Mindestbeitragsgrundlage).“

§ 30 Abs 1 Satz 1 verweist seit 1. Jänner 2005 (`NOR40055184`) auf „die Mindestbeitragsgrundlage in der Krankenversicherung“.
Solange ein Betrag für beide galt, traf der Verweis auch die Unfallversicherung.

## Wortlaut nachher

§ 23 Abs 10 lit a sublit bb seit 1. Jänner 2020 (`NOR40225039`, BGBl. I Nr. 73/2020; geltend `NOR40225019`):

> „in der Krankenversicherung den Betrag nach § 5 Abs. 2 ASVG (Mindestbeitragsgrundlage) und in der Unfallversicherung 1 549,35 € (Mindestbeitragsgrundlage).“

§ 30 Abs 1 hat BGBl. I Nr. 73/2020 nicht geändert (geltend `NOR40217519`).

## Was daraus folgt

Nach dem Wortlaut des § 30 Abs 1 kommt bei Option der Betrag der Krankenversicherung (2026: 551,10 Euro) heran, nicht der in
derselben sublit. genannte Betrag der Unfallversicherung (2026: 2 050,52 Euro). Sind die Einkünfte samt Beiträgen
abzüglich Gewinnabzug höchstens null, ist der endgültige Betriebsbeitrag 2026 dann 10,47 statt 38,96 Euro im Monat (ohne weitere
Beitragsgrundlagen; sonst gilt nach § 23 Abs 10 die höhere Mindestbeitragsgrundlage).

Die Erläuterungen zur Regierungsvorlage 284 d.B. XXVII. GP sprechen nur von der Absenkung der Mindestbeitragsgrundlage in der
Krankenversicherung und rechnen den Betrag von 1 549,35 € auf 1 597,38 € für 2020 auf; § 30 nennen sie nicht. Ob der
Gesetzgeber den Verweis anpassen wollte, sagen sie damit nicht.

## Warum vermutlich ein Fehler, und was dagegen spricht

Dafür: Das Gesetz hat 2020 einen eigenen Betrag der Unfallversicherung in die sublit. bb geschrieben, der nach dem Wortlaut
des § 30 Abs 1 beim Betriebsbeitrag nicht zur Anwendung kommt; und die Grundlage mit Option kann unter jener ohne Option
liegen. Der gemeinsame Betrag für Kranken- und Unfallversicherung war 2019 1 549,35 € (`NOR40178511`), derselbe Betrag,
den die neue sublit. bb für die Unfallversicherung allein nennt. Dagegen: § 30 Abs 1 nennt ausdrücklich die
Krankenversicherung, der Wortlaut ist eindeutig; schon 2005 bestimmte er bei Option den Betrag der Krankenversicherung, als
daneben ein anderer Betrag (Pensionsversicherung) bestand; und die Materialien sagen
nicht, was für den Betriebsbeitrag gelten soll. Ob andere Vorschriften den Betrag der Unfallversicherung verwenden, wurde
nicht geprüft.

## Rechtsprechung

VwGH 26. 2. 2014, Ro 2014/08/0036 (ECLI:AT:VWGH:2014:RO2014080036.J00), betrifft die Jahre 2010 und 2011, also die Zeit vor
der Trennung der Beträge. Gesucht wurde am 23. Dezember 2026 beim VwGH (Norm
„BSVG §30“ mit dem Suchwort Mindestbeitragsgrundlage, 5 Treffer; Volltextsuche, 2 Treffer; keine davon zu Zeiträumen ab 2020)
und beim BVwG (Volltextsuche, 24 Treffer ab 2020, davon zehn per Textsuche durchsucht und dabei keine Entscheidung der Frage gefunden; 14 nicht gelesen). Am nächsten kommt BVwG 14. 10. 2025, W229 2277974-1
(ECLI:AT:BVWG:2025:W229.2277974.1.00): Option im Jahr 2020; das Gericht nennt nur die Mindestbeitragsgrundlagen der Kranken- und
der Pensionsversicherung, nicht jene der Unfallversicherung.

## Modell

Das Modell rechnet nach dem Wortlaut und stellt die zweite Lesart daneben (`uvMindestOption`, `uvMindestOptionUvBetrag`,
`uv_option_lesarten`).
