import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Parteienförderungsgesetz (PFG): Anspruch, Sockel, Stimmenzähler, Antragsfrist, Auszahlung, Wahlwerbung und Rückzahlung (§§ 1a, 2, 3, 4, 12)

Fassung: RIS, Landesrecht Vorarlberg, Parteienförderungsgesetz - PFG (Gesetzesnummer `20000031`), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl.Nr. 52/2012, letzte Änderung LGBl.Nr. 11/2026. Dokumentnummern: § 1a (`LVB40042926`), § 2 (`LVB40000453`), § 3 (`LVB40042917`, Fassung LGBl.Nr. 69/2022), § 4 (`LVB40000455`), § 12 (`LVB40042921`, Fassung LGBl.Nr. 69/2022).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 2 Abs 1 lit a:** „politische Parteien, die sich durch Wahlvorschläge an der letzten Landtagswahl beteiligt haben und durch
  mindestens einen Abgeordneten oder eine Abgeordnete im Landtag vertreten sind; als politische Parteien gelten auch Landesorganisationen
  von politischen Parteien;“
* **§ 2 Abs 1 lit b Satz 1:** „sonstige wahlwerbende Parteien, die sich durch Wahlvorschläge an der letzten Landtagswahl beteiligt haben
  und durch mindestens einen Abgeordneten oder eine Abgeordnete im Landtag vertreten sind.“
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
vom Anteil am Rest nur der Zähler (§ 3 Abs 3), die Antragsfrist 30. September (§ 4 Abs 1), der sofortige Teil
von 90 % und der Rest (§ 4 Abs 2) und die beiden Rückzahlungsgrößen des § 12 Abs 1 lit a und lit b sowie die Höchstsumme für Wahlwerbung (§ 1a Abs 1).

**Lesarten** (das Gesetz regelt es nicht, das Modell setzt es voraus):
* Antrags- und Übermittlungstage sind als gültige Kalendertage vorausgesetzt.
* Der Anteil nach § 3 Abs 3 ist ein genauer Bruch. Das Gesetz sagt nichts zur Rundung; das Modell bildet nur den Zähler
  (Rest mal Stimmen) ab und beweist nur Aussagen, die ohne Rundung gelten.
* Der Sockelbetrag (§ 3 Abs 2) ist eine Eingabe (`sockelCent`): das Gesetz bindet ihn an den Gesamtbetrag des Jahres 2012 und
  an dessen Änderung, und dieser Gesamtbetrag ist nicht im Gesetz festgelegt.
* Ob ein 30. September, der auf einen freien Tag fällt, auf den nächsten Werktag rückt, sagt das Gesetz nicht; zwischen beiden Enden
  ist das Ergebnis offen. Für den Erstantrag einer neu im Landtag vertretenen Partei (Zweimonatsfrist) sagt das Modell nichts.
* Sockel und Auszahlung sind für Jahre ohne Landtagswahl gerechnet (§ 5 bleibt außer Betracht).
* Die Auszahlung nach § 4 Abs 2: 90 % werden auf ganze Cent abgerundet, der Rest ist die Differenz; die Rundung regelt das Gesetz nicht.
* Die Überschreitung nach § 12 Abs 1 lit a rechnet nur mit den Aufwendungen einer Partei (nicht mit gemeinsamen Wahlvorschlägen, § 1a Abs 1 Satz 2).

## Rechtsprechung

Abfrage vom 22. Dezember 2026 (RIS, Volltextsuche ‚ParteienförderungsG‘, der Kurztitel im RIS; VfGH, VwGH, LVwG): LVwG Vorarlberg
22. April 2026, LVwG-381-2/2025 (`ECLI:AT:LVWGVO:2026:LVwG.381.2.2025.S2`) und LVwG-381-3/2025 betreffen § 12 Abs 1 lit d und e (unrichtige
oder unvollständige Angaben), die nicht modelliert sind. Zu den modellierten Bestimmungen wurde dabei nichts gefunden; keine Aussage dieses
Moduls stützt sich auf eine Entscheidung.

## Befunde

* **Der Sockel verlangt drei Abgeordnete, gleich wie viele Stimmen (`vbgSockel_grenze`):** Eine Partei mit Wahlvorschlag und zwei
  Abgeordneten erhält keinen Sockel, mit drei den vollen Sockelbetrag (außerhalb eines Wahljahres, § 5).
* **Die Antragsfrist läuft bis zum 30. September des Förderjahres (`vbgAntragsfrist_grenze`):** Ein Antrag am 1. Dezember 2025 für 2026 ist
  nicht verspätet, einer am 1. Oktober 2026 schon. Fällt der 30. September auf einen freien Tag, ist bis zum nächsten Werktag offen; für den
  Erstantrag einer neu vertretenen Partei sagt das Modell nichts.
* **Nach § 12 Abs 1 lit a ist genau dann nichts zurückzuzahlen, wenn die Höchstsumme eingehalten ist (`rueckzahlung_null_gdw`),** sonst das
  Dreifache der Überschreitung. Andere Rückzahlungsgründe (lit b bis g) bleiben davon unberührt.

## Nicht modelliert

* § 1 bis § 1d (Wahlwerbungsbericht, Zeitliche Begrenzung, Standorte, Überwachung): nur § 1a Abs 1 und § 12 Abs 1 lit a/b sind modelliert.
* § 2 Abs 2 (Zurechnung von Abgeordneten zu einer Partei und Austritt): die Zahl der Abgeordneten ist Eingabe.
* § 3 Abs 1 (Gesamthöhe nach dem Landesbudget), § 3 Abs 4 (Zweckbindung), § 3 Abs 5 (Bedingung der vollen Höhe).
* § 4 Abs 2 Satz 1 und 3 (Bescheid, Nachzahlung bei Änderung) und § 4 Abs 3 (Vertretung der Partei durch einen Abgeordneten).
  § 4 Abs 2 Satz 2 ist modelliert (`sofortTeil`, `restTeil`).
* § 5 und § 6 (Änderungen bei Landtagswahl und während der Periode).
* § 7 bis § 9 (Fraktionenförderung, Klubräumlichkeiten).
* § 1a Abs 1 Satz 2 (gemeinsamer Höchstbetrag mehrerer Parteien), § 1 Abs 5 (Wahlwerbungsaufwendungen), § 3 Abs 3 zweiter Halbsatz
  (Anteil bei unterlassenem Antrag).
* § 12 Abs 1 lit c bis g (Nachfrist, unvollständige Angaben, Spenden, Widmung), § 12 Abs 2 bis 4 und § 12a (Transparenz-Senat).
* § 10 bis § 11 (Rechenschaft, Prüfung), § 13 (Verweise), § 14 (Übergangsbestimmungen). § 12 gilt in der modellierten Fassung nicht für
  Sachverhalte vor dem 1. Jänner 2023 (§ 14 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a, 2, 3, 4, 12 PFG Vorarlberg: Anspruch, Sockel ab drei Abgeordneten, Antragsfrist, Auszahlung, Wahlwerbungsgrenze und Rückzahlung | `rueckzahlung_null_gdw`, `vbgSofort_plus_rest`

namespace AustrianLawLean.VbgPFG.Foerderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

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

/-- § 3 Abs 2 mit § 2 Abs 1: Sockelbetrag nur für anspruchsberechtigte Parteien mit drei oder mehr Abgeordneten. -/
def sockelberechtigt (p : Partei) : Bool :=
  anspruch p && decide (3 ≤ p.abgeordnete)

/-- § 3 Abs 2: Sockelbetrag in Cent. Der Betrag selbst ist eine Eingabe (Lesart, siehe Dateikopf). -/
def sockel (sockelCent : Nat) (p : Partei) : Nat :=
  if sockelberechtigt p then sockelCent else 0

/-- § 3 Abs 3: nur der Zähler des Anteils am Rest (für anspruchsberechtigte Parteien, § 2), Rest mal Stimmen der Partei; der Nenner (Stimmen aller Parteien nach § 2) ist nicht modelliert. -/
def anteilZaehler (rest : Nat) (p : Partei) : Nat :=
  rest * p.stimmen

/-- § 4 Abs 2 Satz 2: 90 % des zuerkannten Betrages sofort (in Cent, abgerundet; die Rundung ist nicht geregelt). -/
def sofortTeil (betrag : Nat) : Nat :=
  betrag * 9 / 10

/-- § 4 Abs 2 Satz 2: das restliche Ausmaß zum Ende des Kalenderjahres. -/
def restTeil (betrag : Nat) : Nat :=
  betrag - sofortTeil betrag

/-- § 4 Abs 1: Antrag bis 30. September des Förderjahres. Ob ein freier Tag die Frist verschiebt, ist offen. `erstmalsNeu`: erstmaliger Antrag
einer neu im Landtag vertretenen Partei; für ihn gilt die Zweimonatsfrist, die nicht modelliert ist (`offen`). -/
def rechtzeitig (foerderJahr : Nat) (antrag : Datum) (erstmalsNeu : Bool) : Wertung :=
  if erstmalsNeu then .offen
  else rechtzeitigMitOderOhneVerschiebung { jahr := foerderJahr, monat := 9, tag := 30 } antrag

/-- § 1a Abs 1: Höchstbetrag für Wahlwerbung, 2,85 Euro je wahlberechtigter Person, in Cent. -/
def wahlwerbungHoechstCent (wahlberechtigte : Nat) : Nat :=
  285 * wahlberechtigte

/-- § 1a Abs 1: der Aufwand (in Cent) bleibt innerhalb des Höchstbetrages. Die übrigen Schranken (§§ 1b, 1c) prüft das Modell nicht. -/
def wahlwerbungInnerhalbGrenze (aufwand wahlberechtigte : Nat) : Bool :=
  decide (aufwand ≤ wahlwerbungHoechstCent wahlberechtigte)

/-- § 12 Abs 1 lit a: die Rückzahlung ist das Dreifache des Überschreitungsbetrages (Aufwand minus Höchstsumme, sonst null). -/
def rueckzahlungWahlwerbung (aufwand wahlberechtigte : Nat) : Nat :=
  3 * (aufwand - wahlwerbungHoechstCent wahlberechtigte)

/-- § 12 Abs 1 lit b: nur der Deckel (die Schwere des Verstoßes ist nicht modelliert): eine Rückzahlung r ist höchstens 10 % der gewährten Förderung (in Cent, ganzzahlig über Kreuzmultiplikation). -/
def litBInnerhalbDeckel (gewaehrt r : Nat) : Bool :=
  decide (100 * r ≤ 10 * gewaehrt)

/-! ## Sätze -/

/-- § 2 Abs 1: ohne Wahlvorschlag entsteht kein Anspruch, auch mit Abgeordneten. -/
theorem anspruch_ohne_wahlvorschlag (a s : Nat) :
    anspruch { wahlvorschlag := false, abgeordnete := a, stimmen := s } = false := by
  simp [anspruch]

/-- § 2 Abs 1: Grenze bei einem Abgeordneten. Beispiel: mit Wahlvorschlag und einem Mandat gilt der Anspruch, mit null nicht. -/
theorem vbgAnspruch_grenze :
    anspruch { wahlvorschlag := true, abgeordnete := 0, stimmen := 0 } = false ∧
    anspruch { wahlvorschlag := true, abgeordnete := 1, stimmen := 0 } = true := by
  decide

/-- § 3 Abs 2: Sockel an der Grenze von drei Abgeordneten, bei beliebiger Stimmenzahl. -/
theorem vbgSockel_grenze (s n : Nat) :
    sockel s { wahlvorschlag := true, abgeordnete := 2, stimmen := n } = 0 ∧
    sockel s { wahlvorschlag := true, abgeordnete := 3, stimmen := n } = s := by
  simp [sockel, sockelberechtigt, anspruch]

example : sockel 13000000 ⟨true, 3, 1000⟩ = 13000000 := (vbgSockel_grenze _ 1000).2

/-- § 3 Abs 2 mit § 2 Abs 1: ohne Wahlvorschlag kein Sockel, gleich wie viele Abgeordnete. -/
theorem vbgSockel_ohne_wahlvorschlag (s a n : Nat) :
    sockel s { wahlvorschlag := false, abgeordnete := a, stimmen := n } = 0 := by
  simp [sockel, sockelberechtigt, anspruch]

example : sockel 13000000 { wahlvorschlag := false, abgeordnete := 5, stimmen := 0 } = 0 := by decide

/-- § 3 Abs 3: der Zähler des Anteils wächst bei festem Rest mit den Stimmen. -/
theorem vbgAnteil_monoton (rest : Nat) (p q : Partei) (h : p.stimmen ≤ q.stimmen) :
    anteilZaehler rest p ≤ anteilZaehler rest q := by
  unfold anteilZaehler
  exact Nat.mul_le_mul_left _ h

example : anteilZaehler 1000 ⟨true, 3, 40⟩ ≤ anteilZaehler 1000 ⟨true, 3, 50⟩ :=
  vbgAnteil_monoton 1000 _ _ (by decide)

/-- § 4 Abs 2: sofortiger Teil und Rest ergeben zusammen den Betrag. -/
theorem vbgSofort_plus_rest (b : Nat) : sofortTeil b + restTeil b = b := by
  unfold restTeil sofortTeil
  omega

/-- § 4 Abs 2: bei durch 10 teilbaren Beträgen sind es genau neun Zehntel. -/
theorem sofort_neun_zehntel (x : Nat) : sofortTeil (10 * x) = 9 * x := by
  unfold sofortTeil
  omega

/-- § 4 Abs 2, Beispiel: 1000 Euro ergeben 900 Euro sofort und 100 Euro zum Jahresende. -/
example : sofortTeil 100000 = 90000 ∧ restTeil 100000 = 10000 := by decide

/-- § 4 Abs 1: für 2026 ist ein Antrag am 30. September 2026 rechtzeitig, am 1. Oktober 2026 nicht mehr; im Dezember 2025 ist er nicht verspätet. -/
theorem vbgAntragsfrist_grenze :
    rechtzeitig 2026 ⟨2026, 9, 30⟩ false = .ja ∧ rechtzeitig 2026 ⟨2026, 10, 1⟩ false = .nein ∧
    rechtzeitig 2026 ⟨2025, 12, 1⟩ false = .ja := by
  decide +kernel

/-- Der 30. September 2028 ist ein Samstag: am Montag, 2. Oktober 2028, ist offen, ob der Antrag noch rechtzeitig ist. -/
theorem vbgAntragsfrist_wochenende : rechtzeitig 2028 ⟨2028, 10, 2⟩ false = .offen := by
  decide +kernel

/-- § 4 Abs 1 (ausgewiesen): für den Erstantrag einer neu vertretenen Partei sagt das Modell nichts. -/
theorem vbgAntragsfrist_erstantrag : rechtzeitig 2026 ⟨2026, 10, 1⟩ true = .offen := by decide

/-- § 12 Abs 1 lit a: zurückzuzahlen ist genau dann nichts, wenn die Höchstsumme eingehalten ist. -/
theorem rueckzahlung_null_gdw (a w : Nat) :
    rueckzahlungWahlwerbung a w = 0 ↔ wahlwerbungInnerhalbGrenze a w = true := by
  unfold rueckzahlungWahlwerbung wahlwerbungInnerhalbGrenze
  rw [decide_eq_true_eq]
  omega

/-- § 12 Abs 1 lit a, Beispiel: 500 Euro über der Höchstsumme bei 100 Wahlberechtigten ergeben 1500 Euro Rückzahlung. -/
example : rueckzahlungWahlwerbung 78500 100 = 150000 := by decide

/-- § 12 Abs 1 lit b: die Grenze von 10 % der gewährten Förderung, an der Grenze erlaubt, einen Cent darüber nicht. -/
theorem vbgLitB_grenze : litBInnerhalbDeckel 1000 100 = true ∧ litBInnerhalbDeckel 1000 101 = false := by
  decide

/-- § 1a Abs 1: die Höchstsumme für Wahlwerbung, an der Grenze eingehalten, einen Cent darüber nicht (100 Wahlberechtigte). -/
theorem vbgWahlwerbung_grenze : wahlwerbungInnerhalbGrenze 28500 100 = true ∧ wahlwerbungInnerhalbGrenze 28501 100 = false := by
  decide

/-- § 1a Abs 1: wer bei einer Summe innerhalb der Höchstsumme liegt, liegt bei jeder kleineren Summe ebenfalls darin. -/
theorem wahlwerbung_monoton (w a b : Nat) (h : a ≤ b) (hz : wahlwerbungInnerhalbGrenze b w = true) :
    wahlwerbungInnerhalbGrenze a w = true := by
  unfold wahlwerbungInnerhalbGrenze wahlwerbungHoechstCent at *
  simp only [decide_eq_true_eq] at *
  omega

example : wahlwerbungInnerhalbGrenze 100 100 = true := wahlwerbung_monoton 100 100 28500 (by decide) (by decide)

end AustrianLawLean.VbgPFG.Foerderung
