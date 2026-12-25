import AustrianLawLean.IO.Entlohnung
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Entlohnung geltend machen: Verwalter, Gläubigerausschuss, Gläubigerschutzverbände (§§ 125, 125a, 126, 127 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 125 (`NOR40236966`), § 125a (`NOR40118499`), § 126 (`NOR40118500`), § 127 (`NOR40118501`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Höhe der Entlohnung (§§ 82 bis 82d, 87a) in `IO.Entlohnung`; Barauslagen und Vergütung des Ausschusses (§ 89) in `IO.AusschussBeschluesse`.

* **§ 125 Abs 1:** Der Verwalter macht Entlohnung und Barauslagen „bei sonstigem Verluste spätestens in der Tagsatzung zur Prüfung der Schlussrechnung“ geltend und stellt sie „nachvollziehbar“ dar.
* **§ 125 Abs 2:** Das Gericht hört Ausschuss und Schuldner und setzt die Entlohnung „mit einem Pauschalbetrag“ fest. Verwalter, Schuldner und alle Mitglieder des Ausschusses können Rekurs erheben; die anderen können „binnen 14 Tagen“ antworten. „Das Gericht zweiter Instanz entscheidet endgültig.“
* **§ 125 Abs 3 und 5:** Vorschüsse sind möglich. Vereinbarungen mit dem Schuldner oder Gläubigern „über die Höhe der Entlohnung und des Barauslagenersatzes sind ungültig“.
* **§ 125a:** Für die Fortführung des Unternehmens legt er „spätestens in der Berichtstagsatzung einen Kostenvoranschlag“ vor, einen weiteren, wenn er „um mehr als 15%“ darüber hinauswill.
* **§§ 126, 127:** Dasselbe Verfahren gilt für den Ausschuss und die Gläubigerschutzverbände. Die Verbände können ihre Regelbelohnung „ohne ziffernmäßig bestimmtes Begehren“ beantragen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 125 2/23, § 125a 0/0, § 126 0/0, § 127 0/1; VwGH und VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen; dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 120/24s, OLG Wien 6 R 318/25s, OLG Graz 3 R 10/24a.

* **OGH RS0121164** (zur KO, zuletzt 2007): Gegen die Höhe der Entlohnung gibt es keinen Revisionsrekurs an den OGH.
* **OLG Graz 3 R 10/24a** (2024, unter Berufung auf OGH 8 Ob 64/16v): Einzelne Insolvenz- und Massegläubiger können die Entlohnung nicht bekämpfen.
* **OGH 5 Ob 304/87, RS0064738** (zur KO, 1987): Hat der Verwalter bewilligte Vorschüsse im Rahmen der vorhandenen Mittel entnommen, kommt eine Rückforderung nur in Betracht, wenn die rechtskräftig bestimmten Ansprüche sie nicht erreichen. **RS0064656**: Die Ansprüche werden »erst mit der feststellenden Entscheidung« fällig.
* **OLG Wien 6 R 318/25s** (2026): Gegen einen Vorschuss gibt es »kein Rekursrecht«, weil er bei der endgültigen Bestimmung verrechnet wird. **OGH RS0065177** (zur KO, zuletzt 2007) geht dagegen davon aus, dass für die Anfechtung § 125 Abs 2 gilt, also ein Rekurs an die zweite Instanz möglich ist. Auch ein Teil der Lehre lässt ihn zu.
* **OGH 8 Ob 120/24s** (2024): Auch eine Stundung der Entlohnung, die Verwalter und Schuldner vereinbaren, ist unwirksam. Dass ein Verzicht als zulässig angesehen wird, erwähnt der OGH; darauf kam es nicht an.

**Materialien** (Auslegungshilfe): ErläutRV 1589 BlgNR XX. GP zu § 125a: Legt der Verwalter in der Berichtstagsatzung keinen Kostenvoranschlag vor, ‚so soll ihm für die Unternehmensfortführung keine gesonderte Entlohnung zugesprochen werden können‘. Meldet er höhere Kosten nicht, sind sie über 115 % hinaus verloren. Über den Voranschlag ergeht kein Beschluss.

## Befunde

* **Wer die Schlussrechnungstagsatzung verpasst, bekommt nichts** (`io_entlohnung_verlust`).
* **Zwei Instanzen, dann ist Schluss** (`io_entlohnung_rekurs`).
* **Absprachen über die Höhe zählen nicht** (`io_entlohnung_abrede`), auch wenn alle Beteiligten zustimmen.
* **Zu viel Vorschuss geht zurück** (`io_entlohnung_vorschuss`).

## Auslegung

* **14 Tage für die Rekursbeantwortung** (§ 125 Abs 2 Satz 6): ab der Zustellung des Rekurses, mit der Verschiebung nach § 126 Abs 2 ZPO (§ 252 IO).
* **Kostenvoranschlag nach der Berichtstagsatzung:** Nach § 125a und den Materialien gibt es dann keine besondere Entlohnung. § 82 Abs 3 sagt „sonst ab Vorlage“ und lässt sie bei später Vorlage ab dieser zu. Das Modell gibt dafür `offen` zurück, wenn nach der Berichtstagsatzung vorgelegt wurde.
* **Rekurs gegen den Vorschuss:** `offen`, weil OLG Wien und OGH (zur KO) auseinandergehen.
* **Verzicht** auf die Entlohnung: `offen`.

## Zeitlicher Bereich

* § 125a und die Pauschalentlohnung gibt es seit 1. Mai 1999, die Rekursbeantwortung für Beschlüsse nach dem 30. Juni 2002. Für die Beträge gilt § 278 (`NOR40194075`), gerechnet in `IO.Entlohnung`. Die Funktionen kennen diese Stichtage nicht.

**Frühjahr 2020:** Die Beantwortung des Rekurses rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Wie genau die Entlohnung begründet werden muss, Kosten des Verwalters als Rechtsanwalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125, 125a, 126, 127 IO (Entlohnung geltend machen, Rekurs, Vorschuss, unwirksame Abreden, Kostenvoranschlag bei Fortführung, Ausschuss und Gläubigerschutzverbände), OGH 8 Ob 120/24s, 5 Ob 304/87, OLG Wien 6 R 318/25s | `io_entlohnung_verlust`, `io_entlohnung_rekurs`, `io_entlohnung_rekursantwort`, `io_entlohnung_vorschuss`, `io_entlohnung_abrede`, `io_kostenvoranschlag`, `io_kostenvoranschlag_grenze`, `io_verband_begehren`

namespace AustrianLawLean.IO.Entlohnungsverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Rechtzeitig verlangen (§ 125 Abs 1) -/

/-- § 125 Abs 1 Satz 1: Bleibt der Anspruch erhalten? `verlangt`: Tag, an dem er bei Gericht geltend gemacht wurde. `tagsatzung`: Tag der Schlussrechnungstagsatzung.
    * @key p125/abs1/satz1
    * @nicht-modelliert p125/abs1/satz2: Wie die Entlohnung darzustellen ist.
    * @nicht-modelliert p125/abs1/satz3: Das Gericht kann jederzeit Auskunft über die Ansprüche verlangen. -/
def bleibtErhalten (verlangt : Option Datum) (tagsatzung : Datum) : Bool := verlangt.any fun v => Datum.le v tagsatzung

/-- Tagsatzung am 10. Juni 2027: An diesem Tag geht es noch. -/
theorem io_entlohnung_verlust : bleibtErhalten (some ⟨2027, 6, 10⟩) ⟨2027, 6, 10⟩ = true ∧ bleibtErhalten (some ⟨2027, 6, 11⟩) ⟨2027, 6, 10⟩ = false ∧ bleibtErhalten none ⟨2027, 6, 10⟩ = false := by
  decide

/-! ## Bekämpfen (§ 125 Abs 2, §§ 126, 127) -/

/-- Wessen Ansprüche bestimmt wurden. -/
inductive Anspruch where
  /-- § 125: die des Insolvenzverwalters. -/
  | verwalter
  /-- § 126: die eines Ausschussmitglieds. -/
  | ausschuss
  /-- § 127: die eines Gläubigerschutzverbands. -/
  | verband
  deriving DecidableEq, Repr

/-- Wer den Beschluss bekämpfen will. -/
inductive Person where
  /-- Der Insolvenzverwalter. -/
  | verwalter
  /-- Der Schuldner. -/
  | schuldner
  /-- Ein Mitglied des Gläubigerausschusses. -/
  | ausschussmitglied
  /-- Der Gläubigerschutzverband, um dessen Belohnung es geht. -/
  | verband
  /-- Ein einzelner Insolvenz- oder Massegläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- § 125 Abs 2 Satz 3, 4 und 7, §§ 126, 127 Abs 2: Steht ihm der Rekurs gegen die Bestimmung offen? `zweiteInstanz`: Es hat schon das Gericht zweiter Instanz entschieden.
    * @nicht-modelliert p125/abs2/satz1: Zuständigkeit und Anhörung.
    * @nicht-modelliert p125/abs2/satz2: Höhe in `IO.Entlohnung`.
    * @key p125/abs2/satz3
    * @key p125/abs2/satz4
    * @key p125/abs2/satz7
    * @nicht-modelliert p125/abs4: Kosten beim Exekutionsgericht setzt dieses fest.
    * @nicht-modelliert p126/t1/satz1: Zuständigkeit und Anhörung des Verwalters.
    * @key p126/t1/satz2
    * @nicht-modelliert p127/abs1/satz1: Zuständigkeit und Anhörung.
    * @key p127/abs2/satz1
    * @key p127/abs2/satz2 -/
def rekurs (a : Anspruch) (p : Person) (zweiteInstanz : Bool) : Ausgang :=
  if zweiteInstanz then .ausgeschlossen else match p with
    | .verwalter | .schuldner | .ausschussmitglied => .besteht
    | .verband => if a = .verband then .besteht else .ausgeschlossen
    | .glaeubiger => .ausgeschlossen

/-- Der Schuldner kann sich gegen die Entlohnung wehren, ein einzelner Gläubiger nicht, zum OGH niemand. -/
theorem io_entlohnung_rekurs :
    rekurs .verwalter .schuldner false = .besteht ∧ rekurs .verwalter .verwalter false = .besteht ∧ rekurs .verwalter .ausschussmitglied false = .besteht ∧ rekurs .verwalter .glaeubiger false = .ausgeschlossen ∧ rekurs .verwalter .verband false = .ausgeschlossen ∧ rekurs .verband .verband false = .besteht ∧ rekurs .ausschuss .schuldner false = .besteht ∧ rekurs .verwalter .schuldner true = .ausgeschlossen := by
  decide

/-- § 125 Abs 2 Satz 5 und 6: Kam die Antwort auf den Rekurs rechtzeitig?
    * @key p125/abs2/satz5
    * @key p125/abs2/satz6 -/
def antwortRechtzeitig (zustellung antwort : Datum) : Bool := decide (antwort.toTag ≤ tagesfristEnde (argKalender .offen) zustellung.toTag 14)

/-- Zugestellt am 1. Juni 2027: bis 15. Juni. Zugestellt am 5. Juni: Das Ende fällt auf Samstag, daher bis Montag, 21. Juni. -/
theorem io_entlohnung_rekursantwort :
    antwortRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = true ∧ antwortRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ = false ∧ antwortRechtzeitig ⟨2027, 6, 5⟩ ⟨2027, 6, 21⟩ = true ∧ antwortRechtzeitig ⟨2027, 6, 5⟩ ⟨2027, 6, 22⟩ = false := by
  decide +kernel

/-! ## Vorschüsse und Abreden (§ 125 Abs 3 und 5) -/

/-- § 125 Abs 3 und RS0064738: Was bei der endgültigen Bestimmung noch zu zahlen ist und bis zu welchem Betrag eine Rückforderung in Betracht kommt, in Cent.
    * @key p125/abs3 -/
def abrechnung (bestimmt vorschuss : Nat) : Nat × Nat := (bestimmt - vorschuss, vorschuss - bestimmt)

/-- Kann jemand schon den Vorschuss bekämpfen? Die Rechtsprechung ist nicht einheitlich, siehe Kopf. -/
def rekursGegenVorschuss : Ausgang := .offen

/-- Bestimmt sind 20.000 Euro, vorgeschossen waren 15.000 oder 23.000 Euro. -/
theorem io_entlohnung_vorschuss : abrechnung 2000000 1500000 = (500000, 0) ∧ abrechnung 2000000 2300000 = (0, 300000) ∧ rekursGegenVorschuss = .offen := by
  decide

/-- Was mit dem Schuldner oder Gläubigern vereinbart wurde. -/
inductive Abrede where
  /-- Eine bestimmte Höhe der Entlohnung oder des Auslagenersatzes. -/
  | hoehe
  /-- Eine Stundung. -/
  | stundung
  /-- Ein Verzicht. -/
  | verzicht
  deriving DecidableEq, Repr

/-- § 125 Abs 5 und 8 Ob 120/24s: Ist sie gültig?
    * @key p125/abs5 -/
def gueltig : Abrede → Wertung
  | .hoehe | .stundung => .nein
  | .verzicht => .offen

/-- Weder die Höhe noch ein späterer Zahlungstermin kann vereinbart werden. -/
theorem io_entlohnung_abrede : gueltig .hoehe = .nein ∧ gueltig .stundung = .nein ∧ gueltig .verzicht = .offen := by
  decide

/-! ## Kostenvoranschlag für die Fortführung (§ 125a) -/

/-- § 125a Abs 1 Satz 1: Kann er für die Fortführung eine zusätzliche Entlohnung bekommen? `vorlage`: Tag des Kostenvoranschlags. Bei später Vorlage offen, siehe Kopf.
    * @key p125a/abs1/satz1
    * @nicht-modelliert p125a/abs1/satz3: Verweis auf § 125. -/
def zusaetzlich (vorlage : Option Datum) (berichtstagsatzung : Datum) : Ausgang := match vorlage with
  | none => .ausgeschlossen
  | some v => if Datum.le v berichtstagsatzung then .besteht else .offen

/-- § 125a Abs 2: Muss der Gläubigerausschuss zum Kostenvoranschlag gehört werden?
    * @key p125a/abs2 -/
def ausschussHoeren (inBerichtstagsatzungEroertert : Bool) : Ausgang := if inBerichtstagsatzungEroertert then .nichtGeregelt else .besteht

/-- Ohne Kostenvoranschlag gibt es nichts Zusätzliches. -/
theorem io_kostenvoranschlag :
    zusaetzlich none ⟨2027, 6, 10⟩ = .ausgeschlossen ∧ zusaetzlich (some ⟨2027, 6, 10⟩) ⟨2027, 6, 10⟩ = .besteht ∧ zusaetzlich (some ⟨2027, 6, 11⟩) ⟨2027, 6, 10⟩ = .offen ∧ ausschussHoeren true = .nichtGeregelt ∧ ausschussHoeren false = .besteht := by
  decide

/-- § 125a Abs 1 Satz 2: Höchstens zustehender Betrag je Monat in Cent. `voranschlaege`: die vorgelegten Beträge, der jüngste zuerst; `verlangt`: was er jetzt will.
    * @key p125a/abs1/satz2 -/
def hoechstensCent (voranschlaege : List Nat) (verlangt : Nat) : Nat := match voranschlaege with
  | [] => 0
  | v :: _ => min verlangt (v * 115 / 100)

/-- Voranschlag 2.000 Euro im Monat: bis 2.300 Euro ohne neuen Voranschlag. Mit einem neuen über 3.000 Euro bis 3.450 Euro. -/
theorem io_kostenvoranschlag_grenze : hoechstensCent [200000] 230000 = 230000 ∧ hoechstensCent [200000] 230001 = 230000 ∧ hoechstensCent [300000, 200000] 330000 = 330000 ∧ hoechstensCent [300000, 200000] 400000 = 345000 ∧ hoechstensCent [] 100000 = 0 := by
  decide

/-! ## Gläubigerschutzverbände (§ 127 Abs 1) -/

/-- § 127 Abs 1 Satz 2: Genügt der Antrag des Verbands? `regelbelohnung`: Er verlangt nur die Belohnung nach § 87a Abs 1 und 2. `mitBetrag`: Er nennt einen Betrag.
    * @key p127/abs1/satz2 -/
def antragGenuegt (regelbelohnung mitBetrag : Bool) : Bool := regelbelohnung || mitBetrag

/-- Die Regelbelohnung geht auch ohne Betrag. -/
theorem io_verband_begehren : antragGenuegt true false = true ∧ antragGenuegt false false = false ∧ antragGenuegt false true = true := by
  decide

end AustrianLawLean.IO.Entlohnungsverfahren
