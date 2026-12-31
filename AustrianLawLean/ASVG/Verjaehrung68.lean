import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# ASVG: Verjährung der Beiträge und Nachentrichtung zur Pensionsversicherung (§§ 68 und 68a ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 68 (`NOR40119801`), § 68a
(`NOR40167615`).

Zitate:
* **§ 68 Abs 1 Satz 1 ASVG:** „Das Recht auf Feststellung der Verpflichtung zur Zahlung von Beiträgen verjährt bei
  Beitragsschuldnern und Beitragsmithaftenden binnen drei Jahren vom Tag der Fälligkeit der Beiträge.“
* **§ 68 Abs 1 Satz 2:** „so beginnt die Verjährungsfrist erst mit dem Tage der Meldung zu laufen.“
* **§ 68 Abs 2 Satz 1:** „Das Recht auf Einforderung festgestellter Beitragsschulden verjährt binnen zwei Jahren nach
  Verständigung des Zahlungspflichtigen vom Ergebnis der Feststellung.“
* **§ 68 Abs 3:** „so kann innerhalb von 30 Jahren nach erfolgter Eintragung gegen die Geltendmachung des dadurch erworbenen
  Pfandrechtes die seither eingetretene Verjährung des Rechtes auf Einforderung der Beiträge nicht geltend gemacht werden.“

Die Verjährung von Beiträgen auf Trinkgeld zum 1. Jänner 2026 (§ 816 Abs 3 ASVG) rechnet `ASVG.Grundlage44`.

## Rechtsprechung

* VwGH 25. 10. 2022, Ra 2021/08/0005 (`ECLI:AT:VWGH:2022:RA2021080005.L01`): »Die Kenntnis des Beitragspflichtigen von der Einleitung des Verfahrens (hier: über das Bestehen der Pflichtversicherung) ist eine Voraussetzung für den Eintritt der damit verbundenen Hemmung«. Die Hemmung beginnt darum erst mit Kenntnis; Eingabe hemmung.
* VwGH 15. 7. 2019, Ra 2019/08/0107 (`ECLI:AT:VWGH:2019:RA2019080107.L00`): »Die rechtswidrige Nichtmeldung indiziert dieses Verschulden.« Die Wertung erkennbar ist das Ergebnis nach dieser Vermutung.
* OGH 30. 10. 2018, 2 Ob 143/17v (RS0132338, `ECLI:AT:OGH0002:2018:RS0132338`): »§ 68 ASVG ist nur im verwaltungsbehördlichen Verfahren über die Beitragsschuld anzuwenden.« Für die Haftung nach § 67a gilt das ABGB.

Abgefragt: `ASVG §68 Abs1`, VwGH, 269 Treffer, zehn geladen; zwei ausgewertet.

## Spannungen

**Wortlaut:**
* Ob eine Verjährungsfrist, deren Ende auf einen freien Tag fällt, rückt, sagt § 68 nicht; der Tag danach ist im Modell ‚offen‘.
* Satz 4 nennt den Beginn der Unterbrechung, aber nicht ausdrücklich, dass die Frist neu zu laufen beginnt; das Modell liest
  Unterbrechung im Sinn des Verjährungsrechts so.

## Befunde

* **Ohne Meldung läuft die Frist nicht:** Wurde nie gemeldet, beginnt die Feststellungsverjährung nicht (`asvg_ohneMeldung68`).

## Annahmen

Höchstens eine Unterbrechung und eine Hemmung; Hemmungstage werden an das rechnerische Ende angehängt. Ein Ereignis nach Ablauf
der Frist unterbricht und hemmt nicht. Eine noch andauernde Hemmung hat kein Ende (`bis` = `none`).

## Nicht modelliert

Die Unterbrechung oder Hemmung im Insolvenzverfahren (Verweis auf die Insolvenzordnung; das Ergebnis ist dann ‚offen‘) und das
Verfahren nach § 68a.

## Stellen

@nicht-modelliert p68a/abs1/satz3: Beitragsschuldnerin ist die versicherte Person, ohne Rechenregel; in `nachentrichtungAntrag` vorausgesetzt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68 und 68a ASVG (Verjährung der Beiträge) | `asvg_feststellungsfrist68`, `asvg_einforderung68`

namespace AustrianLawLean.ASVG.Verjaehrung68

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristVerschiebungOffen)

/-- Meldestand des Dienstgebers zu den Angaben über Versicherte und Entgelt. -/
inductive Meldung where
  | fristgerecht
  | verspaetet (am : Datum)
  | nie

/-- § 68 Abs 1 Satz 1 und 2: Beginn der Feststellungsverjährung: die Fälligkeit; bei verspäteter Meldung erst der Tag der
    Meldung (Satz 2 schiebt den Beginn nur hinaus, also der spätere der beiden Tage); ohne Meldung gar nicht (`none`).

    @key p68/abs1/satz1
    @key p68/abs1/satz2 -/
def fristbeginn (faellig : Datum) : Meldung → Option Datum
  | .fristgerecht => some faellig
  | .verspaetet am => some (if am.lt faellig then faellig else am)
  | .nie => none

/-- § 68 Abs 1 Satz 1 und 3: Jahre der Feststellungsverjährung. Fünf, wenn keine oder unrichtige Angaben gemacht wurden, die bei
    gehöriger Sorgfalt als notwendig oder unrichtig erkennbar waren; bei offener Erkennbarkeit `none`.

    @key p68/abs1/satz3 -/
def feststellungsJahre (angabenFehlerhaft : Bool) (erkennbar : Wertung) : Option Nat :=
  if !angabenFehlerhaft then some 3
  else match erkennbar with
    | .ja => some 5
    | .nein => some 3
    | .offen => none

/-- Verlängert ein rechnerisches Ende um die Tage einer Hemmung (von, bis), die vor dem Ende begonnen hat. Dauert sie noch an
    (bis = none), gibt es noch kein Ende (`none`). -/
def mitHemmung (beginn ende : Datum) : Option (Datum × Option Datum) → Option Datum
  | none => some ende
  | some (vn, bis) =>
    if ende.lt vn then some ende
    else match bis with
      | none => none
      | some bs =>
        let ab := if vn.lt beginn then beginn else vn
        some (ende.plusTage (bs.toTag - ab.toTag))

/-- § 68 Abs 1 Satz 4 und 5, Abs 2 Satz 2: Rechnerisches Fristende mit Hemmung und einer Unterbrechung (Tag der Kenntnis). Die
    Unterbrechung lässt die Frist neu laufen, wenn sie vor dem Ende liegt.

    @key p68/abs1/satz4
    @key p68/abs1/satz5 -/
def fristende (beginn : Datum) (jahre : Nat) (unterbrechung : Option Datum) (hemmung : Option (Datum × Option Datum)) :
    Option Datum :=
  match mitHemmung beginn (beginn.plusJahre jahre) hemmung with
  | none => none
  | some erstes =>
    match unterbrechung with
    | some u => if beginn.le u && u.le erstes then mitHemmung u (u.plusJahre jahre) hemmung else some erstes
    | none => some erstes

/-- Ereignisse der Feststellungsverjährung. -/
structure Lauf where
  faellig : Datum
  meldung : Meldung
  angabenFehlerhaft : Bool
  erkennbar : Wertung
  unterbrechung : Option Datum
  hemmung : Option (Datum × Option Datum)

/-- § 68 Abs 1: Kann die Verpflichtung am Tag tag noch festgestellt werden? Ohne Meldung `ja`; solange ein Verfahren anhängig ist,
    das vor dem Ende begonnen hat, nie verjährt; ist die Erkennbarkeit offen, `ja` oder `nein`, wenn drei und fünf Jahre
    übereinstimmen. -/
def feststellungNochMoeglich (k : Fristkalender) (l : Lauf) (tag : Datum) : Wertung :=
  match fristbeginn l.faellig l.meldung with
  | none => .ja
  | some b =>
    let bei (j : Nat) : Wertung :=
      match fristende b j l.unterbrechung l.hemmung with
      | none => .ja
      | some e => inFristVerschiebungOffen k e tag
    match feststellungsJahre l.angabenFehlerhaft l.erkennbar with
    | some j => bei j
    | none => if bei 3 = bei 5 then bei 3 else .offen

/-- § 68 Abs 2: Kann die festgestellte Schuld noch eingefordert werden? Zwei Jahre nach Verständigung, mit Unterbrechung durch
    Hereinbringungsmaßnahmen (Mahnung) und Hemmung durch Zahlungserleichterung. Bei eröffnetem Insolvenzverfahren `offen`.

    @key p68/abs2/satz1
    @key p68/abs2/satz2
    @key p68/abs2/satz3 -/
def einforderungNochMoeglich (k : Fristkalender) (verstaendigung : Datum) (massnahme : Option Datum)
    (zahlungserleichterung : Option (Datum × Option Datum)) (insolvenzEroeffnet : Bool) (tag : Datum) : Wertung :=
  if insolvenzEroeffnet then .offen
  else match fristende verstaendigung 2 massnahme zahlungserleichterung with
    | none => .ja
    | some e => inFristVerschiebungOffen k e tag

/-- § 68 Abs 3: Ist die Verjährungseinrede gegen das Pfandrecht ausgeschlossen? Innerhalb von 30 Jahren nach der Eintragung;
    danach greift diese Ausnahme nicht.

    @key p68/abs3 -/
def einredeGegenPfandrechtAusgeschlossen (k : Fristkalender) (eintragung geltendmachung : Datum) : Wertung :=
  inFrist k (eintragung.plusJahre 30) geltendmachung

/-- § 68a Abs 1 Satz 1 und 2: Nachentrichtung auf Antrag der versicherten Person, bis zum Stichtag (§ 223 Abs 2), nur für nach
    § 68 verjährte Beiträge.

    @key p68a/abs1/satz1
    @key p68a/abs1/satz2 -/
def nachentrichtungAntrag (verjaehrtNachPar68 : Wertung) (antrag stichtag : Datum) : Wertung :=
  if stichtag.lt antrag then .nein else verjaehrtNachPar68

/-- § 68a Abs 2: Vorschreibungsbetrag: Ursprungsbetrag mal dem Produkt der Aufwertungszahlen (in Tausendsteln) von der
    ursprünglichen Fälligkeit bis zur Vorschreibung. Rundung nicht geregelt, darum als Bruch.

    @key p68a/abs2 -/
def aufgewerteterBetrag (betragCent : Nat) (aufwertungszahlen : List Nat) : Rat :=
  aufwertungszahlen.foldl (fun (b : Rat) (z : Nat) => b * (z : Rat) / 1000) (betragCent : Rat)

/-- § 68a Abs 3: Einbringungsmaßnahmen bei Nichtzahlung verjährter Beiträge sind ausgeschlossen.

    @key p68a/abs3 -/
def einbringungZulaessig (nachentrichtungVerjaehrterBeitraege : Bool) : Bool := !nachentrichtungVerjaehrterBeitraege

/-- Verspätete Meldung verschiebt den Beginn, ohne Meldung gibt es keinen. -/
theorem asvg_fristbeginn68 :
    fristbeginn ⟨2023, 3, 31⟩ .fristgerecht = some ⟨2023, 3, 31⟩ ∧
    fristbeginn ⟨2023, 3, 31⟩ (.verspaetet ⟨2024, 1, 10⟩) = some ⟨2024, 1, 10⟩ ∧
    fristbeginn ⟨2026, 1, 31⟩ (.verspaetet ⟨2026, 1, 5⟩) = some ⟨2026, 1, 31⟩ ∧ fristbeginn ⟨2023, 3, 31⟩ .nie = none := by
  decide

/-- Fünf Jahre nur bei erkennbar fehlerhaften Angaben. -/
theorem asvg_feststellungsfrist68 :
    feststellungsJahre false .ja = some 3 ∧ feststellungsJahre true .ja = some 5 ∧ feststellungsJahre true .nein = some 3 ∧
    feststellungsJahre true .offen = none := by decide

/-- Fällig am 31. März 2023: drei Jahre bis Dienstag, 31. März 2026; mit offener Erkennbarkeit im April offen, bis März 2026 und nach
    März 2028 einig. -/
theorem asvg_feststellung68 :
    let l (f : Bool) (e : Wertung) : Lauf :=
      { faellig := ⟨2023, 3, 31⟩, meldung := .fristgerecht, angabenFehlerhaft := f, erkennbar := e, unterbrechung := none, hemmung := none }
    feststellungNochMoeglich (argKalender .offen) (l false .nein) ⟨2026, 3, 31⟩ = .ja ∧
    feststellungNochMoeglich (argKalender .offen) (l false .nein) ⟨2026, 4, 1⟩ = .nein ∧
    feststellungNochMoeglich (argKalender .offen) (l true .ja) ⟨2028, 3, 31⟩ = .ja ∧
    feststellungNochMoeglich (argKalender .offen) (l true .ja) ⟨2028, 4, 3⟩ = .nein ∧
    feststellungNochMoeglich (argKalender .offen) (l true .offen) ⟨2026, 3, 31⟩ = .ja ∧
    feststellungNochMoeglich (argKalender .offen) (l true .offen) ⟨2026, 4, 1⟩ = .offen ∧
    feststellungNochMoeglich (argKalender .offen) (l true .offen) ⟨2029, 1, 2⟩ = .nein := by decide +kernel

/-- Ohne Meldung bleibt die Feststellung möglich. -/
theorem asvg_ohneMeldung68 (k : Fristkalender) (tag : Datum) :
    feststellungNochMoeglich k ⟨⟨2000, 1, 31⟩, .nie, true, .ja, none, none⟩ tag = .ja := rfl

/-- Unterbrechung lässt neu laufen, nach Ablauf nicht; Hemmung verlängert um ihre Tage; ein anhängiges Verfahren hat noch
    kein Ende. -/
theorem asvg_unterbrechung68 :
    fristende ⟨2023, 3, 31⟩ 3 (some ⟨2025, 1, 15⟩) none = some ⟨2028, 1, 15⟩ ∧
    fristende ⟨2023, 3, 31⟩ 3 (some ⟨2026, 4, 1⟩) none = some ⟨2026, 3, 31⟩ ∧
    fristende ⟨2023, 3, 31⟩ 3 none (some (⟨2024, 1, 1⟩, some ⟨2024, 4, 10⟩)) = some ⟨2026, 7, 9⟩ ∧
    fristende ⟨2023, 3, 31⟩ 3 none (some (⟨2026, 5, 1⟩, some ⟨2026, 6, 1⟩)) = some ⟨2026, 3, 31⟩ ∧
    fristende ⟨2023, 3, 31⟩ 3 none (some (⟨2023, 1, 1⟩, some ⟨2023, 4, 30⟩)) = some ⟨2026, 4, 30⟩ ∧
    fristende ⟨2023, 3, 31⟩ 3 none (some (⟨2024, 1, 1⟩, none)) = none ∧
    fristende ⟨2023, 3, 31⟩ 3 (some ⟨2025, 1, 1⟩) (some (⟨2024, 1, 1⟩, none)) = none ∧
    fristende ⟨2023, 3, 31⟩ 3 (some ⟨2025, 1, 1⟩) (some (⟨2027, 1, 1⟩, none)) = none ∧
    fristende ⟨2023, 3, 31⟩ 3 none (some (⟨2027, 1, 1⟩, none)) = some ⟨2026, 3, 31⟩ := by decide +kernel

/-- Fälligkeit 2023, Verfahren seit 2024 noch anhängig: auch 2035 nicht verjährt; bei Zahlungserleichterung ebenso. -/
theorem asvg_anhaengig68 :
    feststellungNochMoeglich (argKalender .offen)
      { faellig := ⟨2023, 3, 31⟩, meldung := .fristgerecht, angabenFehlerhaft := false, erkennbar := .nein,
        unterbrechung := none, hemmung := some (⟨2024, 1, 1⟩, none) } ⟨2035, 1, 8⟩ = .ja ∧
    einforderungNochMoeglich (argKalender .offen) ⟨2024, 7, 1⟩ none (some (⟨2025, 1, 1⟩, none)) false ⟨2035, 1, 8⟩ = .ja := by
  decide +kernel

/-- Einforderung: Verständigung am 1. Juli 2024, zwei Jahre; Mahnung unterbricht; Insolvenz lässt offen. -/
theorem asvg_einforderung68 :
    einforderungNochMoeglich (argKalender .offen) ⟨2024, 7, 1⟩ none none false ⟨2026, 7, 1⟩ = .ja ∧
    einforderungNochMoeglich (argKalender .offen) ⟨2024, 7, 1⟩ none none false ⟨2026, 7, 2⟩ = .nein ∧
    einforderungNochMoeglich (argKalender .offen) ⟨2024, 7, 1⟩ (some ⟨2025, 7, 1⟩) none false ⟨2027, 7, 1⟩ = .ja ∧
    einforderungNochMoeglich (argKalender .offen) ⟨2024, 7, 1⟩ none none true ⟨2024, 8, 1⟩ = .offen := by decide +kernel

/-- Pfandrecht: 30 Jahre nach Eintragung am 2. März 2026. -/
theorem asvg_pfandrecht68 :
    einredeGegenPfandrechtAusgeschlossen (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2056, 3, 2⟩ = .ja ∧
    einredeGegenPfandrechtAusgeschlossen (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2057, 3, 2⟩ = .nein := by decide +kernel

/-- Antrag bis zum Stichtag, sonst nie. -/
theorem asvg_nachentrichtung68a :
    nachentrichtungAntrag .ja ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧ nachentrichtungAntrag .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .nein ∧
    nachentrichtungAntrag .offen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧ einbringungZulaessig true = false ∧
    einbringungZulaessig false = true := by decide

/-- Zwei Aufwertungszahlen 1,05 und 1,10 auf 100 Euro. -/
theorem asvg_aufwertung68a : aufgewerteterBetrag 10000 [1050, 1100] = 11550 := by decide +kernel

/-- Zwischen dem vierten und fünften Jahr bleibt es bei offener Erkennbarkeit offen. -/
theorem asvg_zwischenDreiUndFuenf68 :
    feststellungNochMoeglich (argKalender .offen)
      { faellig := ⟨2023, 3, 31⟩, meldung := .fristgerecht, angabenFehlerhaft := true, erkennbar := .offen,
        unterbrechung := none, hemmung := none } ⟨2027, 6, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.ASVG.Verjaehrung68
