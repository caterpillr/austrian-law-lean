import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsversammlung: wann, wer lädt ein, Ort, Zeit und Gäste (§§ 43 bis 48 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 43 (`NOR12097011`), § 44 (`NOR12097012`), § 45 (`NOR12097013`), § 46 (`NOR12097014`), § 47 (`NOR12097015`),
§ 48 (`NOR12097016`), § 169 (`NOR12112274`). Die Versammlungen selbst und ihre Aufgaben (§§ 40 bis 42) stehen in Paket 1
und werden hier nur genannt.

Zitate:
* **§ 43 Abs 1 ArbVG:** „Die Betriebs(Gruppen)versammlung hat mindestens einmal in jedem Kalenderhalbjahr, die
  Betriebshauptversammlung mindestens einmal in jedem Kalenderjahr stattzufinden.“
* **§ 43 Abs 2 ArbVG:** „Eine Betriebs(Gruppen-, Betriebshaupt)versammlung hat außerdem binnen zwei Wochen stattzufinden,
  wenn mehr als ein Drittel der in der betreffenden Versammlung stimmberechtigten Arbeitnehmer oder ein Drittel der
  Betriebsratsmitglieder, im Falle der Betriebshauptversammlung auch dann, wenn einer der beiden Betriebsräte dies verlangt.“
* **§ 44 Abs 1 Satz 2 ArbVG:** „Die Entscheidung über die Abhaltung von Teilversammlungen obliegt dem Betriebsrat
  (Betriebsausschuß).“
* **§ 45 Abs 2 ArbVG:** „Besteht kein Betriebsrat (Betriebsausschuß) oder ist er vorübergehend funktionsunfähig, so sind zur
  Einberufung berechtigt:“ … „Der an Lebensjahren älteste Arbeitnehmer oder mindestens so viele Arbeitnehmer, als
  Betriebsratsmitglieder zu wählen sind;“ … „in Betrieben, in denen dauernd mindestens 20 Arbeitnehmer beschäftigt sind, eine
  zuständige freiwillige Berufsvereinigung oder die gesetzliche Interessenvertretung der Arbeitnehmer, wenn die nach Z 1 zur
  Einberufung Berechtigten trotz Aufforderung die Einberufung innerhalb von zwei Wochen nicht vornehmen.“
* **§ 46 ArbVG:** „Die Vorsitzführung obliegt dem Vorsitzenden des Betriebsrates (Betriebsausschusses), in den Fällen des
  § 45 Abs. 2 dem Einberufer; dieser kann die Vorsitzführung einem Stellvertreter aus dem Kreise der stimmberechtigten
  Arbeitnehmer übertragen.“
* **§ 47 Abs 1 ArbVG:** „Wenn es dem Betriebsinhaber unter Berücksichtigung der betrieblichen Verhältnisse zumutbar ist, können
  Betriebs(Gruppen-, Betriebshaupt)versammlungen während der Arbeitszeit abgehalten werden.“ und „Ansprüche der Arbeitnehmer
  auf Fortzahlung des Entgeltes für diesen Zeitraum können, soweit dies nicht im Kollektivvertrag geregelt ist, durch
  Betriebsvereinbarung geregelt werden.“
* **§ 48 ArbVG:** „Die Betriebs-(Gruppen-, Betriebshaupt)versammlungen sind nicht öffentlich.“ und „Der Betriebsinhaber oder
  sein Vertretern im Betrieb kann auf Einladung der Einberufer an der Betriebsversammlung teilnehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (26. 12. 2026): OGH-Rechtssätze zu §§ 43 bis 48 ArbVG (Justiz); VwGH und VfGH nicht abgefragt. Zu § 43 und § 46:
je kein eigener Treffer außer den genannten.

* **OGH RS0114072** (ECLI:AT:OGH0002:2000:RS0114072): »Die Unwilligkeit des an sich beschlussfähigen, jedoch seine Abwahl fürchtenden Betriebsrats zur Einberufung der Betriebsversammlung (Betriebsgruppenversammlung) bewirkt nicht das Entstehen des subsidiären Einberufungsrechts des § 45 Abs 2 ArbVG. Abhilfe kann durch Anrufung des Gerichts geschaffen werden.«
* **OGH RS0107224** (ECLI:AT:OGH0002:1997:RS0107224): »Der Betriebsinhaber hat keinerlei Einfluß darauf, ob Teilversammlungen abgehalten werden oder nicht. Diese Entscheidung ist ausschließlich Angelegenheit des Betriebsrates. Eine Mindestgröße für die einzelne Teilversammlung wurde vom Gesetzgeber nicht statuiert.«
* **OGH RS0107225** (ECLI:AT:OGH0002:1997:RS0107225): »Bei der Beschlußfassung über die Errichtung eines gemeinsamen
  Betriebsrates« müssen die Anwesenheits- und Mehrheitserfordernisse »nicht in jeder Teilversammlung gesondert gegeben sein. Sie
  haben vielmehr insgesamt für alle Teilversammlungen vorzuliegen.« Der Satz betrifft nur diesen Beschluss, nicht jeden Beschluss
  in Teilversammlungen.
* **OGH RS0050954** (ECLI:AT:OGH0002:1990:RS0050954): »Dem Arbeitnehmer entsteht aus der Teilnahme an einer Betriebsversammlung kein Anspruch auf Fortzahlung des Entgelts für diesen Zeitraum.«
* **OGH RS0050958** (ECLI:AT:OGH0002:1990:RS0050958): Teilnehmende Betriebsratsmitglieder haben nach § 116 Entgeltfortzahlung
  und gegenüber dem Betriebsratsfonds nach § 115 Abs 1 Ersatz ihrer Barauslagen; das betrifft nicht die übrigen Arbeitnehmer.
* **OGH RS0050967** (ECLI:AT:OGH0002:1990:RS0050967) und **RS0050966** (ECLI:AT:OGH0002:1990:RS0050966): Streikende haben
  keinen Entgeltanspruch; eine Protestaktion, die keine Betriebsversammlung ist, gibt erst recht keinen. Zur Abgrenzung; hier
  nicht gerechnet.
* **AUSL RS0104441** (ECLI:AT:AUSL000:1977:RS0104441): Entscheidung eines ausländischen Gerichts zum deutschen Recht
  (Nichtöffentlichkeit und Referent); hier nicht verwendet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Drittel der Betriebsratsmitglieder:** § 43 Abs 2 sagt bei den Arbeitnehmern ‚mehr als ein Drittel‘, bei den
  Betriebsratsmitgliedern ‚ein Drittel‘. Das Modell liest: genau ein Drittel der Betriebsratsmitglieder genügt. Die andere
  Lesart (‚mehr als‘ gilt auch für sie) zeigt `arbvg_drittel_betriebsrat_lesarten`.
* **Nur einer der beiden Betriebsräte:** Nach § 43 Abs 2 genügt das Verlangen eines Betriebsrats nur bei der
  Betriebshauptversammlung.

## Befunde

* **Zwei Schwellen (`arbvg_sondertermin_grenzen`):** Arbeitnehmer brauchen mehr als ein Drittel, Betriebsratsmitglieder ein
  Drittel.
* **Kein Entgelt von selbst (`arbvg_entgelt_ohne_regelung`):** Die Teilnahme allein bringt kein Entgelt. Kollektivvertrag oder
  Betriebsvereinbarung können es vorsehen; für Betriebsratsmitglieder gilt Eigenes (§ 116, RS0050958).

## Annahmen

* Fristen nach § 169 ArbVG mit §§ 32, 33 AVG; der Kalender mit den freien Tagen ist Eingabe.
* „Zumutbar“ (§ 47 Abs 1) und die Voraussetzung der Teilversammlungen (§ 44 Abs 1) sind Wertungen.

## Nicht modelliert

* Die Aufgaben der Versammlungen (§ 42) und ihre Zusammensetzung (§ 41): Paket 1. Beschlusserfordernisse (§ 49).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 48 ArbVG, OGH RS0114072, RS0107224, RS0050954 | `arbvg_sondertermin_grenzen`, `arbvg_einberufung_ohne_betriebsrat`, `arbvg_entgelt_ohne_regelung`

namespace AustrianLawLean.ArbVG.Versammlung43

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Welche Versammlung: Betriebs- oder Gruppenversammlung oder Betriebshauptversammlung. -/
inductive Art where
  | betrieb
  | gruppe
  | haupt
  deriving DecidableEq, Repr

/-- **Mindestzahl (§ 43 Abs 1):** Betriebs- und Gruppenversammlung in jedem Kalenderhalbjahr mindestens einmal, die
Betriebshauptversammlung in jedem Kalenderjahr mindestens einmal. `erstes` und `zweites` sind die Zahl der Versammlungen in den
beiden Halbjahren eines Jahres.
@key p43/abs1 -/
def arbvgMindestzahlErfuellt (a : Art) (erstes zweites : Nat) : Bool :=
  match a with
  | .haupt => decide (1 ≤ erstes + zweites)
  | _ => decide (1 ≤ erstes) && decide (1 ≤ zweites)

/-- Mehr als ein Drittel der Stimmberechtigten (§ 43 Abs 2). -/
def arbvgDrittelArbeitnehmer (stimmberechtigte verlangende : Nat) : Bool := decide (stimmberechtigte < 3 * verlangende)

/-- Ein Drittel der Betriebsratsmitglieder (§ 43 Abs 2). **Lesart:** genau ein Drittel genügt. -/
def arbvgDrittelBetriebsrat (mitglieder verlangende : Nat) : Bool :=
  decide (0 < mitglieder) && decide (mitglieder ≤ 3 * verlangende)

/-- Die Gegenlesart: ‚mehr als‘ auch für die Betriebsratsmitglieder. -/
def arbvgDrittelBetriebsratStreng (mitglieder verlangende : Nat) : Bool := decide (mitglieder < 3 * verlangende)

/-- **Sondertermin (§ 43 Abs 2):** Trägt das Verlangen eine Versammlung binnen zwei Wochen? `einBetriebsrat`: einer der beiden
Betriebsräte verlangt (zählt nur bei der Betriebshauptversammlung).
@key p43/abs2 -/
def arbvgSondertermin (a : Art) (stimmberechtigte verlangende mitglieder verlangendeMitglieder : Nat) (einBetriebsrat : Bool) : Bool :=
  arbvgDrittelArbeitnehmer stimmberechtigte verlangende || arbvgDrittelBetriebsrat mitglieder verlangendeMitglieder ||
    (a == .haupt && einBetriebsrat)

/-- Letzter Tag der zwei Wochen ab dem Tag des Verlangens (§ 43 Abs 2 mit § 169). -/
def arbvgSonderterminEnde (k : Kalender) (verlangt : Datum) : Datum := Datum.ofTag (fristEndeWochen k verlangt.toTag 2)

/-- **Teilversammlungen (§ 44 Abs 1):** nach Zahl, Arbeitsweise oder Art des Betriebs nicht oder nur schwer möglich
(`schwierig`), und der Betriebsrat (Betriebsausschuss) beschließt sie.
@key p44/abs1/satz1
@key p44/abs1/satz2 -/
def arbvgTeilversammlung (schwierig : Wertung) (betriebsratBeschliesst : Bool) : Wertung :=
  und schwierig (ofBool betriebsratBeschliesst)

/-- **Abstimmung über Teilversammlungen (§ 44 Abs 2):** maßgebend ist die Summe der Stimmen aller Teilversammlungen (Paare aus
Ja- und Nein-Stimmen).
@key p44/abs2 -/
def arbvgTeilStimmen (teile : List (Nat × Nat)) : Nat × Nat :=
  (teile.map Prod.fst |>.sum, teile.map Prod.snd |>.sum)

/-- Wer eine Versammlung einberufen kann. -/
inductive Einberufer where
  | betriebsrat
  | betriebsausschuss
  | aeltesterArbeitnehmer
  | arbeitnehmerGruppe (zahl : Nat)
  | berufsvereinigung
  | interessenvertretung
  deriving DecidableEq, Repr

/-- Lage im Betrieb für § 45. -/
structure Lage where
  /-- Ein Betriebsrat (Betriebsausschuss) besteht. -/
  besteht : Bool
  /-- Er ist vorübergehend funktionsunfähig. -/
  voruebergehendFunktionsunfaehig : Bool
  /-- Zahl der zu wählenden Betriebsratsmitglieder. -/
  zuWaehlen : Nat
  /-- Zahl der dauernd beschäftigten Arbeitnehmer. -/
  dauernd : Nat
  /-- Tag, an dem die nach Z 1 Berechtigten aufgefordert wurden, falls aufgefordert. -/
  aufgefordert : Option Datum
  /-- Die nach Z 1 Berechtigten haben bis heute einberufen. -/
  einberufen : Bool
  deriving Repr

/-- **Einberufung (§ 45 Abs 1 und 2):** Besteht ein funktionsfähiger Betriebsrat, beruft er ein, bei der Betriebshauptversammlung
der Betriebsausschuss (ein unwilliger Betriebsrat öffnet § 45 Abs 2 nicht, RS0114072). Sonst: der älteste Arbeitnehmer oder
mindestens so viele Arbeitnehmer, wie Mitglieder zu wählen sind; Berufsvereinigung oder Interessenvertretung erst ab dauernd 20
Arbeitnehmern und wenn die nach Z 1 Berechtigten trotz Aufforderung binnen zwei Wochen nicht einberufen haben, ab dem Tag nach
dem Ende dieser Frist.
@key p45/abs1
@key p45/abs2/satz1
@key p45/abs2/z1
@key p45/abs2/z2 -/
def arbvgDarfEinberufen (k : Kalender) (a : Art) (l : Lage) (wer : Einberufer) (heute : Datum) : Bool :=
  if l.besteht && !l.voruebergehendFunktionsunfaehig then
    match wer with
    | .betriebsrat => a != .haupt
    | .betriebsausschuss => a == .haupt
    | _ => false
  else
    match wer with
    | .aeltesterArbeitnehmer => true
    | .arbeitnehmerGruppe n => decide (l.zuWaehlen ≤ n)
    | .berufsvereinigung | .interessenvertretung =>
      decide (20 ≤ l.dauernd) && !l.einberufen &&
        (match l.aufgefordert with
          | some t => (Datum.ofTag (fristEndeWochen k t.toTag 2)).lt heute
          | none => false)
    | _ => false

/-- **Vorsitz (§ 46):** der Vorsitzende des Betriebsrats (Betriebsausschusses); in den Fällen des § 45 Abs 2 der Einberufer, der die
Leitung einem Stellvertreter aus den Stimmberechtigten übertragen kann. -/
inductive Vorsitz where
  | vorsitzender
  | einberufer
  | stellvertreter
  | nichtZulaessig
  deriving DecidableEq, Repr

/-- @key p46/t1 -/
def arbvgVorsitz (fallAbs2 : Bool) (uebertragenAn : Option Bool) : Vorsitz :=
  if !fallAbs2 then .vorsitzender
  else
    match uebertragenAn with
    | none => .einberufer
    | some true => .stellvertreter
    | some false => .nichtZulaessig

/-- **Während der Arbeitszeit (§ 47 Abs 1 Satz 1 und 2):** Außerhalb der Arbeitszeit entsteht kein Anspruch auf Freistellung.
Während der Arbeitszeit entsteht er, wenn die Abhaltung dem Betriebsinhaber zumutbar ist; ob er auch bei unzumutbarer, trotzdem
abgehaltener Versammlung entsteht, sagt das Gesetz nicht (`offen`).
@key p47/abs1/satz1
@key p47/abs1/satz2 -/
def arbvgFreistellung (zumutbar : Wertung) (waehrendArbeitszeit : Bool) : Wertung :=
  if !waehrendArbeitszeit then .nein
  else match zumutbar with
    | .ja => .ja
    | _ => .offen

/-- Woraus Entgelt oder Fahrtkosten kommen. -/
inductive Grundlage where
  | kollektivvertrag
  | betriebsvereinbarung
  | keine
  deriving DecidableEq, Repr

/-- **Entgelt und Fahrtkosten (§ 47 Abs 1 Satz 3 und 4):** nur, soweit der Kollektivvertrag sie regelt; fehlt dort eine Regelung,
kann die Betriebsvereinbarung sie regeln. Aus der Teilnahme allein folgt kein Anspruch (RS0050954). `.keine` heißt: keine
kollektive Grundlage, nicht, dass jeder andere Anspruch ausgeschlossen ist.
@key p47/abs1/satz3
@key p47/abs1/satz4 -/
def arbvgEntgeltGrundlage (kollektivvertragRegelt betriebsvereinbarungRegelt : Bool) : Grundlage :=
  if kollektivvertragRegelt then .kollektivvertrag
  else if betriebsvereinbarungRegelt then .betriebsvereinbarung
  else .keine

/-- **Ort (§ 47 Abs 2):** Findet die Versammlung im Betrieb statt, stellt der Betriebsinhaber die Räume nach Tunlichkeit. Zu einer
Versammlung außerhalb des Betriebs sagt die Bestimmung nichts (`none`).
@key p47/abs2/satz1
@key p47/abs2/satz2 -/
def arbvgRaeumeVonInhaber (imBetrieb : Bool) (tunlich : Wertung) : Option Wertung :=
  if imBetrieb then some tunlich else none

/-- Wer außer den Arbeitnehmern teilnimmt. -/
inductive Gast where
  | berufsvereinigung
  | interessenvertretung
  | betriebsinhaber
  | vertreterDesBetriebsinhabers
  | oeffentlichkeit
  deriving DecidableEq, Repr

/-- **Teilnahme (§ 48 Satz 1 bis 3):** nicht öffentlich; die zuständigen Vertreter der Arbeitnehmer dürfen immer teilnehmen, der
Betriebsinhaber oder seine Vertretung nur auf Einladung der Einberufer.
@key p48/t1/satz1
@key p48/t1/satz2
@key p48/t1/satz3
@nicht-modelliert p45/abs3: Pflicht zur Bekanntgabe der Tagesordnung ohne genannte Rechtsfolge
@nicht-modelliert p48/t1/satz4: Pflicht zur schriftlichen Mitteilung ohne genannten Adressaten und ohne Frist in Tagen -/
def arbvgTeilnahme (g : Gast) (eingeladen : Bool) : Bool :=
  match g with
  | .berufsvereinigung | .interessenvertretung => true
  | .betriebsinhaber | .vertreterDesBetriebsinhabers => eingeladen
  | .oeffentlichkeit => false

/-! ## Grenzfälle -/

theorem arbvg_mindestzahl_grenzen :
    arbvgMindestzahlErfuellt .betrieb 1 1 = true ∧ arbvgMindestzahlErfuellt .betrieb 2 0 = false ∧
    arbvgMindestzahlErfuellt .gruppe 0 1 = false ∧ arbvgMindestzahlErfuellt .haupt 0 1 = true ∧
    arbvgMindestzahlErfuellt .haupt 0 0 = false := by decide

/-- Arbeitnehmer: genau ein Drittel genügt nicht; Betriebsratsmitglieder: genau ein Drittel genügt (Lesart). -/
theorem arbvg_sondertermin_grenzen :
    arbvgSondertermin .betrieb 30 10 9 2 false = false ∧ arbvgSondertermin .betrieb 30 11 9 2 false = true ∧
    arbvgSondertermin .betrieb 30 10 9 3 false = true ∧ arbvgSondertermin .betrieb 30 10 9 2 true = false ∧
    arbvgSondertermin .haupt 30 0 9 0 true = true := by decide

theorem arbvg_drittel_betriebsrat_lesarten :
    arbvgDrittelBetriebsrat 9 3 = true ∧ arbvgDrittelBetriebsratStreng 9 3 = false ∧ arbvgDrittelBetriebsratStreng 9 4 = true := by
  decide

/-- Zwei Wochen ab dem Verlangen: fällt das Ende auf ein Wochenende, gilt der nächste freie Tag. -/
theorem arbvg_sondertermin_fristende :
    arbvgSonderterminEnde kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 16⟩ ∧
    arbvgSonderterminEnde kalender2026 ⟨2026, 3, 21⟩ = ⟨2026, 4, 7⟩ ∧
    arbvgSonderterminEnde kalender2026 ⟨2026, 3, 1⟩ = ⟨2026, 3, 16⟩ := by decide +kernel

theorem arbvg_teilversammlung_braucht_beschluss :
    arbvgTeilversammlung .ja false = .nein ∧ arbvgTeilversammlung .nein true = .nein ∧ arbvgTeilversammlung .offen true = .offen ∧
    arbvgTeilversammlung .ja true = .ja := by decide

theorem arbvg_teilstimmen_zusammen : arbvgTeilStimmen [(3, 7), (9, 1)] = (12, 8) := by decide

/-- Ohne Betriebsrat: der älteste allein oder so viele wie zu wählen; die Vertretung erst nach zwei Wochen ab Aufforderung und nur
ab 20 Arbeitnehmern. -/
theorem arbvg_einberufung_ohne_betriebsrat :
    let l : Lage :=
      { besteht := false, voruebergehendFunktionsunfaehig := false, zuWaehlen := 3, dauernd := 20,
        aufgefordert := some ⟨2026, 3, 2⟩, einberufen := false }
    arbvgDarfEinberufen kalender2026 .betrieb l .aeltesterArbeitnehmer ⟨2026, 3, 2⟩ = true ∧
    arbvgDarfEinberufen kalender2026 .betrieb l (.arbeitnehmerGruppe 2) ⟨2026, 3, 2⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb l (.arbeitnehmerGruppe 3) ⟨2026, 3, 2⟩ = true ∧
    arbvgDarfEinberufen kalender2026 .betrieb l .berufsvereinigung ⟨2026, 3, 16⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb l .berufsvereinigung ⟨2026, 3, 17⟩ = true ∧
    arbvgDarfEinberufen kalender2026 .betrieb l .interessenvertretung ⟨2026, 3, 17⟩ = true ∧
    arbvgDarfEinberufen kalender2026 .betrieb { l with dauernd := 19 } .berufsvereinigung ⟨2026, 3, 17⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb { l with einberufen := true } .berufsvereinigung ⟨2026, 3, 17⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb { l with aufgefordert := none } .berufsvereinigung ⟨2026, 3, 17⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb l .betriebsrat ⟨2026, 3, 17⟩ = false := by decide +kernel

theorem arbvg_einberufung_mit_betriebsrat :
    let l : Lage :=
      { besteht := true, voruebergehendFunktionsunfaehig := false, zuWaehlen := 3, dauernd := 40,
        aufgefordert := some ⟨2026, 3, 2⟩, einberufen := false }
    arbvgDarfEinberufen kalender2026 .betrieb l .betriebsrat ⟨2026, 5, 1⟩ = true ∧
    arbvgDarfEinberufen kalender2026 .haupt l .betriebsrat ⟨2026, 5, 1⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .haupt l .betriebsausschuss ⟨2026, 5, 1⟩ = true ∧
    arbvgDarfEinberufen kalender2026 .betrieb l .betriebsausschuss ⟨2026, 5, 1⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb l .aeltesterArbeitnehmer ⟨2026, 5, 1⟩ = false ∧
    arbvgDarfEinberufen kalender2026 .betrieb { l with voruebergehendFunktionsunfaehig := true } .aeltesterArbeitnehmer ⟨2026, 5, 1⟩ = true := by
  decide +kernel

theorem arbvg_vorsitz_faelle :
    arbvgVorsitz false (some true) = .vorsitzender ∧ arbvgVorsitz true none = .einberufer ∧
    arbvgVorsitz true (some true) = .stellvertreter ∧ arbvgVorsitz true (some false) = .nichtZulaessig := by decide

theorem arbvg_freistellung_faelle :
    arbvgFreistellung .ja true = .ja ∧ arbvgFreistellung .ja false = .nein ∧ arbvgFreistellung .nein false = .nein ∧
    arbvgFreistellung .nein true = .offen ∧ arbvgFreistellung .offen true = .offen := by decide

theorem arbvg_entgelt_ohne_regelung :
    arbvgEntgeltGrundlage false false = .keine ∧ arbvgEntgeltGrundlage false true = .betriebsvereinbarung ∧
    arbvgEntgeltGrundlage true true = .kollektivvertrag := by decide

theorem arbvg_raeume_faelle :
    arbvgRaeumeVonInhaber true .ja = some .ja ∧ arbvgRaeumeVonInhaber true .nein = some .nein ∧
    arbvgRaeumeVonInhaber false .ja = none := by decide

theorem arbvg_teilnahme_faelle :
    arbvgTeilnahme .berufsvereinigung false = true ∧ arbvgTeilnahme .interessenvertretung false = true ∧
    arbvgTeilnahme .betriebsinhaber false = false ∧ arbvgTeilnahme .betriebsinhaber true = true ∧
    arbvgTeilnahme .vertreterDesBetriebsinhabers true = true ∧ arbvgTeilnahme .oeffentlichkeit true = false := by decide

/-- Genau ein Drittel: ein einziges Mitglied, drei Mitglieder mit einem Verlangenden; kein Mitglied ergibt nichts. -/
theorem arbvg_drittel_betriebsrat_rand :
    arbvgDrittelBetriebsrat 1 1 = true ∧ arbvgDrittelBetriebsrat 4 1 = false ∧ arbvgDrittelBetriebsrat 0 0 = false := by decide

end AustrianLawLean.ArbVG.Versammlung43
