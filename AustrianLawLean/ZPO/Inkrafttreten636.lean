import AustrianLawLean.ZPO.UebergangsbestimmungenZPO
import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Inkrafttreten und Übergangsbestimmungen der ZPO (§ 636 ZPO)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 636 (`NOR40283030`).

Zitate:
* **§ 636 ZPO:**
  * § 636 Abs 1 Satz 1: „Die §§ 502, 549 und die Änderungen der Abschnittsbezeichnungen in der Fassung des Bundesgesetzes BGBl. I Nr. 148/2020, treten mit 1. Jänner 2021 in Kraft.“
  * § 636 Abs 1 Satz 2: „Die §§ 502 und 549 sind auf Klagen anzuwenden, die nach dem 31. Dezember 2020 eingebracht werden.“
  * § 636 Abs 1 Satz 3: „§ 502 Abs. 5 Z 5 in der Fassung des Bundesgesetzes 148/2020 tritt mit Ablauf des 31. Dezember 2030 außer Kraft und ist auf Verfahren, in denen die Klage nach dem 31. Dezember 2030 eingebracht wird, nicht mehr anzuwenden.“
  * § 636 Abs 2 Satz 1: „Für das Inkrafttreten der Zivilverfahrens-Novelle 2022 (ZVN 2022), BGBl. I Nr. 61/2022, gilt Folgendes:“
  * § 636 Abs 2 Z 1 Satz 1: „Die §§ 64, 68, 70, 71, 73b, 75, 82, 84, 85, 180, 183, 207 bis 213, 219, 227, 236, 251, 286, 297, 299, 306, 316, 354, 357, 396, 414, 417, 418, 419, 426, 433a, 437, 460, 499, 502, 540 und 544 samt Überschriften in der Fassung der ZVN 2022 treten mit 1. Mai 2022 in Kraft.“
  * § 636 Abs 2 Z 1 Satz 2: „Die §§ 80 und 214 bis 217 und 219 Abs. 3 treten mit 30. April 2022 außer Kraft.“
  * § 636 Abs 2 Z 1 Satz 3: „§ 502 Abs. 5 Z 6 in der Fassung der ZVN 2022 tritt mit Ablauf des 30. April 2032 außer Kraft.“
  * § 636 Abs 2 Z 2 Satz 1: „Die §§ 1 bis 7 der Kaiserlichen Verordnung vom 14. März 1915 über die Abfassung und Unterfertigung von gerichtlichen Entscheidungen in Zivil- und Strafsachen und von Protokollen bei dauernder Verhinderung des Richters oder des Schriftführers; RGBl. Nr. 372/1915, werden mit Ablauf des 30. April 2022 aufgehoben.“
  * § 636 Abs 2 Z 2 Satz 2: „Sie sind auf Urteile und Beschlüsse, die vor dem 1. Mai 2022 verkündet werden, weiter anzuwenden.“
  * § 636 Abs 2 Z 3: „§ 64 Abs. 3 letzter Satz ist in der bisher geltenden Fassung weiter anzuwenden, wenn die Gebührenpflicht vor dem 1. Mai 2022 entstanden ist.“
  * § 636 Abs 2 Z 4: „Die §§ 68 und 71 in der Fassung der ZVN 2022 sind anzuwenden, wenn der Beschluss erster Instanz über die Entziehung oder über die Nachzahlung der Verfahrenshilfe nach dem 30. April 2022 gefasst wird.“
  * § 636 Abs 2 Z 5: „Die §§ 75, 84 und 85 in der Fassung der ZVN 2022 sind auf Schriftsätze anzuwenden, die nach dem 30. April 2022 bei Gericht angebracht werden.“
  * § 636 Abs 2 Z 6: „§ 82 in der Fassung der ZVN 2022 ist auf Verlangen anzuwenden, die nach dem 30. April 2022 gestellt werden.“
  * § 636 Abs 2 Z 7: „§ 180 in der Fassung der ZVN 2022 ist auf Aufträge anzuwenden, die nach dem 30. April 2022 erteilt, § 183 in der Fassung der ZVN 2022 ist auf Verfügungen anzuwenden, die nach dem 30. April 2022 getroffen werden.“
  * § 636 Abs 2 Z 8: „Die §§ 207 bis 213 in der Fassung der ZVN 2022 sind auf Protokolle anzuwenden, die nach dem 30. April 2022 aufgenommen werden.“
  * § 636 Abs 2 Z 9: „Die §§ 396 und 460 in der Fassung der ZVN 2022 sind auf Anträge anzuwenden, die nach dem 30. April 2022 gestellt werden.“
  * § 636 Abs 2 Z 10: „Die §§ 297, 299, 306, 316, 437, 540 und 544 in der Fassung der ZVN 2022 sind auf Urkunden, Auskunftssachen und Augenscheinsgegenstände anzuwenden, die nach dem 30. April 2022 dem Gericht vorgelegt werden.“
  * § 636 Abs 2 Z 11: „§ 357 in der Fassung der ZVN 2022 ist anzuwenden, wenn der Gutachtensauftrag nach dem 30. April 2022 erteilt wird.“
  * § 636 Abs 2 Z 12: „Die §§ 414, 417, 418 und 426 in der Fassung der ZVN 2022 sind auf Urteile anzuwenden, die nach dem 30. April 2022 gefällt werden.“
  * § 636 Abs 2 Z 13: „§ 502 Abs. 5 Z 6 in der Fassung der ZVN 2022 ist auf Verfahren anzuwenden, in denen die Klage nach dem 30. April 2022 und vor dem 1. Mai 2032 eingebracht wird.“
  * § 636 Abs 3: „§ 132a, § 134 Z 1 und § 460 Z 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2023 treten mit 14. Juli 2023 in Kraft.“
  * § 636 Abs 4 Satz 1: „Der Fünfte Abschnitt des Sechsten Theils, die Überschrift des Siebenden Teils, Bezeichnung und Überschrift des § 636 sowie § 637 samt Überschrift in der Fassung der Verbandsklagen-Richtlinie- Umsetzungs-Novelle, BGBl. I Nr. 85/2024, treten mit dem auf die Kundmachung folgenden Tag in Kraft.“
  * § 636 Abs 4 Satz 2: „Der Fünfte Abschnitt des Sechsten Theils ist auf Verfahren anzuwenden, in denen die Klage nach dem Tag der Kundmachung eingebracht wird.“
  * § 636 Abs 4 Satz 3: „Mit dieser Novelle wird die Richtlinie 2020/1828/EU des Europäischen Parlaments und des Rates über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher und zur Aufhebung der Richtlinie 2009/22/EG, ABl. Nr. L 409 vom 4. Dezember 2022 S. 1, umgesetzt“
  * § 636 Abs 5 Satz 1: „§ 121 Abs. 3 sowie § 291a Abs. 2 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, treten mit dem der Kundmachung folgenden Tag in Kraft.“
  * § 636 Abs 5 Satz 2: „§ 320 Z 3 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, tritt mit 1. September 2025 in Kraft.“
  * § 636 Abs 6: „§ 528 Abs. 3a in der Fassung des Bundesgesetzes BGBl. I Nr. 112/2025 tritt mit 1. Jänner 2026 in Kraft und tritt mit Ablauf des 31. Dezember 2033 außer Kraft.“
  * § 636 Abs 7: „§ 501 Abs. 1, § 517 Abs. 1 und § 518 Abs. 3 in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten mit 1. Jänner 2027 in Kraft und sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2026 liegt.“
  * § 636 Abs 8 Satz 1: „§§ 62a, 73c samt Überschrift, § 239 Abs. 3 Z 1a und Z 3, §§ 262, 408 Abs. 1 und 1a, §§ 408a, 420, 421, 422 samt Überschrift, § 423 samt Überschrift und §§ 430 und 485 jeweils in der Fassung der Anti-SLAPP-Richtlinie-Umsetzungsnovelle, BGBl. I Nr. 110/2026, treten mit Ablauf des Tages der Kundmachung in Kraft.“
  * § 636 Abs 8 Satz 2: „§§ 62a, 73c samt Überschrift, § 239 Abs. 3 Z 1a und Z 3, §§ 262, 408 Abs. 1 und 1a, §§ 408a, 422 samt Überschrift und § 423 samt Überschrift in dieser Fassung sind auf Verfahren anzuwenden, in denen die Klage nach dem Tag der Kundmachung eingebracht wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 636 (0 Treffer). Zu § 636 gibt es keinen Treffer (0 Treffer heißt nur: Unter der Norm „ZPO §636“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil zu § 636 keine Rechtsprechung im RIS (Justiz) unter dieser Norm verzeichnet ist (0 Treffer; das heißt nicht, dass es keine gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Mit 30. April 2022 außer Kraft‘ (Abs 2 Z 1 Satz 2) gegen ‚mit Ablauf des 30. April 2022‘ (Abs 2 Z 2):** Der Text unterscheidet die beiden Wendungen; das Modell folgt ihm wörtlich: ‚mit 30. April‘ zählt den 30. April selbst (am oder nach), ‚mit Ablauf des 30. April‘ erst den 1. Mai (nach dem). Ob die Gesetzesverfasser den Unterschied beabsichtigten, sagt der Text nicht; der Satz `z1_ausserkraft_ist_frueher_als_ablauf` zeigt, dass beide Wendungen an einem Tag (30. April 2022) auseinanderlaufen.
* **‚Tritt mit … in Kraft‘ und ‚nach dem … anzuwenden‘:** Der Stichtag des Inkrafttretens zählt (`amOderNach`), der Tag, ‚nach dem‘ angeknüpft wird, nicht (`nachDem`); ‚vor dem 1. Mai 2022‘ (Abs 2 Z 2 Satz 2, Z 3) ist gleichbedeutend mit ‚nach dem 30. April 2022‘, wird aber wörtlich gerechnet (`vorDem`).
* **‚Sind anzuwenden, wenn …‘ (Abs 2 Z 3 bis 13, Abs 4 Satz 2, Abs 7):** Der Text nennt die Voraussetzung der Anwendung der neuen Fassung, nicht, dass für frühere Fälle die alte gilt; das Modell rechnet daher nur ‚besteht‘ oder ‚nicht geregelt‘ (kein Umkehrschluss). Bei den genannten Bestimmungen gilt dasselbe für das Inkrafttreten: davor sagt § 636 nichts (‚nicht geregelt‘).
* **‚Mit dem auf die Kundmachung folgenden Tag‘ (Abs 4 Satz 1, Abs 5 Satz 1):** Der Tag der Kundmachung im Bundesgesetzblatt ist Eingabe (die Kundmachungstage der BGBl. I Nr. 85/2024 und BGBl. I Nr. 50/2025 stehen nicht im Text und sind hier nicht abgefragt); Inkrafttreten ist der folgende Kalendertag (`Datum.plusTage`). ‚Auf Verfahren anzuwenden, in denen die Klage nach dem Tag der Kundmachung eingebracht wird‘ (Abs 4 Satz 2): Eine Klage am Kundmachungstag selbst ist nicht erfasst.
* **Norm und Teil einer Norm (`Norm636`):** Der Text nennt Paragraphen (‚§ 132a‘), Absätze (‚§ 291a Abs. 2‘) und Ziffern (‚§ 134 Z 1‘, ‚§ 460 Z 1a‘); das Modell vergleicht die genannte Stelle wörtlich mit der erfragten. Wird nach einem Paragraphen insgesamt gefragt, aber nur ein Teil genannt (etwa § 219 Abs 3), ist das Ergebnis ‚nicht geregelt‘, nicht ‚ausgeschlossen‘.
* **‚Fünfter Abschnitt des Sechsten Theils‘ (Abs 4):** Er beginnt nach dem RIS-Text des § 619 mit dem Fünften Abschnitt ‚Kollektive Rechtsverfolgung‘ und endet vor dem Siebenten Teil, in dem § 636 steht; das Modell nimmt daher die §§ 619 bis 635 (`imFuenftenAbschnitt`; Annahme, der Wortlaut nennt keine Paragraphen).

## Befunde

Das Modul `Inkrafttreten636` bildet die sieben ersten Absätze des § 636 ZPO mit ihren Stichtagen ab (Abs 8 zur Anti-SLAPP-Novelle steht in `AustrianLawLean.ZPO.AntiSlapp`); alle Sätze sind ohne `sorry` bewiesen.

* **Abs 1 (`abs1_beispiele`, `abs1_z5_grenzfall`, `listen_genau_wie_im_text`):** §§ 502 und 549 in Kraft am 1. Jänner 2021, anzuwenden auf Klagen nach dem 31. Dezember 2020; § 502 Abs 5 Z 5 tritt mit Ablauf des 31. Dezember 2030 außer Kraft und gilt für Klagen nach diesem Tag nicht mehr (der Satz `abs1_z5_ausserkraft_und_klage_gleicher_tag` zeigt, dass beides am selben Tag beginnt).
* **Abs 2 Z 1 (`listen_genau_wie_im_text`, `stellen_mit_zusatz_oder_teil`, `z1_beispiele`, `z1_liste_laenge`, `z1_ausserkraft_ist_frueher_als_ablauf`, `z1_z6_ausserkraft_beispiele`):** 1. Mai 2022 für die genannten Paragraphen (42 Stellen der Liste, `z1_liste_laenge`), 30. April 2022 für das Außerkrafttreten der §§ 80, 214 bis 217 und 219 Abs 3, Ablauf des 30. April 2032 für § 502 Abs 5 Z 6.
* **Abs 2 Z 2 bis 13 (`z2_beispiele`, `z3_bis_z12_beispiele`, `z13_beispiele`):** Kaiserliche Verordnung 1915 (Aufhebung mit Ablauf des 30. April 2022, weiter anzuwenden auf davor verkündete Urteile), Anknüpfung je nach Ziffer an die Entstehung der Gebührenpflicht, den Beschluss, den Schriftsatz, das Verlangen, den Auftrag oder die Verfügung, das Protokoll, den Antrag, die Vorlage, den Gutachtensauftrag oder das Urteil; § 502 Abs 5 Z 6 für Klagen nach dem 30. April 2022 und vor dem 1. Mai 2032 (beide Grenzfälle).
* **Abs 3 bis 7 (`abs3_beispiele`, `abs4_beispiele`, `abs5_beispiele`, `abs6_beispiele`, `abs7_beispiele`, `abs7_wie_verfahrensgang`):** 14. Juli 2023; Verbandsklagen-Novelle am Tag nach der Kundmachung und für Klagen nach der Kundmachung; Informationsfreiheits-Anpassungsgesetz am Tag nach der Kundmachung (§ 121 Abs 3, § 291a Abs 2) und am 1. September 2025 (§ 320 Z 3); § 528 Abs 3a vom 1. Jänner 2026 bis Ablauf 31. Dezember 2033; § 501 Abs 1, § 517 Abs 1 und § 518 Abs 3 ab 1. Jänner 2027 für Entscheidungen erster Instanz nach dem 31. Dezember 2026 (übereinstimmend mit der Wertgrenze im Modul `Verfahrensgang`).

**Annahmen:**

* Kodierung: Voraussetzung erfüllt = `besteht`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); das Außerkrafttreten ‚mit Ablauf des …‘ gilt ab dem Tag nach dem Datum.
* Die Daten sind gregorianische Kalendertage (`Datum`); die Eingaben sind gültige Kalendertage; die Zählung ‚Tag nach der Kundmachung‘ (`Datum.plusTage`) gilt ab dem Jahr 1600.
* Nur die Stichtage, die genannten Normen und die Anknüpfungsdaten sind gerechnet, nicht die Bestimmungen selbst; die Inhalte der geänderten Bestimmungen stehen in den jeweiligen Modulen.
* Die Anknüpfungsdaten (Klage, Schriftsatz, Verlangen, Auftrag, Verfügung, Protokoll, Antrag, Vorlage, Gutachtensauftrag, Urteil, Verkündung, Beschluss, Entscheidung erster Instanz) sind Eingaben (Tage); was als ‚eingebracht‘, ‚angebracht‘ oder ‚gefällt‘ gilt, regelt der Text nicht (und wird hier nicht entschieden).
* Rechtsprechung zu § 636: nicht abgefragt außer dem Justiz-Zwischenspeicher (0 Treffer, siehe oben).

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z17-fix/636`): 426 Mutanten, 421 gültig, 420 getötet, 1 überlebt, 5 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine (0/20). Definitionen ohne Killer: keine. Der Überlebende vertauscht die Operanden von `Wertung.und` in `z6Abs5Nr502Anzuwenden` (gleichwertig, kommutativ). Definitionen ohne gültigen Werkzeug-Mutanten: `p`, `pz`, `pt`, `pzt`; acht Handmutanten (Nummer verschoben, Zusatz und Teil vertauscht oder entfernt, Bereich `bis` um eins verkürzt): alle gültig und getötet. Die Prüfhilfe `musterListeGenauWie` ist von der Mutation ausgenommen (Name `muster…`); sie bindet die Listen der genannten Paragraphen an den Text (jede Nummer und ihre Nachbarn), im ersten Lauf überlebten ohne sie 91 Mutanten in den Listen.

## Nicht modelliert

Nicht abgebildet sind der Einleitungssatz zu Abs 2 und der Umsetzungshinweis zur Verbandsklagen-Richtlinie in Abs 4 Satz 3.
* @nicht-modelliert p636/abs2/satz1: Einleitungssatz (‚Für das Inkrafttreten der ZVN 2022 … gilt Folgendes:‘) ohne eigene Rechtsfolge; die Rechtsfolgen stehen in den Ziffern 1 bis 13, die einzeln modelliert sind.
* @nicht-modelliert p636/abs4/satz3: Umsetzungshinweis zur Richtlinie 2020/1828/EU über Verbandsklagen ohne Rechtsfolge für Parteien oder Gericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 636 ZPO | `abs1_beispiele`, `abs1_z5_grenzfall`, `abs1_z5_ausserkraft_und_klage_gleicher_tag`, `listen_genau_wie_im_text`, `stellen_mit_zusatz_oder_teil`, `z1_beispiele`, `z1_liste_laenge`, `z1_ausserkraft_ist_frueher_als_ablauf`, `z1_z6_ausserkraft_beispiele`, `z2_beispiele`, `z3_bis_z12_beispiele`, `z13_beispiele`, `z13_schliesst_an_ausserkraft`, `abs3_beispiele`, `abs4_beispiele`, `abs4_tag_nach_kundmachung`, `abs5_beispiele`, `abs6_beispiele`, `abs7_beispiele`, `abs7_wie_verfahrensgang`

namespace AustrianLawLean.ZPO.Inkrafttreten636

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangsbestimmungenZPO (amOderNach nachDem)

/-! ## Bausteine -/

/-- Ob der Tag `t` vor dem Stichtag liegt (‚vor dem …‘: der Stichtag selbst zählt nicht); die Daten vergleicht die kalendarische Ordnung `Datum.lt`.
    * Keine Stelle des Gesetzes; Baustein. -/
def vorDem (stichtag t : Datum) : Wertung :=
  Wertung.ofBool (Datum.lt t stichtag)

/-- Eine im Text genannte Norm oder ein Teil davon: Paragraphennummer, Buchstabenzusatz (‚73b‘: `"b"`, sonst leer) und Teil (‚Abs 3‘, ‚Z 1a‘; leer, wenn der Paragraph insgesamt gemeint ist).
    * Keine Stelle des Gesetzes; Baustein. -/
structure Norm636 where
  /-- Die Paragraphennummer. -/
  nr : Nat
  /-- Der Buchstabenzusatz (leer, wenn keiner). -/
  zusatz : String
  /-- Der genannte Teil des Paragraphen (leer, wenn der Paragraph insgesamt gemeint ist). -/
  teil : String
  deriving DecidableEq, BEq, Repr

/-- Der Paragraph `n` insgesamt. -/
def p (n : Nat) : Norm636 := ⟨n, "", ""⟩

/-- Der Paragraph `n` mit Buchstabenzusatz (etwa ‚73b‘). -/
def pz (n : Nat) (zusatz : String) : Norm636 := ⟨n, zusatz, ""⟩

/-- Ein Teil des Paragraphen `n` ohne Buchstabenzusatz (etwa ‚§ 134 Z 1‘). -/
def pt (n : Nat) (teil : String) : Norm636 := ⟨n, "", teil⟩

/-- Ein Teil des Paragraphen `n` mit Buchstabenzusatz (etwa ‚§ 291a Abs. 2‘). -/
def pzt (n : Nat) (zusatz teil : String) : Norm636 := ⟨n, zusatz, teil⟩

/-- Die Paragraphen `a` bis `b` insgesamt (‚§§ 207 bis 213‘). -/
def bis (a b : Nat) : List Norm636 :=
  (List.range (b + 1 - a)).map (fun i => p (a + i))

/-- Eine Rechtsfolge einer genannten Norm tritt ein, wenn der Tag nach dem letzten Tag des alten Rechts liegt (‚nach dem …‘ und ‚mit Ablauf des …‘: der Stichtag selbst zählt nicht): die neue Fassung ist anzuwenden oder die Norm tritt außer Kraft. `besteht` für eine genannte Norm und einen Tag nach dem Stichtag; sonst ‚nicht geregelt‘ (kein Umkehrschluss: der Text nennt die Rechtsfolge nur für diesen Fall).
    * Keine Stelle des Gesetzes; Baustein. -/
def anzuwendenNach (genannt : List Norm636) (n : Norm636) (letzterTagAltesRecht anknuepfungAm : Datum) : Ausgang :=
  if genannt.contains n then folgeWenn (nachDem letzterTagAltesRecht anknuepfungAm) else .nichtGeregelt

/-- Eine genannte Norm tritt am Stichtag in Kraft (‚tritt mit … in Kraft‘: der Stichtag selbst zählt): `besteht` für eine genannte Norm am oder nach dem Stichtag; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Baustein. -/
def inKraftAm (genannt : List Norm636) (n : Norm636) (stichtag t : Datum) : Ausgang :=
  if genannt.contains n then folgeWenn (amOderNach stichtag t) else .nichtGeregelt

/-! ## Abs 1: Zivilverfahrens-Novelle 2020 (BGBl. I Nr. 148/2020) -/

/-- Die in Abs 1 Satz 1 und 2 genannten Paragraphen: §§ 502 und 549. -/
def genannt502549 : List Norm636 := [p 502, p 549]

/-- **§ 636 Abs 1 Satz 1:** Die §§ 502, 549 und die Änderungen der Abschnittsbezeichnungen in der Fassung des BGBl. I Nr. 148/2020 treten mit 1. Jänner 2021 in Kraft: `besteht` für §§ 502 und 549 am oder nach dem 1. 1. 2021; davor und für andere Paragraphen ‚nicht geregelt‘ (die Abschnittsbezeichnungen sind keine Paragraphen und nicht abgebildet).
    * @key p636/abs1/satz1 -/
def inKraft502549 (n : Norm636) (t : Datum) : Ausgang :=
  inKraftAm genannt502549 n ⟨2021, 1, 1⟩ t

/-- **§ 636 Abs 1 Satz 2:** Die §§ 502 und 549 sind auf Klagen anzuwenden, die nach dem 31. Dezember 2020 eingebracht werden: `besteht` für §§ 502 und 549 bei einer Klage nach dem 31. 12. 2020; sonst ‚nicht geregelt‘.
    * @key p636/abs1/satz2 -/
def neueFassung502549Anzuwenden (n : Norm636) (klageEingebrachtAm : Datum) : Ausgang :=
  anzuwendenNach genannt502549 n ⟨2020, 12, 31⟩ klageEingebrachtAm

/-- **§ 636 Abs 1 Satz 3, erster Teil:** § 502 Abs 5 Z 5 in der Fassung des Bundesgesetzes 148/2020 tritt mit Ablauf des 31. Dezember 2030 außer Kraft: `besteht` (außer Kraft) ab dem 1. 1. 2031; am 31. 12. 2030 selbst gilt die Ziffer noch (‚nicht geregelt‘: der Text sagt nur, wann sie endet).
    * @key p636/abs1/satz3 -/
def z5Abs5Nr502AusserKraft (t : Datum) : Ausgang :=
  anzuwendenNach [pt 502 "Abs 5 Z 5"] (pt 502 "Abs 5 Z 5") ⟨2030, 12, 31⟩ t

/-- **§ 636 Abs 1 Satz 3, zweiter Teil:** § 502 Abs 5 Z 5 ist auf Verfahren, in denen die Klage nach dem 31. Dezember 2030 eingebracht wird, nicht mehr anzuwenden: `besteht` (nicht mehr anzuwenden) bei einer Klage nach dem 31. 12. 2030; sonst ‚nicht geregelt‘ (Klage am 31. 12. 2030 oder früher: die Ziffer ist nicht ausgeschlossen).
    * Teil der Stelle p636/abs1/satz3 (Schlüssel an `z5Abs5Nr502AusserKraft`). -/
def z5Abs5Nr502NichtMehrAnzuwenden (klageEingebrachtAm : Datum) : Ausgang :=
  folgeWenn (nachDem ⟨2030, 12, 31⟩ klageEingebrachtAm)

/-! ## Abs 2: Zivilverfahrens-Novelle 2022 (BGBl. I Nr. 61/2022) -/

/-- Die in Abs 2 Z 1 Satz 1 genannten Paragraphen (samt Überschriften): §§ 64, 68, 70, 71, 73b, 75, 82, 84, 85, 180, 183, 207 bis 213, 219, 227, 236, 251, 286, 297, 299, 306, 316, 354, 357, 396, 414, 417, 418, 419, 426, 433a, 437, 460, 499, 502, 540 und 544. -/
def genanntZVN2022Z1 : List Norm636 :=
  [p 64, p 68, p 70, p 71, pz 73 "b", p 75, p 82, p 84, p 85, p 180, p 183] ++ bis 207 213 ++
  [p 219, p 227, p 236, p 251, p 286, p 297, p 299, p 306, p 316, p 354, p 357, p 396, p 414, p 417, p 418, p 419,
   p 426, pz 433 "a", p 437, p 460, p 499, p 502, p 540, p 544]

/-- Die in Abs 2 Z 1 Satz 2 genannten Bestimmungen: §§ 80, 214 bis 217 und 219 Abs 3. -/
def genanntZVN2022Z1Satz2 : List Norm636 :=
  [p 80] ++ bis 214 217 ++ [pt 219 "Abs 3"]

/-- **§ 636 Abs 2 Z 1 Satz 1:** Die genannten Paragraphen samt Überschriften in der Fassung der ZVN 2022 treten mit 1. Mai 2022 in Kraft: `besteht` für eine genannte Norm am oder nach dem 1. 5. 2022; davor und für nicht genannte Normen ‚nicht geregelt‘.
    * @key p636/abs2/z1/satz1 -/
def inKraftZVN2022 (n : Norm636) (t : Datum) : Ausgang :=
  inKraftAm genanntZVN2022Z1 n ⟨2022, 5, 1⟩ t

/-- **§ 636 Abs 2 Z 1 Satz 2:** Die §§ 80 und 214 bis 217 und 219 Abs 3 treten mit 30. April 2022 außer Kraft (nicht ‚mit Ablauf‘: der 30. April 2022 selbst zählt): `besteht` (außer Kraft) für eine genannte Norm am oder nach dem 30. 4. 2022; davor und für nicht genannte Normen ‚nicht geregelt‘.
    * @key p636/abs2/z1/satz2 -/
def ausserKraftZVN2022 (n : Norm636) (t : Datum) : Ausgang :=
  inKraftAm genanntZVN2022Z1Satz2 n ⟨2022, 4, 30⟩ t

/-- **§ 636 Abs 2 Z 1 Satz 3:** § 502 Abs 5 Z 6 in der Fassung der ZVN 2022 tritt mit Ablauf des 30. April 2032 außer Kraft: `besteht` (außer Kraft) ab dem 1. 5. 2032; am 30. 4. 2032 selbst gilt die Ziffer noch.
    * @key p636/abs2/z1/satz3 -/
def z6Abs5Nr502AusserKraft (t : Datum) : Ausgang :=
  anzuwendenNach [pt 502 "Abs 5 Z 6"] (pt 502 "Abs 5 Z 6") ⟨2032, 4, 30⟩ t

/-- Ob `paragraph` zu den §§ 1 bis 7 der Kaiserlichen Verordnung vom 14. März 1915 (RGBl. Nr. 372/1915) gehört.
    * Keine Stelle des Gesetzes; Baustein zu Abs 2 Z 2. -/
def imKVO1915Genannt (paragraph : Nat) : Bool := 1 ≤ paragraph && paragraph ≤ 7

/-- **§ 636 Abs 2 Z 2 Satz 1:** Die §§ 1 bis 7 der Kaiserlichen Verordnung vom 14. März 1915 werden mit Ablauf des 30. April 2022 aufgehoben: `besteht` (aufgehoben) für die §§ 1 bis 7 ab dem 1. 5. 2022; am 30. 4. 2022 selbst gelten sie noch; für andere Paragraphen ‚nicht geregelt‘.
    * @key p636/abs2/z2/satz1 -/
def kvo1915Aufgehoben (paragraph : Nat) (t : Datum) : Ausgang :=
  if imKVO1915Genannt paragraph then folgeWenn (nachDem ⟨2022, 4, 30⟩ t) else .nichtGeregelt

/-- **§ 636 Abs 2 Z 2 Satz 2:** Die §§ 1 bis 7 der Kaiserlichen Verordnung sind auf Urteile und Beschlüsse, die vor dem 1. Mai 2022 verkündet werden, weiter anzuwenden: `besteht` für die §§ 1 bis 7 bei einer Verkündung vor dem 1. 5. 2022; sonst ‚nicht geregelt‘.
    * @key p636/abs2/z2/satz2 -/
def kvo1915WeiterAnzuwenden (paragraph : Nat) (verkuendetAm : Datum) : Ausgang :=
  if imKVO1915Genannt paragraph then folgeWenn (vorDem ⟨2022, 5, 1⟩ verkuendetAm) else .nichtGeregelt

/-- **§ 636 Abs 2 Z 3:** § 64 Abs 3 letzter Satz ist in der bisher geltenden Fassung weiter anzuwenden, wenn die Gebührenpflicht vor dem 1. Mai 2022 entstanden ist: `besteht` bei einer Gebührenpflicht vor dem 1. 5. 2022; sonst ‚nicht geregelt‘.
    * @key p636/abs2/z3 -/
def par64Abs3BisherigeFassungWeiterAnzuwenden (gebuehrenpflichtEntstandenAm : Datum) : Ausgang :=
  folgeWenn (vorDem ⟨2022, 5, 1⟩ gebuehrenpflichtEntstandenAm)

/-- **§ 636 Abs 2 Z 4:** Die §§ 68 und 71 in der Fassung der ZVN 2022 sind anzuwenden, wenn der Beschluss erster Instanz über die Entziehung oder über die Nachzahlung der Verfahrenshilfe nach dem 30. April 2022 gefasst wird: `besteht` für §§ 68 und 71 bei einem Beschluss nach dem 30. 4. 2022; sonst ‚nicht geregelt‘.
    * @key p636/abs2/z4 -/
def verfahrenshilfeFassungAnzuwenden (n : Norm636) (beschlussErsterInstanzGefasstAm : Datum) : Ausgang :=
  anzuwendenNach [p 68, p 71] n ⟨2022, 4, 30⟩ beschlussErsterInstanzGefasstAm

/-- **§ 636 Abs 2 Z 5:** Die §§ 75, 84 und 85 in der Fassung der ZVN 2022 sind auf Schriftsätze anzuwenden, die nach dem 30. April 2022 bei Gericht angebracht werden.
    * @key p636/abs2/z5 -/
def schriftsatzFassungAnzuwenden (n : Norm636) (schriftsatzBeiGerichtAngebrachtAm : Datum) : Ausgang :=
  anzuwendenNach [p 75, p 84, p 85] n ⟨2022, 4, 30⟩ schriftsatzBeiGerichtAngebrachtAm

/-- **§ 636 Abs 2 Z 6:** § 82 in der Fassung der ZVN 2022 ist auf Verlangen anzuwenden, die nach dem 30. April 2022 gestellt werden.
    * @key p636/abs2/z6 -/
def verlangenFassungAnzuwenden (n : Norm636) (verlangenGestelltAm : Datum) : Ausgang :=
  anzuwendenNach [p 82] n ⟨2022, 4, 30⟩ verlangenGestelltAm

/-- **§ 636 Abs 2 Z 7:** § 180 in der Fassung der ZVN 2022 ist auf Aufträge anzuwenden, die nach dem 30. April 2022 erteilt, § 183 auf Verfügungen, die nach dem 30. April 2022 getroffen werden: der Anknüpfungstag ist für § 180 der Tag der Auftragserteilung, für § 183 der Tag der Verfügung.
    * @key p636/abs2/z7 -/
def auftragVerfuegungFassungAnzuwenden (n : Norm636) (auftragErteiltOderVerfuegungGetroffenAm : Datum) : Ausgang :=
  anzuwendenNach [p 180, p 183] n ⟨2022, 4, 30⟩ auftragErteiltOderVerfuegungGetroffenAm

/-- **§ 636 Abs 2 Z 8:** Die §§ 207 bis 213 in der Fassung der ZVN 2022 sind auf Protokolle anzuwenden, die nach dem 30. April 2022 aufgenommen werden.
    * @key p636/abs2/z8 -/
def protokollFassungAnzuwenden (n : Norm636) (protokollAufgenommenAm : Datum) : Ausgang :=
  anzuwendenNach (bis 207 213) n ⟨2022, 4, 30⟩ protokollAufgenommenAm

/-- **§ 636 Abs 2 Z 9:** Die §§ 396 und 460 in der Fassung der ZVN 2022 sind auf Anträge anzuwenden, die nach dem 30. April 2022 gestellt werden.
    * @key p636/abs2/z9 -/
def antragFassungAnzuwenden (n : Norm636) (antragGestelltAm : Datum) : Ausgang :=
  anzuwendenNach [p 396, p 460] n ⟨2022, 4, 30⟩ antragGestelltAm

/-- **§ 636 Abs 2 Z 10:** Die §§ 297, 299, 306, 316, 437, 540 und 544 in der Fassung der ZVN 2022 sind auf Urkunden, Auskunftssachen und Augenscheinsgegenstände anzuwenden, die nach dem 30. April 2022 dem Gericht vorgelegt werden.
    * @key p636/abs2/z10 -/
def vorlageFassungAnzuwenden (n : Norm636) (demGerichtVorgelegtAm : Datum) : Ausgang :=
  anzuwendenNach [p 297, p 299, p 306, p 316, p 437, p 540, p 544] n ⟨2022, 4, 30⟩ demGerichtVorgelegtAm

/-- **§ 636 Abs 2 Z 11:** § 357 in der Fassung der ZVN 2022 ist anzuwenden, wenn der Gutachtensauftrag nach dem 30. April 2022 erteilt wird.
    * @key p636/abs2/z11 -/
def gutachtensauftragFassungAnzuwenden (n : Norm636) (gutachtensauftragErteiltAm : Datum) : Ausgang :=
  anzuwendenNach [p 357] n ⟨2022, 4, 30⟩ gutachtensauftragErteiltAm

/-- **§ 636 Abs 2 Z 12:** Die §§ 414, 417, 418 und 426 in der Fassung der ZVN 2022 sind auf Urteile anzuwenden, die nach dem 30. April 2022 gefällt werden.
    * @key p636/abs2/z12 -/
def urteilFassungAnzuwenden (n : Norm636) (urteilGefaelltAm : Datum) : Ausgang :=
  anzuwendenNach [p 414, p 417, p 418, p 426] n ⟨2022, 4, 30⟩ urteilGefaelltAm

/-- **§ 636 Abs 2 Z 13:** § 502 Abs 5 Z 6 in der Fassung der ZVN 2022 ist auf Verfahren anzuwenden, in denen die Klage nach dem 30. April 2022 und vor dem 1. Mai 2032 eingebracht wird: `besteht` bei einer Klage im Zeitraum vom 1. 5. 2022 bis 30. 4. 2032 (beide Grenzen zählen mit); sonst ‚nicht geregelt‘.
    * @key p636/abs2/z13 -/
def z6Abs5Nr502Anzuwenden (klageEingebrachtAm : Datum) : Ausgang :=
  folgeWenn (Wertung.und (nachDem ⟨2022, 4, 30⟩ klageEingebrachtAm) (vorDem ⟨2032, 5, 1⟩ klageEingebrachtAm))

/-! ## Abs 3: Novelle BGBl. I Nr. 77/2023 -/

/-- **§ 636 Abs 3:** § 132a, § 134 Z 1 und § 460 Z 1a in der Fassung des BGBl. I Nr. 77/2023 treten mit 14. Juli 2023 in Kraft: `besteht` für die genannten Stellen am oder nach dem 14. 7. 2023; davor und für andere Stellen ‚nicht geregelt‘.
    * @key p636/abs3 -/
def inKraft2023 (n : Norm636) (t : Datum) : Ausgang :=
  inKraftAm [pz 132 "a", pt 134 "Z 1", pt 460 "Z 1a"] n ⟨2023, 7, 14⟩ t

/-! ## Abs 4: Verbandsklagen-Richtlinie-Umsetzungs-Novelle (BGBl. I Nr. 85/2024) -/

/-- Ob der Paragraph `nr` zum Fünften Abschnitt des Sechsten Theils (‚Kollektive Rechtsverfolgung‘) gehört: die §§ 619 bis 635 (Annahme, siehe Spannungen).
    * Keine Stelle des Gesetzes; Baustein zu Abs 4. -/
def imFuenftenAbschnitt (nr : Nat) : Bool := 619 ≤ nr && nr ≤ 635

/-- Die Stellen, die Abs 4 Satz 1 nennt: der Fünfte Abschnitt (alle seine Paragraphen), Bezeichnung und Überschrift des § 636 und § 637 samt Überschrift (die Überschrift des Siebenten Teils ist keine Paragraphennorm und nicht abgebildet).
    * Keine Stelle des Gesetzes; Baustein zu Abs 4. -/
def genanntVerbandsklagenNovelle (n : Norm636) : Bool :=
  imFuenftenAbschnitt n.nr || n == pt 636 "Bezeichnung und Überschrift" || n == p 637

/-- **§ 636 Abs 4 Satz 1:** Der Fünfte Abschnitt des Sechsten Theils, Bezeichnung und Überschrift des § 636 sowie § 637 samt Überschrift in der Fassung des BGBl. I Nr. 85/2024 treten mit dem auf die Kundmachung folgenden Tag in Kraft: `besteht` für die genannten Stellen am oder nach dem Tag nach der Kundmachung; davor und für andere Stellen ‚nicht geregelt‘.
    * @key p636/abs4/satz1 -/
def inKraftVerbandsklagenNovelle (n : Norm636) (kundmachungAm t : Datum) : Ausgang :=
  if genanntVerbandsklagenNovelle n then folgeWenn (amOderNach (kundmachungAm.plusTage 1) t) else .nichtGeregelt

/-- **§ 636 Abs 4 Satz 2:** Der Fünfte Abschnitt des Sechsten Theils ist auf Verfahren anzuwenden, in denen die Klage nach dem Tag der Kundmachung eingebracht wird: `besteht` für die Paragraphen des Fünften Abschnitts bei einer Klage nach dem Kundmachungstag; sonst ‚nicht geregelt‘.
    * @key p636/abs4/satz2 -/
def verbandsklagenAbschnittAnzuwenden (nr : Nat) (kundmachungAm klageEingebrachtAm : Datum) : Ausgang :=
  if imFuenftenAbschnitt nr then folgeWenn (nachDem kundmachungAm klageEingebrachtAm) else .nichtGeregelt

/-! ## Abs 5: Informationsfreiheits-Anpassungsgesetz (BGBl. I Nr. 50/2025) -/

/-- **§ 636 Abs 5 Satz 1:** § 121 Abs 3 sowie § 291a Abs 2 in der Fassung des BGBl. I Nr. 50/2025 treten mit dem der Kundmachung folgenden Tag in Kraft: `besteht` für die beiden Stellen am oder nach dem Tag nach der Kundmachung; sonst ‚nicht geregelt‘.
    * @key p636/abs5/satz1 -/
def inKraftInformationsfreiheitSatz1 (n : Norm636) (kundmachungAm t : Datum) : Ausgang :=
  if [pt 121 "Abs 3", pzt 291 "a" "Abs 2"].contains n then folgeWenn (amOderNach (kundmachungAm.plusTage 1) t) else .nichtGeregelt

/-- **§ 636 Abs 5 Satz 2:** § 320 Z 3 in der Fassung des BGBl. I Nr. 50/2025 tritt mit 1. September 2025 in Kraft: `besteht` für § 320 Z 3 am oder nach dem 1. 9. 2025; sonst ‚nicht geregelt‘.
    * @key p636/abs5/satz2 -/
def inKraftInformationsfreiheitSatz2 (n : Norm636) (t : Datum) : Ausgang :=
  inKraftAm [pt 320 "Z 3"] n ⟨2025, 9, 1⟩ t

/-! ## Abs 6: Novelle BGBl. I Nr. 112/2025 -/

/-- **§ 636 Abs 6, Inkrafttreten:** § 528 Abs 3a in der Fassung des BGBl. I Nr. 112/2025 tritt mit 1. Jänner 2026 in Kraft: `besteht` am oder nach dem 1. 1. 2026; davor ‚nicht geregelt‘.
    * @key p636/abs6 -/
def inKraftParagraph528Abs3a (t : Datum) : Ausgang :=
  inKraftAm [pt 528 "Abs 3a"] (pt 528 "Abs 3a") ⟨2026, 1, 1⟩ t

/-- **§ 636 Abs 6, Außerkrafttreten:** § 528 Abs 3a tritt mit Ablauf des 31. Dezember 2033 außer Kraft: `besteht` (außer Kraft) ab dem 1. 1. 2034; am 31. 12. 2033 selbst gilt der Absatz noch.
    * Teil der Stelle p636/abs6 (Schlüssel an `inKraftParagraph528Abs3a`). -/
def ausserKraftParagraph528Abs3a (t : Datum) : Ausgang :=
  anzuwendenNach [pt 528 "Abs 3a"] (pt 528 "Abs 3a") ⟨2033, 12, 31⟩ t

/-- Ob § 528 Abs 3a am Tag `t` in Kraft ist: `ja` ab dem 1. 1. 2026 bis einschließlich 31. 12. 2033, `nein` davor und danach.
    * Keine Stelle des Gesetzes; verbindet Inkrafttreten und Außerkrafttreten in Abs 6. -/
def paragraph528Abs3aInKraft (t : Datum) : Wertung :=
  Wertung.und (amOderNach ⟨2026, 1, 1⟩ t) (Wertung.nicht (nachDem ⟨2033, 12, 31⟩ t))

/-! ## Abs 7: Budgetbegleitgesetz 2027-2028 (BGBl. I Nr. 62/2026) -/

/-- Die in Abs 7 genannten Stellen: § 501 Abs 1, § 517 Abs 1 und § 518 Abs 3. -/
def genanntBudgetbegleitgesetz : List Norm636 :=
  [pt 501 "Abs 1", pt 517 "Abs 1", pt 518 "Abs 3"]

/-- **§ 636 Abs 7, Inkrafttreten:** § 501 Abs 1, § 517 Abs 1 und § 518 Abs 3 in der Fassung des BGBl. I Nr. 62/2026 treten mit 1. Jänner 2027 in Kraft: `besteht` für die genannten Stellen am oder nach dem 1. 1. 2027; davor und für andere Stellen ‚nicht geregelt‘.
    * @key p636/abs7 -/
def inKraftBudgetbegleitgesetz (n : Norm636) (t : Datum) : Ausgang :=
  inKraftAm genanntBudgetbegleitgesetz n ⟨2027, 1, 1⟩ t

/-- **§ 636 Abs 7, Anwendung:** Die genannten Stellen sind anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2026 liegt: `besteht` für die genannten Stellen bei einer Entscheidung erster Instanz nach dem 31. 12. 2026; sonst ‚nicht geregelt‘.
    * Teil der Stelle p636/abs7 (Schlüssel an `inKraftBudgetbegleitgesetz`). -/
def budgetbegleitgesetzAnzuwenden (n : Norm636) (entscheidungErsterInstanzAm : Datum) : Ausgang :=
  anzuwendenNach genanntBudgetbegleitgesetz n ⟨2026, 12, 31⟩ entscheidungErsterInstanzAm

/-! ## Beispiele und Sätze -/

/-- Hilfsprüfung für die Listen der genannten Paragraphen: Die Funktion `f` liefert für jede erwartete Nummer (ohne Zusatz und Teil) `besteht` und für jede Nachbarnummer, die nicht selbst erwartet wird, ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Prüfbaustein. -/
def musterListeGenauWie (f : Norm636 → Ausgang) (erwartet : List Nat) : Bool :=
  erwartet.all (fun n => f (p n) == Ausgang.besteht) &&
    (erwartet.flatMap (fun n => [n - 1, n + 1])).all (fun m => erwartet.contains m || f (p m) == Ausgang.nichtGeregelt)

/-- Die Listen des Textes (jeder Paragraph einzeln aufgeschrieben, ohne die Hilfsfunktion `bis`; geprüft werden jede genannte Nummer und ihre Nachbarn): § 502 und § 549 (Abs 1), die Liste der Z 1 Satz 1 samt Überschriften (ohne §§ 73b und 433a, die einen Zusatz haben und eigens geprüft werden), die außer Kraft tretenden Paragraphen der Z 1 Satz 2 (ohne § 219 Abs 3) und die Paragraphen der Z 4 bis 12. -/
theorem listen_genau_wie_im_text :
    musterListeGenauWie (fun n => inKraft502549 n ⟨2021, 1, 1⟩) [502, 549] = true ∧
    musterListeGenauWie (fun n => neueFassung502549Anzuwenden n ⟨2021, 1, 1⟩) [502, 549] = true ∧
    musterListeGenauWie (fun n => inKraftZVN2022 n ⟨2022, 5, 1⟩)
      [64, 68, 70, 71, 75, 82, 84, 85, 180, 183, 207, 208, 209, 210, 211, 212, 213, 219, 227, 236, 251, 286, 297, 299, 306, 316,
       354, 357, 396, 414, 417, 418, 419, 426, 437, 460, 499, 502, 540, 544] = true ∧
    musterListeGenauWie (fun n => ausserKraftZVN2022 n ⟨2022, 4, 30⟩) [80, 214, 215, 216, 217] = true ∧
    musterListeGenauWie (fun n => verfahrenshilfeFassungAnzuwenden n ⟨2022, 5, 1⟩) [68, 71] = true ∧
    musterListeGenauWie (fun n => schriftsatzFassungAnzuwenden n ⟨2022, 5, 1⟩) [75, 84, 85] = true ∧
    musterListeGenauWie (fun n => verlangenFassungAnzuwenden n ⟨2022, 5, 1⟩) [82] = true ∧
    musterListeGenauWie (fun n => auftragVerfuegungFassungAnzuwenden n ⟨2022, 5, 1⟩) [180, 183] = true ∧
    musterListeGenauWie (fun n => protokollFassungAnzuwenden n ⟨2022, 5, 1⟩) [207, 208, 209, 210, 211, 212, 213] = true ∧
    musterListeGenauWie (fun n => antragFassungAnzuwenden n ⟨2022, 5, 1⟩) [396, 460] = true ∧
    musterListeGenauWie (fun n => vorlageFassungAnzuwenden n ⟨2022, 5, 1⟩) [297, 299, 306, 316, 437, 540, 544] = true ∧
    musterListeGenauWie (fun n => gutachtensauftragFassungAnzuwenden n ⟨2022, 5, 1⟩) [357] = true ∧
    musterListeGenauWie (fun n => urteilFassungAnzuwenden n ⟨2022, 5, 1⟩) [414, 417, 418, 426] = true := by decide

/-- Die Stellen mit Buchstabenzusatz oder Teil, die der Text nennt, einzeln: §§ 73b und 433a (Z 1), § 219 Abs 3 (Z 1 Satz 2), § 132a, § 134 Z 1, § 460 Z 1a (Abs 3), § 121 Abs 3, § 291a Abs 2, § 320 Z 3 (Abs 5), § 528 Abs 3a (Abs 6) und § 501 Abs 1, § 517 Abs 1, § 518 Abs 3 (Abs 7); der Paragraph insgesamt oder ein anderer Teil gehört nicht dazu. -/
theorem stellen_mit_zusatz_oder_teil :
    inKraftZVN2022 (pz 73 "b") ⟨2022, 5, 1⟩ = .besteht ∧ inKraftZVN2022 (pz 73 "a") ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    inKraftZVN2022 (pz 433 "a") ⟨2022, 5, 1⟩ = .besteht ∧ inKraftZVN2022 (pz 433 "b") ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    inKraftZVN2022 (p 433) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    ausserKraftZVN2022 (pt 219 "Abs 3") ⟨2022, 4, 30⟩ = .besteht ∧ ausserKraftZVN2022 (pt 219 "Abs 2") ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    inKraft2023 (pz 132 "a") ⟨2023, 7, 14⟩ = .besteht ∧ inKraft2023 (pz 132 "b") ⟨2023, 7, 14⟩ = .nichtGeregelt ∧
    inKraft2023 (pt 134 "Z 1") ⟨2023, 7, 14⟩ = .besteht ∧ inKraft2023 (pt 134 "Z 2") ⟨2023, 7, 14⟩ = .nichtGeregelt ∧
    inKraft2023 (pt 460 "Z 1a") ⟨2023, 7, 14⟩ = .besteht ∧ inKraft2023 (pt 460 "Z 1") ⟨2023, 7, 14⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz1 (pt 121 "Abs 3") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .besteht ∧
    inKraftInformationsfreiheitSatz1 (pzt 291 "a" "Abs 2") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .besteht ∧
    inKraftInformationsfreiheitSatz1 (pzt 291 "" "Abs 2") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz1 (pzt 291 "a" "Abs 1") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz1 (pt 122 "Abs 3") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz2 (pt 320 "Z 3") ⟨2025, 9, 1⟩ = .besteht ∧ inKraftInformationsfreiheitSatz2 (pt 321 "Z 3") ⟨2025, 9, 1⟩ = .nichtGeregelt ∧
    inKraftBudgetbegleitgesetz (pt 501 "Abs 1") ⟨2027, 1, 1⟩ = .besteht ∧ inKraftBudgetbegleitgesetz (pt 502 "Abs 1") ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    inKraftBudgetbegleitgesetz (pt 517 "Abs 1") ⟨2027, 1, 1⟩ = .besteht ∧ inKraftBudgetbegleitgesetz (pt 516 "Abs 1") ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    inKraftBudgetbegleitgesetz (pt 517 "Abs 2") ⟨2027, 1, 1⟩ = .nichtGeregelt ∧ inKraftBudgetbegleitgesetz (pt 518 "Abs 1") ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    inKraftBudgetbegleitgesetz (pt 518 "Abs 3") ⟨2027, 1, 1⟩ = .besteht ∧ inKraftBudgetbegleitgesetz (pz 517 "Abs 1") ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    budgetbegleitgesetzAnzuwenden (pt 517 "Abs 1") ⟨2027, 1, 1⟩ = .besteht ∧ budgetbegleitgesetzAnzuwenden (pt 518 "Abs 3") ⟨2027, 1, 1⟩ = .besteht ∧
    inKraftParagraph528Abs3a ⟨2026, 1, 1⟩ = .besteht ∧ z5Abs5Nr502AusserKraft ⟨2031, 1, 1⟩ = .besteht := by decide

theorem abs1_beispiele :
    inKraft502549 (p 502) ⟨2021, 1, 1⟩ = .besteht ∧ inKraft502549 (p 549) ⟨2020, 12, 31⟩ = .nichtGeregelt ∧
    inKraft502549 (p 501) ⟨2021, 1, 1⟩ = .nichtGeregelt ∧
    neueFassung502549Anzuwenden (p 502) ⟨2021, 1, 1⟩ = .besteht ∧
    neueFassung502549Anzuwenden (p 549) ⟨2020, 12, 31⟩ = .nichtGeregelt ∧
    neueFassung502549Anzuwenden (p 549) ⟨2020, 12, 30⟩ = .nichtGeregelt ∧
    neueFassung502549Anzuwenden (p 503) ⟨2021, 6, 1⟩ = .nichtGeregelt := by decide

/-- Grenzfall zu Abs 1 Satz 3: Am 31. 12. 2030 gilt § 502 Abs 5 Z 5 noch (‚mit Ablauf‘), ab dem 1. 1. 2031 nicht mehr; eine Klage vom 31. 12. 2030 ist noch erfasst, eine vom 1. 1. 2031 nicht mehr. -/
theorem abs1_z5_grenzfall :
    z5Abs5Nr502AusserKraft ⟨2030, 12, 31⟩ = .nichtGeregelt ∧ z5Abs5Nr502AusserKraft ⟨2031, 1, 1⟩ = .besteht ∧
    z5Abs5Nr502NichtMehrAnzuwenden ⟨2030, 12, 31⟩ = .nichtGeregelt ∧ z5Abs5Nr502NichtMehrAnzuwenden ⟨2031, 1, 1⟩ = .besteht := by decide

/-- Das Außerkrafttreten der Ziffer und das Ende ihrer Anwendung auf neue Klagen beginnen am selben Tag (1. 1. 2031): für jeden Tag gleich. -/
theorem abs1_z5_ausserkraft_und_klage_gleicher_tag (t : Datum) :
    z5Abs5Nr502AusserKraft t = z5Abs5Nr502NichtMehrAnzuwenden t := by
  unfold z5Abs5Nr502AusserKraft z5Abs5Nr502NichtMehrAnzuwenden anzuwendenNach
  have h : [pt 502 "Abs 5 Z 5"].contains (pt 502 "Abs 5 Z 5") = true := by decide
  simp only [h, ↓reduceIte]

theorem z1_beispiele :
    inKraftZVN2022 (p 64) ⟨2022, 5, 1⟩ = .besteht ∧ inKraftZVN2022 (p 64) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    inKraftZVN2022 (pz 73 "b") ⟨2022, 5, 1⟩ = .besteht ∧ inKraftZVN2022 (p 73) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    inKraftZVN2022 (pz 433 "a") ⟨2023, 1, 1⟩ = .besteht ∧
    inKraftZVN2022 (p 210) ⟨2022, 5, 1⟩ = .besteht ∧ inKraftZVN2022 (p 207) ⟨2022, 5, 1⟩ = .besteht ∧
    inKraftZVN2022 (p 213) ⟨2022, 5, 1⟩ = .besteht ∧ inKraftZVN2022 (p 214) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    inKraftZVN2022 (p 206) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧ inKraftZVN2022 (p 544) ⟨2022, 5, 1⟩ = .besteht ∧
    inKraftZVN2022 (p 545) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧ inKraftZVN2022 (p 80) ⟨2022, 5, 1⟩ = .nichtGeregelt := by decide

/-- Die Liste des Abs 2 Z 1 Satz 1 hat 42 Stellen (35 einzeln genannte Paragraphen und die sieben der §§ 207 bis 213), die des Satzes 2 sechs (§ 80, §§ 214 bis 217, § 219 Abs 3). -/
theorem z1_liste_laenge :
    genanntZVN2022Z1.length = 42 ∧ genanntZVN2022Z1Satz2.length = 6 := by decide

/-- Abs 2 Z 1 Satz 2 sagt ‚mit 30. April 2022‘ (der Tag zählt), Abs 2 Z 2 ‚mit Ablauf des 30. April 2022‘ (erst der Tag danach): Am 30. 4. 2022 sind die §§ 80 und 214 bis 217 und 219 Abs 3 außer Kraft, die §§ 1 bis 7 der Verordnung von 1915 noch nicht aufgehoben. -/
theorem z1_ausserkraft_ist_frueher_als_ablauf :
    ausserKraftZVN2022 (p 80) ⟨2022, 4, 30⟩ = .besteht ∧ ausserKraftZVN2022 (p 80) ⟨2022, 4, 29⟩ = .nichtGeregelt ∧
    ausserKraftZVN2022 (p 215) ⟨2022, 4, 30⟩ = .besteht ∧ ausserKraftZVN2022 (pt 219 "Abs 3") ⟨2022, 4, 30⟩ = .besteht ∧
    ausserKraftZVN2022 (p 219) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ ausserKraftZVN2022 (p 218) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    kvo1915Aufgehoben 1 ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ kvo1915Aufgehoben 1 ⟨2022, 5, 1⟩ = .besteht := by decide

theorem z1_z6_ausserkraft_beispiele :
    z6Abs5Nr502AusserKraft ⟨2032, 4, 30⟩ = .nichtGeregelt ∧ z6Abs5Nr502AusserKraft ⟨2032, 5, 1⟩ = .besteht := by decide

theorem z2_beispiele :
    kvo1915Aufgehoben 7 ⟨2022, 5, 1⟩ = .besteht ∧ kvo1915Aufgehoben 8 ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    kvo1915Aufgehoben 0 ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    kvo1915WeiterAnzuwenden 3 ⟨2022, 4, 30⟩ = .besteht ∧ kvo1915WeiterAnzuwenden 3 ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    kvo1915WeiterAnzuwenden 8 ⟨2022, 4, 30⟩ = .nichtGeregelt := by decide

/-- Die Ziffern 3 bis 12: je ein Anknüpfungstag vor, am und nach dem Stichtag (‚nach dem 30. April 2022‘: der 30. April zählt nicht, der 1. Mai ist der erste erfasste Tag; ‚vor dem 1. Mai 2022‘ in Z 3: der 30. April zählt, der 1. Mai nicht). -/
theorem z3_bis_z12_beispiele :
    par64Abs3BisherigeFassungWeiterAnzuwenden ⟨2022, 4, 30⟩ = .besteht ∧ par64Abs3BisherigeFassungWeiterAnzuwenden ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    verfahrenshilfeFassungAnzuwenden (p 68) ⟨2022, 5, 1⟩ = .besteht ∧ verfahrenshilfeFassungAnzuwenden (p 71) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    verfahrenshilfeFassungAnzuwenden (p 70) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    schriftsatzFassungAnzuwenden (p 75) ⟨2022, 5, 1⟩ = .besteht ∧ schriftsatzFassungAnzuwenden (p 85) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    schriftsatzFassungAnzuwenden (p 82) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    verlangenFassungAnzuwenden (p 82) ⟨2022, 5, 1⟩ = .besteht ∧ verlangenFassungAnzuwenden (p 82) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    auftragVerfuegungFassungAnzuwenden (p 180) ⟨2022, 5, 1⟩ = .besteht ∧ auftragVerfuegungFassungAnzuwenden (p 183) ⟨2022, 5, 1⟩ = .besteht ∧
    auftragVerfuegungFassungAnzuwenden (p 183) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ auftragVerfuegungFassungAnzuwenden (p 181) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    protokollFassungAnzuwenden (p 207) ⟨2022, 5, 1⟩ = .besteht ∧ protokollFassungAnzuwenden (p 213) ⟨2022, 5, 1⟩ = .besteht ∧
    protokollFassungAnzuwenden (p 213) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ protokollFassungAnzuwenden (p 214) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    antragFassungAnzuwenden (p 396) ⟨2022, 5, 1⟩ = .besteht ∧ antragFassungAnzuwenden (p 460) ⟨2022, 5, 1⟩ = .besteht ∧
    antragFassungAnzuwenden (p 460) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ antragFassungAnzuwenden (p 461) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    vorlageFassungAnzuwenden (p 297) ⟨2022, 5, 1⟩ = .besteht ∧ vorlageFassungAnzuwenden (p 544) ⟨2022, 5, 1⟩ = .besteht ∧
    vorlageFassungAnzuwenden (p 316) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ vorlageFassungAnzuwenden (p 298) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    gutachtensauftragFassungAnzuwenden (p 357) ⟨2022, 5, 1⟩ = .besteht ∧ gutachtensauftragFassungAnzuwenden (p 357) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧
    gutachtensauftragFassungAnzuwenden (p 358) ⟨2022, 5, 1⟩ = .nichtGeregelt ∧
    urteilFassungAnzuwenden (p 414) ⟨2022, 5, 1⟩ = .besteht ∧ urteilFassungAnzuwenden (p 426) ⟨2022, 5, 1⟩ = .besteht ∧
    urteilFassungAnzuwenden (p 418) ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ urteilFassungAnzuwenden (p 419) ⟨2022, 5, 1⟩ = .nichtGeregelt := by decide

/-- Z 13: Klage vom 1. 5. 2022 bis zum 30. 4. 2032 (beide Tage zählen), davor und danach nicht. -/
theorem z13_beispiele :
    z6Abs5Nr502Anzuwenden ⟨2022, 4, 30⟩ = .nichtGeregelt ∧ z6Abs5Nr502Anzuwenden ⟨2022, 5, 1⟩ = .besteht ∧
    z6Abs5Nr502Anzuwenden ⟨2032, 4, 30⟩ = .besteht ∧ z6Abs5Nr502Anzuwenden ⟨2032, 5, 1⟩ = .nichtGeregelt := by decide

/-- Die Klagen der Z 13 (bis 30. 4. 2032) und das Außerkrafttreten der Ziffer (mit Ablauf des 30. 4. 2032) schließen aneinander an: Am 30. 4. 2032 gilt die Ziffer noch und gilt für Klagen dieses Tages, am 1. 5. 2032 weder noch. -/
theorem z13_schliesst_an_ausserkraft :
    z6Abs5Nr502Anzuwenden ⟨2032, 4, 30⟩ = .besteht ∧ z6Abs5Nr502AusserKraft ⟨2032, 4, 30⟩ = .nichtGeregelt ∧
    z6Abs5Nr502Anzuwenden ⟨2032, 5, 1⟩ = .nichtGeregelt ∧ z6Abs5Nr502AusserKraft ⟨2032, 5, 1⟩ = .besteht := by decide

theorem abs3_beispiele :
    inKraft2023 (pz 132 "a") ⟨2023, 7, 14⟩ = .besteht ∧ inKraft2023 (pz 132 "a") ⟨2023, 7, 13⟩ = .nichtGeregelt ∧
    inKraft2023 (pt 134 "Z 1") ⟨2023, 7, 14⟩ = .besteht ∧ inKraft2023 (pt 460 "Z 1a") ⟨2023, 7, 14⟩ = .besteht ∧
    inKraft2023 (p 134) ⟨2023, 7, 14⟩ = .nichtGeregelt ∧ inKraft2023 (p 132) ⟨2023, 7, 14⟩ = .nichtGeregelt := by decide

/-- Abs 4 mit der Annahme einer Kundmachung am 5. 7. 2024 (nur für das Beispiel): in Kraft am 6. 7. 2024, auf Klagen ab dem 6. 7. 2024 anzuwenden; die Klage am Kundmachungstag selbst ist nicht erfasst. -/
theorem abs4_beispiele :
    inKraftVerbandsklagenNovelle (p 619) ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .besteht ∧
    inKraftVerbandsklagenNovelle (p 619) ⟨2024, 7, 5⟩ ⟨2024, 7, 5⟩ = .nichtGeregelt ∧
    inKraftVerbandsklagenNovelle (p 637) ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .besteht ∧
    inKraftVerbandsklagenNovelle (pt 636 "Bezeichnung und Überschrift") ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .besteht ∧
    inKraftVerbandsklagenNovelle (p 635) ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .besteht ∧
    inKraftVerbandsklagenNovelle (p 618) ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .nichtGeregelt ∧
    inKraftVerbandsklagenNovelle (p 636) ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .nichtGeregelt ∧
    inKraftVerbandsklagenNovelle (p 619) ⟨2024, 12, 31⟩ ⟨2025, 1, 1⟩ = .besteht ∧
    verbandsklagenAbschnittAnzuwenden 619 ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .besteht ∧
    verbandsklagenAbschnittAnzuwenden 619 ⟨2024, 7, 5⟩ ⟨2024, 7, 5⟩ = .nichtGeregelt ∧
    verbandsklagenAbschnittAnzuwenden 635 ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .besteht ∧
    verbandsklagenAbschnittAnzuwenden 618 ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .nichtGeregelt ∧
    verbandsklagenAbschnittAnzuwenden 636 ⟨2024, 7, 5⟩ ⟨2024, 7, 6⟩ = .nichtGeregelt := by decide

/-- Der Tag nach der Kundmachung rechnet über Monats- und Jahresgrenzen (Kundmachung am 31. 12. 2024: in Kraft am 1. 1. 2025; am 28. 2. 2024, einem Tag vor dem Schalttag: am 29. 2. 2024). -/
theorem abs4_tag_nach_kundmachung :
    inKraftVerbandsklagenNovelle (p 620) ⟨2024, 12, 31⟩ ⟨2024, 12, 31⟩ = .nichtGeregelt ∧
    inKraftVerbandsklagenNovelle (p 620) ⟨2024, 12, 31⟩ ⟨2025, 1, 1⟩ = .besteht ∧
    inKraftVerbandsklagenNovelle (p 620) ⟨2024, 2, 28⟩ ⟨2024, 2, 29⟩ = .besteht ∧
    inKraftVerbandsklagenNovelle (p 620) ⟨2024, 2, 28⟩ ⟨2024, 2, 28⟩ = .nichtGeregelt := by decide

/-- Abs 5 mit der Annahme einer Kundmachung am 14. 8. 2025 (nur für das Beispiel). -/
theorem abs5_beispiele :
    inKraftInformationsfreiheitSatz1 (pt 121 "Abs 3") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .besteht ∧
    inKraftInformationsfreiheitSatz1 (pt 121 "Abs 3") ⟨2025, 8, 14⟩ ⟨2025, 8, 14⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz1 (pzt 291 "a" "Abs 2") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .besteht ∧
    inKraftInformationsfreiheitSatz1 (pt 121 "Abs 1") ⟨2025, 8, 14⟩ ⟨2025, 8, 15⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz2 (pt 320 "Z 3") ⟨2025, 9, 1⟩ = .besteht ∧
    inKraftInformationsfreiheitSatz2 (pt 320 "Z 3") ⟨2025, 8, 31⟩ = .nichtGeregelt ∧
    inKraftInformationsfreiheitSatz2 (pt 320 "Z 2") ⟨2025, 9, 1⟩ = .nichtGeregelt := by decide

theorem abs6_beispiele :
    inKraftParagraph528Abs3a ⟨2026, 1, 1⟩ = .besteht ∧ inKraftParagraph528Abs3a ⟨2025, 12, 31⟩ = .nichtGeregelt ∧
    ausserKraftParagraph528Abs3a ⟨2033, 12, 31⟩ = .nichtGeregelt ∧ ausserKraftParagraph528Abs3a ⟨2034, 1, 1⟩ = .besteht ∧
    paragraph528Abs3aInKraft ⟨2025, 12, 31⟩ = .nein ∧ paragraph528Abs3aInKraft ⟨2026, 1, 1⟩ = .ja ∧
    paragraph528Abs3aInKraft ⟨2033, 12, 31⟩ = .ja ∧ paragraph528Abs3aInKraft ⟨2034, 1, 1⟩ = .nein := by decide

theorem abs7_beispiele :
    inKraftBudgetbegleitgesetz (pt 501 "Abs 1") ⟨2027, 1, 1⟩ = .besteht ∧
    inKraftBudgetbegleitgesetz (pt 517 "Abs 1") ⟨2026, 12, 31⟩ = .nichtGeregelt ∧
    inKraftBudgetbegleitgesetz (pt 518 "Abs 3") ⟨2027, 1, 1⟩ = .besteht ∧
    inKraftBudgetbegleitgesetz (pt 518 "Abs 2") ⟨2027, 1, 1⟩ = .nichtGeregelt ∧
    budgetbegleitgesetzAnzuwenden (pt 501 "Abs 1") ⟨2027, 1, 1⟩ = .besteht ∧
    budgetbegleitgesetzAnzuwenden (pt 501 "Abs 1") ⟨2026, 12, 31⟩ = .nichtGeregelt ∧
    budgetbegleitgesetzAnzuwenden (pt 518 "Abs 3") ⟨2026, 12, 31⟩ = .nichtGeregelt ∧
    budgetbegleitgesetzAnzuwenden (p 501) ⟨2027, 1, 1⟩ = .nichtGeregelt := by decide

/-- Die Anwendung nach Abs 7 stimmt mit der Wertgrenze der Bagatellberufung im Modul `Verfahrensgang` überein: Für § 501 Abs 1 ist `besteht` genau dann, wenn die Entscheidung erster Instanz nach dem letzten Tag der alten Grenze liegt, also die neue Grenze gilt (Beispiele auf beiden Seiten der Grenze). -/
theorem abs7_wie_verfahrensgang :
    budgetbegleitgesetzAnzuwenden (pt 501 "Abs 1") ⟨2027, 1, 1⟩ = .besteht ∧
    Verfahrensgang.grenzeBagatelle ⟨2027, 1, 1⟩ = Verfahrensgang.grenzeBagatelleAb2027 ∧
    budgetbegleitgesetzAnzuwenden (pt 501 "Abs 1") Verfahrensgang.letzterTagAlteBagatellgrenze = .nichtGeregelt ∧
    Verfahrensgang.grenzeBagatelle Verfahrensgang.letzterTagAlteBagatellgrenze = Verfahrensgang.grenzeBagatelleBis2026 := by decide

end AustrianLawLean.ZPO.Inkrafttreten636
