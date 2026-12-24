import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Schischulgesetz 1995: Der Tiroler Schilehrerverband (§§ 41, 44 bis 48)

KOPF-PLATZHALTER

Keine Rechtsauskunft. Siehe README.
-/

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
    Betrag zu leisten. Beträge in Cent; die 5 v. H. werden auf ganze Cent abgerundet (**Lesart**: der Text rundet nicht). -/
def beitragCent (festgesetzt jahresnettoeinkommen : Nat) : Nat :=
  min festgesetzt (jahresnettoeinkommen * 5 / 100)

/-- Der Beitrag übersteigt weder den festgesetzten Betrag noch 5 v. H. des Einkommens. -/
theorem beitrag_gedeckelt (f e : Nat) : beitragCent f e ≤ f ∧ beitragCent f e * 100 ≤ e * 5 := by
  unfold beitragCent
  refine ⟨Nat.min_le_left _ _, ?_⟩
  have h := Nat.div_mul_le_self (e * 5) 100
  have h2 := Nat.mul_le_mul_right 100 (Nat.min_le_right f (e * 5 / 100))
  omega

/-- Liegt der festgesetzte Betrag innerhalb der 5 v. H., bleibt er. -/
theorem beitrag_ungekuerzt (f e : Nat) (h : f * 100 ≤ e * 5) : beitragCent f e = f := by
  unfold beitragCent
  exact Nat.min_eq_left ((Nat.le_div_iff_mul_le (by omega)).2 h)

example : beitragCent 12000 1000000 = 12000 := beitrag_ungekuerzt _ _ (by decide)
example : beitragCent 12000 100000 = 5000 := by decide
example : beitragCent 12000 0 = 0 := by decide
example : beitragCent 5000 100000 * 100 ≤ 100000 * 5 := (beitrag_gedeckelt _ _).2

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

/-- § 45 Abs 6: im Umlaufweg gilt eine nicht fristgerechte Stimmabgabe als Ablehnung. `stimmberechtigt` sind die übrigen Mitglieder, denen der
    Antrag zugeleitet wurde, `dafuer` und `dagegen` die rechtzeitig abgegebenen Stimmen, `enthaltungen` die rechtzeitig abgegebenen Enthaltungen;
    wer nichts abgegeben hat, zählt als dagegen. Ob eine rechtzeitig erklärte Enthaltung als „keine Stimmabgabe“ gilt, sagt Abs 6 nicht; das
    Modell zählt sie wie Abs 5 nicht mit (**Lesart**). -/
def angenommenImUmlauf (stimmberechtigt : Nat) (s : Stimmen) : Option Bool :=
  if s.dafuer + s.dagegen + s.enthaltungen ≤ stimmberechtigt then
    some (angenommen { s with dagegen := s.dagegen + (stimmberechtigt - (s.dafuer + s.dagegen + s.enthaltungen)) })
  else none

/-- Was in der Sitzung abgelehnt wird, wird bei denselben Stimmen auch im Umlauf nicht angenommen. -/
theorem umlauf_nur_strenger (n : Nat) (s : Stimmen) (h : angenommenImUmlauf n s = some true) : angenommen s = true := by
  unfold angenommenImUmlauf at h
  split at h
  · simp [angenommen] at h ⊢; omega
  · cases h

/- Drei Ja, ein Nein, sechs stimmen nicht ab: in der Sitzung angenommen (die sechs zählen nicht, wenn sie abwesend oder enthaltend sind),
   im Umlaufweg abgelehnt. -/
example : angenommen ⟨3, 1, 0⟩ = true := by decide
example : angenommenImUmlauf 10 ⟨3, 1, 0⟩ = some false := by decide
example : angenommenImUmlauf 10 ⟨3, 1, 6⟩ = some true := by decide
example : angenommenImUmlauf 3 ⟨3, 1, 0⟩ = none := by decide
example : angenommen ⟨3, 1, 6⟩ = true := umlauf_nur_strenger 10 _ (by decide)
example : angenommen ⟨2, 2, 0⟩ = false := gleichstand_abgelehnt _ rfl
example : angenommen ⟨1, 0, 99⟩ = angenommen ⟨1, 0, 0⟩ := enthaltungen_egal ⟨1, 0, 0⟩ 99

/-! ## Beschlussfähigkeit (§ 44 Abs 5, § 45 Abs 5) -/

/-- § 44 Abs 5: die Landesversammlung ist beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen wurden und mindestens die Hälfte davon
    anwesend ist; eine halbe Stunde nach dem in der Ladung festgesetzten Beginn unabhängig von der Zahl der Anwesenden. Lesart: Auch die zweite
    Regel setzt die ordnungsgemäße Einladung voraus (sie steht im selben Absatz als Ergänzung). -/
def versammlungBeschlussfaehig (alleEingeladen : Bool) (mitglieder anwesend minutenNachBeginn : Nat) : Bool :=
  alleEingeladen && (decide (mitglieder ≤ 2 * anwesend) || decide (30 ≤ minutenNachBeginn))

/-- Nach dreißig Minuten zählt die Zahl der Anwesenden nicht mehr. -/
theorem nach_halber_stunde (m a t : Nat) (h : 30 ≤ t) : versammlungBeschlussfaehig true m a t = true := by
  simp [versammlungBeschlussfaehig, h]

/-- Ohne ordnungsgemäße Einladung aller ist die Versammlung nie beschlussfähig. -/
theorem ohne_einladung_nie (m a t : Nat) : versammlungBeschlussfaehig false m a t = false := rfl

example : versammlungBeschlussfaehig true 400 200 0 = true := by decide
example : versammlungBeschlussfaehig true 400 199 29 = false := by decide
example : versammlungBeschlussfaehig true 400 1 30 = true := nach_halber_stunde _ _ _ (by decide)
example : versammlungBeschlussfaehig false 400 400 60 = false := ohne_einladung_nie _ _ _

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

/-! ## Einberufung (§ 44 Abs 2, § 45 Abs 2) -/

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

/-- § 48 Abs 1 Satz 1: die Wahl gilt für fünf Jahre; Satz 2: danach werden die Geschäfte bis zur Neuwahl weitergeführt. -/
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
    noch zur Frist (§ 902 Abs 1 ABGB; **Analogie**). -/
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

end AustrianLawLean.TSchischG.Verband
