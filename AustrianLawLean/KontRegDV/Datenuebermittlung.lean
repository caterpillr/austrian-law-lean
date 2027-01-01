import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kontenregister-Durchführungsverordnung: Wer und was zu melden ist, und bis wann (KontReg-DV §§ 2 und 3)

Verordnung: Kontenregister-Durchführungsverordnung – KontReg-DV, BGBl. II Nr. 92/2016, Gesetzesnummer 20009517.
Fassung: § 2 (`NOR40180630`), § 3 (`NOR40230743`), Verordnung in der am 1. 1. 2027 geltenden Fassung. § 3 gilt in dieser Fassung
seit 19. 12. 2020 (BGBl. II Nr. 579/2020); die Vorfassung (`NOR40180631`) unterscheidet sich nur in Abs 1 Z 2
(‚Abgabenkontonummer‘ statt ‚Steuernummer‘), die modellierten Absätze sind gleich.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

* Die Verordnung wurde im April 2016 kundgemacht (BGBl. II Nr. 92/2016). Das Kontenregister ging am 10. 8. 2016 in Betrieb (§ 3 Abs 6 Z 1).
* Die Folgeübermittlung am 25. (§ 3 Abs 6 Z 3) wird für Änderungen ab Oktober 2016 gerechnet. Für August und September 2016 gelten
  eigene Termine (Satz 3 und 4), davor die Erstübermittlung (Z 2); dort liefert `folgeuebermittlungAm` `none`. Oktober ist die Grenze
  des Modells, nicht die des Gesetzes: Z 3 erfasst die Änderungen ‚nach dem 31. Juli 2016‘.
* Die Unterbrechung verfahrensrechtlicher Fristen im Frühjahr 2020 ist nicht berücksichtigt: Der Termin ist eine Meldepflicht der
  Kreditinstitute aus der Verordnung und keine Frist in einem anhängigen Verfahren (Lesart, nicht an Rechtsprechung geprüft).

## Sätze und Beispiele

* **Satz:** Wirtschaftliche Eigentümer von Gemeinschaftskonten der Miteigentumsgemeinschaften und von Konten der
  Wohnungseigentümergemeinschaften sind nur bei einem Anteil von mehr als 25 % zu melden (`eigentuemerMeldung`, § 3 Abs 2); genau 25 %
  genügen nicht (`grenze_25_nicht_26_schon`). Für andere Konten sagt Abs 2 nichts. Abs 2 nennt nur eine notwendige Bedingung (‚nur …
  wenn‘); dass über 25 % zu melden ist, setzt voraus, dass die Person wirtschaftlicher Eigentümer ist, den § 2 Abs 1 Z 3 KontRegG in
  das Register aufnimmt (Annahme).
* **Satz:** Bei einem nach der Inbetriebnahme neu angelegten Anderkonto sind auch die Namen aller Treugeber zu übermitteln
  (`treugeberMeldung`, § 3 Abs 3); bei Sammelanderkonten der Rechtsanwälte, Notare und Wirtschaftstreuhänder und bei Verlassenschafts-,
  Pflegschafts- und Insolvenzanderkonten nicht.
* **Satz:** Die Folgeübermittlung ist bis zum 25. des Folgemonats vorzunehmen; fällt der 25. auf einen Samstag, Sonntag, gesetzlichen
  Feiertag oder Karfreitag, dann am nächsten Tag, der keiner dieser Tage ist (`folgeuebermittlungTag`). Bewiesen ist allgemein, dass der
  Termin nie vor dem 25. liegt (`folgeuebermittlungTag_nicht_frueher`); die Verschiebung selbst zeigen die Beispiele.
* **Satz:** Wird das Dienstleistungsverhältnis beendet, sind Bundesminister für Finanzen, Stammzahlenregisterbehörde und Statistik
  Austria zu verständigen (`beendigungGemeldet`, § 2 Abs 1); fehlt eine Stelle, ist die Pflicht nicht erfüllt.

## Befunde

* **Befund:** Bei den genannten Gemeinschaftskonten und Konten der Wohnungseigentümergemeinschaften werden wirtschaftliche Eigentümer
  mit höchstens 25 % nicht als solche gemeldet. Ob dieselbe Person aus einem anderen Grund gemeldet wird (etwa als vertretungsbefugt,
  § 2 Abs 1 Z 3 KontRegG), sagt das Modul nicht.
* **Befund:** Die Termine um Weihnachten sind verschieden: Für Änderungen im November 2025 endet die Frist am 29. 12. 2025, im November
  2026 am 28. 12. 2026, im November 2027 am 27. 12. 2027 (Beispiele unten).

## Rechtsprechung

Keine. Abfrage der Rechtssätze im RIS am 1. 1. 2027 zur Norm § 3 KontReg-DV (Justiz): 0 Treffer; eine Suche nach dem Titel der
Verordnung (Vwgh, Lvwg, Vfgh) am 31. 12. 2026 ergab ebenfalls keinen Rechtssatz.

## Nicht modelliert

* § 1 (Übertragung über FinanzOnline).
* Anderkonten-Sorgfaltspflichtenverordnung (Gesetzesnummer 20009775, zum FM-GwG): Dort kann bei Anderkonten die Feststellung der
  Identität des Treugebers durch das Kreditinstitut unterbleiben oder vereinfacht erfolgen (§§ 2 und 3). Das ist eine Sorgfaltspflicht
  neben der Meldung an das Kontenregister; ob sie die Meldung nach § 3 Abs 3 berührt, sagt keine der beiden Verordnungen.
* § 2 Abs 1 Satz 1 und 2 (wer Teilnehmer ist, Namhaftmachung eines Dienstleisters) und § 2 Abs 2 (Ablehnung und Ausschluss im
  Einzelfall, Ermessen).
* § 3 Abs 1 (Inhalt der Datensätze: Verweis auf das KontRegG, BIC, Steuernummer).
* § 3 Abs 3 Satz 2 (Anzahl der Altanderkonten, Meldung bis 31. 1. 2017, vergangen).
* § 3 Abs 4 (Identität der Vorleger von Dispositionsscheinen): verweist auf § 40 Abs 5 BWG. Diese Bestimmung gibt es im heutigen BWG nicht mehr; in der Fassung vom 1. Dezember 2016 betraf Abs 5 Wertpapierkonten von vor dem 1. August 1996.
* § 3 Abs 5 (Strukturen der Datenübermittlung im Internet veröffentlichen).
* § 3 Abs 6 Z 1 und 2 (Inbetriebnahme, Erstübermittlung) und Z 3 Satz 3 und 4 (Termine 2016, vergangen).
-/

-- Modultabelle: §§ 2 Abs 1, 3 Abs 2, 3 und 6 KontReg-DV (Meldungen an das Kontenregister) | `grenze_25_nicht_26_schon`, `sammelanderkonto_nie`, `folgeuebermittlungTag_nicht_frueher`

set_option autoImplicit false

namespace AustrianLawLean.KontRegDV.Datenuebermittlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender anerkannterFeiertag istKarfreitag verschiebeP Fristkalender)
open AustrianLawLean.AVG.Fristen (Tag wtNr maxVerschiebung tagNr)

/-! ## § 3 Abs 2: wirtschaftliche Eigentümer -/

/-- Die Kontotypen, die § 3 Abs 2 unterscheidet. -/
inductive KontoTyp where
  /-- Gemeinschaftskonto einer Miteigentumsgemeinschaft. -/
  | miteigentumsgemeinschaft
  /-- Konto einer Wohnungseigentümergemeinschaft. -/
  | wohnungseigentuemergemeinschaft
  /-- Jedes andere Konto, etwa das gemeinsame Konto eines Paares. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ergebnis für einen wirtschaftlichen Eigentümer nach § 3 Abs 2. -/
inductive Meldung where
  | zuMelden
  | nichtMelden
  /-- Abs 2 sagt zu diesem Konto nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Erster Tag der Fassung, die das Modul kennt (Kundmachung BGBl. II Nr. 92/2016). -/
def fassungAb : Datum := ⟨2016, 4, 27⟩

/-- § 3 Abs 2 Satz 1 und 2: „wenn ihr jeweiliger Anteil mehr als 25 % beträgt“, auch wenn das Konto dieser Gemeinschaft ein
    Anderkonto ist. Annahme: Die Person ist wirtschaftlicher Eigentümer nach § 2 Abs 1 Z 3 KontRegG; `zuMelden` heißt, dass § 3 Abs 2
    der Meldung dann nicht entgegensteht. Der Anteil ist `zaehler / nenner`; unmögliche Anteile (Nenner 0, mehr als das Ganze) geben `none`, ebenso ein Stichtag vor der Verordnung.
    @key 20009517/p3/abs2 -/
def eigentuemerMeldung (stichtag : Datum) (konto : KontoTyp) (zaehler nenner : Nat) : Option Meldung :=
  if !(Datum.le fassungAb stichtag) then none
  else if nenner = 0 ∨ nenner < zaehler then none
  else if konto = .anderes then some .nichtGeregelt
  else if 25 * nenner < 100 * zaehler then some .zuMelden
  else some .nichtMelden

/-! ## § 3 Abs 3: Treugeber bei Anderkonten -/

/-- Die Arten von Anderkonten, die § 3 Abs 3 unterscheidet. -/
inductive Anderkonto where
  /-- Sammelanderkonto eines Rechtsanwalts, Notars oder Wirtschaftstreuhänders. -/
  | sammelanderkonto
  | verlassenschaft
  | pflegschaft
  | insolvenz
  /-- Jedes andere Anderkonto. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ergebnis zu den Treugebern. -/
inductive Treugeber where
  /-- Die Namen aller Treugeber sind zu übermitteln. -/
  | zuUebermitteln
  /-- Satz 3: Treugeber müssen nicht gemeldet werden. -/
  | nichtNoetig
  /-- Vor der Inbetriebnahme angelegt: Satz 1 ordnet keine Übermittlung der Namen an. Eine Pflicht nach § 2 Abs 1 Z 3 KontRegG
      ist damit nicht verneint. -/
  | nichtAngeordnet
  /-- Am Tag der Inbetriebnahme angelegt: ‚nach Inbetriebnahme‘ lässt den Tag selbst offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 6 Z 1: Inbetriebnahme des Kontenregisters.

    @nicht-modelliert 20009517/p2/abs1/satz1: wer Teilnehmer ist
    @nicht-modelliert 20009517/p2/abs1/satz2: Namhaftmachung eines Dienstleisters: eine Pflicht ohne Termin und ohne im Text genannte Folge, hier nicht gerechnet
    @nicht-modelliert 20009517/p3/abs3/satz2: Anzahl der Altanderkonten bis 31. 1. 2017, vergangen
    @nicht-modelliert 20009517/p3/abs6/satz1: Einleitungssatz
    @nicht-modelliert 20009517/p3/abs6/z1: Inbetriebnahme, nur als Datum in `inbetriebnahme` verwendet
    @nicht-modelliert 20009517/p3/abs6/z2: Erstübermittlung 2016, vergangen
    @nicht-modelliert 20009517/p3/abs6/z3/satz3: Termin für August 2016, vergangen
    @nicht-modelliert 20009517/p3/abs6/z3/satz4: Termine für August und September 2016, vergangen
    @nicht-modelliert 20009517/p2/abs2: Ablehnung und Ausschluss des Dienstleisters im Einzelfall, Ermessen
    @nicht-modelliert 20009517/p3/abs1: Inhalt der Datensätze, Verweis auf das KontRegG
    @nicht-modelliert 20009517/p3/abs4: Vorleger von Dispositionsscheinen, Verweis auf § 40 Abs 5 BWG, der nicht mehr in Kraft ist (Fassung 1. 12. 2016: Wertpapierkonten von vor dem 1. 8. 1996)
    @nicht-modelliert 20009517/p3/abs5: Veröffentlichung der Datenstrukturen im Internet -/
def inbetriebnahme : Datum := ⟨2016, 8, 10⟩

/-- Satz 3 nimmt diese Konten aus. -/
def ausgenommen : Anderkonto → Bool
  | .sonstiges => false
  | _ => true

/-- § 3 Abs 3 Satz 1 und 3: Namen der Treugeber für ein Anderkonto, angelegt am Tag `angelegt`.
    @key 20009517/p3/abs3/satz1 @key 20009517/p3/abs3/satz3 -/
def treugeberMeldung (angelegt : Datum) (art : Anderkonto) : Treugeber :=
  if ausgenommen art then .nichtNoetig
  else if angelegt = inbetriebnahme then .offen
  else if Datum.le inbetriebnahme angelegt then .zuUebermitteln
  else .nichtAngeordnet

/-! ## § 3 Abs 6 Z 3 und 4: Fristen -/

/-- Die gesetzlichen Feiertage nach § 7 ARG. -/
def kalender : Fristkalender := argKalender .offen

/-- Ein Tag, auf den § 3 Abs 6 Z 3 Satz 2 die Übermittlung verschiebt: Samstag, Sonntag, gesetzlicher Feiertag oder Karfreitag. -/
def verschiebeTag (t : Tag) : Bool :=
  decide (5 ≤ wtNr t) || anerkannterFeiertag kalender t || istKarfreitag t

/-- Der Folgemonat von `(j, m)`. -/
def folgemonat (j m : Nat) : Nat × Nat :=
  if m = 12 then (j + 1, 1) else (j, m + 1)

/-- Der 25. des Folgemonats, als Tag gezählt. -/
def folgeuebermittlungRechnerisch (j m : Nat) : Tag :=
  tagNr (folgemonat j m).1 (folgemonat j m).2 25

/-- § 3 Abs 6 Z 3 Satz 1 und 2: der 25. des Folgemonats, verschoben, bis ein Tag erreicht ist, der keiner der genannten ist.
    @key 20009517/p3/abs6/z3/satz1 @key 20009517/p3/abs6/z3/satz2 -/
def folgeuebermittlungTag (j m : Nat) : Tag :=
  verschiebeP verschiebeTag maxVerschiebung (folgeuebermittlungRechnerisch j m)

/-- Der Termin als Datum. -/
def folgeuebermittlungEnde (j m : Nat) : Datum :=
  Datum.ofTag (folgeuebermittlungTag j m)

/-- Der Termin der Folgeübermittlung für Änderungen, Eröffnungen und Auflösungen im Monat `(j, m)`; `none` vor Oktober 2016 und für
    einen Monat, den es nicht gibt. -/
def folgeuebermittlungAm (j m : Nat) : Option Datum :=
  if 1 ≤ m ∧ m ≤ 12 ∧ Datum.le ⟨2016, 10, 1⟩ ⟨j, m, 1⟩ = true then some (folgeuebermittlungEnde j m) else none

/-- § 3 Abs 6 Z 4: „Z 3 sinngemäß“. Eine Änderung ist bis zum 25. des Monats nach der Änderung zu übermitteln; bei einer erkannten
    Unrichtigkeit zählt das Modell vom Monat des **Erkennens** `(j, m)` (Lesart: Mit dem Monat des fehlerhaften Datensatzes wäre die
    Frist beim Erkennen oft schon vorbei, `korrektur_lesarten`).
    @key 20009517/p3/abs6/z4 -/
def korrekturAm (jErkannt mErkannt : Nat) : Option Datum :=
  folgeuebermittlungAm jErkannt mErkannt

/-! ## § 2 Abs 1: Ende des Dienstleistungsverhältnisses -/

/-- Wer nach § 2 Abs 1 von der Beendigung zu verständigen ist. -/
inductive Stelle where
  | finanzminister
  | stammzahlenregisterbehoerde
  | statistikAustria
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 3 und 4: Die Beendigung ist dem Bundesminister für Finanzen „unverzüglich mitzuteilen“, „in gleicher Weise“ sind
    die beiden anderen Stellen zu verständigen. Fehlt eine, ist das Ergebnis `nein`; sonst entscheidet die Wertung ‚unverzüglich‘.
    Lesart: ‚davon‘ in Satz 4 meint die Beendigung, nicht die Namhaftmachung.
    @key 20009517/p2/abs1/satz3 @key 20009517/p2/abs1/satz4 -/
def beendigungGemeldet (stichtag : Datum) (verstaendigt : Stelle → Bool) (unverzueglich : Wertung) : Wertung :=
  if !(Datum.le fassungAb stichtag) then .offen
  else if verstaendigt .finanzminister && verstaendigt .stammzahlenregisterbehoerde && verstaendigt .statistikAustria then
    unverzueglich
  else .nein

/-! ## Sätze -/

/-- **Satz (§ 3 Abs 2, Schwelle):** Ab dem 27. 4. 2016, bei einem möglichen Anteil und einem der genannten Konten ist genau dann zu melden, wenn
    `25 * nenner < 100 * zaehler`. -/
theorem zuMelden_gdw (t : Datum) (ht : Datum.le fassungAb t = true) (k : KontoTyp) (hk : k ≠ .anderes) (z n : Nat) (hn : 0 < n) (hz : z ≤ n) :
    eigentuemerMeldung t k z n = some .zuMelden ↔ 25 * n < 100 * z := by
  unfold eigentuemerMeldung
  rw [ite_eq_right (by simp [ht]), ite_eq_right (by omega), ite_eq_right hk]
  split <;> simp <;> omega

/-- **Satz (§ 3 Abs 2, Grenze scharf):** Genau 25 % sind nicht zu melden, 26 % schon. -/
theorem grenze_25_nicht_26_schon :
    eigentuemerMeldung ⟨2027, 1, 4⟩ .miteigentumsgemeinschaft 1 4 = some .nichtMelden ∧
    eigentuemerMeldung ⟨2027, 1, 4⟩ .wohnungseigentuemergemeinschaft 26 100 = some .zuMelden := by decide

/-- **Satz (§ 3 Abs 3 Satz 3):** Für die ausgenommenen Anderkonten müssen Treugeber an keinem Tag gemeldet werden. -/
theorem sammelanderkonto_nie (t : Datum) (a : Anderkonto) (ha : a ≠ .sonstiges) :
    treugeberMeldung t a = .nichtNoetig := by
  cases a <;> simp [treugeberMeldung, ausgenommen] at ha ⊢

/-- Die Verschiebung liefert nie einen Tag vor dem Ausgangstag. -/
theorem verschiebeP_nicht_zurueck (fr : Tag → Bool) : ∀ (n t : Nat), t ≤ verschiebeP fr n t
  | 0, t => Nat.le_refl t
  | n + 1, t => by
    unfold verschiebeP
    split
    · exact Nat.le_trans (Nat.le_succ t) (verschiebeP_nicht_zurueck fr n (t + 1))
    · exact Nat.le_refl t

/-- **Satz (§ 3 Abs 6 Z 3):** Der Termin liegt nie vor dem 25. des Folgemonats. -/
theorem folgeuebermittlungTag_nicht_frueher (j m : Nat) :
    folgeuebermittlungRechnerisch j m ≤ folgeuebermittlungTag j m :=
  verschiebeP_nicht_zurueck verschiebeTag maxVerschiebung (folgeuebermittlungRechnerisch j m)

/-- **Satz (§ 2 Abs 1):** Fehlt die Verständigung einer der drei Stellen, ist die Pflicht nicht erfüllt, auch wenn alles andere
    sofort geschah. -/
theorem beendigung_ohne_stelle (t : Datum) (ht : Datum.le fassungAb t = true) (v : Stelle → Bool) (s : Stelle)
    (h : v s = false) (w : Wertung) : beendigungGemeldet t v w = .nein := by
  cases s <;> simp [beendigungGemeldet, ht, h]

/-! ## Beispiele: beide Seiten jeder Grenze -/

example : eigentuemerMeldung ⟨2027, 1, 4⟩ .miteigentumsgemeinschaft 25 100 = some .nichtMelden := by decide
example : eigentuemerMeldung ⟨2027, 1, 4⟩ .miteigentumsgemeinschaft 2501 10000 = some .zuMelden := by decide
example : eigentuemerMeldung ⟨2027, 1, 4⟩ .anderes 1 1 = some .nichtGeregelt := by decide
example : eigentuemerMeldung ⟨2027, 1, 4⟩ .miteigentumsgemeinschaft 5 4 = none := by decide
example : eigentuemerMeldung ⟨2027, 1, 4⟩ .miteigentumsgemeinschaft 0 0 = none := by decide
example : eigentuemerMeldung ⟨2016, 4, 26⟩ .miteigentumsgemeinschaft 1 2 = none := by decide
example : eigentuemerMeldung ⟨2016, 4, 27⟩ .miteigentumsgemeinschaft 1 2 = some .zuMelden :=
  (zuMelden_gdw _ (by decide) _ (by decide) 1 2 (by decide) (by decide)).2 (by decide)

example : treugeberMeldung ⟨2016, 8, 9⟩ .sonstiges = .nichtAngeordnet := by decide
example : treugeberMeldung ⟨2016, 8, 10⟩ .sonstiges = .offen := by decide
example : treugeberMeldung ⟨2016, 8, 11⟩ .sonstiges = .zuUebermitteln := by decide
example : treugeberMeldung ⟨2027, 1, 4⟩ .sammelanderkonto = .nichtNoetig := by decide
example : treugeberMeldung ⟨2027, 1, 4⟩ .insolvenz = .nichtNoetig :=
  sammelanderkonto_nie _ _ (by decide)

/-- Werktag: 25. 2. 2027 ist ein Donnerstag. -/
example : folgeuebermittlungEnde 2027 1 = ⟨2027, 2, 25⟩ := by decide +kernel
/-- 25. 4. 2027 ist ein Sonntag. -/
example : folgeuebermittlungEnde 2027 3 = ⟨2027, 4, 26⟩ := by decide +kernel
/-- 25. 9. 2027 ist ein Samstag ohne Feiertag. -/
example : folgeuebermittlungEnde 2027 8 = ⟨2027, 9, 27⟩ := by decide +kernel
/-- 25. 5. 2028 ist Christi Himmelfahrt (Donnerstag). -/
example : folgeuebermittlungEnde 2028 4 = ⟨2028, 5, 26⟩ := by decide +kernel
/-- Weihnachten 2025, 2026 und 2027. -/
example : folgeuebermittlungEnde 2025 11 = ⟨2025, 12, 29⟩ := by decide +kernel
example : folgeuebermittlungEnde 2026 11 = ⟨2026, 12, 28⟩ := by decide +kernel
example : folgeuebermittlungEnde 2027 11 = ⟨2027, 12, 27⟩ := by decide +kernel
/-- Jahreswechsel: Dezember 2027 bis 25. 1. 2028. -/
example : folgeuebermittlungEnde 2027 12 = ⟨2028, 1, 25⟩ := by decide +kernel
/-- Der Karfreitag (25. 3. 2016) ist ein Verschiebetag. -/
example : verschiebeTag (tagNr 2016 3 25) = true := by decide +kernel
example : folgeuebermittlungAm 2016 10 = some ⟨2016, 11, 25⟩ := by decide +kernel
example : folgeuebermittlungAm 2016 9 = none := by decide +kernel
example : folgeuebermittlungAm 2027 11 = some ⟨2027, 12, 27⟩ := by decide +kernel
example : folgeuebermittlungAm 2027 13 = none := by decide +kernel
example : folgeuebermittlungAm 2027 0 = none := by decide +kernel

/-- Die beiden Lesarten der Korrektur: Ein im März 2027 erkannter Fehler eines Jänner-Datensatzes ist bis 26. 4. 2027 zu
    berichtigen; vom Monat des Datensatzes gerechnet wäre die Frist schon am 25. 2. 2027 abgelaufen. -/
theorem korrektur_lesarten :
    korrekturAm 2027 3 = some ⟨2027, 4, 26⟩ ∧ korrekturAm 2027 1 = some ⟨2027, 2, 25⟩ := by decide +kernel

example : beendigungGemeldet ⟨2027, 1, 4⟩ (fun _ => true) .ja = .ja := by decide
example : beendigungGemeldet ⟨2027, 1, 4⟩ (fun _ => true) .offen = .offen := by decide
example : beendigungGemeldet ⟨2016, 4, 26⟩ (fun _ => true) .ja = .offen := by decide
example : beendigungGemeldet ⟨2027, 1, 4⟩ (fun s => s != .statistikAustria) .ja = .nein := by decide
example : beendigungGemeldet ⟨2027, 1, 4⟩ (fun s => s != .statistikAustria) .ja = .nein :=
  beendigung_ohne_stelle _ (by decide) _ .statistikAustria (by decide) _

end AustrianLawLean.KontRegDV.Datenuebermittlung
