import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.APG.Pensionskonto

/-!
# ASVG: Rückforderung und Erstattung von Beiträgen (§§ 69 bis 70b ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 69 (`NOR40121001`), § 70
(`NOR40211048`), § 70a (`NOR40264338`), § 70b (`NOR40049375`).

Zitate:
* **§ 69 Abs 1 Satz 2 ASVG:** „Das Recht auf Rückforderung verjährt nach Ablauf von fünf Jahren nach deren Zahlung.“
* **§ 69 Abs 6:** „Die Rückforderung ungebührlich entrichteter Beiträge steht dem Versicherten zu, soweit er die Beiträge selbst
  getragen hat, im übrigen dem Dienstgeber.“
* **§ 70 Abs 1 Schlussteil Satz 3:** „Monatliche Höchstbeitragsgrundlage ist der 35fache Betrag der Höchstbeitragsgrundlage nach
  § 45 Abs. 1.“
* **§ 70 Abs 2 Satz 1:** „Der versicherten Person sind 45% der auf den Überschreitungsbetrag entfallenden aufgewerteten Beiträge
  zu erstatten“

**Geltung:** Für Beiträge vor dem 1. Jänner 2019 gelten die §§ 70 und 70a in der Fassung vom 31. Dezember 2019 (Schlussbestimmung
zum ASVG). Die Höchstbeitragsgrundlage ist nur für 2026 und 2027 belegt (`ASVG.Beitragsgrundlage`); nur für diese Beitragsjahre
rechnet das Modell die Überschreitung.

## Rechtsprechung

* VwGH 16. 11. 2011, 2008/08/0255 (`ECLI:AT:VWGH:2011:2008080255.X01`): »Gegenstand bei der Rückforderung von ungebührlich entrichteten Beiträgen ist die Differenz zwischen dem für einen konkreten Beitragszeitraum entrichteten und dem für diesen Beitragszeitraum geschuldeten Beitrag.« Umgesetzt in `ungebuehr`.

Abgefragt: `ASVG §69 Abs1`, VwGH, 30 Treffer, zehn geladen; eine ausgewertet.

## Spannungen

**Wortlaut:**
* § 69 Abs 1 Satz 3 unterbricht die Verjährung durch Einleitung eines Verwaltungsverfahrens ‚bis zu‘ Anerkenntnis oder
  Rechtskraft; das Modell liest, dass danach fünf Jahre neu laufen.
* § 70 Abs 2 Satz 2 spricht vom Antrag nur im Fall ohne ganzjährige Versicherung; ob das APG anzuwenden ist (§ 1 Abs 3 APG), ist
  Eingabe.

## Annahmen

Beitragsgrundlagen, Monate und Beiträge sind Eingaben; die Aufwertung ist in den eingegebenen Beiträgen enthalten.

## Nicht modelliert

Der Kontoprozentsatz des APG, das Anfrageverfahren des § 69 Abs 5, die Verweisung des § 70 Abs 4 auf das Bundesbezügegesetz, die Aufwertungsfaktoren
und die Zuständigkeit nach den Richtlinien.

## Stellen

@nicht-modelliert p69/abs5: Anfrageverfahren zwischen Trägern und Arbeitsmarktservice
@nicht-modelliert p70/abs2/satz3: Anmerkung zum aufgehobenen Abs 3
@nicht-modelliert p70/abs4: Verweis auf Anrechnungsbeträge nach § 13 Bundesbezügegesetz
@nicht-modelliert p70/abs5/satz3: Aufwertung der Beiträge mit dem Aufwertungsfaktor (§ 108 Abs 4), Werte nicht geladen
@nicht-modelliert p70b/abs3/satz1: Aufwertung mit dem Aufwertungsfaktor zum Stichtag, Werte nicht geladen
@nicht-modelliert p70b/abs3/satz2: Erlöschen der Ansprüche, die auf der erstatteten Entrichtung beruhen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69 bis 70b ASVG (Rückforderung und Erstattung) | `asvg_rueckforderungsfrist69`, `asvg_pvErstattung70`

namespace AustrianLawLean.ASVG.Rueckforderung69

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-- § 69 Abs 1 Satz 1: Zu Ungebühr entrichtet ist, was über das für den Zeitraum Geschuldete hinausgeht (Cent).

    @key p69/abs1/satz1 -/
def ungebuehr (entrichtet geschuldet : Nat) : Nat := entrichtet - geschuldet

/-- § 69 Abs 1 Satz 2 und 3: Kann am Tag tag noch zurückgefordert werden? Fünf Jahre nach Zahlung; ein Verfahren, das vor dem
    Ende eingeleitet wurde, unterbricht bis zum Anerkenntnis oder zur Rechtskraft (ende = none: noch offen).

    @key p69/abs1/satz2
    @key p69/abs1/satz3 -/
def rueckforderungOffen (k : Fristkalender) (zahlung : Datum) (verfahren : Option (Datum × Option Datum)) (tag : Datum) :
    Wertung :=
  let urspruenglich := inFristVerschiebungOffen k (zahlung.plusJahre 5) tag
  match verfahren with
  | none => urspruenglich
  | some (einleitung, ende) =>
    if (zahlung.plusJahre 5).lt einleitung then urspruenglich
    else match ende with
      | none => .ja
      | some e => inFristVerschiebungOffen k (e.plusJahre 5) tag

/-- Umstände der Ausschlussgründe des § 69 Abs 2 und 4. -/
structure Umstaende where
  formalversicherung : Bool
  leistungImZeitraum : Bool
  spaetereLeistungBeeinflusst : Bool
  /-- der Träger konnte wiederaufnehmen und zur Gänze zurückfordern -/
  wiederaufnahmeMitVollerRueckforderung : Bool
  /-- nicht zur Gänze ungebührlich, nur zu hohe Grundlage oder Satz -/
  nurZuHoch : Bool
  /-- die Leistungen wären bei richtigen Beiträgen gleich hoch gewesen -/
  leistungenGleich : Wertung

/-- § 69 Abs 2 und 4: Ist die Rückforderung ausgeschlossen? Wegen Formalversicherung, Leistung im Zeitraum oder späterer
    beeinflusster Leistung ohne Wiederaufnahme. Bei nur zu hohen Beiträgen und gleichen Leistungen gilt Abs 2 nicht.

    @key p69/abs2/satz1
    @key p69/abs2/satz2
    @key p69/abs4 -/
def rueckforderungAusgeschlossen (u : Umstaende) : Wertung :=
  let abs2 := u.formalversicherung || u.leistungImZeitraum ||
    (u.spaetereLeistungBeeinflusst && !u.wiederaufnahmeMitVollerRueckforderung)
  if !abs2 then .nein
  else if u.nurZuHoch then u.leistungenGleich.nicht
  else .ja

/-- § 69 Abs 3: Überweisung an den zuständigen Träger ohne Rücksicht auf die Verjährung, wenn statt des Zahlungsempfängers ein
    anderer Träger zuständig war und ein Ersatzanspruch nach § 320b besteht.

    @key p69/abs3/satz1 -/
def ueberweisungTrotzVerjaehrung (andererTraegerZustaendig ersatzanspruch320b : Bool) : Bool :=
  andererTraegerZustaendig && ersatzanspruch320b

/-- § 69 Abs 3 Satz 2 und 3: Anrechnung auf die geschuldeten Beiträge; Rest ist der Überschuss zur Gutschrift oder Erstattung,
    Fehlbetrag die verbleibende Schuld (Überschuss, Restschuld).

    @key p69/abs3/satz2
    @key p69/abs3/satz3 -/
def anrechnung (ueberwiesen geschuldet : Nat) : Nat × Nat := (ueberwiesen - geschuldet, geschuldet - ueberwiesen)

/-- § 69 Abs 6: Anteil des Versicherten und des Dienstgebers an einem Rückforderungsbetrag (Cent).

    @key p69/abs6 -/
def rueckforderungsberechtigte (betrag selbstGetragen : Nat) : Nat × Nat :=
  (min selbstGetragen betrag, betrag - min selbstGetragen betrag)

/-- Belegte Höchstbeitragsgrundlage je Tag (Cent); andere Jahre `none`. -/
def hbgTagJahr : Nat → Option Nat
  | 2026 => some AustrianLawLean.ASVG.Beitragsgrundlage.hbgTag2026
  | 2027 => some AustrianLawLean.ASVG.Beitragsgrundlage.hbgTag2027
  | _ => none

/-- § 70 Abs 1 Schlussteil Satz 1 und 3, § 70a Abs 1 und 2: Summe der Höchstbeitragsgrundlagen der Monate der Pflichtversicherung
    im Kalenderjahr; sich deckende Monate zählen einmal.

    @key p70/abs1/s1/satz3
    @key p70a/abs2 -/
def hoechstsumme (hbgTag : Nat) (monate : List Nat) : Nat := monate.eraseDups.length * (35 * hbgTag)

/-- § 70 Abs 1: Überschreitungsbetrag der Summe aller Beitragsgrundlagen (samt Sonderzahlungen) in der Pensionsversicherung;
    bei einer oder mehreren Beschäftigungen gleich.

    @key p70/abs1/satz1
    @key p70/abs1/z1
    @key p70/abs1/z2
    @key p70/abs1/s1/satz1 -/
def ueberschreitung (jahr : Nat) (summeGrundlagen : Nat) (monate : List Nat) : Option Nat :=
  (hbgTagJahr jahr).map (fun h => summeGrundlagen - hoechstsumme h monate)

/-- § 70 Abs 1 Schlussteil Satz 2: Gleiches bei gleichzeitiger Pflichtversicherung nach GSVG oder BSVG, wenn nur Beiträge nach
    dem ASVG entrichtet wurden.

    @key p70/abs1/s1/satz2 -/
def gsvgBsvgFallErfasst (zugleichGsvgOderBsvg nurAsvgBeitraege : Bool) : Bool := zugleichGsvgOderBsvg && nurAsvgBeitraege

/-- § 70 Abs 2 Satz 1: Erstattung: 45 % der aufgewerteten Beiträge auf den Überschreitungsbetrag (Cent); `none`, wenn die
    Rundung offen ist.

    @key p70/abs2/satz1 -/
def pvErstattung (beitraegeAufUeberschreitung : Nat) : Option Nat :=
  let ab := beitraegeAufUeberschreitung * 45 / 100
  let auf := (beitraegeAufUeberschreitung * 45 + 99) / 100
  if ab = auf then some ab else none

/-- § 70 Abs 2 Satz 1 und § 70a Abs 3: Frist: 30. Juni des Jahres nach der gänzlichen Entrichtung, erstmals für 2019.

    @key p70a/abs3 -/
def erstattungsfrist (jahrDerEntrichtung : Nat) : Option Datum :=
  if jahrDerEntrichtung < 2019 then none else some ⟨jahrDerEntrichtung + 1, 6, 30⟩

/-- § 70 Abs 2 Satz 2: Maßgebliche Grenze der Pensionsversicherung in Cent. Ist das APG anzuwenden (apgAnzuwenden), gilt die
    Jahreshöchstbeitragsgrundlage des § 12 Abs 1 Satz 2 APG (420fache der täglichen); bei nicht ganzjähriger Versicherung nur
    auf Antrag die Summe der Monatswerte. Ohne APG die Monatssumme des § 70 Abs 1.

    @key p70/abs2/satz2 -/
def massgeblicheGrenze (apgAnzuwenden ganzesJahrPflichtversichert antrag : Bool) (hbgTag : Nat) (monate : List Nat) : Nat :=
  if apgAnzuwenden && (ganzesJahrPflichtversichert || !antrag) then
    AustrianLawLean.APG.Pensionskonto.jahreshoechstbeitragsgrundlage hbgTag
  else hoechstsumme hbgTag monate

/-- § 70 Abs 1 und 2: Überschreitungsbetrag, auf den die Erstattung in der Pensionsversicherung gerechnet wird; `none` für ein
    Jahr ohne belegte Höchstbeitragsgrundlage.

    @key p70/abs2/satz2 -/
def pvUeberschreitung (apgAnzuwenden ganzesJahrPflichtversichert antrag : Bool) (jahr summeGrundlagen : Nat)
    (monate : List Nat) : Option Nat :=
  (hbgTagJahr jahr).map (fun h => summeGrundlagen - massgeblicheGrenze apgAnzuwenden ganzesJahrPflichtversichert antrag h monate)

/-- § 70 Abs 5 Satz 1 und 2: Erstattung bei Karenzurlaub aus einem pensionsversicherungsfreien Dienstverhältnis.

    @key p70/abs5/satz1
    @key p70/abs5/satz2 -/
def karenzErstattung (dienstverhaeltnisPvFrei karenzurlaub erwerbstaetigkeitPvPflichtig nach1994 angerechnet antrag
    bestaetigung : Bool) : Bool :=
  dienstverhaeltnisPvFrei && karenzurlaub && erwerbstaetigkeitPvPflichtig && nach1994 && angerechnet && antrag && bestaetigung

/-- § 70 Abs 5 Satz 1: Beitragssatz der Erstattung: die Hälfte der Summe der Sätze nach § 51 Abs 1 Z 3 lit a und § 51a (in
    Hundertsteln Prozent). -/
def karenzSatz (summeSaetzeBp : Nat) : Rat := (summeSaetzeBp : Rat) / 2

/-- § 70 Abs 5 Satz 4: Die erstatteten Versicherungsmonate fallen weg.

    @key p70/abs5/satz4 -/
def monateNachErstattung (alle erstattet : List Nat) : List Nat := alle.filter (fun m => !erstattet.contains m)

/-- § 70a Abs 1: Erstattung in der Krankenversicherung: der vom Versicherten zu tragende Anteil der Beiträge auf den
    Überschreitungsbetrag (Satz in Hundertsteln Prozent), `none` bei Jahr ohne belegte Grundlage oder offener Rundung.

    @key p70a/abs1 -/
def kvErstattung (jahr summeGrundlagenUndPensionen : Nat) (monate : List Nat) (satzVersicherteBp : Nat) : Option Nat :=
  (ueberschreitung jahr summeGrundlagenUndPensionen monate).bind (fun u =>
    let ab := u * satzVersicherteBp / 10000
    let auf := (u * satzVersicherteBp + 9999) / 10000
    if ab = auf then some ab else none)

/-- § 70b Abs 1 Satz 1: Zu erstatten ist, was von den Beiträgen für Schul- und Studienzeiten nicht wirksam wird (Cent).

    @key p70b/abs1/satz1 -/
def schulErstattung (entrichtet wirksam : Nat) : Nat := entrichtet - wirksam

/-- § 70b Abs 1 Satz 2: Erstattung von Amts wegen binnen eines Jahres nach Rechtskraft.

    @key p70b/abs1/satz2 -/
def schulErstattungsfrist (rechtskraft : Datum) : Datum := rechtskraft.plusJahre 1

/-- § 70b Abs 2: Zuerst die Beiträge für Hochschule und vorgeschriebene Ausbildung, dann die übrigen (Cent).

    @key p70b/abs2 -/
def erstattungsreihenfolge (zuErstatten hochschulBeitraege : Nat) : Nat × Nat :=
  (min hochschulBeitraege zuErstatten, zuErstatten - min hochschulBeitraege zuErstatten)

/-- Ungebühr ist die Differenz, nie negativ. -/
theorem asvg_ungebuehr69 : ungebuehr 1000 700 = 300 ∧ ungebuehr 700 1000 = 0 := by decide

/-- Zahlung am 2. März 2021: bis 2. März 2026 (Montag); ein späteres Verfahren unterbricht nicht, ein rechtzeitiges schon. -/
theorem asvg_rueckforderungsfrist69 :
    rueckforderungOffen (argKalender .offen) ⟨2021, 3, 2⟩ none ⟨2026, 3, 2⟩ = .ja ∧
    rueckforderungOffen (argKalender .offen) ⟨2021, 3, 2⟩ none ⟨2026, 3, 3⟩ = .nein ∧
    rueckforderungOffen (argKalender .offen) ⟨2021, 3, 2⟩ (some (⟨2026, 3, 3⟩, none)) ⟨2026, 3, 4⟩ = .nein ∧
    rueckforderungOffen (argKalender .offen) ⟨2021, 3, 2⟩ (some (⟨2026, 3, 2⟩, none)) ⟨2030, 1, 1⟩ = .ja ∧
    rueckforderungOffen (argKalender .offen) ⟨2021, 3, 2⟩ (some (⟨2025, 1, 1⟩, some ⟨2026, 6, 1⟩)) ⟨2031, 6, 1⟩ = .ja := by
  decide +kernel

/-- Jeder Grund des Abs 2 schließt aus; Abs 4 öffnet bei gleichen Leistungen. -/
theorem asvg_ausschluss69 :
    let l (f z s w n : Bool) (g : Wertung) := rueckforderungAusgeschlossen ⟨f, z, s, w, n, g⟩
    l false false false false false .ja = .nein ∧ l true false false false false .ja = .ja ∧
    l false true false false false .ja = .ja ∧ l false false true false false .ja = .ja ∧
    l false false true true false .ja = .nein ∧ l false true false false true .ja = .nein ∧
    l false true false false true .nein = .ja ∧ l false true false false true .offen = .offen := by decide

/-- Überweisung nur mit beidem. -/
theorem asvg_ueberweisung69 :
    ueberweisungTrotzVerjaehrung true true = true ∧ ueberweisungTrotzVerjaehrung true false = false ∧
    ueberweisungTrotzVerjaehrung false true = false ∧ anrechnung 500 300 = (200, 0) ∧ anrechnung 300 500 = (0, 200) := by
  decide

/-- Selbst getragener Teil an den Versicherten, Rest an den Dienstgeber. -/
theorem asvg_berechtigte69 :
    rueckforderungsberechtigte 1000 400 = (400, 600) ∧ rueckforderungsberechtigte 1000 2000 = (1000, 0) := by decide

/-- Doppelte Monate zählen einmal; 2026 ist die Grenze je Monat 8 085 Euro. -/
theorem asvg_hoechstsumme70 :
    hoechstsumme 23100 [1, 1, 2] = 1617000 ∧ ueberschreitung 2026 1700000 [1, 2] = some 83000 ∧
    ueberschreitung 2026 1617000 [1, 2] = some 0 ∧ ueberschreitung 2025 1700000 [1] = none := by decide +kernel

/-- 45 % der Beiträge; unklare Rundung ergibt keine Zahl. -/
theorem asvg_pvErstattung70 :
    pvErstattung 10000 = some 4500 ∧ pvErstattung 1 = none ∧ pvErstattung 0 = some 0 ∧
    gsvgBsvgFallErfasst true true = true ∧ gsvgBsvgFallErfasst true false = false ∧
    gsvgBsvgFallErfasst false true = false := by decide

/-- Frist am 30. Juni des Folgejahres. -/
theorem asvg_erstattungsfrist70 :
    erstattungsfrist 2026 = some ⟨2027, 6, 30⟩ ∧ erstattungsfrist 2019 = some ⟨2020, 6, 30⟩ ∧ erstattungsfrist 2018 = none := by
  decide

/-- APG: ganzes Jahr und Teiljahr ohne Antrag die 420fache Tagesgrundlage, Teiljahr mit Antrag die Monate, ohne APG die
    Monate. Zwei Monate 2026 mit 17 000 Euro: ohne Antrag nichts über der Grenze, mit Antrag 830 Euro. -/
theorem asvg_apg70 :
    massgeblicheGrenze true true false 100 [1, 2] = 42000 ∧ massgeblicheGrenze true true true 100 [1] = 42000 ∧
    massgeblicheGrenze true false false 100 [1] = 42000 ∧ massgeblicheGrenze true false true 100 [1, 2] = 7000 ∧
    massgeblicheGrenze false false false 100 [1, 2] = 7000 ∧
    pvUeberschreitung true false false 2026 1700000 [1, 2] = some 0 ∧
    pvUeberschreitung true false true 2026 1700000 [1, 2] = some 83000 ∧
    pvUeberschreitung true false true 2025 1700000 [1, 2] = none := by decide +kernel

/-- Alle Voraussetzungen des Karenzfalls, Satz halbiert, Monate fallen weg. -/
theorem asvg_karenz70 :
    karenzErstattung true true true true true true true = true ∧ karenzErstattung false true true true true true true = false ∧
    karenzErstattung true false true true true true true = false ∧ karenzErstattung true true false true true true true = false ∧
    karenzErstattung true true true false true true true = false ∧ karenzErstattung true true true true false true true = false ∧
    karenzErstattung true true true true true false true = false ∧ karenzErstattung true true true true true true false = false ∧
    karenzSatz 2280 = 1140 ∧ monateNachErstattung [1, 2, 3] [2] = [1, 3] := by decide +kernel

/-- Krankenversicherung 2026: 3,87 % auf 830 Euro Überschreitung sind mit 3212,1 Cent nicht ganzzahlig. -/
theorem asvg_kvErstattung70a :
    kvErstattung 2026 1700000 [1, 2] 400 = some 3320 ∧ kvErstattung 2026 1700000 [1, 2] 387 = none ∧
    kvErstattung 2024 1700000 [1] 387 = none := by decide +kernel

/-- Schulzeiten: nicht wirksamer Teil, zuerst Hochschule, Frist ein Jahr. -/
theorem asvg_schulzeiten70b :
    schulErstattung 500 200 = 300 ∧ schulErstattung 200 500 = 0 ∧ erstattungsreihenfolge 300 100 = (100, 200) ∧
    erstattungsreihenfolge 300 500 = (300, 0) ∧ schulErstattungsfrist ⟨2026, 3, 2⟩ = ⟨2027, 3, 2⟩ := by decide +kernel

/-- Nach dem Ende des Verfahrens laufen fünf Jahre, nicht sechs. -/
theorem asvg_nachVerfahren69 :
    rueckforderungOffen (argKalender .offen) ⟨2021, 3, 2⟩ (some (⟨2025, 1, 1⟩, some ⟨2026, 6, 1⟩)) ⟨2031, 6, 10⟩ = .nein := by
  decide +kernel

/-- Belegte Jahre; Rundung an der Grenze. -/
theorem asvg_rundung69 :
    hbgTagJahr 2027 = some AustrianLawLean.ASVG.Beitragsgrundlage.hbgTag2027 ∧ hbgTagJahr 2028 = none ∧
    kvErstattung 2026 1867000 [1, 2] 400 = some 10000 ∧ kvErstattung 2026 1617001 [1, 2] 1 = none := by decide +kernel

end AustrianLawLean.ASVG.Rueckforderung69
