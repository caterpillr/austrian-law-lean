import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Baulärmgesetz: Nachtarbeit, Ausnahmen und Kostengrenze (§§ 2 bis 4 Wr BaulärmG 1973)

Gesetz: Gesetz zum Schutz gegen Baulärm (Wien), LGBl. Nr. 16/1973 (‚Wr BaulärmG 1973‘), Gesetzesnummer 20000056.

Fassung: RIS, Landesrecht Wien, geltend am 30. Dezember 2026, seit 1. Jänner 2002.

Fassung: § 2 (`LWI40001351`), § 3 (`LWI40001352`), § 4 (`LWI40001353`), § 6 (`LWI40001356`)

Zitate (RIS, CC BY 4.0):
* **§ 4 Abs 1 Satz 1:** „Während der Nachtstunden, das ist zwischen 20.00 Uhr abends und 6.00 Uhr früh, ist grundsätzlich jede Baulärm erzeugende Bauarbeit (§ 1 Abs. 1) verboten.“
* **§ 4 Abs 1 Satz 2:** „Die Behörde kann über Antrag hievon Ausnahmen bewilligen, wenn“ (lit a: „die Bauführung in Ansehung der technischen Erfordernisse nicht durchgeführt werden könnte,“; lit c: „eine gesetzliche oder bescheidmäßig auferlegte Verpflichtung zur Durchführung der Baulärm erzeugenden Bauarbeiten während der Nachtzeit besteht.“)
* **§ 4 Abs 3:** „Vor rechtskräftiger Erteilung der Ausnahmebewilligung darf die betreffende Bauarbeit während der Nachtstunden nicht begonnen oder fortgesetzt werden.“
* **§ 4 Abs 5 Satz 1:** „Unberührt von den Bestimmungen der Abs. 1 bis 4 sind solche Baulärm erzeugende Bauarbeiten auch während der Nachtzeit zulässig, die die Beseitigung einer unmittelbaren Gefahr bezwecken.“
* **§ 4 Abs 5 Satz 2:** „Darunter fallen auch Arbeiten, die notwendig sind, um einen ungestörten Betrieb öffentlicher Ver- und Entsorgungsleitungen zu gewährleisten.“
* **§ 2 Abs 4 Satz 2:** „eine unverhältnismäßige Höhe ist jedenfalls dann gegeben, wenn die Belastung mehr als 5% der geschätzten Gesamtkosten des Projektes beträgt.“
* **§ 3 Abs 5:** „Die Behörde kann über Antrag von den Grenzwerten der nach Abs. 1 oder 2 zu erlassenden Verordnungen Ausnahmen bewilligen, wenn anderenfalls die Bauführung“ (lit a: „in Ansehung der technischen Erfordernisse nicht durchgeführt werden könnte oder“; lit b: „einen erheblichen wirtschaftlichen Aufwand erfordern würde“).
* **§ 3 Abs 5 lit b (Auszug):** „Eine unverhältnismäßige Höhe ist jedenfalls dann gegeben, wenn die Belastung mehr als 5% der geschätzten Gesamtkosten des Projektes beträgt.“
* **§ 3 Abs 6 Satz 1:** „Die Ausnahmebewilligung nach Abs. 5 ist nur dann zu erteilen, wenn nicht öffentliche Interessen, insbesondere solche der Gesundheit der Nachbarschaft, entgegenstehen.“
* **§ 6:** „… mit Geldstrafe bis zu 21 000 Euro …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt mit der Norm ‚BaulärmG Wr 1973‘: VwGH 2 Treffer, LVwG Wien 6 Treffer, VfGH 0, Justiz 0 (Stand 29. Dezember 2026).

* **LVwG Wien VGW-001/069/14888/2018** (9. 4. 2019, ECLI:AT:LVWGWI:2019:VGW.001.069.14888.2018), zu § 1 Abs 1 (Auslegung,
  keine Gesetzesübernahme; Umschreibung, keine wörtliche Übernahme): Nach § 1 Abs 1 nennt der Begriff der Bauarbeit ausdrücklich
  das Einrichten einer Baustelle; davon erfasst ist auch das Abladen eines Baggers. Dieser Satz ist für § 4 nicht Voraussetzung
  des Modells; das Modell setzt voraus, dass die Arbeit Baulärm erzeugt (Annahme).
* **VwGH Ra 2019/05/0107** (16. 8. 2019, ECLI:AT:VWGH:2019:RA2019050107.L02), zur Tatanlastung der Übertretung des § 4 nach § 44a
  Z 1 VStG: Die Einzelheiten des Begriffs Baulärm müssen im Spruch nicht ausgeführt werden. Verfahrensrecht, kein Satz über den
  Inhalt der Nachtregel; nicht modelliert.
* **VwGH Ra 2019/05/0107** (L01): Ob ein konkreter Lärm Baulärm ist, betrifft nur den Einzelfall; nicht modelliert.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juni 1973 (§ 9 Abs 1). Das Modell gilt für die Fassung ab 1. Jänner 2002 (RIS); das RIS verzeichnet für
die Bestimmungen, die das Modell nennt, keine frühere Fassung. Für eine Bauarbeit vor dem 1. Jänner 2002 gibt
`nachtarbeitMitStichtag` `offen` aus, nie die heutige Regel. Die übrigen Funktionen und die Fragen rechnen die geltende Fassung.

## Annahmen

* Die Bauarbeit erzeugt Baulärm im Sinne des § 1 Abs 1 (Eingabe, keine Prüfung im Modell).
* **Nachtzeit (Lesart):** 20.00 Uhr gehört zur Nacht, 6.00 Uhr früh nicht mehr. Der Text grenzt mit „zwischen … und …“ ab, die
  Endpunkte sind die Lesart; `beruehrtNachtzeit` zeigt sie mit Beispielen.
* **Zeitraum:** Die Arbeit läuft von `beginn` bis `ende`; ist `ende` kleiner als `beginn`, läuft sie über Mitternacht. Berührt sie
  irgendeine Minute der Nacht, ist sie so, wie geplant, ohne Ausnahme nicht zulässig (Lesart; verboten ist nach § 4 Abs 1 die
  Arbeit während der Nachtstunden, der Tagesteil ist für sich nicht verboten).
* Die Arbeit dauert weniger als 24 Stunden; sind Beginn und Ende gleich, ist die Antwort `offen`.
* Beträge in Cent (Gesamtkosten, Belastung). Die Schätzung der Gesamtkosten ist eine Eingabe (§ 2 Abs 4 Satz 3 und 4).
* Die Bewilligung nach § 4 Abs 1 gilt nur für die Arbeiten, die sie nennt; die Auflagen des § 4 Abs 2 sind nicht geprüft.
* **Bewilligung ohne Grund (Lesart):** Ist eine Ausnahme rechtskräftig, aber keiner der Gründe lit a bis c nachgewiesen, sagt der
  Text nicht, ob die Bewilligung wirkt. Das Ergebnis ist dann offen (`bewilligungGreift`); bei einer Bewilligung mit Grund ist es ja.

## Mutationsprüfung

Der einzige Überlebende bei `nachtarbeitStehtNichtEntgegen` vertauscht die Argumente des Kleene-„oder“; das ist gleichwertig, weil
die Verknüpfung kommutativ ist.

## Befunde

* **Nachtarbeit ist ohne Bewilligung verboten, wenn keine Gefahr und keine Versorgungsleitung im Spiel ist
  (`nacht_ohne_bewilligung_und_gefahr_verboten`):** Eine rechtskräftige Bewilligung mit einem Grund nach lit a bis c (ohne Grund: offen), eine unmittelbare Gefahr (§ 4 Abs 5 Satz 1) oder
  die Sicherung eines Leitungsbetriebs (§ 4 Abs 5 Satz 2) sind die Wege; das Modell kennt keine anderen.
* **Eine Arbeit, die in die Nacht hineinreicht, ist nachts (`nacht_beginn_vor_sechs_uhr_ist_nacht`):** Ein Arbeitsbeginn um 5.30 Uhr
  oder ein Ende nach 20.00 Uhr genügt, um das Verbot auszulösen.
* **Die 5-Prozent-Grenze ist hinreichend, nicht notwendig (`fuenf_prozent_genau_offen`, `fuenf_prozent_ueber_ist_ja`):** Mehr als
  fünf Prozent sind „jedenfalls“ unverhältnismäßig. Bei genau fünf Prozent oder darunter bleibt die Frage offen, sie ist nicht verneint.
* **Entgegenstehende öffentliche Interessen schließen die Grenzwert-Ausnahme aus (`grenzwert_entgegen_nein`):** Das gilt für jede
  Begründung nach § 3 Abs 5, also auch bei hohen Kosten.

## Nicht modelliert

* § 1 Abs 1 und 2 (Begriffe Baulärm, Bauarbeit, Baumaschinen): Definitionen; die Eingabe übernimmt sie.
* § 2 Abs 1 bis 3 (Pflicht zur Vermeidung, Fensterschutz, Strom statt Verbrennungsmotor): Die Pflichten nennen unbestimmte Begriffe
  („soweit technisch möglich“, „ohne erheblichen wirtschaftlichen Aufwand“) und in Abs 3 eine feste Liste von Maschinen mit
  Verordnungsvorbehalt; die Wertungen sind nicht als Eingabe geführt. § 2 Abs 4 Satz 2 (5 vH) ist modelliert, § 2 Abs 4 Satz 1 und 3 nicht.
* § 2 Abs 5 (Verantwortung bei fehlendem Bauführer): Zuordnung der Person, nicht die Zulässigkeit.
* § 3 Abs 1 bis 4 (Emissions- und Immissionsgrenzwerte, Messverfahren): Die Werte stehen in Verordnungen der Landesregierung.
* § 3 Abs 7 ist in `grenzwertArbeitStehtNichtEntgegen` modelliert; die Strafbarkeit nach § 6 nicht.
* § 3 Abs 8 und § 4 Abs 4 (Entscheidung „in der Regel binnen 4 Wochen“): Ordnungsfrist ohne Rechtsfolge.
* § 4 Abs 2 (Auflagen, Bedingungen, Befristungen zum Schutz der Nachbarschaft): Ermessen; die Einhaltung ist nicht geprüft.
* § 4a (Schutzmaßnahmen für Schulen, Kirchen und Krankenanstalten): Ermessen der Behörde, keine Eingabe rechenbar.
* § 5 Abs 1 bis 3 (Einstellung der Bauarbeiten und der Maschinen, Betretungsrecht): Die Behörde verfügt die Einstellung binnen drei
  Tagen; das folgt aus einem Verstoß gegen § 4 oder gegen die Ausnahmebewilligung, nicht aus dem Modell. Nach einer Einstellung
  darf nur so weit und ab dem Zeitpunkt weitergearbeitet werden, wie die Behörde es zulässt; `nachtarbeitStehtNichtEntgegen`
  kennt diese Einschränkung nicht.
* § 6 (Geldstrafe bis 21 000 Euro, Arrest bis drei Monate): Höhe steht im Gesetz; Bemessung nach VStG nicht modelliert; die
  Verjährung (§ 31 VStG) gilt allgemein.
* § 7 und § 8 (Partei, Behörde und eigener Wirkungsbereich der Gemeinde): Zuständigkeit.
* § 9 (Inkrafttreten 1973, Übergangsfristen für Baumaschinen bis 31. Dezember 1975 und 1977, Strom-Pflicht ab 1976): abgelaufen
  beziehungsweise nicht die Fassung dieses Moduls.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2 bis 4 Wiener Baulärmgesetz 1973 | `nacht_ohne_bewilligung_und_gefahr_verboten`, `fuenf_prozent_genau_offen`, `grenzwert_entgegen_nein`

namespace AustrianLawLean.WrBaulaermG.Baulaerm

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Eine Wertung, Typ aus `Grundlagen.Wertung`. -/
abbrev Wert := AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Arbeit läuft von `beginn` bis `ende` (Minuten nach Mitternacht, höchstens 1440; `ende < beginn`: über Mitternacht) und berührt die Nachtstunden
    nach § 4 Abs 1 Satz 1 (20.00 Uhr bis 6.00 Uhr früh). Die Minute 360 (6.00 Uhr) gehört nicht zur Nacht, 1200 (20.00 Uhr)
    schon (Lesart, siehe Annahmen). @key 20000056/p4/abs1/satz1 -/
def beruehrtNachtzeit (beginn ende : Nat) : Bool :=
  decide (beginn < 360) || decide (1200 < ende) || decide (ende < beginn)

/-- Eingaben zu einer Bauarbeit. Alle Felder sind Pflicht: Tatsachen als Eingabe, Wertungen ohne Voreinstellung. -/
structure NachtFall where
  /-- Beginn der Bauarbeit in Minuten nach Mitternacht (Tatsache). -/
  beginn : Nat
  /-- Ende der Bauarbeit in Minuten nach Mitternacht (Tatsache). -/
  ende : Nat
  /-- Die Behörde hat eine Ausnahme nach § 4 Abs 1 rechtskräftig bewilligt (Tatsache; § 4 Abs 3). -/
  bewilligtRechtskraeftig : Bool
  /-- Einer der Gründe lit a bis c des § 4 Abs 1 Satz 2 liegt vor (Wertung). -/
  grund : Wert
  /-- Beseitigung einer unmittelbaren Gefahr (§ 4 Abs 5 Satz 1, Wertung). -/
  gefahr : Wert
  /-- Die Arbeit ist notwendig für den ungestörten Betrieb öffentlicher Ver- und Entsorgungsleitungen (§ 4 Abs 5 Satz 2, Wertung). -/
  leitungen : Wert

/-- Die Bewilligung wirkt: ohne Rechtskraft nichts (§ 4 Abs 3); mit Rechtskraft und einem Grund ja; mit Rechtskraft ohne
    nachgewiesenen Grund offen (Lesart, siehe Annahmen). @key 20000056/p4/abs1 @key 20000056/p4/abs3 -/
def bewilligungGreift (f : NachtFall) : Wert :=
  match f.bewilligtRechtskraeftig, f.grund with
  | false, _ => nein
  | true, ja => ja
  | true, _ => offen

/-- Steht die Bauarbeit nach § 4 Abs 1, 3 und 5 nicht entgegen? `ja` heißt: das Verbot greift nicht (am Tag, mit Bewilligung,
    bei Gefahr oder für Leitungen); `nein`: verboten; `offen`: die Wertung ist nicht entschieden. Berührt die Arbeit die Nacht
    nicht, gilt das Verbot nicht. Minuten über 1440 sind unmöglich: `offen`. @key 20000056/p4/abs1/satz1 @key 20000056/p4/abs5
    @nicht-modelliert 20000056/p4/abs2: Auflagen, Bedingungen und Befristungen (Ermessen), ihre Einhaltung ist nicht geprüft
    @nicht-modelliert 20000056/p4/abs4: Entscheidung „in der Regel binnen 4 Wochen“, Ordnungsfrist ohne Rechtsfolge -/
def nachtarbeitStehtNichtEntgegen (f : NachtFall) : Wert :=
  if f.beginn = f.ende || decide (1440 < f.beginn) || decide (1440 < f.ende) then offen
  else if beruehrtNachtzeit f.beginn f.ende then
    Wertung.Wertung.oder (Wertung.Wertung.oder f.gefahr f.leitungen) (bewilligungGreift f)
  else ja

/-- Die Fassung gilt seit 1. Jänner 2002 (RIS, § 4 Abs 1 bis 5). Für einen früheren Stichtag (Tag der Bauarbeit) ist nichts
    entschieden: `offen`, nie die heutige Regel. -/
def nachtarbeitMitStichtag (stichtag : Datum) (f : NachtFall) : Wert :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then offen else nachtarbeitStehtNichtEntgegen f

/-- Mehr als fünf Prozent der geschätzten Gesamtkosten (§ 3 Abs 5 lit b; gleichlautend § 2 Abs 4 Satz 2): hinreichend, nicht notwendig. Beträge in Cent.
    @key 20000056/p2/abs4/satz2 -/
def ueberFuenfProzentFestgestellt (belastungCent gesamtkostenCent : Nat) : Bool :=
  decide (5 * gesamtkostenCent < 100 * belastungCent)

/-- Erheblicher wirtschaftlicher Aufwand (§ 3 Abs 5 lit b, mit der Grenze aus § 2 Abs 4 Satz 2): `ja` über fünf Prozent, sonst
    `offen`, nie `nein`, weil die Fünf-Prozent-Grenze nur hinreichend ist. Ohne Gesamtkosten (0) ebenfalls `offen`. @key 20000056/p3/abs5/litb
    @nicht-modelliert 20000056/p2/abs1: unbestimmte Pflichten („soweit technisch möglich“), nicht als Eingabe geführt
    @nicht-modelliert 20000056/p2/abs2: Fensterschutz, Maßnahmen nach technischer Möglichkeit, Wertung ohne Rechenregel
    @nicht-modelliert 20000056/p2/abs3: Strom statt Verbrennungsmotor; feste Maschinenliste mit Verordnungsvorbehalt
    @nicht-modelliert 20000056/p2/abs4/satz1: Begriff des erheblichen Aufwands, Ausgangspunkt der 5-Prozent-Regel
    @nicht-modelliert 20000056/p2/abs4/satz3: Gesamtkosten nach Kostenvoranschlägen oder behördlicher Schätzung (Eingabe)
    @nicht-modelliert 20000056/p2/abs4/satz4: behördliche Überprüfung der Kostenvoranschläge
    @nicht-modelliert 20000056/p2/abs5: Verantwortung bei fehlendem Bauführer, Zuordnung der Person -/
def kostenGrund (belastungCent gesamtkostenCent : Nat) : Wert :=
  if gesamtkostenCent = 0 then offen
  else if ueberFuenfProzentFestgestellt belastungCent gesamtkostenCent then ja else offen

/-- Gründe für eine Grenzwert-Ausnahme nach § 3 Abs 5 lit a oder b: technisch nicht möglich oder erheblicher Aufwand.
    @key 20000056/p3/abs5 -/
def ausnahmegrund (technischUnmoeglich kosten : Wert) : Wert :=
  Wertung.Wertung.oder technischUnmoeglich kosten

/-- Eine Grenzwert-Ausnahme ist nicht ausgeschlossen (§ 3 Abs 6 Satz 1: „nur dann zu erteilen, wenn“ keine öffentlichen Interessen
    entgegenstehen). Die Bedingung ist notwendig, nicht hinreichend: `ja` heißt nur „steht nicht im Weg“. Der Antrag nach § 3 Abs 5
    („über Antrag“) ist nicht geprüft. @key 20000056/p3/abs6/satz1
    @nicht-modelliert 20000056/p3/abs1: Grenzwerte der Landesregierung-Verordnung, Stand der Technik, Anpassung alle zwei Jahre
    @nicht-modelliert 20000056/p3/abs2: Immissionsgrenzwert nach Widmungskategorie, Verordnung
    @nicht-modelliert 20000056/p3/abs3: Lärmmessung und Verordnung über das Messverfahren
    @nicht-modelliert 20000056/p3/abs4: A-Bewertung in dB, Festlegung durch Verordnung
    @nicht-modelliert 20000056/p3/abs6/satz2: Auflagen, Bedingungen und Befristungen (Ermessen, nicht geprüft)
    @nicht-modelliert 20000056/p3/abs6/satz3: die Ausnahme ersetzt nicht die Nachtbewilligung (§ 4); im Modell getrennt
    @nicht-modelliert 20000056/p3/abs8: Entscheidung „in der Regel binnen 4 Wochen“, Ordnungsfrist ohne Rechtsfolge -/
def grenzwertAusnahmeNichtAusgeschlossen (grund entgegenstehendeInteressen : Wert) : Wert :=
  Wertung.Wertung.und grund (Wertung.Wertung.nicht entgegenstehendeInteressen)

/-- § 3 Abs 7: Braucht die Bauarbeit eine Ausnahme von den Grenzwerten (§ 3 Abs 5), darf sie vor deren rechtskräftiger Erteilung
    nicht begonnen oder fortgesetzt werden, auch tagsüber. `ja` heißt nur, dass Abs 7 nicht entgegensteht (die Nachtregel des § 4
    bleibt). @key 20000056/p3/abs7 -/
def grenzwertArbeitStehtNichtEntgegen (ausnahmeNoetig : Wert) (rechtskraeftigErteilt : Bool) : Wert :=
  if rechtskraeftigErteilt then ja else Wertung.Wertung.nicht ausnahmeNoetig

/-- Ohne rechtskräftige Ausnahme ist eine Arbeit, die eine braucht, nicht erlaubt (§ 3 Abs 7). -/
theorem grenzwert_vor_rechtskraft_nein : grenzwertArbeitStehtNichtEntgegen ja false = nein := by decide

example : grenzwertArbeitStehtNichtEntgegen ja true = ja ∧ grenzwertArbeitStehtNichtEntgegen nein false = ja ∧
    grenzwertArbeitStehtNichtEntgegen offen false = offen ∧ grenzwertArbeitStehtNichtEntgegen offen true = ja := by decide

/-- Minuten über 1440 sind unmöglich und darum `offen`. -/
example : nachtarbeitStehtNichtEntgegen ⟨1441, 720, false, nein, nein, nein⟩ = offen ∧
    nachtarbeitStehtNichtEntgegen ⟨720, 1441, false, nein, nein, nein⟩ = offen ∧
    nachtarbeitStehtNichtEntgegen ⟨720, 1440, false, nein, nein, nein⟩ = nein := by decide

/-- Tagsüber verbietet § 4 Abs 1 nichts. -/
theorem tagsueber_steht_nicht_entgegen (f : NachtFall) (hne : f.beginn ≠ f.ende) (hb : f.beginn ≤ 1440) (he : f.ende ≤ 1440)
    (h : beruehrtNachtzeit f.beginn f.ende = false) : nachtarbeitStehtNichtEntgegen f = ja := by
  simp [nachtarbeitStehtNichtEntgegen, hne, Nat.not_lt.mpr hb, Nat.not_lt.mpr he, h]

/-- **Satz:** Berührt die Arbeit die Nacht, ohne rechtskräftige Bewilligung, ohne Gefahr und ohne Leitungsbetrieb, ist sie verboten
    (§ 4 Abs 1, 3 und 5). Die Gründe des Modells sind die einzigen, die das Verbot aufheben. -/
theorem nacht_ohne_bewilligung_und_gefahr_verboten (f : NachtFall) (hne : f.beginn ≠ f.ende) (hb1 : f.beginn ≤ 1440) (he : f.ende ≤ 1440)
    (h : beruehrtNachtzeit f.beginn f.ende = true) (hb : f.bewilligtRechtskraeftig = false) (hg : f.gefahr = nein) (hl : f.leitungen = nein) :
    nachtarbeitStehtNichtEntgegen f = nein := by
  simp [nachtarbeitStehtNichtEntgegen, bewilligungGreift, hne, Nat.not_lt.mpr hb1, Nat.not_lt.mpr he, h, hb, hg, hl, Wertung.Wertung.oder]

/-- **Satz:** Eine Arbeit, die vor 6.00 Uhr beginnt, berührt die Nacht (§ 4 Abs 1). -/
theorem nacht_beginn_vor_sechs_uhr_ist_nacht (beginn ende : Nat) (h : beginn < 360) :
    beruehrtNachtzeit beginn ende = true := by
  simp [beruehrtNachtzeit, h]

/-- **Satz:** Eine Arbeit, die nach 20.00 Uhr endet, berührt die Nacht (§ 4 Abs 1). -/
theorem nacht_ende_nach_zwanzig_uhr_ist_nacht (beginn ende : Nat) (h : 1200 < ende) : beruehrtNachtzeit beginn ende = true := by
  simp [beruehrtNachtzeit, h]

/-- Eine Bewilligung ohne Rechtskraft wirkt nicht (§ 4 Abs 3). -/
theorem ohne_rechtskraft_keine_ausnahme (f : NachtFall) (hb : f.bewilligtRechtskraeftig = false) :
    bewilligungGreift f = nein := by
  simp [bewilligungGreift, hb]

/-- Die Fünf-Prozent-Grenze ist nur hinreichend: genau fünf Prozent ist offen, nicht verneint (§ 2 Abs 4 Satz 2). -/
theorem fuenf_prozent_genau_offen : kostenGrund 5000000 100000000 = offen := by
  decide

/-- Über fünf Prozent ist die Belastung „jedenfalls“ unverhältnismäßig: 6 000 Euro von 100 000 Euro. -/
theorem fuenf_prozent_ueber_ist_ja : kostenGrund 6000000 100000000 = ja := by
  decide

/-- Bis einschließlich fünf Prozent ist die Frage offen (entfaltet die Definition). -/
theorem fuenf_prozent_nicht_ueber_offen (b g : Nat) (h : ¬ 5 * g < 100 * b) : kostenGrund b g = offen := by
  unfold kostenGrund ueberFuenfProzentFestgestellt
  simp [h]

example : kostenGrund 5000001 100000000 = ja ∧ kostenGrund 1 0 = offen := by decide

/-- Entgegenstehende öffentliche Interessen schließen die Ausnahme aus, für jede Begründung (§ 3 Abs 6). -/
theorem grenzwert_entgegen_nein (g : Wert) : grenzwertAusnahmeNichtAusgeschlossen g ja = nein := by
  cases g <;> decide

/-- Ohne Grund nach § 3 Abs 5 ist die Ausnahme ausgeschlossen. -/
theorem grenzwert_ohne_grund_nein (i : Wert) : grenzwertAusnahmeNichtAusgeschlossen nein i = nein := by
  cases i <;> decide

/-- Arbeit über Mitternacht (22.00 bis 2.00 Uhr) berührt die Nacht. -/
example : beruehrtNachtzeit 1320 120 = true ∧ nachtarbeitStehtNichtEntgegen ⟨1320, 120, false, nein, nein, nein⟩ = nein := by decide

/-- Beispiel: 5.59 Uhr früh ist Nacht, 6.00 Uhr früh nicht mehr (Arbeit von 5.59 bis 6.30 Uhr berührt die Nacht). -/
example : beruehrtNachtzeit 359 400 = true ∧ beruehrtNachtzeit 360 400 = false := by decide

/-- Beispiel: Arbeit von 19.30 bis 20.00 Uhr berührt die Nacht nicht, bis 20.01 Uhr schon. -/
example : beruehrtNachtzeit 1170 1200 = false ∧ beruehrtNachtzeit 1170 1201 = true := by decide

/-- Beispiel für `ja`: Bauarbeit von 12.00 bis 13.00 Uhr. -/
example : nachtarbeitStehtNichtEntgegen ⟨720, 780, false, nein, nein, nein⟩ = ja := by decide

/-- Beispiel für `nein`: Bauarbeit von 21.00 bis 23.00 Uhr ohne Bewilligung und ohne Gefahr. -/
example : nachtarbeitStehtNichtEntgegen ⟨1260, 1380, false, nein, nein, nein⟩ = nein := by decide

/-- Beispiel für `nein`: Arbeit von 19.00 bis 21.00 Uhr berührt die Nacht, obwohl sie um 19.00 Uhr beginnt. -/
example : nachtarbeitStehtNichtEntgegen ⟨1140, 1260, false, nein, nein, nein⟩ = nein := by decide

/-- Beispiel für `ja` in der Nacht: rechtskräftige Bewilligung mit Grund. -/
example : nachtarbeitStehtNichtEntgegen ⟨1230, 1260, true, ja, nein, nein⟩ = ja := by decide

/-- Beispiel für `offen`: Bewilligung rechtskräftig, Grund nicht entschieden. -/
example : nachtarbeitStehtNichtEntgegen ⟨1230, 1260, true, offen, nein, nein⟩ = offen := by decide

/-- Beispiel für `ja` aus § 4 Abs 5 Satz 1: unmittelbare Gefahr in der Nacht. -/
example : nachtarbeitStehtNichtEntgegen ⟨1230, 1260, false, nein, ja, nein⟩ = ja := by decide

/-- Beispiel für `ja` aus § 4 Abs 5 Satz 2: Arbeit für den Leitungsbetrieb in der Nacht. -/
example : nachtarbeitStehtNichtEntgegen ⟨1230, 1260, false, nein, nein, ja⟩ = ja := by decide

/-- Beispiel für `nein`: Bewilligung noch nicht rechtskräftig (§ 4 Abs 3). -/
example : nachtarbeitStehtNichtEntgegen ⟨1230, 1260, false, ja, nein, nein⟩ = nein := by decide

/-- Beispiel: Dieselbe Nachtarbeit im Juni 2001 gerechnet ist nicht entschieden. -/
example : nachtarbeitMitStichtag ⟨2001, 6, 1⟩ ⟨1260, 1380, false, nein, nein, nein⟩ = offen := by decide

/-- Beispiel: 2026 gilt die Fassung, und die Nachtarbeit ist verboten. -/
example : nachtarbeitMitStichtag ⟨2026, 6, 1⟩ ⟨1260, 1380, false, nein, nein, nein⟩ = nein := by decide

end AustrianLawLean.WrBaulaermG.Baulaerm
