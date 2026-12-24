import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Schischulgesetz 1995: Der Tiroler Schilehrerverband (§§ 41, 44, 45, 47, 48)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 24. Dezember 2026, Gesetz LGBl. Nr. 15/1995, zuletzt geändert durch LGBl. Nr. 22/2026
(Gesetzesnummer 10000183).
Dokumentnummern: § 41 `LTI40029419`, § 44 `LTI40046710`, § 45 `LTI40049895`, § 47 `LTI40029425`, § 48 `LTI40029426`.

* **§ 41 Abs 3 TSchischG:** die Mitgliedschaft endet „bei den übrigen ordentlichen Mitgliedern mit dem Ablauf des Jahres, in dem die Tätigkeit als
  Lehrkraft oder als Kinderbetreuungsperson an einer Schischule in Tirol letztmalig ausgeübt wurde.“
* **§ 41 Abs 6 TSchischG:** „Die freiwilligen Mitglieder und die Ehrenmitglieder haben in der Landesversammlung kein Stimmrecht.“
* **§ 41 Abs 7 TSchischG:** „Übersteigt der festgesetzte Mitgliedsbeitrag im Einzelfall den Betrag von 5 v. H. des aus der Tätigkeit als
  Schischulinhaber, als Lehrkraft oder als Kinderbetreuungsperson erzielten Jahresnettoeinkommens, so ist nur ein Mitgliedsbeitrag in der Höhe
  dieses Betrages zu leisten.“
* **§ 44 Abs 5 und 6 TSchischG:** beschlussfähig mit Einladung aller und Anwesenheit mindestens der Hälfte; „Eine halbe Stunde nach dem in der
  Ladung festgesetzten Beginn ist die Landesversammlung unabhängig von der Anzahl der anwesenden Mitglieder beschlußfähig.“ „Bei Stimmengleichheit
  gilt ein Antrag als abgelehnt. Stimmenthaltungen und die Abgabe eines leeren Stimmzettels gelten als nicht abgegebene Stimmen.“
* **§ 45 Abs 2 TSchischG:** Einberufung „binnen zwei Wochen dann einzuberufen, wenn mindestens drei Mitglieder dies schriftlich verlangen.“
* **§ 45 Abs 5 und 6 TSchischG:** beschlussfähig, wenn alle eingeladen wurden „und der Präsident oder der Vizepräsident und mindestens sechs
  weitere Mitglieder oder Ersatzmitglieder anwesend sind.“ Im Umlaufweg: „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als
  Ablehnung.“
* **§ 47 Abs 4 TSchischG:** „Die Rechnungsprüfer dürfen nicht Mitglieder des Landesausschusses sein.“
* **§ 48 Abs 1 und 3 TSchischG:** Wahl „auf die Dauer von fünf Jahren“; der Verzicht „wird eine Woche nach dem Einlangen der Verzichtserklärung
  bei der Geschäftsstelle des Tiroler Schilehrerverbandes rechtswirksam. Innerhalb dieser Frist kann der Verzicht schriftlich widerrufen werden.“

## Geltungsbeginn

§ 41 gilt seit dem 1. Oktober 2010, § 44 seit dem 23. November 2021, § 45 seit dem 1. Jänner 2024, §§ 47 und 48 seit dem 3. Februar 1995.
`fassungAb` ist der 1. Jänner 2024; `angenommenImUmlaufAm` gibt für frühere Tage `none`. Die übrigen Funktionen beschreiben nur die geltende
Fassung; Übergangsbestimmungen zu diesen Paragraphen stehen in § 58 nicht.

## Rechtsprechung

VwGH und LVwG Tirol nach „SchischulG Tir 1995 §41“: jeweils 0 Treffer (24. 12. 2026). Für §§ 44 bis 48 wurde nicht gesondert abgefragt.

## Befunde

* **Dieselben Stimmen, anderes Ergebnis im Umlaufweg** (`umlauf_kann_abweichen`, `umlauf_nur_strenger`): Wer nicht abstimmt, zählt im Umlauf als Ablehnung
  (§ 45 Abs 6, nur in dringenden Fällen), in der Sitzung zählt nur die abgegebene Stimme (§ 45 Abs 5). Drei Ja und ein Nein genügen in der
  Sitzung, im Umlauf unter neun übrigen Mitgliedern nicht.
* **Der Beitrag ist bei kleinem Einkommen gedeckelt** (`beitrag_gedeckelt`). Ob der Deckel auch für freiwillige Mitglieder ohne
  Einkommen aus der Tätigkeit gilt (dann Beitrag 0), ist offen; `beitragCent` gibt dafür `none` (`freiwillig_ohne_einkommen_offen`).

## Nicht modelliert

* Aufgaben (§§ 42, 44 Abs 3, 45 Abs 4), Ehrenmitgliedschaft als Verfahren, Videositzung (§ 45 Abs 3, zugeschaltete Mitglieder gelten als anwesend
  und gehen in `ausschussBeschlussfaehig` als anwesend ein), Enthebung bei Rechtsverletzung (§ 45 Abs 7, § 46 Abs 5 und 6), der Präsident (§ 46), die
  Satzung (§ 49).
* Wer „ordnungsgemäß“ eingeladen ist, was „nach Bedarf“ heißt und die Neuwahl für die restliche Amtsdauer (§ 48 Abs 4) als Vorgang.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41, 44, 45, 47, 48 Tiroler Schischulgesetz 1995, Tiroler Schilehrerverband | `umlauf_kann_abweichen`, `umlauf_nur_strenger`, `beitrag_gedeckelt`
namespace AustrianLawLean.TSchischG.Verband

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Mitgliedschaft (§ 41) -/

/-- § 41 Abs 1, 4 und 5: die Arten der Mitgliedschaft. -/
inductive Mitglied where
  /-- Ordentliches Mitglied: Schischulinhaber sowie an einer Schischule in Tirol tätige Lehrkräfte und Kinderbetreuungspersonen. -/
  | ordentlich
  /-- Auf Antrag aufgenommen (Abs 4). -/
  | freiwillig
  /-- Von der Landesversammlung ernannt (Abs 5). -/
  | ehren
  deriving DecidableEq, Repr

/-- § 41 Abs 6: Stimmrecht in der Landesversammlung. -/
def Mitglied.stimmberechtigt : Mitglied → Bool
  | .ordentlich => true
  | .freiwillig | .ehren => false

/-- § 41 Abs 6 Satz 2: wahlberechtigt und wählbar bei der Wahl der Organe. -/
def Mitglied.waehlbar (m : Mitglied) : Bool := m.stimmberechtigt

/-- § 41 Abs 7 Satz 1: wer einen jährlichen Mitgliedsbeitrag zu leisten hat. Ehrenmitglieder nennt der Satz nicht. -/
def Mitglied.beitragspflichtig : Mitglied → Option Bool
  | .ordentlich | .freiwillig => some true
  | .ehren => none

example : Mitglied.freiwillig.stimmberechtigt = false := by decide
example : Mitglied.ordentlich.waehlbar = true := by decide
example : Mitglied.ehren.beitragspflichtig = none := by decide

/-- § 41 Abs 3 Satz 2: das Ende der Mitgliedschaft der übrigen ordentlichen Mitglieder (nicht der Inhaber): mit Ablauf des Jahres, in dem die
    Tätigkeit letztmalig ausgeübt wurde. -/
def mitgliedBis (letzteTaetigkeit : Datum) : Datum := ⟨letzteTaetigkeit.jahr, 12, 31⟩

/-- Die Mitgliedschaft einer Lehrkraft endet nie vor ihrer letzten Tätigkeit. -/
theorem mitgliedBis_nicht_frueher (d : Datum) (hm : d.monat ≤ 12) (ht : d.tag ≤ 31) : Datum.le d (mitgliedBis d) = true := by
  have h : d.monat < 12 ∨ d.monat = 12 ∧ d.tag ≤ 31 := by omega
  unfold Datum.le mitgliedBis
  simpa using h

example : mitgliedBis ⟨2026, 1, 3⟩ = ⟨2026, 12, 31⟩ := by decide
example : Datum.le ⟨2026, 3, 8⟩ (mitgliedBis ⟨2026, 3, 8⟩) = true := mitgliedBis_nicht_frueher _ (by decide) (by decide)

/-- § 41 Abs 7 Satz 3: übersteigt der festgesetzte Beitrag im Einzelfall 5 v. H. des Jahresnettoeinkommens aus der Tätigkeit, ist nur dieser
    Betrag zu leisten. Beträge in Cent; die 5 v. H. werden auf ganze Cent abgerundet (**Lesart**: der Text rundet nicht).
    `none`: Ehrenmitglieder nennt Satz 1 nicht; ob der Deckel für freiwillige Mitglieder ohne Einkommen aus der Tätigkeit gilt, ist offen. -/
def beitragCent (art : Mitglied) (festgesetzt jahresnettoeinkommen : Nat) : Option Nat :=
  match art with
  | .ehren => none
  | .freiwillig =>
      if jahresnettoeinkommen = 0 then none else some (min festgesetzt (jahresnettoeinkommen * 5 / 100))
  | .ordentlich => some (min festgesetzt (jahresnettoeinkommen * 5 / 100))

/-- Der Beitrag übersteigt weder den festgesetzten Betrag noch 5 v. H. des Einkommens. -/
theorem beitrag_gedeckelt (a : Mitglied) (f e n : Nat) (h : beitragCent a f e = some n) : n ≤ f ∧ n * 100 ≤ e * 5 := by
  have key : ∀ m, m = min f (e * 5 / 100) → m ≤ f ∧ m * 100 ≤ e * 5 := by
    intro m hm
    subst hm
    refine ⟨Nat.min_le_left _ _, ?_⟩
    have h1 := Nat.div_mul_le_self (e * 5) 100
    have h2 := Nat.mul_le_mul_right 100 (Nat.min_le_right f (e * 5 / 100))
    omega
  unfold beitragCent at h
  cases a <;> dsimp only at h
  · exact key n (Option.some.inj h).symm
  · split at h
    · cases h
    · exact key n (Option.some.inj h).symm
  · cases h

/-- Liegt der festgesetzte Betrag innerhalb der 5 v. H., bleibt er. -/
theorem beitrag_ungekuerzt (f e : Nat) (h : f * 100 ≤ e * 5) : beitragCent .ordentlich f e = some f := by
  unfold beitragCent
  exact congrArg some (Nat.min_eq_left ((Nat.le_div_iff_mul_le (by omega)).2 h))

/-- Ein freiwilliges Mitglied ohne Einkommen aus der Tätigkeit: offen. -/
theorem freiwillig_ohne_einkommen_offen (f : Nat) : beitragCent .freiwillig f 0 = none := rfl

example : beitragCent .ordentlich 12000 1000000 = some 12000 := beitrag_ungekuerzt _ _ (by decide)
example : beitragCent .ordentlich 12000 100000 = some 5000 := by decide
example : beitragCent .ordentlich 12000 0 = some 0 := by decide
example : beitragCent .freiwillig 12000 100000 = some 5000 := by decide
example : beitragCent .freiwillig 12000 1 = some 0 := by decide
example : beitragCent .ehren 12000 100000 = none := by decide
example : (5000 : Nat) * 100 ≤ 100000 * 5 := (beitrag_gedeckelt .ordentlich 12000 100000 5000 (by decide)).2

/-! ## Abstimmungen (§ 44 Abs 6, § 45 Abs 5 und 6) -/

/-- Die Stimmen: dafür, dagegen und Enthaltungen (auch leere Stimmzettel). -/
structure Stimmen where
  /-- Ja-Stimmen. -/
  dafuer : Nat
  /-- Nein-Stimmen. -/
  dagegen : Nat
  /-- Stimmenthaltungen und leere Stimmzettel. -/
  enthaltungen : Nat
  deriving DecidableEq, Repr

/-- § 44 Abs 6 und § 45 Abs 5: einfache Mehrheit der abgegebenen Stimmen; Stimmengleichheit gilt als Ablehnung; Enthaltungen und leere
    Stimmzettel zählen nicht als abgegebene Stimmen. -/
def angenommen (s : Stimmen) : Bool := decide (s.dagegen < s.dafuer)

/-- Enthaltungen ändern das Ergebnis nicht. -/
theorem enthaltungen_egal (s : Stimmen) (n : Nat) : angenommen { s with enthaltungen := n } = angenommen s := rfl

/-- Stimmengleichheit ist Ablehnung. -/
theorem gleichstand_abgelehnt (s : Stimmen) (h : s.dafuer = s.dagegen) : angenommen s = false := by
  simp [angenommen, h]

/-- § 45 Abs 6: „In dringenden Fällen können Beschlüsse des Landesausschusses auch im Umlaufweg gefasst werden.“ Eine nicht fristgerechte
    Stimmabgabe gilt als Ablehnung. `uebrige` sind die Mitglieder, denen der Antrag zugeleitet wurde („allen übrigen Mitgliedern“),
    `s` die rechtzeitig abgegebenen Stimmen und Enthaltungen. Ob eine Enthaltung im Umlauf wie in der Sitzung nicht zählt oder als Ablehnung,
    sagt Abs 6 nicht: beide Lesarten werden gerechnet, bei Abweichung `none`. `none` auch ohne dringenden Fall (dafür regelt Abs 6 den Umlauf
    nicht) und bei mehr Stimmen als Mitgliedern. Lesart: `uebrige` enthält den Antragsteller der Abstimmung nicht (‚allen übrigen Mitgliedern‘). -/
def angenommenImUmlauf (dringend : Bool) (uebrige : Nat) (s : Stimmen) : Option Bool :=
  if dringend && decide (s.dafuer + s.dagegen + s.enthaltungen ≤ uebrige) then
    let ohne := angenommen { s with dagegen := s.dagegen + (uebrige - (s.dafuer + s.dagegen + s.enthaltungen)) }
    let mit := angenommen { s with dagegen := uebrige - s.dafuer }
    if ohne = mit then some ohne else none
  else none

/-- Was im Umlauf sicher angenommen ist, wäre bei denselben Stimmen auch in der Sitzung angenommen. -/
theorem umlauf_nur_strenger (d : Bool) (n : Nat) (s : Stimmen) (h : angenommenImUmlauf d n s = some true) : angenommen s = true := by
  unfold angenommenImUmlauf at h
  split at h
  · dsimp only at h
    split at h
    · simp [angenommen] at h ⊢; omega
    · cases h
  · cases h

/-- Dieselben abgegebenen Stimmen können verschieden ausgehen: in der Sitzung angenommen, im Umlauf abgelehnt. -/
theorem umlauf_kann_abweichen :
    ∃ (n : Nat) (s : Stimmen), angenommen s = true ∧ angenommenImUmlauf true n s = some false :=
  ⟨9, ⟨3, 1, 0⟩, by decide, by decide⟩

/- Drei Ja, ein Nein, fünf von neun antworten nicht: im Umlauf abgelehnt, mit fünf Enthaltungen in der Sitzung angenommen. -/
example : angenommen ⟨3, 1, 5⟩ = true := by decide
example : angenommenImUmlauf true 9 ⟨3, 1, 0⟩ = some false := by decide
/- Die Lesart zur Enthaltung entscheidet: -/
example : angenommenImUmlauf true 9 ⟨3, 1, 5⟩ = none := by decide
example : angenommenImUmlauf true 9 ⟨6, 1, 2⟩ = some true := by decide
example : angenommenImUmlauf false 9 ⟨9, 0, 0⟩ = none := by decide
example : angenommenImUmlauf true 3 ⟨3, 1, 0⟩ = none := by decide
example : angenommen ⟨6, 1, 2⟩ = true := umlauf_nur_strenger true 9 _ (by decide)
example : angenommen ⟨2, 2, 0⟩ = false := gleichstand_abgelehnt _ rfl
example : angenommen ⟨1, 0, 99⟩ = angenommen ⟨1, 0, 0⟩ := enthaltungen_egal ⟨1, 0, 0⟩ 99

/-! ## Beschlussfähigkeit (§ 44 Abs 5, § 45 Abs 5) -/

/-- § 44 Abs 5: die Landesversammlung ist beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und mindestens die Hälfte davon
    anwesend ist; eine halbe Stunde nach dem in der Ladung festgesetzten Beginn unabhängig von der Zahl der Anwesenden. Lesart: Auch die zweite
    Regel setzt die ordnungsgemäße Einladung voraus (sie steht im selben Absatz als Ergänzung). `none` bei mehr Anwesenden als Mitgliedern. -/
def versammlungBeschlussfaehig (alleEingeladen : Bool) (mitglieder anwesend minutenNachBeginn : Nat) : Option Bool :=
  if mitglieder < anwesend then none
  else some (alleEingeladen && (decide (mitglieder ≤ 2 * anwesend) || decide (30 ≤ minutenNachBeginn)))

/-- Ausgewiesen (entfaltet die Definition): Nach dreißig Minuten zählt die Zahl der Anwesenden nicht mehr. -/
theorem nach_halber_stunde (m a t : Nat) (ha : a ≤ m) (h : 30 ≤ t) : versammlungBeschlussfaehig true m a t = some true := by
  simp [versammlungBeschlussfaehig, Nat.not_lt.mpr ha, h]

/-- Ohne ordnungsgemäße Einladung aller ist die Versammlung nie beschlussfähig. -/
theorem ohne_einladung_nie (m a t : Nat) (ha : a ≤ m) : versammlungBeschlussfaehig false m a t = some false := by
  simp [versammlungBeschlussfaehig, Nat.not_lt.mpr ha]

example : versammlungBeschlussfaehig true 400 200 0 = some true := by decide
example : versammlungBeschlussfaehig true 400 199 29 = some false := by decide
example : versammlungBeschlussfaehig true 400 400 0 = some true ∧ versammlungBeschlussfaehig true 400 401 60 = none := by decide
example : versammlungBeschlussfaehig true 400 1 30 = some true := nach_halber_stunde _ _ _ (by decide) (by decide)
example : versammlungBeschlussfaehig false 400 400 60 = some false := ohne_einladung_nie _ _ _ (by decide)

/-- § 45 Abs 5: der Landesausschuss ist beschlussfähig, wenn alle Mitglieder eingeladen wurden und der Präsident oder der Vizepräsident und
    mindestens sechs weitere Mitglieder oder Ersatzmitglieder anwesend sind (per Video Zugeschaltete gelten als anwesend, § 45 Abs 3). -/
def ausschussBeschlussfaehig (alleEingeladen praesidentOderVize : Bool) (weitereAnwesende : Nat) : Bool :=
  alleEingeladen && praesidentOderVize && decide (6 ≤ weitereAnwesende)

/-- Ohne Präsidenten und Vizepräsidenten ist der Ausschuss auch vollzählig nicht beschlussfähig. -/
theorem ohne_vorsitz_nie (e : Bool) (n : Nat) : ausschussBeschlussfaehig e false n = false := by
  simp [ausschussBeschlussfaehig]

example : ausschussBeschlussfaehig true true 6 = true := by decide
example : ausschussBeschlussfaehig true true 5 = false := by decide
example : ausschussBeschlussfaehig true false 9 = false := ohne_vorsitz_nie _ _

/-! ## Einberufung (§ 45 Abs 2) -/

/-- § 45 Abs 2: der Präsident hat den Landesausschuss binnen zwei Wochen einzuberufen, wenn mindestens drei Mitglieder dies schriftlich
    verlangen. `verlangen` ist der Tag des Verlangens; `none`, wenn weniger als drei es verlangen (dann nur „nach Bedarf“). Die Frist endet am
    14. Tag, verschoben nach § 33 Abs 2 AVG (**Lesart**). -/
def einberufungBis (verlangende : Nat) (verlangen : Datum) : Option Datum :=
  if 3 ≤ verlangende then some (fristendeAvg33 (verlangen.plusTage 14)) else none

example : einberufungBis 3 ⟨2027, 1, 4⟩ = some ⟨2027, 1, 18⟩ := by decide +kernel
example : einberufungBis 2 ⟨2027, 1, 4⟩ = none := by decide
/- 14 Tage nach Freitag, dem 11. Dezember 2026, ist der 25. Dezember (Feiertag, dann Samstag, Sonntag): Ende am Montag, dem 28. -/
example : einberufungBis 4 ⟨2026, 12, 11⟩ = some ⟨2026, 12, 28⟩ := by decide +kernel

/-! ## Amtsdauer und Verzicht (§ 48) -/

/-- § 48 Abs 1 Satz 1: die Wahl gilt für fünf Jahre; Satz 2: danach werden die Geschäfte bis zur Neuwahl weitergeführt. Lesart: Mit Neuwahl endet das
    Amt am fünften Jahrestag; zählte dieser Tag noch zur Amtsdauer (§ 902 Abs 2 ABGB), endete es erst mit seinem Ablauf. -/
def imAmt (gewaehlt stichtag : Datum) (neuGewaehlt : Bool) : Bool :=
  Datum.le gewaehlt stichtag && (Datum.lt stichtag (gewaehlt.plusJahre 5) || !neuGewaehlt)

/-- Solange nicht neu gewählt ist, endet das Amt auch nach fünf Jahren nicht. -/
theorem ohne_neuwahl_im_amt (g t : Datum) (h : Datum.le g t = true) : imAmt g t false = true := by
  simp [imAmt, h]

example : imAmt ⟨2022, 5, 1⟩ ⟨2027, 4, 30⟩ true = true := by decide +kernel
example : imAmt ⟨2022, 5, 1⟩ ⟨2027, 5, 1⟩ true = false := by decide +kernel
example : imAmt ⟨2022, 5, 1⟩ ⟨2030, 1, 1⟩ false = true := ohne_neuwahl_im_amt _ _ (by decide)

/-- § 48 Abs 3: der Verzicht wird eine Woche nach dem Einlangen der Verzichtserklärung bei der Geschäftsstelle wirksam. -/
def verzichtWirksamAm (einlangen : Datum) : Datum := einlangen.plusTage 7

/-- § 48 Abs 3 letzter Satz: innerhalb dieser Frist kann der Verzicht schriftlich widerrufen werden. Der Tag, an dem er wirksam würde, gehört
    noch zur Frist (§ 902 Abs 1 ABGB; **Analogie**). Eine Verschiebung an einem freien Tag wird nicht gerechnet. -/
def widerrufRechtzeitig (einlangen widerruf : Datum) : Bool :=
  Datum.le einlangen widerruf && Datum.le widerruf (verzichtWirksamAm einlangen)

example : verzichtWirksamAm ⟨2026, 12, 28⟩ = ⟨2027, 1, 4⟩ := by decide +kernel
example : widerrufRechtzeitig ⟨2026, 12, 28⟩ ⟨2027, 1, 4⟩ = true := by decide +kernel
example : widerrufRechtzeitig ⟨2026, 12, 28⟩ ⟨2027, 1, 5⟩ = false := by decide +kernel

/-- § 48 Abs 2: die Endigungsgründe. -/
inductive Endigung where
  | tod
  | verlustDerMitgliedschaft
  | verzicht
  | enthebung
  deriving DecidableEq, Repr

/-- § 48 Abs 2: ob ein Grund das Amt beendet; die Enthebung nennt Satz 2 für den Rechnungsprüfer nicht. -/
def beendetAmt (rechnungspruefer : Bool) : Endigung → Bool
  | .enthebung => !rechnungspruefer
  | _ => true

example : beendetAmt true .enthebung = false := by decide
example : beendetAmt false .enthebung = true := by decide
example : beendetAmt true .verzicht = true := by decide

/-- § 47 Abs 4: ein Rechnungsprüfer darf nicht Mitglied des Landesausschusses sein. -/
def rechnungsprueferZulaessig (imLandesausschuss : Bool) : Bool := !imLandesausschuss

example : rechnungsprueferZulaessig true = false := by decide

/-! ## Stand der Fassung -/

/-- Die modellierten Fassungen gelten seit dem 1. Jänner 2024: § 41 seit 1. Oktober 2010, § 44 seit 23. November 2021, § 45 seit 1. Jänner 2024,
    §§ 47 und 48 seit 3. Februar 1995. -/
def fassungAb : Datum := ⟨2024, 1, 1⟩

/-- Eine Abstimmung im Umlaufweg am Tag `stichtag`: vor `fassungAb` `none` (ältere Fassung des § 45, nicht modelliert). -/
def angenommenImUmlaufAm (stichtag : Datum) (dringend : Bool) (uebrige : Nat) (s : Stimmen) : Option Bool :=
  if Datum.lt stichtag fassungAb then none else angenommenImUmlauf dringend uebrige s

example : angenommenImUmlaufAm ⟨2024, 1, 1⟩ true 9 ⟨6, 1, 2⟩ = some true := by decide
example : angenommenImUmlaufAm ⟨2023, 12, 31⟩ true 9 ⟨6, 1, 2⟩ = none := by decide

end AustrianLawLean.TSchischG.Verband
