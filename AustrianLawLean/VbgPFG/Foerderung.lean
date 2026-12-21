/-!
# Vorarlberger Parteienförderungsgesetz (PFG): Anspruch, Sockel und Anteil, Antragsfrist, Auszahlung, Wahlwerbung und Rückzahlung (§§ 1a, 2, 3, 4, 12)

Fassung: RIS, Landesrecht Vorarlberg, Parteienförderungsgesetz - PFG (Gesetzesnummer 20000031), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl.Nr. 52/2012, letzte Änderung LGBl.Nr. 11/2026. Landesrecht im RIS hat keine Dokumentnummer
je Paragraph; die Zitate sind über die Gesetzesnummer und den Stand des Abrufs belegt.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 2 Abs 1 lit a:** „politische Parteien, die sich durch Wahlvorschläge an der letzten Landtagswahl beteiligt haben und durch
  mindestens einen Abgeordneten oder eine Abgeordnete im Landtag vertreten sind; als politische Parteien gelten auch Landesorganisationen
  von politischen Parteien;“
* **§ 3 Abs 2:** „Jede Partei, die mit drei oder mehr Abgeordneten im Landtag vertreten ist, hat Anspruch auf einen jährlichen
  Sockelbetrag in Höhe von 130.000 Euro; dieser Betrag ändert sich im selben Verhältnis wie sich der Gesamtbetrag nach Abs. 1 im
  Verhältnis zum Gesamtbetrag des Jahres 2012 ändert.“
* **§ 3 Abs 3 (Auszug):** „Jede Partei hat hinsichtlich jenes Betrages, der nach Abzug der Sockelbeträge (Abs. 2) von der maximalen
  Gesamthöhe der Förderung (Abs. 1) verbleibt, einen Anspruch in Höhe eines Anteiles, der dem Anteil der auf sie bei der letzten
  Landtagswahl entfallenden gültigen Stimmen im Verhältnis zu den auf alle Parteien nach § 2 bei der letzten Landtagswahl entfallenden
  gültigen Stimmen entspricht;“
* **§ 4 Abs 1:** „Der Antrag ist – bei sonstigem Verlust des Anspruchs – bis 30. September des Jahres, für das die Förderung beansprucht
  wird, oder im Fall der erstmaligen Antragstellung, weil die Partei neu im Landtag vertreten ist, innerhalb von zwei Monaten nach
  Konstituierung des neuen Landtages einzubringen.“
* **§ 4 Abs 2 Satz 2 (Auszug):** „Der zuerkannte Betrag ist im Ausmaß von 90 % unverzüglich nach Erlassung des Bescheides, im restlichen
  Ausmaß zum Ende des Kalenderjahres auszuzahlen.“
* **§ 1a Abs 1:** „Jede Partei darf für die Wahlwerbung zwischen dem Stichtag der Wahl zum Landtag und dem Wahltag maximal einen Betrag
  von 2,85 Euro pro wahlberechtigter Person aufwenden.“
* **§ 12 Abs 1 lit a:** „die Partei die Obergrenze für Wahlwerbungsaufwendungen nach § 1a Abs. 1 überschritten hat; die Höhe der
  Rückzahlung ergibt sich aus der dreifachen Höhe des Überschreitungsbetrages;“
* **§ 12 Abs 1 lit b (Auszug):** „die Höhe der Rückzahlung bestimmt sich nach der Schwere des Verstoßes und hat höchstens 10 % der
  gewährten Förderung zu betragen;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert sind: die Voraussetzungen des Anspruchs (§ 2 Abs 1), der Sockelbetrag mit der Schwelle von drei Abgeordneten (§ 3 Abs 2),
der Anteil am Rest (§ 3 Abs 3, als Zähler), die Antragsfrist 30. September (§ 4 Abs 1, Stichtag ohne Verschiebung), der sofortige Teil
von 90 % (§ 4 Abs 2) und die beiden Rückzahlungsgrößen des § 12 Abs 1 lit a und lit b sowie die Höchstsumme für Wahlwerbung (§ 1a Abs 1).

**Lesarten** (das Gesetz regelt es nicht, das Modell setzt es voraus):
* Der Anteil nach § 3 Abs 3 ist ein genauer Bruch. Das Gesetz sagt nichts zur Rundung; das Modell bildet nur den Zähler
  (Rest mal Stimmen) ab und beweist nur Aussagen, die ohne Rundung gelten.
* Der Sockelbetrag (§ 3 Abs 2) ist eine Eingabe (`sockelCent`): das Gesetz bindet ihn an den Gesamtbetrag des Jahres 2012 und
  an dessen Änderung, und dieser Gesamtbetrag ist nicht im Gesetz festgelegt.
* Die Frist nach § 4 Abs 1 ist ein Stichtag. Ob eine Verschiebung auf den nächsten Werktag gilt, sagt der Text nicht; das Modell
  verschiebt nichts (Lesart: die Frist endet am 30. September des Jahres selbst).
* Die Auszahlung nach § 4 Abs 2 ist für Beträge, die durch 10 teilbar sind (Cent), exakt; sonst ist die Rundung nicht geregelt.

## Rechtsprechung

Nicht abgefragt: Die Judikatur zu Landesrecht (`--land Vorarlberg`) ist in dieser Runde nicht abgerufen. Keine Aussage dieses Moduls
stützt sich auf eine Entscheidung.

## Befunde

* **Der Sockel hängt an drei Abgeordneten, nicht am Stimmenanteil (`sockel_grenze`):** Eine Partei mit zwei Abgeordneten erhält
  keinen Sockel, auch bei vielen Stimmen; mit drei Abgeordneten erhält sie den vollen Sockelbetrag.
* **Die Antragsfrist ist ein Stichtag ohne Nachfrist (`frist_grenze`):** Am 30. September ist der Antrag noch rechtzeitig, am
  1. Oktober nicht mehr; die Zweimonatsfrist für eine erstmals im Landtag vertretene Partei ist nicht modelliert (Tage nach der
  Konstituierung sind eine Tatsache, die das Modell nicht kennt).
* **Die Rückzahlung nach lit a ist das Dreifache der Überschreitung (`rueckzahlung_mindestens_ueberschreitung`):** Sie ist
  stets mindestens so hoch wie die Überschreitung selbst; lit b deckelt die Rückzahlung bei 10 % der gewährten Förderung
  (`litB_grenze`).
* **Die Wahlwerbungsgrenze ist eine Obergrenze je Aufwandssumme (`wahlwerbung_monoton`):** Liegt eine Summe innerhalb der
  Höchstsumme, liegt jede kleinere Summe ebenfalls innerhalb. Der Satz sagt nichts über die Zahl der Wahlberechtigten.

## Nicht modelliert

* § 1 bis § 1d (Wahlwerbungsbericht, Zeitliche Begrenzung, Standorte, Überwachung): nur § 1a Abs 1 und § 12 Abs 1 lit a/b sind modelliert.
* § 2 Abs 2 (Zurechnung von Abgeordneten zu einer Partei und Austritt): die Zahl der Abgeordneten ist Eingabe.
* § 3 Abs 1 (Gesamthöhe nach dem Landesbudget), § 3 Abs 4 (Zweckbindung), § 3 Abs 5 (Bedingung der vollen Höhe).
* § 4 Abs 2 Satz 1 und 3 (Bescheid, Nachzahlung bei Änderung) und § 4 Abs 3 (Vertretung der Partei durch einen Abgeordneten).
  Die 90 % des § 4 Abs 2 Satz 2 sind modelliert (`sofortTeil`).
* § 5 und § 6 (Änderungen bei Landtagswahl und während der Periode).
* § 7 bis § 9 (Fraktionenförderung, Klubräumlichkeiten).
* § 1a Abs 1 Satz 2 (gemeinsamer Höchstbetrag mehrerer Parteien), § 1 Abs 5 (Wahlwerbungsaufwendungen), § 3 Abs 3 zweiter Halbsatz
  (Anteil bei unterlassenem Antrag).
* § 12 Abs 1 lit c bis g (Nachfrist, unvollständige Angaben, Spenden, Widmung), § 12 Abs 2 bis 4 und § 12a (Transparenz-Senat).
* § 10 bis § 11 (Rechenschaft, Prüfung), § 14 (Übergangsbestimmungen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VbgPFG.Foerderung

/-- Eine Partei bei der letzten Landtagswahl. Alle drei Felder sind Tatsachen; sie haben keine Voreinstellung. -/
structure Partei where
  /-- § 2 Abs 1: Wahlvorschlag bei der letzten Landtagswahl. -/
  wahlvorschlag : Bool
  /-- § 2 Abs 1 und § 3 Abs 2: Abgeordnete im Landtag (Zurechnung nach § 2 Abs 2 ist vorausgesetzt). -/
  abgeordnete : Nat
  /-- § 3 Abs 3: gültige Stimmen dieser Partei bei der letzten Landtagswahl. -/
  stimmen : Nat

/-- § 2 Abs 1 lit a und b: Wahlvorschlag bei der letzten Landtagswahl und mindestens ein Abgeordneter im Landtag. -/
def anspruch (p : Partei) : Bool :=
  p.wahlvorschlag && decide (1 ≤ p.abgeordnete)

/-- § 3 Abs 2: Sockelbetrag nur für Parteien mit drei oder mehr Abgeordneten. -/
def sockelberechtigt (p : Partei) : Bool :=
  decide (3 ≤ p.abgeordnete)

/-- § 3 Abs 2: Sockelbetrag in Cent. Der Betrag selbst ist eine Eingabe (Lesart, siehe Dateikopf). -/
def sockel (sockelCent : Nat) (p : Partei) : Nat :=
  if sockelberechtigt p then sockelCent else 0

/-- § 3 Abs 3: Zähler des Anteils am Rest, Rest mal Stimmen der Partei (genauer Bruch, siehe Dateikopf). -/
def anteilZaehler (rest : Nat) (p : Partei) : Nat :=
  rest * p.stimmen

/-- § 4 Abs 2 Satz 2: 90 % des zuerkannten Betrages sofort (Beträge in Cent, die durch 10 teilbar sind; Rundung nicht geregelt). -/
def sofortTeil (betrag : Nat) : Nat :=
  betrag * 9 / 10

/-- § 4 Abs 1: Antrag bis 30. September des Jahres (Monat und Tag; ein Stichtag ohne Verschiebung). Monate 1 bis 8 sind
immer rechtzeitig; für den 30. September gilt der Tag. -/
def rechtzeitig (monat tag : Nat) : Bool :=
  decide (monat ≤ 8 ∨ (monat = 9 ∧ tag ≤ 30))

/-- § 12 Abs 1 lit a: die Rückzahlung ist das Dreifache des Überschreitungsbetrages. -/
def rueckzahlungWahlwerbung (ueberschreitung : Nat) : Nat :=
  3 * ueberschreitung

/-- § 12 Abs 1 lit b: eine Rückzahlung r ist höchstens 10 % der gewährten Förderung (in Cent, ganzzahlig über Kreuzmultiplikation). -/
def litBZulaessig (gewaehrt r : Nat) : Bool :=
  decide (100 * r ≤ 10 * gewaehrt)

/-- § 1a Abs 1: Höchstbetrag für Wahlwerbung, 2,85 Euro je wahlberechtigter Person, in Cent. -/
def wahlwerbungHoechstCent (wahlberechtigte : Nat) : Nat :=
  285 * wahlberechtigte

/-- § 1a Abs 1: der Aufwand (in Cent) bleibt innerhalb des Höchstbetrages. -/
def wahlwerbungZulaessig (aufwand wahlberechtigte : Nat) : Bool :=
  decide (aufwand ≤ wahlwerbungHoechstCent wahlberechtigte)

/-! ## Sätze -/

/-- § 2 Abs 1: ohne Wahlvorschlag entsteht kein Anspruch, auch mit Abgeordneten. -/
theorem anspruch_ohne_wahlvorschlag (a s : Nat) :
    anspruch { wahlvorschlag := false, abgeordnete := a, stimmen := s } = false := by
  simp [anspruch]

/-- § 2 Abs 1: Grenze bei einem Abgeordneten. Beispiel: mit Wahlvorschlag und einem Mandat gilt der Anspruch, mit null nicht. -/
theorem anspruch_grenze :
    anspruch { wahlvorschlag := true, abgeordnete := 0, stimmen := 0 } = false ∧
    anspruch { wahlvorschlag := true, abgeordnete := 1, stimmen := 0 } = true := by
  decide

/-- § 3 Abs 2: Sockel an der Grenze von drei Abgeordneten; zwei Abgeordnete erhalten keinen Sockel. -/
theorem sockel_grenze (s : Nat) :
    sockel s { wahlvorschlag := true, abgeordnete := 2, stimmen := 0 } = 0 ∧
    sockel s { wahlvorschlag := true, abgeordnete := 3, stimmen := 0 } = s := by
  simp [sockel, sockelberechtigt]

/-- § 3 Abs 3: der Zähler des Anteils wächst mit den Stimmen (Monotonie). -/
theorem anteil_monoton (rest : Nat) (p q : Partei) (h : p.stimmen ≤ q.stimmen) :
    anteilZaehler rest p ≤ anteilZaehler rest q := by
  unfold anteilZaehler
  exact Nat.mul_le_mul_left _ h

/-- § 3 Abs 3, Beispiel: der Zähler bei einem Rest von 1000 und 40 Stimmen ist 40 000 (Rechenbeispiel, kein Vergleich). -/
example : anteilZaehler 1000 { wahlvorschlag := true, abgeordnete := 3, stimmen := 40 } = 40000 := by
  decide

/-- § 4 Abs 2: 90 % sofort, Beispiele mit Beträgen, die durch 10 teilbar sind. -/
theorem sofort_neun_zehntel (x : Nat) : sofortTeil (10 * x) = 9 * x := by
  unfold sofortTeil
  omega

/-- § 4 Abs 2, Beispiel: 1000,00 Euro (100 000 Cent) ergeben 900,00 Euro sofort. -/
example : sofortTeil 100000 = 90000 := by decide

/-- § 4 Abs 1: am 30. September ist der Antrag noch rechtzeitig, am 1. Oktober und am 31. September nicht. -/
theorem frist_grenze :
    rechtzeitig 9 30 = true ∧ rechtzeitig 10 1 = false ∧ rechtzeitig 9 31 = false := by
  decide

/-- § 12 Abs 1 lit a: die Rückzahlung ist nie niedriger als die Überschreitung. -/
theorem rueckzahlung_mindestens_ueberschreitung (u : Nat) : u ≤ rueckzahlungWahlwerbung u := by
  unfold rueckzahlungWahlwerbung
  omega

/-- § 12 Abs 1 lit a, Beispiel: eine Überschreitung von 500 Euro (50 000 Cent) führt zu 1500 Euro Rückzahlung. -/
example : rueckzahlungWahlwerbung 50000 = 150000 := by decide

/-- § 12 Abs 1 lit b: die Grenze von 10 % der gewährten Förderung, an der Grenze erlaubt, einen Cent darüber nicht. -/
theorem litB_grenze : litBZulaessig 1000 100 = true ∧ litBZulaessig 1000 101 = false := by
  decide

/-- § 1a Abs 1: die Höchstsumme für Wahlwerbung, an der Grenze erlaubt, einen Cent darüber nicht (100 Wahlberechtigte). -/
theorem wahlwerbung_grenze : wahlwerbungZulaessig 28500 100 = true ∧ wahlwerbungZulaessig 28501 100 = false := by
  decide

/-- § 1a Abs 1: wer bei einer Summe innerhalb der Höchstsumme liegt, liegt bei jeder kleineren Summe ebenfalls darin. -/
theorem wahlwerbung_monoton (w a b : Nat) (h : a ≤ b) (hz : wahlwerbungZulaessig b w = true) :
    wahlwerbungZulaessig a w = true := by
  unfold wahlwerbungZulaessig wahlwerbungHoechstCent at *
  simp only [decide_eq_true_eq] at *
  omega

end AustrianLawLean.VbgPFG.Foerderung
