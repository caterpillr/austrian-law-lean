import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Übergangsbestimmungen zur Versicherung, rechtsunwirksame Vereinbarungen, Einverleibungsgebühr (§§ 232 bis 237, 246, 248, 249)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 232 (`NOR12098741`),
§ 233 (`NOR12098742`), § 234 (`NOR12098743`), § 235 (`NOR12098744`), § 236 (`NOR40022033`), § 237 (`NOR12098746`),
§ 246 (`NOR12098756`), § 248 (`NOR12098759`), § 249 (`NOR12098760`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

Gerechnet ist nur, was heute noch für lebende Personen einen Unterschied machen kann: die Fortdauer und Befreiung aus der Zeit vor
1979, die Höherversicherung ohne Altersgrenze, eine alte Mindestbeitragsgrundlage, Vereinbarungen zum Nachteil Versicherter
und die Befreiung von der Einverleibungsgebühr.

Personenkreis: Personen, deren Versicherungsverhältnis am 31. Dezember 1978 bestand (§§ 232 bis 236); alle Versicherten und
Hinterbliebenen (§ 248); Personen, die ihr Gewerbe wegen einer Pension zurückgelegt haben (§ 249).

Zitate:
* **§ 232 Abs 1 GSVG:** „bleiben pflichtversichert, solange die für den Bestand der Pflichtversicherung nach den bisherigen
  Vorschriften maßgeblichen Voraussetzungen weiterhin zutreffen.“ „mit Wirkung von dem auf den Antrag folgenden Ersten eines
  Kalendervierteljahres zu entsprechen“
* **§ 236 lit a GSVG:** „in der Pensionsversicherung der Betrag von 644,83 € (Anm. 1) bei Versicherten nach Art. II Abs. 1 der
  21. Novelle zum Gewerblichen Selbständigen-Pensionsversicherungsgesetz, BGBl. Nr. 32/1973, der Betrag von 360,02 € (Anm. 2),“
* **§ 248 GSVG:** „im voraus ausgeschlossen oder beschränkt wird, sind ohne rechtliche Wirkung.“
* **§ 249 GSVG:** „von der Bezahlung einer Einverleibungsgebühr bei der Landeskammer der gewerblichen Wirtschaft befreit“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §232` bis `§237`, `§246`, `§248` und `§249` je 0 Treffer. VwGH, VfGH und BVwG
nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 236 lit a nennt nach den Versicherten der 21. Novelle den Betrag von 360,02 € ohne Bezeichnung der Personen; das Modell
  bezieht ihn auf die übrigen in § 236 genannten Personen. Gegenlesart: Für sie sagt die lit a nichts.
* § 236 nennt als Beträge ab 2002 die kundgemachten Werte bis 2026; für 2027 ist keine Zahl gelesen.

## Befunde

* **Wer vor 1979 versichert war, kann ausscheiden (`gsvg_ausscheiden_quartal`).** Zum nächsten Quartalsersten.
* **Vorab vereinbarte Nachteile wirken nicht (`gsvg_vereinbarung_unwirksam`).**

## Annahmen und Lesarten

* ‚Gilt ... die Pflichtversicherung nach den bisherigen Vorschriften fort‘ ist als Zusammentreffen aller drei Merkmale gerechnet:
  pflichtversichert am 31. Dezember 1978, nach dem GSVG nicht mehr pflichtversichert, Voraussetzungen treffen weiter zu.
* Ob es die Einverleibungsgebühr nach dem Wirtschaftskammergesetz noch gibt, ist nicht geprüft.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py (`-j 1`). 192 gültige Mutanten, alle getötet.

## Nicht modelliert

@nicht-modelliert p232/abs2/satz1: Anmeldefrist bis 30. Juni 1979, abgelaufen
@nicht-modelliert p232/abs2/satz2: Beitragsgrundlage für die Einbeziehung 1979, erledigt
@nicht-modelliert p232/abs3/satz1: Aufschub der Pflichtversicherung bei Privatversicherung zur Einbeziehung 1979, erledigt
@nicht-modelliert p232/abs3/satz2: Höchstaufschub von einem Jahr nach Eintritt 1979, erledigt
@nicht-modelliert p232/abs3/satz3: Sonderkündigung der Privatversicherung 1979, erledigt
@nicht-modelliert p232/abs3/satz4: Anzeigefrist von drei Monaten ab 1979, abgelaufen
@nicht-modelliert p232/abs4/satz1: Rücklage der Versicherungsunternehmen 1979, steuerlich erledigt
@nicht-modelliert p232/abs4/satz2: Auflösung der Rücklage in fünf Jahren, erledigt
@nicht-modelliert p233/abs2/satz2: Anmerkung über aufgehobene Absätze, kein Normtext
@nicht-modelliert p234/abs1: Gleichstellung freiwillig Krankenversicherter von 1978 mit §§ 8 bis 10; die Versicherung läuft nach diesen Regeln
@nicht-modelliert p234/abs2/satz1: Gleichstellung freiwillig Pensionsversicherter mit § 12 samt alter Beitragsgrundlage; die Versicherung läuft nach § 12
@nicht-modelliert p234/abs2/satz2: Vor 1970 oder 1975 zuerkannte Ansprüche beenden die freiwillige Versicherung nicht; nur für damalige Fälle
@nicht-modelliert p237/t1: Bundesbeitrag für das Geschäftsjahr 1984, erledigt
@nicht-modelliert p246/t1: Verweise auf die alten Selbständigen-Versicherungsgesetze gelten als Verweise auf das GSVG; jede Verweisung ist in ihrem Gesetz zu lesen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 232 bis 237, 246, 248, 249 GSVG | `gsvg_ausscheiden_quartal`, `gsvg_vereinbarung_unwirksam`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.UebergangVersicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 232: Fortdauer der alten Pflichtversicherung -/

/-- § 232 Abs 1 Satz 1: Bleibt die am 31. Dezember 1978 bestehende Pflichtversicherung bestehen? Ja, wenn die Person damals
    pflichtversichert war, nach dem GSVG nicht mehr pflichtversichert wäre und die alten Voraussetzungen weiter zutreffen. Treffen die
    alten Voraussetzungen nicht mehr zu, endet die Fortdauer; sonst sagt der Satz nichts.
    @key p232/abs1/satz1 -/
def fortdauer232 (pflichtversichertEnde1978 nachGsvgNichtMehr voraussetzungenTreffenZu : Bool) : Wertung :=
  if pflichtversichertEnde1978 && nachGsvgNichtMehr then (if voraussetzungenTreffenZu then ja else nein) else offen

/-- § 232 Abs 1 Satz 2: Ab wann wirkt das Ausscheiden auf Antrag? Ab dem Ersten des Kalendervierteljahres, das auf den Antrag folgt.
    Antragsberechtigt ist nur, wer nach Satz 1 pflichtversichert bleibt; sonst `none`.
    @key p232/abs1/satz2 -/
def ausscheidenAb232 (fortdauerNachSatz1 : Wertung) (antrag : Datum) : Option Datum :=
  if fortdauerNachSatz1 != ja then none else
  some <|
    if antrag.monat ≤ 3 then ⟨antrag.jahr, 4, 1⟩
    else if antrag.monat ≤ 6 then ⟨antrag.jahr, 7, 1⟩
    else if antrag.monat ≤ 9 then ⟨antrag.jahr, 10, 1⟩
    else ⟨antrag.jahr + 1, 1, 1⟩

/-! ## § 233: Befreiung -/

/-- Worauf die Befreiung am 31. Dezember 1978 beruhte. -/
inductive Befreiung233 where
  /-- § 189 GSPVG oder Art II Abs 14 lit b der 25. Novelle zum GSPVG. -/
  | weiterversicherung
  /-- Art II Abs 14 lit a der 25. Novelle zum GSPVG. -/
  | artII14a
  | keine
  deriving DecidableEq, Repr

/-- § 233: Ist die Person weiterhin von der Pflichtversicherung in der Pensionsversicherung befreit? Nach Abs 1 für die Dauer der
    Weiterversicherung nach dem ASVG, nach Abs 2 dauernd; ohne eine dieser Befreiungen sagt der Paragraph nichts.
    @key p233/abs1
    @key p233/abs2/satz1 -/
def befreit233 (b : Befreiung233) (asvgWeiterversicherungBesteht : Bool) : Wertung :=
  match b with
  | .weiterversicherung => ofBool asvgWeiterversicherungBesteht
  | .artII14a => ja
  | .keine => offen

/-! ## § 235: Höherversicherung -/

/-- § 235 Satz 1: Darf ohne Rücksicht auf das Lebensalter weiter höherversichert werden? Wer nach dem GSPVG Beiträge zur
    Höherversicherung wirksam entrichtet hat; sonst sagt der Satz nichts.
    @key p235/t1/satz1 -/
def hoeherversicherungOhneAlter (beitraegeNachGspvgWirksam : Bool) : Wertung := if beitraegeNachGspvgWirksam then ja else offen

/-- § 235 Satz 2: Die bei § 141 zu berücksichtigenden Höherversicherungsbeiträge in Cent: die nach dem GSVG und die nach dem GSPVG.
    @key p235/t1/satz2 -/
def hoeherbeitraege141Cent (nachGsvgCent nachGspvgCent : Nat) : Nat := nachGsvgCent + nachGspvgCent

/-! ## § 236: Mindestbeitragsgrundlage bestimmter Altversicherter -/

/-- Versicherungszweig der Mindestbeitragsgrundlage. -/
inductive Zweig236 where
  | pension
  | kranken
  deriving DecidableEq, Repr

/-- § 236 Schlussteil: die kundgemachten Werte in Cent je Kalenderjahr: Paar (Anm 1, Anm 2); ab 2002 bis 2026, sonst nicht gelesen.
    @key p236/litb/s1
    @key p236/s1/satz2 -/
def werte236Cent : Nat → Option (Nat × Nat)
  | 2002 => some (65644, 36650) | 2003 => some (67351, 37603) | 2004 => some (68833, 38430) | 2005 => some (70416, 39314)
  | 2006 => some (72528, 40493) | 2007 => some (74269, 41465) | 2008 => some (75977, 42419) | 2009 => some (77876, 43479)
  | 2010 => some (79745, 44522) | 2011 => some (81420, 45457) | 2012 => some (81909, 45730) | 2013 => some (84202, 47010)
  | 2014 => some (86054, 48044) | 2015 => some (88377, 49341) | 2016 => some (90498, 50525) | 2017 => some (92670, 51738)
  | 2018 => some (95357, 53238) | 2019 => some (97264, 54303) | 2020 => some (100279, 55986) | 2021 => some (103588, 57834)
  | 2022 => some (105763, 59049) | 2023 => some (109042, 60880) | 2024 => some (112858, 63011) | 2025 => some (119968, 66981)
  | 2026 => some (128726, 71871)
  | _ => none

/-- § 236 (mit § 25 Abs 4 abweichend): Mindestbeitragsgrundlage in Cent für die in Art II Abs 3 der 24. Novelle zum GSPVG oder
    Art II Abs 6 der 5. Novelle zum GSKVG 1971 bezeichneten Personen; sonst `none`. In der Pensionsversicherung der höhere Betrag bei
    Versicherten nach Art II Abs 1 der 21. Novelle, sonst der niedrigere (Lesart); in der Krankenversicherung der niedrigere.
    @key p236/t1/satz1
    @key p236/lita
    @key p236/litb/satz1
    @key p236/s1/satz1 -/
def mindestgrundlage236Cent (genannteAltperson nachArtIIAbs1Der21Novelle : Bool) (z : Zweig236) (jahr : Nat) : Option Nat :=
  if !genannteAltperson then none else
  (werte236Cent jahr).map fun w =>
    match z with
    | .pension => if nachArtIIAbs1Der21Novelle then w.1 else w.2
    | .kranken => w.2

/-! ## § 248: Vereinbarungen zum Nachteil -/

/-- § 248: Ist die Vereinbarung ohne rechtliche Wirkung? Wenn sie die Anwendung des GSVG zum Nachteil der Versicherten oder
    Hinterbliebenen im voraus ausschließt oder beschränkt; sonst sagt der Paragraph nichts.
    @key p248/t1 -/
def vereinbarungUnwirksam (imVoraus schliesstAusOderBeschraenkt zumNachteil : Bool) : Wertung :=
  if imVoraus && schliesstAusOderBeschraenkt && zumNachteil then ja else offen

/-! ## § 249: Einverleibungsgebühr -/

/-- Art der Pension, derentwegen die Gewerbeberechtigung zurückgelegt wurde. -/
inductive Pension249 where
  | alter
  | erwerbsunfaehigkeit
  | andere
  deriving DecidableEq, Repr

/-- § 249: Ist die Person von der Einverleibungsgebühr bei der Landeskammer befreit? Wenn sie die Gewerbeberechtigung zum Zweck der
    Erlangung einer Alters- oder Erwerbsunfähigkeitspension nach dem GSVG oder GSPVG zurückgelegt hat und das Gewerbe neuerlich betreiben
    will; sonst sagt der Paragraph nichts.
    @key p249/t1 -/
def befreitVonEinverleibungsgebuehr (p : Pension249) (nachGsvgOderGspvg zurueckgelegtZurErlangung willNeuBetreiben : Bool) : Wertung :=
  if p != .andere && nachGsvgOderGspvg && zurueckgelegtZurErlangung && willNeuBetreiben then ja else offen

/-! ## Sätze -/

/-- Ein Antrag wirkt zum nächsten Quartalsersten, auch ein Antrag genau am Quartalsersten erst zum folgenden. -/
theorem gsvg_ausscheiden_quartal :
    ausscheidenAb232 ja ⟨2027, 1, 1⟩ = some ⟨2027, 4, 1⟩ ∧ ausscheidenAb232 ja ⟨2027, 3, 31⟩ = some ⟨2027, 4, 1⟩ ∧
    ausscheidenAb232 ja ⟨2027, 4, 1⟩ = some ⟨2027, 7, 1⟩ ∧ ausscheidenAb232 ja ⟨2027, 6, 30⟩ = some ⟨2027, 7, 1⟩ ∧
    ausscheidenAb232 ja ⟨2027, 7, 1⟩ = some ⟨2027, 10, 1⟩ ∧ ausscheidenAb232 ja ⟨2027, 9, 30⟩ = some ⟨2027, 10, 1⟩ ∧
    ausscheidenAb232 ja ⟨2027, 10, 1⟩ = some ⟨2028, 1, 1⟩ ∧ ausscheidenAb232 ja ⟨2027, 12, 31⟩ = some ⟨2028, 1, 1⟩ ∧
    ausscheidenAb232 nein ⟨2027, 1, 1⟩ = none ∧ ausscheidenAb232 offen ⟨2027, 1, 1⟩ = none := by decide

/-- Nachteilige Vorausvereinbarungen wirken nicht; ohne eines der Merkmale ist offen, ob anderes Recht sie erfasst. -/
theorem gsvg_vereinbarung_unwirksam :
    vereinbarungUnwirksam true true true = ja ∧ vereinbarungUnwirksam false true true = offen ∧
    vereinbarungUnwirksam true false true = offen ∧ vereinbarungUnwirksam true true false = offen := by decide

/-- Fortdauer, Befreiung und Höherversicherung. -/
theorem gsvg_altfaelle_versicherung :
    fortdauer232 true true true = ja ∧ fortdauer232 true true false = nein ∧ fortdauer232 false true true = offen ∧
    fortdauer232 true false true = offen ∧
    befreit233 .weiterversicherung true = ja ∧ befreit233 .weiterversicherung false = nein ∧ befreit233 .artII14a false = ja ∧
    befreit233 .keine true = offen ∧
    hoeherversicherungOhneAlter true = ja ∧ hoeherversicherungOhneAlter false = offen ∧
    hoeherbeitraege141Cent 100000 25000 = 125000 := by decide

/-- Mindestbeitragsgrundlagen: die Werte 2026 und die Grenzjahre der Liste. -/
theorem gsvg_mindestgrundlage_236 :
    mindestgrundlage236Cent true true .pension 2026 = some 128726 ∧
    mindestgrundlage236Cent true false .pension 2026 = some 71871 ∧
    mindestgrundlage236Cent true true .kranken 2026 = some 71871 ∧
    mindestgrundlage236Cent true true .pension 2002 = some 65644 ∧
    mindestgrundlage236Cent true true .pension 2001 = none ∧ mindestgrundlage236Cent true true .pension 2027 = none ∧
    mindestgrundlage236Cent false true .pension 2026 = none := by decide

/-- Die abgelesenen Werte aller Jahre der Liste, ausgewiesen. -/
theorem gsvg_werte_236_liste :
    (List.range' 2001 27).map werte236Cent =
      [none, some (65644, 36650), some (67351, 37603), some (68833, 38430), some (70416, 39314), some (72528, 40493),
       some (74269, 41465), some (75977, 42419), some (77876, 43479), some (79745, 44522), some (81420, 45457),
       some (81909, 45730), some (84202, 47010), some (86054, 48044), some (88377, 49341), some (90498, 50525),
       some (92670, 51738), some (95357, 53238), some (97264, 54303), some (100279, 55986), some (103588, 57834),
       some (105763, 59049), some (109042, 60880), some (112858, 63011), some (119968, 66981), some (128726, 71871), none] := by
  decide

/-- § 249: nur mit allen Merkmalen. -/
theorem gsvg_einverleibungsgebuehr :
    befreitVonEinverleibungsgebuehr .alter true true true = ja ∧
    befreitVonEinverleibungsgebuehr .erwerbsunfaehigkeit true true true = ja ∧
    befreitVonEinverleibungsgebuehr .andere true true true = offen ∧
    befreitVonEinverleibungsgebuehr .alter false true true = offen ∧
    befreitVonEinverleibungsgebuehr .alter true false true = offen ∧
    befreitVonEinverleibungsgebuehr .alter true true false = offen := by decide

end AustrianLawLean.GSVG.UebergangVersicherung
