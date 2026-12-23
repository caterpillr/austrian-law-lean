import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.AVG.Fristen

/-!
# Gebühren der Zeugen (§§ 2 bis 4, 6 bis 9, 12 bis 18 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer 10002337), geltende Fassung am 13. Dezember 2026. § 2 (`NOR40095131`),
§ 3 (`NOR40095132`), § 4 (`NOR12030090`), § 7 (`NOR12030093`), § 9 (`NOR12030095`), § 12 (`NOR40021642`), § 14 (`NOR40021643`),
§ 15 (`NOR40021644`), § 16 (`NOR12030102`), § 17 (`NOR12030103`), § 18 (`NOR40021645`), § 20 (`NOR40214134`). Zuschlagsverordnungen:
BGBl. II Nr. 134/2007 § 1 (`NOR40260857`), § 2 (`NOR40260858`) und BGBl. II Nr. 430/2023 § 1 (`NOR40259332`), § 2 (`NOR40259333`).

Zitate:
* **§ 2 Abs 1 GebAG:** „Als Zeuge im Sinn dieses Bundesgesetzes ist jede Person anzusehen, die innerhalb oder außerhalb eines förmlichen
  gerichtlichen Beweisverfahrens zu Beweiszwecken, aber nicht als Sachverständiger, Partei oder Parteienvertreter gerichtlich vernommen
  oder durch einen gerichtlich bestellten Sachverständigen der Befundaufnahme beigezogen wird.“
* **§ 2 Abs 3 GebAG:** „Keinen Anspruch auf die Gebühr haben 1. der Zeuge, der die Aussage ungerechtfertigt verweigert, 2. im Strafverfahren
  Subsidiarankläger (§ 72 StPO) und Privatankläger.“
* **§ 3 Abs 1 GebAG:** „Die Gebühr des Zeugen umfaßt 1. den Ersatz der notwendigen Kosten, die durch die Reise an den Ort der Vernehmung,
  durch den Aufenthalt an diesem Ort und durch die Rückreise verursacht werden; 2. die Entschädigung für Zeitversäumnis, soweit er durch
  die Befolgung der Zeugenpflicht einen Vermögensnachteil erleidet.“
* **§ 3 Abs 2 Satz 2 GebAG:** „Sie haben keinen Anspruch auf Entschädigung für Zeitversäumnis.“ (Zeugen im öffentlichen Dienst, die über
  dienstliche Wahrnehmungen vernommen worden sind; sie haben nach Satz 1 anstelle der Reisekosten Anspruch auf die Reisegebühr nach den für sie
  geltenden Reisegebührenvorschriften.)
* **§ 4 Abs 1 Satz 1 und 2 GebAG:** „Der Anspruch auf die Gebühr steht dem Zeugen zu, der auf Grund einer Ladung vom Gericht vernommen
  worden ist. Er kommt aber auch dem Zeugen zu, der ohne Ladung gekommen und vernommen worden oder der auf Grund einer Ladung gekommen,
  dessen Vernehmung aber ohne sein Verschulden unterblieben ist; […]“
* **§ 7 Abs 3 GebAG:** „Der Fahrpreis ist nach den jeweils geltenden Tarifen zu vergüten; hierbei sind allgemeine Tarifermäßigungen
  maßgebend. Für Strecken, auf denen der Zeuge für seine Person zur freien Fahrt mit dem benützten Massenbeförderungsmittel berechtigt ist,
  gebührt keine, für solche Strecken, auf denen er zur ermäßigten Fahrt berechtigt ist, nur die Vergütung des ermäßigten Fahrpreises.“
* **§ 9 Abs 1 GebAG:** „Die Kosten für die Benützung eines Beförderungsmittels, das nicht Massenbeförderungsmittel ist, sind dem Zeugen nur
  zu ersetzen, 1. wenn ein Massenbeförderungsmittel nicht zur Verfügung steht oder nach der Lage der Verhältnisse nicht benützt werden kann
  und die Zurücklegung der Wegstrecke zu Fuß nicht zumutbar ist, 2. wenn die Gebühr bei Benützung des anderen Beförderungsmittels nicht höher
  ist als bei Benützung eines Massenbeförderungsmittels, 3. wenn die Rechtssache die sofortige Vernehmung des Zeugen erfordert, dieser aber
  bei Benützung eines Massenbeförderungsmittels zur Vernehmung nicht mehr rechtzeitig kommen könnte, oder 4. wenn ihm wegen eines
  körperlichen Gebrechens die Benützung eines Massenbeförderungsmittels nicht zugemutet werden kann.“
* **§ 9 Abs 3 GebAG:** „Benützt der Zeuge ein anderes Berförderungsmittel als ein Massenbeförderungsmittel, ohne daß die Voraussetzungen
  nach Abs. 1 hierfür vorliegen, so gebührt ihm der Ersatz der Kosten, die er für die Benützung eines Massenbeförderungsmittels hätte
  aufwenden müssen.“
* **§ 12 Abs 1 GebAG (Einleitung):** „Dem Zeugen gebührt für Wegstrecken, die er zu Fuß zurücklegen muß, ab dem zweiten Kilometer ein
  Kilometergeld von 0,60 Euro (Anm. 1) für jeden angefangenen Kilometer, […]“ (Anm. 1: „gemäß BGBl. II Nr. 134/2007 ab 1.7.2007: 0,70 €
  gemäß BGBl. II Nr. 430/2023 ab 1.1.2024: 1 Euro“).
* **§ 14 GebAG:** „(1) Dem Zeugen sind als Mehraufwand für die Verpflegung zu vergüten 1. für das Frühstück 3,40 Euro (Anm. 1) 2. für das
  Mittagessen 7,30 Euro (Anm. 2) 3. für das Abendessen 7,30 Euro (Anm. 2) (2) Der Mehraufwand für das Frühstück ist zu vergüten, wenn der
  Zeuge die Reise vor 7 Uhr antreten, der Mehraufwand für das Mittagessen, wenn er sie vor 11 Uhr antreten und nach 14 Uhr beenden hat
  müssen, derjenige für das Abendessen, wenn er die Reise nach 19 Uhr beenden hat müssen.“ (Anm. 1: „gemäß BGBl. II Nr. 134/2007 ab
  1.7.2007: 4 € gemäß BGBl. II Nr. 430/2023 ab 1.1.2024: 5,80 Euro“; Anm. 2: „gemäß BGBl. II Nr. 134/2007 ab 1.7.2007: 8,50 € gemäß
  BGBl. II Nr. 430/2023 ab 1.1.2024: 12,30 Euro“.)
* **§ 15 GebAG:** „(1) Dem Zeugen ist, sofern ihm nicht ein Anspruch auf Vergütung des Fahrpreises für einen Schlafwagen oder eine Kabine
  zusteht, für jede unvermeidliche Nächtigung ein Betrag von 10,60 Euro (Anm. 1) zu vergüten. Als unvermeidlich ist die Nächtigung auch
  dann anzusehen, wenn die Reise zur Nachtzeit (22 Uhr bis 6 Uhr) angetreten oder beendet werden müßte. (2) Bescheinigt der Zeuge, daß die
  Kosten für die in Anspruch genommene Nachtunterkunft den im Abs. 1 angeführten Betrag übersteigen, so sind ihm diese Kosten, jedoch nicht
  mehr als das Dreifache des im Abs. 1 genannten Betrages, zu ersetzen.“ (Anm. 1: „gemäß BGBl. II Nr. 134/2007 ab 1.7.2007: 12,40 € gemäß
  BGBl. II Nr. 430/2023 ab 1.1.2024: 18 Euro“.)
* **§ 16 GebAG:** „Beweist der Zeuge, der aus dem Ausland geladen wird, daß ihm höhere als die in den §§ 14 und 15 vorgesehenen Beträge
  erwachsen sind, und bescheinigt er, daß diese Mehrauslagen seinen Lebensverhältnissen entsprechen, so sind ihm diese höheren Beträge, jedoch
  nicht mehr als das Dreifache der im § 14 genannten Beträge und das Sechsfache des im § 15 Abs. 1 genannten Betrages zu vergüten; […]“
* **§ 17 GebAG:** „Die Entschädigung für Zeitversäumnis (§ 3 Abs. 1 Z 2) bezieht sich, vorbehaltlich des § 4, auf den Zeitraum, den der Zeuge
  wegen seiner Vernehmung außerhalb seiner Wohnung bzw. Arbeitsstätte bis zur möglichen Wiederaufnahme der Arbeit verbringen muß.“
* **§ 18 GebAG:** „(1) Als Entschädigung für Zeitversäumnis gebühren dem Zeugen 1. 12,10 Euro (Anm. 1) für jede, wenn auch nur begonnene
  Stunde, für die dem Zeugen eine Entschädigung für Zeitversäumnis zusteht, 2. anstatt der Entschädigung nach Z 1 a) beim unselbständig
  Erwerbstätigen der tatsächlich entgangene Verdienst, b) beim selbständig Erwerbstätigen das tatsächlich entgangene Einkommen, c) anstatt
  der Entschädigung nach den Buchstaben a) oder b) die angemessenen Kosten für einen notwendigerweise zu bestellenden Stellvertreter,
  d) die angemessenen Kosten für eine notwendigerweise beizuziehende Haushaltshilfskraft. (2) Im Falle des Abs. 1 Z 1 hat der Zeuge den
  Grund des Anspruches, im Falle des Abs. 1 Z 2 auch dessen Höhe zu bescheinigen.“ (Anm. 1: „gemäß BGBl. II Nr. 134/2007 ab 1.7.2007:
  14,20 € gemäß BGBl. II Nr. 430/2023 ab 1.1.2024: 20,60 Euro“.)
* **§ 20 Abs 3 GebAG:** „Die Gebührenbeträge sind kaufmännisch auf volle 10 Cent zu runden .“
* **§ 1 Abs 1 der Verordnung BGBl. II Nr. 134/2007:** „Zu den im Gebührenanspruchsgesetz 1975 angeführten festen Beträgen in der Fassung des
  1. Euro-Umstellungsgesetzes - Bund, BGBl. I Nr. 98/2001, wird – soweit in Abs. 2 nichts anderes bestimmt wird - ein Zuschlag von 17 vH
  festgesetzt.“ **§ 1 Abs 1 der Verordnung BGBl. II Nr. 430/2023:** „Zu den im GebAG angeführten festen Beträgen einschließlich der zuletzt mit
  Verordnung der Bundesministerin für Justiz zu BGBl. II Nr. 134/2007 festgesetzten Zuschläge wird – soweit in Abs. 2 nichts anderes bestimmt
  wird - ein Zuschlag von 45 vH festgesetzt.“ **§ 2 der Verordnung BGBl. II Nr. 134/2007:** „(1) Diese Verordnung tritt mit 1. Juli 2007 in Kraft. (2) Sie ist auf die Gebühren für jene Tätigkeiten anzuwenden, welche nach dem In-Kraft-Treten dieser Verordnung begonnen worden sind.“ **§ 2 Abs 2 der Verordnung BGBl. II Nr. 430/2023:** „Sie ist auf die Gebühren für jene
  Tätigkeiten anzuwenden, welche nach dem Inkrafttreten dieser Verordnung begonnen worden sind.“ (Inkrafttreten 1. Jänner 2024, § 2 Abs 1.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "GebAG §18"` in der Justiz-Datenbank: ein Rechtssatz des LG St. Pölten, RSP0000012, zu den Kosten eines
Stellvertreters, der nach § 42 ZPO beurteilt; `"GebAG 1975 §19"` beim VwGH, 41 Treffer, die ersten zehn gelesen, darunter die Rechtssätze zu § 18 unten):

* **VwGH Ra 2019/16/0081 (8. 3. 2022, `ECLI:AT:VWGH:2022:RA2019160081.L01`):** »§ 18 GebAG 1975 räumt einem selbständig Erwerbstätigen, der durch
  die Befolgung seiner Zeugenpflicht einen Vermögensnachteil erleidet, grundsätzlich ein Wahlrecht zwischen der Pauschalentschädigung nach § 18
  Abs. 1 Z 1 GebAG 1975 und dem Ersatz des tatsächlich entgangenen Einkommens nach § 18 Abs. 1 Z 2 lit. b leg. cit. ein [...]. Letzterer setzt
  aber voraus, dass der Zeuge für die Verhinderungszeit einen (höheren) konkreten Vermögensschaden bescheinigen kann [...].« Der Rechtssatz spricht das Wahlrecht nur für den selbständig Erwerbstätigen aus. Das Modell (`Zeitwahl`) kennt diese Unterscheidung nicht; für den
  Unselbständigen (Z 2 lit a) ist die Anwendung eine **Analogie** (Lesart). Verlangt der Zeuge einen bescheinigten Betrag unter der Pauschale, gibt das Modell
  `offen` (`zeit`): Der Wortlaut („anstatt der Entschädigung nach Z 1“) verlangt keinen höheren Betrag, der Rechtssatz spricht vom »(höheren)«.
* **VwGH 2007/17/0124 (14. 12. 2011, `ECLI:AT:VWGH:2011:2007170124.X01`):** »Nur das tatsächlich entgangene, nicht ein nach Durchschnittssätzen
  zu berechnendes Einkommen ist zu ersetzen« (Normenfeld des Rechtssatzes: § 18 Abs 1 Z 2 lit a, sein Wortlaut spricht von »Einkommen«, das § 18 Abs 1 Z 2 lit b nennt). Das Modell nimmt den bescheinigten Betrag als Eingabe (`konkreterSchaden`).
* **VwGH 2010/17/0097 (10. 1. 2011, `ECLI:AT:VWGH:2011:2010170097.X01`):** unter einem Stellvertreter nach § 18 Abs 1 Z 2 lit c sei eine Person zu
  verstehen, die den Zeugen während der Zeit seiner Abwesenheit von seinem Betrieb, seinem Unternehmen, seiner Kanzlei etc. vertritt; der Zeuge habe
  nicht nur die Tatsache der Stellvertretung und die Höhe der Kosten zu bescheinigen, »sondern auch die Notwendigkeit der Stellvertretung«. Das
  Modell führt die Stellvertreterkosten wie den konkreten Schaden als bescheinigten Betrag (Notwendigkeit nicht modelliert).

## Befunde

* **Drei Beträge, ein Rechenweg (Prüfung der Konstanten, `aufwertung_stimmt`):** Die Beträge ab 2007 und ab 2024 (Anmerkungen im RIS) ergeben sich, wenn
  man den Grundbetrag des Gesetzes mit 17 vH (Verordnung BGBl. II Nr. 134/2007) und dann mit 45 vH (BGBl. II Nr. 430/2023) aufwertet und jeweils auf volle
  10 Cent rundet (`aufgewertet`). Das prüft die sechs Posten (fünf verschiedene Beträge) an den Zahlen des Modells, es ist kein Allsatz.
* **Jeder Gebührenbetrag ist auf volle 10 Cent gerundet (§ 20 Abs 3, `runde10`):** Das Modell rundet jeden einzelnen Betrag (**Lesart**: „Die Gebührenbeträge“
  könnte auch nur die Gesamtgebühr meinen; `rundung_je_betrag` zeigt, dass beides um 10 Cent auseinanderliegen kann).
* **Begonnene Stunde (`begonneneStunden_spec`):** Für jede Dauer von mindestens einer Minute ist die Zahl der Stunden, für die § 18 Abs 1 Z 1 entschädigt,
  die kleinste Zahl `n` mit Dauer ≤ 60 · `n`: Genau 60 Minuten sind eine Stunde, 61 Minuten zwei (`pauschale_grenze`).
* **Konkreter Schaden unter der Pauschale (`zeit`):** Ob er anstelle der Pauschale verlangt werden kann, lässt das Modell offen (Wortlaut gegen VwGH Ra 2019/16/0081 »(höheren)«).
* **Nächtigung zwischen Pauschbetrag und Dreifachem (`nachtigung_zwischen`):** Ist die Nächtigung unvermeidlich (wegen der Nachtzeit immer, § 15 Abs 1 Satz 2,
  `nachtzeit_unvermeidlich`, ausgewiesen) und besteht kein Anspruch auf Schlafwagen oder Kabine, liegt der Ersatz zwischen dem Pauschbetrag und seinem Dreifachen
  (`nachtigung_grenzen`); sonst ist sie eine **Wertung**, der Betrag dann eine Spanne.
* **Anspruch dem Grunde nach (`anspruch`):** Wer die Aussage verweigert, verliert den Anspruch nur, wenn die Verweigerung ungerechtfertigt ist (**Wertung**,
  Voreinstellung offen). Wer weder vernommen noch ohne sein Verschulden an der Vernehmung gehindert wurde, für den sagt § 4 Abs 1 nichts: Das Modell gibt
  `offen`, nicht „nein“ (`anspruch_schweigen_offen`, ausgewiesen). Privat- und Subsidiarankläger haben nie Anspruch (`anspruch_privatankl_nein`, ausgewiesen).
* **Fahrtkosten anderer Beförderungsmittel als Spanne (`fahrtkosten`):** Die Voraussetzungen der Z 1, 3 und 4 sind **Wertungen**; solange offen, liegt der Ersatz
  zwischen dem Fahrpreis des Massenmittels und den tatsächlichen Kosten (`fahrtkosten_spanne`, ausgewiesen).

**Annahmen:** (1) Geld in Cent, Zeit in ganzen Minuten seit Mitternacht (`Grundlagen.Uhrzeit`; „von 22 Uhr bis 6 Uhr“ schließt nach der Regel dieses
Moduls beide Grenzen ein, das Gesetz sagt es nicht). (2) „Vor 7 Uhr“, „nach 14 Uhr“, „nach 19 Uhr“ sind strenge Vergleiche mit der vollen Stunde
(Lesart). (3) Reise und Rückreise liegen am selben Tag. (4) Die Stufe der Beträge hängt vom Beginn der Tätigkeit ab (Verordnung § 2 Abs 2, `stufeAm`).
(8) Verpflegung (§ 14) setzt voraus, dass die Reise oder der Aufenthalt den Zeugen zwingt, die Mahlzeit anderswo als an seinem gewöhnlichen
Aufenthaltsort einzunehmen (§ 13 Z 1); die Funktionen rechnen nur die Uhrzeiten des § 14 Abs 2. (5) Die Rundung des § 20 Abs 3 wirkt auf jeden einzelnen Betrag (Lesart). (6) § 9 Abs 1 Z 1 liest „nicht zur Verfügung steht oder … nicht benützt werden kann und
… zu Fuß nicht zumutbar“ als (nicht vorhanden oder nicht benützbar) und unzumutbar. (7) „Die Gebühr … nicht höher“ (§ 9 Abs 1 Z 2) vergleicht die ganze Gebühr,
nicht nur den Fahrpreis; sie ist darum eine eigene Eingabe.

## Nicht modelliert

* § 20 Abs 1 bis 2 (Bestimmung der Gebühr durch die Verwaltung), §§ 21 und 22 (Bekanntgabe und Beschwerde an das Bundesverwaltungsgericht) und § 23a
  (Zeugen im Ermittlungsverfahren der Staatsanwaltschaft).
* § 4 Abs 1 Satz 2 und Abs 2 (Rechtshilfegericht, Zustellort), § 5 (Vorschuss), § 6 (Reisekosten im Einzelnen, Heimreise in der Pause, Nebenkosten
  Ausland), § 8, §§ 10 und 11 (Flugzeug, Schlafwagen), § 12 Abs 1 Z 1 und 2, Abs 2 und 3 (Voraussetzungen des Kilometergeldes: nur Rechnung bei Vorliegen, Viertelstunden,
  Höhenunterschiede), § 13, § 16 (Begründung der Mehrauslagen im Einzelnen), Begleitpersonen (§ 2 Abs 2), Reisegebühr des öffentlich Bediensteten nach den Reisegebührenvorschriften
  (§ 3 Abs 2 Satz 1, § 9 Abs 2 Satz 2 für das eigene Kraftfahrzeug), die Sachverständigen, Dolmetscher und Laienrichter (II. bis IV. Abschnitt außer Zeugen).
* Beträge vor dem 1. 1. 2002 (Schilling) und die Zwischenstufen vor dem 1. 7. 2007 (Verordnungen 1979 bis 1997).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 4, 9, 12, 14 bis 18, 20 Abs 3 GebAG und Zuschlagsverordnungen 2007 und 2023 | `anspruch_schweigen_offen`, `nachtigung_zwischen`, `fahrtkosten_spanne`, `begonneneStunden_spec`

namespace AustrianLawLean.GebAG.Zeuge

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Uhrzeit)

/-! ## Die Beträge: Grundbetrag und geltender Wert -/

/-- Die festen Beträge des Zeugen, die das Gesetz nennt (§ 12 Abs 1, § 14 Abs 1, § 15 Abs 1, § 18 Abs 1 Z 1). -/
inductive Posten where
  /-- § 12 Abs 1: Kilometergeld je angefangenen Kilometer. -/
  | kilometer
  /-- § 14 Abs 1 Z 1: Frühstück. -/
  | fruehstueck
  /-- § 14 Abs 1 Z 2: Mittagessen. -/
  | mittag
  /-- § 14 Abs 1 Z 3: Abendessen. -/
  | abend
  /-- § 15 Abs 1: unvermeidliche Nächtigung. -/
  | nacht
  /-- § 18 Abs 1 Z 1: Entschädigung für Zeitversäumnis je begonnene Stunde. -/
  | zeit
  deriving DecidableEq, Repr

/-- Die Stufen der Beträge: der Text des Gesetzes seit 1. 1. 2002 (Euro), nach der Verordnung BGBl. II Nr. 134/2007 ab 1. 7. 2007, nach der
    Verordnung BGBl. II Nr. 430/2023 ab 1. 1. 2024. -/
inductive Stufe where
  | gesetz2002
  | ab2007
  | ab2024
  deriving DecidableEq, Repr

/-- **Grundbeträge** im Text des Gesetzes, in Cent (§ 12 Abs 1: 0,60; § 14 Abs 1: 3,40, 7,30, 7,30; § 15 Abs 1: 10,60; § 18 Abs 1 Z 1: 12,10). -/
def grundbetrag : Posten → Nat
  | .kilometer => 60
  | .fruehstueck => 340
  | .mittag => 730
  | .abend => 730
  | .nacht => 1060
  | .zeit => 1210

/-- **Geltende Werte** nach den Anmerkungen im RIS (in Cent): ab 1. 7. 2007 (Verordnung BGBl. II Nr. 134/2007) und ab 1. 1. 2024 (Verordnung
    BGBl. II Nr. 430/2023). -/
def betrag : Stufe → Posten → Nat
  | .gesetz2002, p => grundbetrag p
  | .ab2007, .kilometer => 70
  | .ab2007, .fruehstueck => 400
  | .ab2007, .mittag => 850
  | .ab2007, .abend => 850
  | .ab2007, .nacht => 1240
  | .ab2007, .zeit => 1420
  | .ab2024, .kilometer => 100
  | .ab2024, .fruehstueck => 580
  | .ab2024, .mittag => 1230
  | .ab2024, .abend => 1230
  | .ab2024, .nacht => 1800
  | .ab2024, .zeit => 2060

/-- Die Stufe für eine Tätigkeit, die am Tag `t` begonnen hat (Verordnung BGBl. II Nr. 134/2007 § 2 und BGBl. II Nr. 430/2023 § 2 Abs 2: Wortlaut jeweils: Anwendung auf
    Tätigkeiten, die nach dem In-Kraft-Treten (2007) bzw. Inkrafttreten (2023) „begonnen worden sind“; Inkrafttreten 1. 7. 2007 und 1. 1. 2024). Vor dem 1. 1. 2002 (Schilling): `none`,
    nicht modelliert. Die Grenzen sind nach dem Wortlaut „begonnen worden sind“ gerechnet: Beginn am Tag des Inkrafttretens zählt als
    Beginn an diesem Tag (Lesart, `stufe_grenzen_gebag`). Für die Euro-Beträge des Gesetzes selbst (2002) stellt die Übergangsbestimmung (Art 96 Z 19 BGBl. I Nr. 98/2001)
    dagegen auf Tätigkeiten ab, die nach dem 31. Dezember 2001 beendet worden sind; die Funktion nimmt auch dort den Beginn (eine 2001 begonnene und 2002 beendete Tätigkeit
    ergibt `none`). -/
def stufeAm (t : Tag) : Option Stufe :=
  if t < tagNr 2002 1 1 then none
  else if t < tagNr 2007 7 1 then some .gesetz2002
  else if t < tagNr 2024 1 1 then some .ab2007
  else some .ab2024

/-- **Kaufmännisch auf volle 10 Cent** (§ 20 Abs 3 GebAG) nach einem Zuschlag von `p` vH auf `b` Cent: die Rundung des Betrags `b · (100 + p) / 100`
    (halbe Zehner nach oben). -/
def aufgewertet (b p : Nat) : Nat := (b * (100 + p) + 500) / 1000 * 10

/-- **§ 20 Abs 3:** ein Betrag in Cent kaufmännisch auf volle 10 Cent (halbe Zehner nach oben). Das Modell wendet das auf jeden einzelnen
    Gebührenbetrag an (Lesart, Annahme 5). -/
def runde10 (c : Nat) : Nat := (c + 5) / 10 * 10

/-- Die Grenzen der Rundung: 4 Cent ab, 5 Cent auf. -/
theorem runde10_grenzen_gebag : runde10 1804 = 1800 ∧ runde10 1805 = 1810 ∧ runde10 30005 = 30010 := by decide

/-- Die Rundung hält Ordnung und liegt nie mehr als 5 Cent vom Betrag. -/
theorem runde10_mono_gebag (a b : Nat) (h : a ≤ b) : runde10 a ≤ runde10 b := by
  unfold runde10; omega

/-- Ein Betrag, der schon auf volle 10 Cent lautet, bleibt. -/
theorem runde10_fest (c : Nat) (h : c % 10 = 0) : runde10 c = c := by
  unfold runde10; omega

/-- **Die Lesart „je Betrag“ ist nicht dasselbe wie „auf die Summe“:** Zwei Beträge von je 18,05 Euro ergeben einzeln gerundet 36,20, gemeinsam 36,10. -/
theorem rundung_je_betrag : runde10 1805 + runde10 1805 = 3620 ∧ runde10 (1805 + 1805) = 3610 := by decide

/-- **Der Rechenweg stimmt** (Anwendung von § 20 Abs 3 auf die Verordnungen): Jeder geltende Wert ab 2007 ist der mit 17 vH aufgewertete Grundbetrag, jeder
    Wert ab 2024 der davon mit 45 vH aufgewertete Betrag. Das prüft die Zahlen des Modells am Rechenweg (kein Beweis für alle Eingaben). -/
theorem aufwertung_stimmt :
    ∀ p : Posten, betrag .ab2007 p = aufgewertet (grundbetrag p) 17 ∧ betrag .ab2024 p = aufgewertet (betrag .ab2007 p) 45 := by
  intro p; cases p <;> decide

/-- Die Beträge wachsen von Stufe zu Stufe: Der Wert ab 2007 ist nie kleiner als der von 2002 und der ab 2024 nie kleiner als der ab 2007. -/
theorem betrag_wachsend (p : Posten) :
    betrag .gesetz2002 p ≤ betrag .ab2007 p ∧ betrag .ab2007 p ≤ betrag .ab2024 p := by
  cases p <;> decide

/-- Grenzen der Stufen: am letzten Tag vor dem Inkrafttreten noch die alte, am Tag des Inkrafttretens die neue Stufe; vor 2002 keine Stufe. -/
theorem stufe_grenzen_gebag :
    stufeAm (tagNr 2001 12 31) = none ∧ stufeAm (tagNr 2002 1 1) = some .gesetz2002 ∧
    stufeAm (tagNr 2007 6 30) = some .gesetz2002 ∧ stufeAm (tagNr 2007 7 1) = some .ab2007 ∧
    stufeAm (tagNr 2023 12 31) = some .ab2007 ∧ stufeAm (tagNr 2024 1 1) = some .ab2024 := by
  decide

/-! ## Anspruch dem Grunde nach (§ 2, § 4 Abs 1) -/

/-- Die Rolle der Person im Verfahren (§ 2 Abs 1). -/
inductive Rolle where
  | zeuge
  | sachverstaendiger
  | partei
  | parteienvertreter
  deriving DecidableEq, Repr

/-- Die Lage eines Zeugen für den Anspruch dem Grunde nach (§ 2 Abs 3, § 4 Abs 1). Alle Tatsachen sind Pflichtfelder; die Wertung hat die
    Voreinstellung `offen`. -/
structure Lage where
  /-- § 2 Abs 1: Rolle der Person. -/
  rolle : Rolle
  /-- § 4 Abs 1 Satz 1 und 2: Der Zeuge wurde gerichtlich geladen. -/
  geladen : Bool
  /-- § 4 Abs 1: Der Zeuge ist bei Gericht gekommen (auf Ladung oder ohne). -/
  gekommen : Bool
  /-- § 4 Abs 1: Die Vernehmung hat stattgefunden (Lesart: auch wenn der Zeuge dabei die Aussage verweigert hat). -/
  vernommen : Bool
  /-- § 4 Abs 1 Satz 2: Die Vernehmung ist ohne Verschulden des Zeugen unterblieben. -/
  unterbliebenOhneVerschulden : Bool
  /-- § 2 Abs 3 Z 2: Subsidiarankläger oder Privatankläger im Strafverfahren. -/
  anklaeger : Bool
  /-- § 2 Abs 3 Z 1: Der Zeuge hat die Aussage verweigert (Tatsache). -/
  aussageVerweigert : Bool
  /-- § 2 Abs 3 Z 1: Die Verweigerung war **ungerechtfertigt** (Wertung; nur maßgeblich, wenn verweigert wurde). -/
  verweigerungUngerechtfertigt : Wertung := .offen

/-- Steht aus den Tatsachen fest, dass nach diesem Abschnitt **kein** Anspruch besteht (§ 2 Abs 1: kein Zeuge; § 2 Abs 3 Z 2: Ankläger)? -/
def ausschlussFeststehend (l : Lage) : Bool :=
  l.rolle != .zeuge || l.anklaeger

/-- Liegt eine der drei Lagen des § 4 Abs 1 Satz 1 und 2 vor, in denen der Anspruch ausdrücklich zusteht: vernommen (mit oder ohne Ladung), oder auf Ladung
    gekommen und die Vernehmung ohne sein Verschulden unterblieben? Zu allen anderen Lagen sagt der Satz nichts. -/
def fallDesAbs4 (l : Lage) : Bool :=
  l.vernommen || (l.geladen && l.gekommen && l.unterbliebenOhneVerschulden)

/-- **Anspruch dem Grunde nach** (§ 2 Abs 1 und 3, § 4 Abs 1 Satz 1 und 2): `nein` bei feststehendem Ausschluss und bei ungerechtfertigter Verweigerung;
    `ja` in den Lagen des § 4 Abs 1; `offen`, solange die Wertung zur Verweigerung nicht entschieden ist oder § 4 Abs 1 für die Lage nichts sagt
    (Schweigen ist nicht „nein“). -/
def anspruch (l : Lage) : Wertung :=
  if ausschlussFeststehend l then .nein
  else
    Wertung.und
      (if l.aussageVerweigert then l.verweigerungUngerechtfertigt.nicht else .ja)
      (if fallDesAbs4 l then .ja else .offen)

/-- Ein feststehender Ausschluss gibt „nein“, gleich wie die Wertung zur Verweigerung ausgeht. -/
theorem anspruch_ausschluss_nein (l : Lage) (h : ausschlussFeststehend l = true) : anspruch l = .nein := by
  simp [anspruch, h]

/-- Privatankläger und Subsidiarankläger haben im Strafverfahren keinen Anspruch (§ 2 Abs 3 Z 2), auch wenn die Verweigerung offen ist. -/
theorem anspruch_privatankl_nein (l : Lage) (h : l.anklaeger = true) : anspruch l = .nein := by
  apply anspruch_ausschluss_nein; simp [ausschlussFeststehend, h]

/-- **Schweigen ist nicht „nein“:** Ohne Ausschluss und außerhalb der Lagen des § 4 Abs 1 (und ohne ungerechtfertigte Verweigerung) ist der Anspruch offen. -/
theorem anspruch_schweigen_offen (l : Lage) (h : ausschlussFeststehend l = false) (hf : fallDesAbs4 l = false) (hv : l.aussageVerweigert = false) :
    anspruch l = .offen := by
  simp [anspruch, h, hf, hv, Wertung.und]

/-- Ohne Verweigerung kommt es auf die Wertung dazu nicht an. -/
theorem anspruch_ohne_verweigerung (l : Lage) (w : Wertung) (hv : l.aussageVerweigert = false) :
    anspruch { l with verweigerungUngerechtfertigt := w } = anspruch l := by
  unfold anspruch ausschlussFeststehend fallDesAbs4; simp [hv]

/-- `ja` gibt es nur ohne Ausschluss, in einer Lage des § 4 Abs 1 und ohne ungerechtfertigte Verweigerung. -/
theorem anspruch_ja_gdw (l : Lage) :
    anspruch l = .ja ↔ (ausschlussFeststehend l = false ∧ fallDesAbs4 l = true ∧
      (l.aussageVerweigert = false ∨ l.verweigerungUngerechtfertigt = .nein)) := by
  unfold anspruch
  cases h : ausschlussFeststehend l <;> cases hf : fallDesAbs4 l <;> cases hv : l.aussageVerweigert <;>
    cases hw : l.verweigerungUngerechtfertigt <;> simp [Wertung.und, Wertung.nicht]

/-- Ein geladener Zeuge, der vernommen wurde und nichts verweigert hat. -/
def musterZeuge : Lage :=
  { rolle := .zeuge, geladen := true, gekommen := true, vernommen := true, unterbliebenOhneVerschulden := false,
    anklaeger := false, aussageVerweigert := false }

/-- Alle Ausgänge von `anspruch`: `ja` (Muster; ohne Verschulden nicht vernommen), `nein` (Ankläger; Verweigerung ungerechtfertigt; Sachverständiger),
    `offen` (Wertung offen; mit Verschulden oder ohne Ladung nicht vernommen: § 4 Abs 1 sagt nichts). -/
theorem anspruch_beispiele_gebag :
    anspruch musterZeuge = .ja ∧
    anspruch { musterZeuge with anklaeger := true } = .nein ∧
    anspruch { musterZeuge with aussageVerweigert := true, verweigerungUngerechtfertigt := .ja } = .nein ∧
    anspruch { musterZeuge with aussageVerweigert := true, verweigerungUngerechtfertigt := .nein } = .ja ∧
    anspruch { musterZeuge with aussageVerweigert := true } = .offen ∧
    anspruch { musterZeuge with vernommen := false, unterbliebenOhneVerschulden := true } = .ja ∧
    anspruch { musterZeuge with vernommen := false, unterbliebenOhneVerschulden := false } = .offen ∧
    anspruch { musterZeuge with vernommen := false, geladen := false, unterbliebenOhneVerschulden := true } = .offen ∧
    anspruch { musterZeuge with rolle := .sachverstaendiger } = .nein := by
  decide

/-! ## Entschädigung für Zeitversäumnis (§ 3 Abs 1 Z 2, Abs 2, § 17, § 18) -/

/-- **Begonnene Stunden** (§ 18 Abs 1 Z 1 „für jede, wenn auch nur begonnene Stunde“) bei `m` Minuten Abwesenheit (§ 17). -/
def begonneneStunden (m : Nat) : Nat := (m + 59) / 60

/-- **Die begonnene Stunde im Satz:** Für jede Dauer von mindestens einer Minute ist `begonneneStunden m` die kleinste Zahl `n` mit `m ≤ 60 · n`. -/
theorem begonneneStunden_spec (m : Nat) (h : 0 < m) :
    (begonneneStunden m - 1) * 60 < m ∧ m ≤ begonneneStunden m * 60 := by
  unfold begonneneStunden; omega

/-- Das Wahlrecht zwischen Pauschale (§ 18 Abs 1 Z 1) und tatsächlichem Schaden (Z 2). -/
inductive Zeitwahl where
  | pauschale
  | konkret
  deriving DecidableEq, Repr

/-- Wer Zeit versäumt hat (§ 3 Abs 1 Z 2, Abs 2, § 17). Alle Felder Pflicht. -/
structure ZeitLage where
  /-- § 17: Dauer außerhalb von Wohnung bzw. Arbeitsstätte bis zur möglichen Wiederaufnahme der Arbeit, in Minuten. -/
  minuten : Nat
  /-- § 3 Abs 1 Z 2 und § 18 Abs 2: Der Zeuge hat bescheinigt, dass er durch die Befolgung der Zeugenpflicht einen Vermögensnachteil erleidet. -/
  nachteilBescheinigt : Bool
  /-- § 3 Abs 2: Zeuge im öffentlichen Dienst, über dienstliche Wahrnehmungen vernommen. -/
  oeffentlichDienstlich : Bool
  /-- § 18 Abs 1 Z 2 (lit a bis d): der bescheinigte Betrag in Cent (Verdienstentgang, Einkommen, Stellvertreter oder Haushaltshilfe); `none`: nicht bescheinigt. -/
  konkreterSchaden : Option Nat
  /-- Welche Entschädigung der Zeuge verlangt. -/
  wahl : Zeitwahl

/-- Warum es keine Entschädigung gibt. -/
inductive KeineZeit where
  /-- § 3 Abs 2 Satz 2. -/
  | oeffentlichDienstlich
  /-- § 3 Abs 1 Z 2 und § 18 Abs 2: Ein Vermögensnachteil ist nicht bescheinigt. -/
  | nachteilNichtBescheinigt
  deriving DecidableEq, Repr

/-- Die Entschädigung für Zeitversäumnis. -/
inductive Zeitentschaedigung where
  /-- § 18 Abs 1 Z 1: Pauschale, Betrag in Cent. -/
  | pauschale (cent : Nat)
  /-- § 18 Abs 1 Z 2: bescheinigter Schaden, Betrag in Cent. -/
  | konkret (cent : Nat)
  /-- Der bescheinigte Betrag liegt unter der Pauschale: Ob er anstelle der Pauschale gebührt, ist offen (Wortlaut „anstatt“ gegen VwGH Ra 2019/16/0081
      »(höheren)«). -/
  | offen (konkretCent pauschaleCent : Nat)
  /-- Keine Entschädigung. -/
  | keine (grund : KeineZeit)
  deriving DecidableEq, Repr

/-- **Entschädigung für Zeitversäumnis** der Stufe `s` (§ 3 Abs 1 Z 2, Abs 2 Satz 2, § 18). Der öffentlich Bedienstete hat keinen Anspruch; ohne bescheinigten Nachteil
    keiner; sonst Pauschale je begonnene Stunde oder der bescheinigte Schaden (auf volle 10 Cent, § 20 Abs 3). Liegt der verlangte bescheinigte Schaden unter der
    Pauschale, ist das Ergebnis `offen`. Ist der verlangte Schaden nicht bescheinigt, bleibt es bei der Pauschale nach § 18 Abs 1 Z 1
    („anstatt der Entschädigung nach Z 1“ setzt den bescheinigten Betrag voraus). (Lesartenstreit, siehe Kopf; verglichen wird der ungerundete Betrag). -/
def zeit (s : Stufe) (l : ZeitLage) : Zeitentschaedigung :=
  if l.oeffentlichDienstlich then .keine .oeffentlichDienstlich
  else if !l.nachteilBescheinigt then .keine .nachteilNichtBescheinigt
  else
    let p := runde10 (begonneneStunden l.minuten * betrag s .zeit)
    match l.wahl with
    | .pauschale => .pauschale p
    | .konkret =>
      match l.konkreterSchaden with
      | some c => if c < p then .offen (runde10 c) p else .konkret (runde10 c)
      | none => .pauschale p

/-- Das Produkt aus begonnenen Stunden und Stundensatz wächst mit der Dauer (für jede Stufe). -/
theorem pauschale_monoton_gebag (s : Stufe) (a b : Nat) (h : a ≤ b) :
    begonneneStunden a * betrag s .zeit ≤ begonneneStunden b * betrag s .zeit := by
  apply Nat.mul_le_mul_right
  unfold begonneneStunden; omega

/-- **Grenze der begonnenen Stunde (Stufe 2024):** 60 Minuten kosten 20,60 Euro, 61 Minuten 41,20 Euro. -/
theorem pauschale_grenze :
    begonneneStunden 60 * betrag .ab2024 .zeit = 2060 ∧ begonneneStunden 61 * betrag .ab2024 .zeit = 4120 := by
  decide

/-- Beispiel: Wer drei Stunden und eine Minute weg ist und den Nachteil bescheinigt, erhält ab 2024 vier Stunden zu 20,60 Euro. -/
theorem zeit_beispiel_pauschale :
    zeit .ab2024 ⟨181, true, false, none, .pauschale⟩ = .pauschale 8240 := by decide

/-- Alle Ausgänge von `zeit`: Pauschale, konkreter Schaden (auch genau in Höhe der Pauschale), offen unter der Pauschale, die Pauschale bei nicht
    bescheinigtem Betrag und beide Gründe, nichts zu erhalten. Zwei Stunden ab 2024 sind 41,20 Euro. -/
theorem zeit_beispiele_gebag :
    zeit .ab2024 ⟨120, true, false, some 9000, .konkret⟩ = .konkret 9000 ∧
    zeit .ab2024 ⟨120, true, false, some 4120, .konkret⟩ = .konkret 4120 ∧
    zeit .ab2024 ⟨120, true, false, some 4110, .konkret⟩ = .offen 4110 4120 ∧
    zeit .ab2024 ⟨120, true, false, some 9005, .konkret⟩ = .konkret 9010 ∧
    zeit .ab2024 ⟨120, true, false, none, .konkret⟩ = .pauschale 4120 ∧
    zeit .ab2024 ⟨120, false, false, none, .pauschale⟩ = .keine .nachteilNichtBescheinigt ∧
    zeit .ab2024 ⟨120, true, true, none, .pauschale⟩ = .keine .oeffentlichDienstlich := by
  decide

/-! ## Verpflegung und Nächtigung (§§ 14, 15, 16) -/

/-- § 14 Abs 2: Der Mehraufwand für das **Frühstück**, wenn der Zeuge die Reise vor 7 Uhr antreten musste (Minuten seit Mitternacht; strenger Vergleich, Lesart). -/
def fruehstueckGebuehrt (antritt : Nat) : Bool := decide (antritt < 7 * 60)

/-- § 14 Abs 2: Der Mehraufwand für das **Mittagessen**, wenn er die Reise vor 11 Uhr antreten und nach 14 Uhr beenden musste. -/
def mittagGebuehrt (antritt ende : Nat) : Bool := decide (antritt < 11 * 60) && decide (14 * 60 < ende)

/-- § 14 Abs 2: Der Mehraufwand für das **Abendessen**, wenn er die Reise nach 19 Uhr beenden musste. -/
def abendGebuehrt (ende : Nat) : Bool := decide (19 * 60 < ende)

/-- § 14: Summe des Mehraufwands für Verpflegung (Cent), **angenommen**, die Reise zwingt zum Essen auswärts (§ 13 Z 1, Annahme 8) bei Antritt und Ende der Reise (Minuten seit Mitternacht, am selben Tag). -/
def verpflegung (s : Stufe) (antritt ende : Nat) : Nat :=
  (if fruehstueckGebuehrt antritt then betrag s .fruehstueck else 0) +
  (if mittagGebuehrt antritt ende then betrag s .mittag else 0) +
  (if abendGebuehrt ende then betrag s .abend else 0)

/-- **Beidseitige Grenzen der Verpflegung (unabhängig von der Stufe):** Antritt 6:59 gibt das Frühstück, 7:00 nicht; Mittagessen: Antritt 10:59 und Ende 14:01 ja,
    Antritt 11:00 nein, Ende 14:00 nein; Abendessen: Ende 19:01 ja, 19:00 nein. -/
theorem verpflegung_grenzen :
    fruehstueckGebuehrt (6 * 60 + 59) = true ∧ fruehstueckGebuehrt (7 * 60) = false ∧
    mittagGebuehrt (10 * 60 + 59) (14 * 60 + 1) = true ∧ mittagGebuehrt (11 * 60) (14 * 60 + 1) = false ∧
    mittagGebuehrt (10 * 60 + 59) (14 * 60) = false ∧
    abendGebuehrt (19 * 60 + 1) = true ∧ abendGebuehrt (19 * 60) = false := by
  decide

/-- Beispiel (Stufe 2024): Wer um 6:30 aufbricht und um 20:00 heimkommt, erhält Frühstück, Mittag- und Abendessen: 5,80 + 12,30 + 12,30 = 30,40 Euro. -/
theorem verpflegung_beispiel : verpflegung .ab2024 (6 * 60 + 30) (20 * 60) = 3040 := by decide

/-- Bei gleichem Antritt wächst die Verpflegung mit dem Ende der Reise. -/
theorem verpflegung_mono_ende (s : Stufe) (antritt a b : Nat) (h : a ≤ b) :
    verpflegung s antritt a ≤ verpflegung s antritt b := by
  unfold verpflegung mittagGebuehrt abendGebuehrt
  by_cases h1 : decide (14 * 60 < a) = true
  · have h2 : decide (14 * 60 < b) = true := by simp at h1 ⊢; omega
    by_cases h3 : decide (19 * 60 < a) = true
    · have h4 : decide (19 * 60 < b) = true := by simp at h3 ⊢; omega
      simp [h1, h2, h3, h4]
    · by_cases h4 : decide (19 * 60 < b) = true <;> simp [h1, h2, h3, h4] <;> omega
  · by_cases h2 : decide (14 * 60 < b) = true
    · by_cases h3 : decide (19 * 60 < a) = true
      · have h4 : decide (19 * 60 < b) = true := by simp at h3 ⊢; omega
        simp [h1, h2, h3, h4]
      · by_cases h4 : decide (19 * 60 < b) = true <;> simp [h1, h2, h3, h4] <;> omega
    · have h3 : decide (19 * 60 < a) = false := by simp at h1 ⊢; omega
      by_cases h4 : decide (19 * 60 < b) = true <;> simp [h1, h2, h3, h4] <;> omega

/-- § 15 Abs 1 Satz 2: Die Reise müsste zur **Nachtzeit** (22 Uhr bis 6 Uhr) angetreten oder beendet werden (beide Grenzen eingeschlossen,
    `Uhrzeit.zwischen`; Lesart). -/
def nachtzeit (t : Uhrzeit) : Bool := Uhrzeit.zwischen (Uhrzeit.um 22 0) (Uhrzeit.um 6 0) t

/-- § 15 Abs 1: Ist die Nächtigung **unvermeidlich**? Müsste die Reise zur Nachtzeit angetreten oder beendet werden (`reisezeiten`: die Uhrzeiten, zu denen
    sie angetreten oder beendet werden müsste), ist sie es nach Satz 2 jedenfalls; sonst entscheidet die **Wertung** `sonst`. -/
def unvermeidlich (reisezeiten : List Uhrzeit) (sonst : Wertung) : Wertung :=
  if reisezeiten.any nachtzeit then .ja else sonst

/-- **§ 15 Abs 1 Satz 2:** Eine Reisezeit in der Nachtzeit macht die Nächtigung unvermeidlich, was auch die übrige Wertung sagt. -/
theorem nachtzeit_unvermeidlich (z : List Uhrzeit) (w : Wertung) (h : z.any nachtzeit = true) : unvermeidlich z w = .ja := by
  simp [unvermeidlich, h]

/-- Der Betrag für eine unvermeidliche Nächtigung (§ 15 Abs 1 und 2): der Pauschbetrag, bei bescheinigten höheren Kosten diese, höchstens das Dreifache,
    auf volle 10 Cent (§ 20 Abs 3). -/
def nachtBetrag (s : Stufe) (bescheinigteKosten : Option Nat) : Nat :=
  runde10 (match bescheinigteKosten with
    | none => betrag s .nacht
    | some k => max (betrag s .nacht) (min k (3 * betrag s .nacht)))

/-- **Ersatz für die Nächtigung** (§ 15) als Spanne `(mindestens, höchstens)`: mit Anspruch auf Schlafwagen oder Kabine nichts; sonst je nach `unvermeidlich`
    der Betrag, nichts oder beides möglich. -/
def nachtigung (s : Stufe) (unvermeidlichW : Wertung) (schlafwagenAnspruch : Bool) (bescheinigteKosten : Option Nat) : Nat × Nat :=
  if schlafwagenAnspruch then (0, 0)
  else match unvermeidlichW with
    | .ja => (nachtBetrag s bescheinigteKosten, nachtBetrag s bescheinigteKosten)
    | .nein => (0, 0)
    | .offen => (0, nachtBetrag s bescheinigteKosten)

/-- **Nie unter dem Pauschbetrag, nie über dem Dreifachen** (§ 15 Abs 1 und 2), wie hoch die bescheinigten Kosten auch sind; das Modell rundet
    die Grenzen mit, die Stufenbeträge lauten schon auf volle 10 Cent. -/
theorem nachtigung_zwischen (s : Stufe) (k : Option Nat) :
    betrag s .nacht ≤ nachtBetrag s k ∧ nachtBetrag s k ≤ 3 * betrag s .nacht := by
  have h1 : betrag s .nacht % 10 = 0 := by cases s <;> decide
  have h3 : (3 * betrag s .nacht) % 10 = 0 := by omega
  have lo := runde10_fest _ h1
  have hi := runde10_fest _ h3
  cases k with
  | none => simp only [nachtBetrag]; omega
  | some k =>
    simp only [nachtBetrag]
    have a := runde10_mono_gebag (betrag s .nacht) (max (betrag s .nacht) (min k (3 * betrag s .nacht))) (by omega)
    have b := runde10_mono_gebag (max (betrag s .nacht) (min k (3 * betrag s .nacht))) (3 * betrag s .nacht) (by omega)
    omega

/-- **Grenzen der Nächtigung (Stufe 2024, Pauschbetrag 18 Euro):** bescheinigt 17,99: 18; 18,01: 18,00 und 18,05: 18,10 (§ 20 Abs 3); 54,00 und 54,01: 54,00
    (höchstens das Dreifache). Mit Schlafwagenanspruch oder ohne Unvermeidlichkeit nichts; bei offener Wertung die Spanne. -/
theorem nachtigung_grenzen :
    nachtigung .ab2024 .ja false (some 1799) = (1800, 1800) ∧ nachtigung .ab2024 .ja false (some 1801) = (1800, 1800) ∧
    nachtigung .ab2024 .ja false (some 1805) = (1810, 1810) ∧
    nachtigung .ab2024 .ja false (some 5400) = (5400, 5400) ∧ nachtigung .ab2024 .ja false (some 5401) = (5400, 5400) ∧
    nachtigung .ab2024 .ja true (some 5400) = (0, 0) ∧ nachtigung .ab2024 .nein false none = (0, 0) ∧
    nachtigung .ab2024 .offen false none = (0, 1800) := by
  decide

/-- Die Nachtzeit an den Grenzen: 22:00 und 5:59 ja, 21:59 und 6:01 nein (6:00 ja nach der Regel `Uhrzeit.zwischen`, Lesart). Eine Heimreise um 22:00
    macht die Nächtigung unvermeidlich, eine um 21:59 allein nicht. -/
theorem nachtzeit_grenzen :
    nachtzeit (Uhrzeit.um 22 0) = true ∧ nachtzeit (Uhrzeit.um 21 59) = false ∧
    nachtzeit (Uhrzeit.um 5 59) = true ∧ nachtzeit (Uhrzeit.um 6 0) = true ∧ nachtzeit (Uhrzeit.um 6 1) = false ∧
    unvermeidlich [Uhrzeit.um 22 0] .nein = .ja ∧ unvermeidlich [Uhrzeit.um 21 59] .nein = .nein := by
  decide

/-- **§ 16** (Zeuge aus dem Ausland): Die Höchstgrenze je Posten ist das Dreifache der Beträge des § 14 und das Sechsfache des Betrags des § 15 Abs 1;
    für die übrigen Posten nennt § 16 nichts (`none`). -/
def auslandGrenze (s : Stufe) : Posten → Option Nat
  | .fruehstueck => some (3 * betrag s .fruehstueck)
  | .mittag => some (3 * betrag s .mittag)
  | .abend => some (3 * betrag s .abend)
  | .nacht => some (6 * betrag s .nacht)
  | .kilometer => none
  | .zeit => none

/-- **§ 16:** Beweist der aus dem Ausland geladene Zeuge höhere Beträge (`bewiesen`) und bescheinigt er, dass sie seinen Lebensverhältnissen entsprechen
    (`lebensverhaeltnisse`), gebühren die höheren Kosten `kosten`, höchstens die Grenze je Posten. Sonst bleibt es bei den §§ 14 und 15: für die
    Nächtigung mit bescheinigten (`kostenBescheinigt`) oder bewiesenen Kosten nach § 15 Abs 2 (bis zum Dreifachen), sonst beim festen Betrag.
    `none` für Posten, die § 16 nicht nennt. -/
def auslandBetrag (s : Stufe) (p : Posten) (bewiesen lebensverhaeltnisse kostenBescheinigt : Bool) (kosten : Nat) : Option Nat :=
  (auslandGrenze s p).map fun g =>
    if bewiesen && lebensverhaeltnisse then runde10 (max (betrag s p) (min kosten g))
    else if p == .nacht && (bewiesen || kostenBescheinigt) then nachtBetrag s (some kosten)
    else betrag s p

/-- Beispiel (Stufe 2024): Frühstück höchstens 17,40, Nächtigung höchstens 108 Euro; ohne Bescheinigung der Lebensverhältnisse bleibt für die
    bewiesene oder bescheinigte Nächtigung § 15 Abs 2 (höchstens 54 Euro); die Lebensverhältnisse allein belegen keine Kosten. -/
theorem ausland_grenzen_beispiel :
    auslandBetrag .ab2024 .fruehstueck true true false 2000 = some 1740 ∧ auslandBetrag .ab2024 .nacht true true false 20000 = some 10800 ∧
    auslandBetrag .ab2024 .nacht true true false 5000 = some 5000 ∧ auslandBetrag .ab2024 .nacht false true true 5000 = some 5000 ∧
    auslandBetrag .ab2024 .nacht false true true 20000 = some 5400 ∧ auslandBetrag .ab2024 .nacht false true false 20000 = some 1800 ∧
    auslandBetrag .ab2024 .nacht true false false 5000 = some 5000 ∧ auslandBetrag .ab2024 .fruehstueck false true true 2000 = some 580 ∧
    auslandBetrag .ab2024 .nacht true true false 1000 = some 1800 ∧ auslandBetrag .ab2024 .zeit true true true 5000 = none := by
  decide

/-! ## Kilometergeld (§ 12 Abs 1) -/

/-- **Kilometergeld** (§ 12 Abs 1 Einleitung) für `meter` zu Fuß zurückgelegte Meter, wenn die Voraussetzungen der Z 1 oder 2 vorliegen: „ab dem zweiten Kilometer […]
    für jeden angefangenen Kilometer“. **Lesart:** Der erste Kilometer wird nicht vergütet, jeder weitere angefangene Kilometer mit dem Betrag. -/
def kilometergeldBeiVoraussetzungen (s : Stufe) (meter : Nat) : Nat := ((meter + 999) / 1000 - 1) * betrag s .kilometer

/-- Grenzen des Kilometergeldes (Stufe 2024, 1 Euro je Kilometer): bis 1000 m nichts, 1001 m einen Euro, 2000 m einen, 2001 m zwei Euro. -/
theorem kilometergeldBeiVoraussetzungen_grenzen :
    kilometergeldBeiVoraussetzungen .ab2024 0 = 0 ∧ kilometergeldBeiVoraussetzungen .ab2024 1000 = 0 ∧ kilometergeldBeiVoraussetzungen .ab2024 1001 = 100 ∧
    kilometergeldBeiVoraussetzungen .ab2024 2000 = 100 ∧ kilometergeldBeiVoraussetzungen .ab2024 2001 = 200 := by
  decide

/-- Das Kilometergeld wächst mit der Strecke. -/
theorem kilometergeldBeiVoraussetzungen_mono (s : Stufe) (a b : Nat) (h : a ≤ b) : kilometergeldBeiVoraussetzungen s a ≤ kilometergeldBeiVoraussetzungen s b := by
  unfold kilometergeldBeiVoraussetzungen
  apply Nat.mul_le_mul_right
  omega

/-! ## Fahrtkosten mit anderen Beförderungsmitteln (§§ 7, 9) -/

/-- Der Fahrpreis eines Massenbeförderungsmittels (§ 7 Abs 3): keiner bei freier Fahrt, der ermäßigte Preis bei Anspruch auf Ermäßigung, sonst der volle Tarif. -/
def fahrpreis (voll ermaessigt : Nat) (freieFahrt ermaessigungsAnspruch : Bool) : Nat :=
  if freieFahrt then 0 else if ermaessigungsAnspruch then ermaessigt else voll

/-- Beispiele zu § 7 Abs 3: freie Fahrt gibt nichts (auch mit Ermäßigungsanspruch), ermäßigte Fahrt den ermäßigten, sonst den vollen Fahrpreis. -/
theorem fahrpreis_beispiele_gebag :
    fahrpreis 1200 600 true false = 0 ∧ fahrpreis 1200 600 true true = 0 ∧
    fahrpreis 1200 600 false true = 600 ∧ fahrpreis 1200 600 false false = 1200 := by decide

/-- Die Lage bei Benützung eines Beförderungsmittels, das kein Massenbeförderungsmittel ist (§ 9 Abs 1). -/
structure AnderesMittel where
  /-- Z 1: Ein Massenbeförderungsmittel steht nicht zur Verfügung (Tatsache). -/
  keinMassenmittel : Bool
  /-- Z 1: Es kann nach der Lage der Verhältnisse nicht benützt werden (Wertung). -/
  nichtBenuetzbar : Wertung := .offen
  /-- Z 1: Die Zurücklegung der Wegstrecke zu Fuß ist nicht zumutbar (Wertung). -/
  fussNichtZumutbar : Wertung := .offen
  /-- Z 2: Die ganze Gebühr ist beim anderen Mittel nicht höher als beim Massenmittel (Tatsache; sie umfasst mehr als den Fahrpreis, etwa die Zeitversäumnis). -/
  gebuehrNichtHoeher : Bool
  /-- Z 3: Die Rechtssache erfordert die sofortige Vernehmung und mit dem Massenmittel käme er nicht mehr rechtzeitig (Wertung). -/
  zuSpaetMitMassenmittel : Wertung := .offen
  /-- Z 4: Wegen eines körperlichen Gebrechens ist das Massenmittel nicht zumutbar (Wertung). -/
  gebrechenUnzumutbar : Wertung := .offen
  /-- Die tatsächlichen, angemessenen Kosten des anderen Mittels (Cent, § 9 Abs 2 Satz 1; bei Eigennutzung des Kfz gilt Satz 2, nicht modelliert). -/
  tatsaechlich : Nat
  /-- Was ein Massenbeförderungsmittel gekostet hätte (§ 9 Abs 3; Cent). -/
  massen : Nat

/-- Liegt eine der Ziffern 1 bis 4 des § 9 Abs 1 vor? Die Kleene-Verknüpfung lässt Feststehendes vorgehen. -/
def andereMittelErlaubt (a : AnderesMittel) : Wertung :=
  Wertung.oder
    (Wertung.und (Wertung.oder (Wertung.ofBool a.keinMassenmittel) a.nichtBenuetzbar) a.fussNichtZumutbar)
    (Wertung.oder (Wertung.ofBool a.gebuehrNichtHoeher) (Wertung.oder a.zuSpaetMitMassenmittel a.gebrechenUnzumutbar))

/-- Der Ersatz als Spanne `(mindestens, höchstens)` in Cent (§ 9 Abs 1 und 3, auf volle 10 Cent): `ja` die tatsächlichen Kosten, `nein` die Kosten des
    Massenmittels, `offen` beides möglich. -/
def fahrtkosten (a : AnderesMittel) : Nat × Nat :=
  let t := runde10 a.tatsaechlich
  let m := runde10 a.massen
  match andereMittelErlaubt a with
  | .ja => (t, t)
  | .nein => (m, m)
  | .offen => (min m t, max m t)

/-- Die Spanne ist nie leer (mindestens ≤ höchstens) und liegt zwischen den beiden gerundeten Beträgen. -/
theorem fahrtkosten_spanne (a : AnderesMittel) :
    (fahrtkosten a).1 ≤ (fahrtkosten a).2 ∧ min (runde10 a.massen) (runde10 a.tatsaechlich) ≤ (fahrtkosten a).1 ∧
    (fahrtkosten a).2 ≤ max (runde10 a.massen) (runde10 a.tatsaechlich) := by
  unfold fahrtkosten
  cases andereMittelErlaubt a <;> simp <;> omega

/-- Steht Z 2 fest, kommt es auf die übrigen Wertungen nicht an (Feststehend schlägt offen). -/
theorem fahrtkosten_fest (a : AnderesMittel) (h : a.gebuehrNichtHoeher = true) :
    fahrtkosten a = (runde10 a.tatsaechlich, runde10 a.tatsaechlich) := by
  have : andereMittelErlaubt a = .ja := by
    unfold andereMittelErlaubt
    cases h1 : Wertung.und (Wertung.oder (Wertung.ofBool a.keinMassenmittel) a.nichtBenuetzbar) a.fussNichtZumutbar <;>
      simp [h, Wertung.ofBool, Wertung.oder]
  simp [fahrtkosten, this]

/-- Beispiel: Taxi für 30 Euro statt Bahn für 12 Euro: offen zwischen 12 und 30 Euro, solange nichts entschieden ist; steht fest, dass zu Fuß unzumutbar und das
    Massenmittel nicht benützbar ist, 30 Euro; sind Z 1, 3 und 4 verneint und die Gebühr höher, 12 Euro; bei einem Gebrechen (Z 4) 30 Euro. -/
theorem fahrtkosten_beispiele :
    fahrtkosten ⟨false, .offen, .offen, false, .offen, .offen, 3000, 1200⟩ = (1200, 3000) ∧
    fahrtkosten ⟨false, .ja, .ja, false, .nein, .nein, 3000, 1200⟩ = (3000, 3000) ∧
    fahrtkosten ⟨false, .nein, .offen, false, .nein, .nein, 3000, 1200⟩ = (1200, 1200) ∧
    fahrtkosten ⟨false, .nein, .nein, false, .nein, .ja, 3000, 1200⟩ = (3000, 3000) := by
  decide

end AustrianLawLean.GebAG.Zeuge
