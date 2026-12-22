import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Parteienförderungsgesetz (PFG): Anspruch, Sockel, Stimmenzähler, Antragsfristen, Auszahlung, Wahlwerbung und Rückzahlung (§§ 1, 1a, 2, 3, 4, 12)

Fassung: RIS, Landesrecht Vorarlberg, Parteienförderungsgesetz - PFG (Gesetzesnummer `20000031`), konsolidierte Fassung vom
21. Dezember 2026, StF LGBl.Nr. 52/2012, letzte Änderung LGBl.Nr. 11/2026. Dokumentnummern: § 1 (`LVB40042916`, Fassung LGBl.Nr. 69/2022), § 1a (`LVB40042926`), § 2 (`LVB40000453`), § 3 (`LVB40042917`, Fassung LGBl.Nr. 69/2022), § 4 (`LVB40000455`), § 12 (`LVB40042921`, Fassung LGBl.Nr. 69/2022).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 1 Abs 1 lit a:** „die Beschränkung der Wahlwerbung der Parteien bei Landtagswahlen (1a. Abschnitt), soweit diese Förderungen nach
  diesem Gesetz erhalten oder in der kommenden Landtagsperiode in Anspruch nehmen;“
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
vom Anteil am Rest nur der Zähler (§ 3 Abs 3), die Antragsfrist 30. September und die Zweimonatsfrist für den
Erstantrag (§ 4 Abs 1), der sofortige Teil
von 90 % und der Rest (§ 4 Abs 2) und die beiden Rückzahlungsgrößen des § 12 Abs 1 lit a und lit b sowie die Höchstsumme für Wahlwerbung (§ 1a Abs 1) samt Anwendungsbereich (§ 1 Abs 1 lit a, als Eingabe).

**Lesarten** (das Gesetz regelt es nicht, das Modell setzt es voraus):
* Die Antragstage sind **Tage des Einlangens** bei der Landesregierung, als gültige Kalendertage vorausgesetzt (ebenso der Tag der
  Konstituierung). Ein Postlauf (etwa nach § 33 Abs 3 AVG) ist nicht berücksichtigt; ob er hier gilt, sagt das Gesetz nicht, das bleibt offen.
  Geprüft wird nur das Fristende; ein früher eingebrachter Antrag gilt nicht als verspätet.
* Der Anteil nach § 3 Abs 3 ist ein genauer Bruch. Das Gesetz sagt nichts zur Rundung; das Modell bildet nur den Zähler
  (Rest mal Stimmen) ab und beweist nur Aussagen, die ohne Rundung gelten.
* Der Sockelbetrag (§ 3 Abs 2) wird aus den 130 000 Euro des Gesetzes und den beiden Gesamtbeträgen (Förderjahr und 2012) gerechnet,
  die das Gesetz nicht nennt (Eingaben). Auf ganze Cent abzurunden ist eine Lesart, das Gesetz regelt keine Rundung. Ist der
  Gesamtbetrag 2012 null, ist das Verhältnis nicht gebildet (`none`).
* Ob ein 30. September, der auf einen freien Tag fällt, auf den nächsten Werktag rückt, sagt das Gesetz nicht; zwischen beiden Enden
  ist das Ergebnis offen.
* Beim Erstantrag einer neu im Landtag vertretenen Partei ist ein Antrag innerhalb der zwei Monate rechtzeitig. Wie sich diese Frist
  zum 30. September verhält, wenn sie früher endet, lässt das Modell offen: ein Antrag nach den zwei Monaten, aber bis 30. September,
  ist offen, einer nach beiden verspätet.
* Sockel und Auszahlung sind für Jahre ohne Landtagswahl gerechnet (§ 5 bleibt außer Betracht).
* Die Auszahlung nach § 4 Abs 2: 90 % werden auf ganze Cent abgerundet, der Rest ist die Differenz; die Rundung regelt das Gesetz nicht.
* Die Überschreitung nach § 12 Abs 1 lit a rechnet nur mit den Aufwendungen einer Partei (nicht mit gemeinsamen Wahlvorschlägen, § 1a Abs 1 Satz 2). Ob die Partei in den
  Anwendungsbereich fällt (§ 1 Abs 1 lit a), ist eine Eingabe.

## Rechtsprechung

Abfrage vom 22. Dezember 2026 (RIS, Volltextsuche ‚ParteienförderungsG‘, der Kurztitel im RIS; VfGH, VwGH, LVwG): LVwG Vorarlberg
22. April 2026, LVwG-381-2/2025 (`ECLI:AT:LVWGVO:2026:LVwG.381.2.2025.S2`) und LVwG-381-3/2025 betreffen § 12 Abs 1 lit d und e (unrichtige
oder unvollständige Angaben), die nicht modelliert sind. Zu den modellierten Bestimmungen wurde dabei nichts gefunden; keine Aussage dieses
Moduls stützt sich auf eine Entscheidung.

## Befunde

* **Der Sockel verlangt drei Abgeordnete, gleich wie viele Stimmen (`vbgSockel_grenze`):** Eine Partei mit Wahlvorschlag und zwei
  Abgeordneten erhält keinen Sockel, mit drei den vollen Sockelbetrag (außerhalb eines Wahljahres, § 5); seine Höhe folgt aus dem Verhältnis der Gesamtbeträge (`sockelbetrag_basisjahr`).
* **Die Antragsfrist läuft bis zum 30. September des Förderjahres (`vbgAntragsfrist_grenze`):** Ein Antrag am 1. Dezember 2025 für 2026 ist
  nicht verspätet, einer am 1. Oktober 2026 schon. Fällt der 30. September auf einen freien Tag, ist bis zum nächsten Werktag offen. Für den
  Erstantrag einer neu vertretenen Partei laufen zwei Monate ab der Konstituierung (`vbgAntragsfrist_erstantrag`).
* **Nach § 12 Abs 1 lit a ist genau dann nichts zurückzuzahlen, wenn die Grenze nicht verletzt ist (`rueckzahlung_null_gdw`):** eingehalten
  oder nicht erfasst (§ 1 Abs 1 lit a), sonst das Dreifache der Überschreitung. Andere Rückzahlungsgründe (lit b bis g) bleiben davon unberührt.

## Nicht modelliert

* § 1 Abs 2 bis 6 (Begriffe) und § 1a Abs 2 bis § 1d (Wahlwerbungsbericht, zeitliche Begrenzung, Standorte, Überwachung); von § 1 ist nur
  der Anwendungsbereich der Wahlwerbung (Abs 1 lit a) als Eingabe aufgenommen.
* § 2 Abs 2 (Zurechnung von Abgeordneten zu einer Partei und Austritt): die Zahl der Abgeordneten ist Eingabe.
* § 3 Abs 1 (Gesamthöhe nach dem Landesbudget), § 3 Abs 4 (Zweckbindung), § 3 Abs 5 (Bedingung der vollen Höhe).
* § 4 Abs 2 Satz 1 und 3 (Bescheid, Nachzahlung bei Änderung) und § 4 Abs 3 (Vertretung der Partei durch einen Abgeordneten).
  § 4 Abs 2 Satz 2 ist modelliert (`sofortTeil`, `restTeil`).
* § 5 und § 6 (Änderungen bei Landtagswahl und während der Periode).
* § 7 bis § 9 (Fraktionenförderung, Klubräumlichkeiten).
* § 1a Abs 1 Satz 2 (gemeinsamer Höchstbetrag mehrerer Parteien), § 1 Abs 5 (was zu den Wahlwerbungsaufwendungen zählt), § 3 Abs 3 zweiter Halbsatz
  (Anteil bei unterlassenem Antrag).
* § 12 Abs 1 lit c bis g (Nachfrist, unvollständige Angaben, Spenden, Widmung), § 12 Abs 2 bis 4 und § 12a (Transparenz-Senat).
* § 10 bis § 11 (Rechenschaft, Prüfung), § 13 (Verweise), § 14 (Übergangsbestimmungen). § 12 gilt in der modellierten Fassung nicht für
  Sachverhalte vor dem 1. Jänner 2023 (§ 14 Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 1a, 2, 3, 4, 12 PFG Vorarlberg: Anspruch, Sockel ab drei Abgeordneten, Antragsfristen, Auszahlung, Wahlwerbungsgrenze und Rückzahlung | `rueckzahlung_null_gdw`, `vbgSofort_plus_rest`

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

/-- § 3 Abs 2: der jährliche Sockelbetrag in Cent: 130 000 Euro im Verhältnis des Gesamtbetrags des Förderjahres zu jenem des Jahres 2012
(beide in Cent; abgerundet, die Rundung ist nicht geregelt). `none`: der Gesamtbetrag 2012 ist null, das Verhältnis ist nicht gebildet. -/
def sockelbetragCent (gesamtCent gesamt2012Cent : Nat) : Option Nat :=
  if gesamt2012Cent = 0 then none else some (13000000 * gesamtCent / gesamt2012Cent)

/-- § 3 Abs 2 mit § 2 Abs 1: Sockelbetrag (in Cent) nur für anspruchsberechtigte Parteien mit drei oder mehr Abgeordneten, sonst null. -/
def sockel (gesamtCent gesamt2012Cent : Nat) (p : Partei) : Option Nat :=
  if sockelberechtigt p then sockelbetragCent gesamtCent gesamt2012Cent else some 0

/-- § 3 Abs 3: nur der Zähler des Anteils am Rest, Rest mal Stimmen der Partei; null ohne Anspruch nach § 2. Der Nenner (Stimmen aller
Parteien nach § 2) ist nicht modelliert. -/
def anteilZaehler (rest : Nat) (p : Partei) : Nat :=
  if anspruch p then rest * p.stimmen else 0

/-- § 4 Abs 2 Satz 2: 90 % des zuerkannten Betrages sofort (in Cent, abgerundet; die Rundung ist nicht geregelt). -/
def sofortTeil (betrag : Nat) : Nat :=
  betrag * 9 / 10

/-- § 4 Abs 2 Satz 2: das restliche Ausmaß zum Ende des Kalenderjahres. -/
def restTeil (betrag : Nat) : Nat :=
  betrag - sofortTeil betrag

/-- § 4 Abs 1: welche Frist für den Antrag gilt. -/
inductive Antragsart where
  /-- Antrag einer Partei, die nicht erstmals wegen ihres neuen Einzugs in den Landtag beantragt. -/
  | laufend
  /-- Erstmaliger Antrag, weil die Partei neu im Landtag vertreten ist; Tag der Konstituierung des neuen Landtages. -/
  | erstmalsNeu (konstituierung : Datum)

/-- § 4 Abs 1: ist der Antrag mit dem Tag des Einlangens `einlangen` rechtzeitig? Laufend: bis 30. September des Förderjahres. Erstantrag
einer neu vertretenen Partei: innerhalb von zwei Monaten nach der Konstituierung; wer diese Frist versäumt, aber den 30. September einhält,
ist `offen` (Verhältnis der Fristen, Lesart). Ob ein freier Tag ein Fristende verschiebt, ist offen; ein Postlauf ist nicht berücksichtigt. -/
def rechtzeitig (foerderJahr : Nat) (einlangen : Datum) : Antragsart → Wertung
  | .laufend => rechtzeitigMitOderOhneVerschiebung { jahr := foerderJahr, monat := 9, tag := 30 } einlangen
  | .erstmalsNeu k =>
    Wertung.oder (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate k 2) einlangen)
      (Wertung.und (rechtzeitigMitOderOhneVerschiebung { jahr := foerderJahr, monat := 9, tag := 30 } einlangen) .offen)

/-- § 1a Abs 1: Höchstbetrag für Wahlwerbung, 2,85 Euro je wahlberechtigter Person, in Cent. -/
def wahlwerbungHoechstCent (wahlberechtigte : Nat) : Nat :=
  285 * wahlberechtigte

/-- § 1a Abs 1 mit § 1 Abs 1 lit a: die Grenze ist nicht verletzt. `erfasst`: die Partei erhält Förderungen nach diesem Gesetz oder nimmt sie
in der kommenden Landtagsperiode in Anspruch; sonst gilt die Beschränkung nicht. `aufwand` (in Cent): Aufwand für Wahlwerbung zwischen
Stichtag und Wahltag (§ 1a Abs 1, § 1 Abs 5). Die übrigen Schranken (§§ 1b, 1c) prüft das Modell nicht. -/
def wahlwerbungInnerhalbGrenze (erfasst : Bool) (aufwand wahlberechtigte : Nat) : Bool :=
  !erfasst || decide (aufwand ≤ wahlwerbungHoechstCent wahlberechtigte)

/-- § 12 Abs 1 lit a: die Rückzahlung ist das Dreifache des Überschreitungsbetrages (Aufwand zwischen Stichtag und Wahltag minus Höchstsumme,
sonst null); null, wenn die Partei nicht in den Anwendungsbereich fällt (`erfasst`, § 1 Abs 1 lit a). -/
def rueckzahlungWahlwerbung (erfasst : Bool) (aufwand wahlberechtigte : Nat) : Nat :=
  if erfasst then 3 * (aufwand - wahlwerbungHoechstCent wahlberechtigte) else 0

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
theorem vbgSockel_grenze (g g0 n : Nat) :
    sockel g g0 { wahlvorschlag := true, abgeordnete := 2, stimmen := n } = some 0 ∧
    sockel g g0 { wahlvorschlag := true, abgeordnete := 3, stimmen := n } = sockelbetragCent g g0 := by
  simp [sockel, sockelberechtigt, anspruch]

example : sockel 100 100 ⟨true, 3, 1000⟩ = some 13000000 := by decide

/-- § 3 Abs 2 mit § 2 Abs 1: ohne Wahlvorschlag kein Sockel, gleich wie viele Abgeordnete. -/
theorem vbgSockel_ohne_wahlvorschlag (g g0 a n : Nat) :
    sockel g g0 { wahlvorschlag := false, abgeordnete := a, stimmen := n } = some 0 := by
  simp [sockel, sockelberechtigt, anspruch]

example : sockel 100 0 { wahlvorschlag := false, abgeordnete := 5, stimmen := 0 } = some 0 := by decide

/-- § 3 Abs 2: ist der Gesamtbetrag gleich jenem von 2012, beträgt der Sockel die 130 000 Euro des Gesetzes. -/
theorem sockelbetrag_basisjahr (g : Nat) (h : g ≠ 0) : sockelbetragCent g g = some 13000000 := by
  simp [sockelbetragCent, h, Nat.mul_div_cancel _ (Nat.pos_of_ne_zero h)]

example : sockelbetragCent 200 100 = some 26000000 ∧ sockelbetragCent 1 3 = some 4333333 := by decide

/-- § 3 Abs 2 (ausgewiesen, entfaltet die Definition): ohne Gesamtbetrag 2012 ist der Sockel nicht berechnet. -/
theorem sockelbetrag_ohne_basis (g : Nat) : sockelbetragCent g 0 = none := rfl

example : sockel 100 0 ⟨true, 3, 0⟩ = none := by decide

/-- § 3 Abs 3: der Zähler des Anteils wächst bei festem Rest mit den Stimmen, wenn die stimmenstärkere Partei anspruchsberechtigt ist. -/
theorem vbgAnteil_monoton (rest : Nat) (p q : Partei) (hq : anspruch q = true) (h : p.stimmen ≤ q.stimmen) :
    anteilZaehler rest p ≤ anteilZaehler rest q := by
  unfold anteilZaehler
  rw [hq]
  split
  · exact Nat.mul_le_mul_left _ h
  · exact Nat.zero_le _

example : anteilZaehler 1000 ⟨true, 3, 40⟩ ≤ anteilZaehler 1000 ⟨true, 3, 50⟩ :=
  vbgAnteil_monoton 1000 _ _ (by decide) (by decide)

/-- § 3 Abs 3 mit § 2: ohne Anspruch gibt es keinen Anteil. -/
theorem vbgAnteil_ohne_anspruch (rest : Nat) (p : Partei) (h : anspruch p = false) : anteilZaehler rest p = 0 := by
  simp [anteilZaehler, h]

example : anteilZaehler 1000 ⟨false, 3, 40⟩ = 0 ∧ anteilZaehler 1000 ⟨true, 1, 40⟩ = 40000 := by decide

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
    rechtzeitig 2026 ⟨2026, 9, 30⟩ .laufend = .ja ∧ rechtzeitig 2026 ⟨2026, 10, 1⟩ .laufend = .nein ∧
    rechtzeitig 2026 ⟨2025, 12, 1⟩ .laufend = .ja := by
  decide +kernel

/-- Der 30. September 2028 ist ein Samstag: am Montag, 2. Oktober 2028, ist offen, ob der Antrag noch rechtzeitig ist. -/
theorem vbgAntragsfrist_wochenende : rechtzeitig 2028 ⟨2028, 10, 2⟩ .laufend = .offen := by
  decide +kernel

/-- § 4 Abs 1: Konstituierung am 15. Oktober 2026, die zwei Monate enden am 15. Dezember 2026: an diesem Tag rechtzeitig, am Folgetag nicht. -/
theorem vbgAntragsfrist_erstantrag :
    rechtzeitig 2026 ⟨2026, 12, 15⟩ (.erstmalsNeu ⟨2026, 10, 15⟩) = .ja ∧
    rechtzeitig 2026 ⟨2026, 12, 16⟩ (.erstmalsNeu ⟨2026, 10, 15⟩) = .nein := by
  decide +kernel

/-- § 4 Abs 1 (Verhältnis der Fristen, offen): bei Konstituierung am 15. Jänner 2026 ist ein Antrag am 1. Juni 2026 nach den zwei Monaten,
aber vor dem 30. September: offen, auch noch am 30. September; am 1. Oktober nach beiden Fristen verspätet. -/
theorem vbgAntragsfrist_erstantrag_offen :
    rechtzeitig 2026 ⟨2026, 6, 1⟩ (.erstmalsNeu ⟨2026, 1, 15⟩) = .offen ∧
    rechtzeitig 2026 ⟨2026, 9, 30⟩ (.erstmalsNeu ⟨2026, 1, 15⟩) = .offen ∧
    rechtzeitig 2026 ⟨2026, 10, 1⟩ (.erstmalsNeu ⟨2026, 1, 15⟩) = .nein := by
  decide +kernel

/-- § 12 Abs 1 lit a: zurückzuzahlen ist genau dann nichts, wenn die Grenze nicht verletzt ist. -/
theorem rueckzahlung_null_gdw (e : Bool) (a w : Nat) :
    rueckzahlungWahlwerbung e a w = 0 ↔ wahlwerbungInnerhalbGrenze e a w = true := by
  unfold rueckzahlungWahlwerbung wahlwerbungInnerhalbGrenze
  cases e
  · simp
  · simp only [Bool.not_true, Bool.false_or, ite_true, decide_eq_true_eq]
    omega

/-- § 12 Abs 1 lit a, Beispiel: 500 Euro über der Höchstsumme bei 100 Wahlberechtigten ergeben 1500 Euro Rückzahlung. -/
example : rueckzahlungWahlwerbung true 78500 100 = 150000 := by decide

/-- § 1 Abs 1 lit a: für eine Partei außerhalb des Anwendungsbereichs gilt die Grenze nicht und es ist nichts zurückzuzahlen. -/
theorem vbgWahlwerbung_nicht_erfasst (a w : Nat) :
    wahlwerbungInnerhalbGrenze false a w = true ∧ rueckzahlungWahlwerbung false a w = 0 := by
  simp [wahlwerbungInnerhalbGrenze, rueckzahlungWahlwerbung]

example : wahlwerbungInnerhalbGrenze false 999999 100 = true := (vbgWahlwerbung_nicht_erfasst _ _).1

/-- § 12 Abs 1 lit b: die Grenze von 10 % der gewährten Förderung, an der Grenze erlaubt, einen Cent darüber nicht. -/
theorem vbgLitB_grenze : litBInnerhalbDeckel 1000 100 = true ∧ litBInnerhalbDeckel 1000 101 = false := by
  decide

/-- § 1a Abs 1: die Höchstsumme für Wahlwerbung, an der Grenze eingehalten, einen Cent darüber nicht (100 Wahlberechtigte). -/
theorem vbgWahlwerbung_grenze :
    wahlwerbungInnerhalbGrenze true 28500 100 = true ∧ wahlwerbungInnerhalbGrenze true 28501 100 = false := by
  decide

/-- § 1a Abs 1: wer bei einer Summe innerhalb der Höchstsumme liegt, liegt bei jeder kleineren Summe ebenfalls darin. -/
theorem wahlwerbung_monoton (e : Bool) (w a b : Nat) (h : a ≤ b) (hz : wahlwerbungInnerhalbGrenze e b w = true) :
    wahlwerbungInnerhalbGrenze e a w = true := by
  unfold wahlwerbungInnerhalbGrenze wahlwerbungHoechstCent at *
  cases e
  · simp
  · simp only [Bool.not_true, Bool.false_or, decide_eq_true_eq] at *
    omega

example : wahlwerbungInnerhalbGrenze true 100 100 = true := wahlwerbung_monoton true 100 100 28500 (by decide) (by decide)

end AustrianLawLean.VbgPFG.Foerderung
