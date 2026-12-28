import AustrianLawLean.KtnBStG.Totenbeschau

/-!
# Kärntner Bestattungsgesetz: Anzeigeort, Auskunft, Behandlungsbericht, Vergütung und Obduktion (K-BStG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz – K-BStG, LGBl. Nr. 61/1971 (Gesetzesnummer 10000046), Fassung vom 28. Dezember
2026, CC BY 4.0. Fassung: § 1 (`LKT12000274`), § 4 (`LKT12000277`), § 5 (`LKT12000278`), § 7 (`LKT40005372`), § 9
(`LKT40013035`; 26. Mai 2009 bis 31. Juli 2019 `LKT40005588`), § 11 (`LKT12000284`), § 12 (`LKT40005373`).

**§ 1:** „Jeder Todesfall ist unverzüglich dem Bürgermeister des Sterbeortes oder, wenn der Sterbeort nicht feststellbar
ist, dem Bürgermeister des Fundortes anzuzeigen. Derselben Anzeigepflicht unterliegen Totgeburten.“

**§ 4:** „Jedermann ist verpflichtet, dem Totenbeschauer die zur Durchführung der Totenbeschau und Klärung der
Todesursache erforderlichen Auskünfte zu erteilen. Zu diesen Auskünften gehört auch die Bekanntgabe des behandelnden
Arztes.“

**§ 5** (Auszug): „Der behandelnde Arzt ist verpflichtet, den angeforderten Behandlungsbericht unverzüglich auszustellen
und ihn dem Totenbeschauer nach Tunlichkeit bei der Durchführung der Totenbeschau, spätestens jedoch vor der Ausstellung
des Totenbeschauscheines zu übermitteln.“

**§ 7 Abs 2:** „Wenn der Verdacht besteht, daß der Tod durch fremdes Verschulden herbeigeführt oder mitverursacht worden
ist, hat der Totenbeschauer unverzüglich die Anzeige an die Staatsanwaltschaft, an das zuständige Bezirksgericht oder an
die örtlich zuständige Polizeiinspektion zu erstatten.“ Abs 3 (Auszug): „kann aber die Todesursache nicht einwandfrei
festgestellt werden, oder liegen andere Umstände vor, die eine verwaltungsbehördliche Anordnung der Obduktion der Leiche
für erforderlich erscheinen lassen, so hat der Totenbeschauer die Anzeige unverzüglich an die Bezirksverwaltungsbehörde
zu erstatten.“

**§ 9 Abs 2** Satz 4 (seit 1. August 2019): „Die Vergütung ist auf volle 10 Cent kaufmännisch zu runden.“

**§ 11 Abs 1** Satz 1 bis 3: „Obduktionen dürfen nur in Prosekturen (Obduktionsräumen) einer öffentlichen Krankenanstalt
durchgeführt werden, sofern nicht die Gemeinde über einen geeigneten Obduktionsraum verfügt. Sie dürfen nur von einem in
Österreich zur Ausübung des ärztlichen Berufes berechtigten Facharzt für Pathologie vorgenommen werden. Ist ein Facharzt
für Pathologie nicht erreichbar, dürfen Obduktionen von anderen in Österreich zur selbständigen Berufsausübung berechtigten
Ärzten vorgenommen werden.“

**§ 12:** „Wenn während einer Obduktion Feststellungen gemacht werden, die eine gerichtliche Obduktion geboten erscheinen
lassen, hat der Obduzent die Obduktion zu unterbrechen und unverzüglich die Anzeige an die Staatsanwaltschaft, an das
zuständige Bezirksgericht oder an die örtlich zuständige Polizeiinspektion zu erstatten.“

## Geltungsbeginn

§§ 1, 4, 5 und 11 gelten seit 1. Jänner 1972 (eine Fassung), §§ 7 und 12 in der verwendeten Fassung seit 2. April 2009,
§ 9 seit 1. August 2019; dessen Vorfassung (`LKT40005588`, ab 26. Mai 2009) ordnet noch keine Indexanpassung und keine
Rundung an. Jede Funktion sagt für Tage davor nichts (`none`).

## Lesarten

* § 1: ‚Sterbeort nicht feststellbar‘ ist Eingabe; maßgeblich ist sonst der Sterbeort.
* § 5: ‚nach Tunlichkeit bei der Totenbeschau‘ ist die Sollzeit, ‚spätestens vor der Ausstellung des Totenbeschauscheines‘
  die Grenze. Das Modell prüft die Grenze.
* § 9 Abs 2 Satz 4: ‚kaufmännisch‘ auf volle 10 Cent: ab 5 Cent Rest wird aufgerundet. Die Höhe selbst setzt die
  Landesregierung mit Verordnung fest (gutachterliche Angemessenheit, Index); das Modell rechnet nur die Rundung.
* § 11 Abs 1 Satz 3: Die anderen Ärzte dürfen nur, wenn kein Facharzt für Pathologie erreichbar ist.

## Rechtsprechung

Zu diesen Bestimmungen keine einschlägige Entscheidung gefunden: Wortsuche am 28. Dezember 2026 bei VwGH und LVwG nach
‚Kärntner Bestattungsgesetz‘: Die gefundenen Entscheidungen betreffen keine Regel dieses Moduls.

## Nicht modelliert

* § 7 Abs 1 (medizinische Ermittlungen), § 9 Abs 2 Satz 1 bis 3 im Übrigen (Verordnung, Indexreihe) und Abs 3 (Reisegebühren
  nach dem Kärntner Dienstrechtsgesetz 1994).
* § 11 Abs 3 Satz 2 und 3 (Entgelt des Rechtsträgers, Kostentragung durch den Träger der Bezirksverwaltungsbehörde)
  und Abs 5 (Mitteilung der Todesursache an den Totenbeschauer).

@nicht-modelliert 10000046/p7/t1/satz1: Überschrift, kein Regelungsgehalt
@nicht-modelliert 10000046/p7/abs1: medizinische Ermittlungen des Totenbeschauers, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p9/abs1: Anspruch auf Vergütung und Barauslagenersatz dem Grunde nach, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p9/abs3: Reisegebühren verweisen auf das Kärntner Dienstrechtsgesetz 1994
@nicht-modelliert 10000046/p11/t1/satz1: Überschrift, kein Regelungsgehalt
@nicht-modelliert 10000046/p11/abs5: Mitteilung der Todesursache an den Totenbeschauer, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p5/t1/satz1: Anforderung und Inhalt des Behandlungsberichts, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p9/abs2/satz1: Verordnung der Landesregierung über die Höhe der Vergütung, im ersten Quartal jedes Jahres neu festzusetzen; die Frist rechnet dieses Paket nicht
@nicht-modelliert 10000046/p9/abs2/satz2: Indexreihe der Anpassung, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p9/abs2/satz3: Ausgangsmonat der Indexzahl, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p11/abs3/satz2: Entgelt für die Einrichtungen des Rechtsträgers, in diesem Paket nicht modelliert
@nicht-modelliert 10000046/p11/abs3/satz3: Kostentragung durch den Träger der Bezirksverwaltungsbehörde, in diesem Paket nicht modelliert
-/

-- Modultabelle: §§ 1, 4, 5, 7, 9, 11, 12 K-BStG (Kärnten) | `rundung_zehn_cent_nah`, `facharzt_vorrang`, `anzeige_ort` (ausgewiesen)

namespace AustrianLawLean.KtnBStG.Anzeige

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der §§ 1, 4, 5 und 11. -/
def inKraft1972 : Datum := ⟨1972, 1, 1⟩

/-- Geltungsbeginn der Fassung der §§ 7 und 12. -/
def inKraft2009 : Datum := ⟨2009, 4, 2⟩

/-- Geltungsbeginn der Fassung des § 9. -/
def inKraft2019 : Datum := ⟨2019, 8, 1⟩

/-- Ergebnis nur für Tage ab `beginn`. -/
def ab {α : Type} (beginn stichtag : Datum) (f : α) : Option α :=
  if Datum.le beginn stichtag then some f else none

/-! ## § 1, § 4 und § 5 -/

/-- Welcher Bürgermeister die Anzeige erhält. -/
inductive Buergermeister where
  | sterbeort
  | fundort
  deriving DecidableEq, Repr

/-- § 1 Satz 1.
Ohne Stellenschlüssel: Die Gesetzesnummer trägt auch ein oberösterreichisches Gesetz, und die Schlüsselform kennt keine Landes-Dokumentnummer. -/
def anzeigeAn (stichtag : Datum) (sterbeortFeststellbar : Bool) : Option Buergermeister :=
  ab inKraft1972 stichtag (if sterbeortFeststellbar then .sterbeort else .fundort)

/-- § 4: Trifft die Auskunftspflicht? Sie trifft jedermann für die erforderlichen Auskünfte, einschließlich der Bekanntgabe
des behandelnden Arztes.
Ohne Stellenschlüssel: Die Gesetzesnummer trägt auch ein oberösterreichisches Gesetz, und die Schlüsselform kennt keine Landes-Dokumentnummer. -/
def auskunftZuErteilen (stichtag : Datum) (erforderlich behandelnderArzt : Bool) : Option Bool :=
  ab inKraft1972 stichtag (erforderlich || behandelnderArzt)

/-- § 5: Ist die Frist für den Behandlungsbericht gewahrt? `uebermittelt` und `scheinAusgestellt` sind Zeitpunkte auf
derselben Skala (etwa Minuten); `none`: der Totenbeschauschein ist noch nicht ausgestellt.
@key 10000046/p5/t1/satz2 -/
def berichtRechtzeitig (stichtag : Datum) (uebermittelt : Nat) (scheinAusgestellt : Option Nat) : Option Bool :=
  ab inKraft1972 stichtag <|
    match scheinAusgestellt with
    | none => true
    | some schein => decide (uebermittelt < schein)

/-! ## § 7: Anzeigen nach der Beschau -/

/-- Wohin der Totenbeschauer anzeigt. -/
inductive Empfaenger where
  /-- Staatsanwaltschaft, Bezirksgericht oder Polizeiinspektion. -/
  | strafverfolgung
  | bezirksverwaltungsbehoerde
  | keiner
  deriving DecidableEq, Repr

/-- § 7 Abs 2 und 3. `verdacht`: Verdacht fremden Verschuldens; `ursacheKlar`: die Todesursache ist einwandfrei festgestellt;
`andereUmstaende`: andere Umstände lassen eine verwaltungsbehördliche Obduktion erforderlich erscheinen.
@key 10000046/p7/abs2
@key 10000046/p7/abs3 -/
def anzeigeNachBeschau (stichtag : Datum) (verdacht ursacheKlar andereUmstaende : Bool) : Option Empfaenger :=
  ab inKraft2009 stichtag <|
    if verdacht then .strafverfolgung
    else if !ursacheKlar || andereUmstaende then .bezirksverwaltungsbehoerde
    else .keiner

/-! ## § 9: Vergütung -/

/-- § 9 Abs 2 Satz 4: kaufmännische Rundung auf volle 10 Cent. -/
def aufZehnCent (cent : Nat) : Nat := (cent + 5) / 10 * 10

/-- § 9 Abs 2: die Vergütung aus dem indexangepassten Betrag in Cent.
@key 10000046/p9/abs2/satz4 -/
def verguetungGerundet (stichtag : Datum) (indexierterBetragCent : Nat) : Option Nat :=
  ab inKraft2019 stichtag (aufZehnCent indexierterBetragCent)

/-- **Satz:** Die gerundete Vergütung ist ein Vielfaches von 10 Cent und weicht höchstens 5 Cent ab. -/
theorem rundung_zehn_cent_nah (c : Nat) :
    aufZehnCent c % 10 = 0 ∧ aufZehnCent c ≤ c + 5 ∧ c ≤ aufZehnCent c + 4 := by
  unfold aufZehnCent
  omega

example : aufZehnCent 12344 = 12340 ∧ aufZehnCent 12345 = 12350 := by decide

/-! ## § 11 und § 12: Obduktion -/

/-- § 11 Abs 1: Darf in diesem Raum und von dieser Person obduziert werden? `krankenanstaltRaum`: Prosektur oder
Obduktionsraum einer öffentlichen Krankenanstalt; `gemeindeHatRaum`: die Gemeinde verfügt über einen geeigneten
Obduktionsraum (dann kommt er in Betracht); `imGemeinderaum`: dort wird obduziert; `facharzt`: Facharzt für Pathologie;
`facharztErreichbar`; `selbststaendig`: zur selbstständigen Berufsausübung berechtigt.
@key 10000046/p11/abs1 -/
def obduktionZulaessig (stichtag : Datum) (krankenanstaltRaum gemeindeHatRaum imGemeinderaum facharzt facharztErreichbar
    selbststaendig : Bool) : Option Bool :=
  ab inKraft1972 stichtag <|
    (krankenanstaltRaum || (gemeindeHatRaum && imGemeinderaum)) &&
      (facharzt || (!facharztErreichbar && selbststaendig))

/-- **Satz:** Ist ein Facharzt für Pathologie erreichbar, darf niemand anderer obduzieren. -/
theorem facharzt_vorrang (kr gr im selbst : Bool) :
    obduktionZulaessig ⟨2026, 3, 1⟩ kr gr im false true selbst = some false := by
  cases kr <;> cases gr <;> cases im <;> cases selbst <;> decide

example : obduktionZulaessig ⟨2026, 3, 1⟩ true false false false true true = some false :=
  facharzt_vorrang true false false true

/-- § 11 Abs 2: Muss die Gemeinde Raum und Hilfskraft kostenlos bereitstellen? `sterbegemeindeHatRaum`;
`behoerdlichAngeordnet`: von der Verwaltungsbehörde angeordnet.
@key 10000046/p11/abs2 -/
def gemeindeStelltKostenlos (stichtag : Datum) (sterbegemeindeHatRaum behoerdlichAngeordnet : Bool) : Option Bool :=
  ab inKraft1972 stichtag (sterbegemeindeHatRaum && behoerdlichAngeordnet)

/-- § 11 Abs 3: Hat die Bezirksverwaltungsbehörde den Transport in die nächste Prosektur zu veranlassen?
@key 10000046/p11/abs3/satz1 -/
def transportDurchBehoerde (stichtag : Datum) (gemeindeHatRaum behoerdlichAngeordnet : Bool) : Option Bool :=
  ab inKraft1972 stichtag (behoerdlichAngeordnet && !gemeindeHatRaum)

/-- § 11 Abs 4: Ist die Niederschrift vollständig? Sie muss Identität, Befund und Todesursache ersichtlich machen
und vom Obduzenten unterfertigt sein.
@key 10000046/p11/abs4 -/
def niederschriftVollstaendig (stichtag : Datum) (identitaet befund todesursache unterfertigt : Bool) : Option Bool :=
  ab inKraft1972 stichtag (identitaet && befund && todesursache && unterfertigt)

/-- § 12: Ist die Obduktion zu unterbrechen und Anzeige an die Strafverfolgung zu erstatten? `gerichtlichGeboten`: die
Feststellungen lassen eine gerichtliche Obduktion geboten erscheinen.
@key 10000046/p12 -/
def unterbrechen (stichtag : Datum) (waehrendDerObduktion : Bool) (gerichtlichGeboten : Wertung) : Option Wertung :=
  ab inKraft2009 stichtag (Wertung.und (Wertung.ofBool waehrendDerObduktion) gerichtlichGeboten)

/-! ## Sätze und Beispiele -/

/-- **Satz (ausgewiesen):** Ohne feststellbaren Sterbeort zählt der Fundort. -/
theorem anzeige_ort : anzeigeAn ⟨2026, 3, 1⟩ false = some .fundort ∧ anzeigeAn ⟨2026, 3, 1⟩ true = some .sterbeort := by
  decide

example : auskunftZuErteilen ⟨2026, 3, 1⟩ false true = some true ∧ auskunftZuErteilen ⟨2026, 3, 1⟩ true false = some true ∧
    auskunftZuErteilen ⟨2026, 3, 1⟩ false false = some false := by decide
example : berichtRechtzeitig ⟨2026, 3, 1⟩ 10 (some 11) = some true ∧ berichtRechtzeitig ⟨2026, 3, 1⟩ 11 (some 11) = some false ∧
    berichtRechtzeitig ⟨2026, 3, 1⟩ 11 none = some true ∧ berichtRechtzeitig ⟨1971, 12, 31⟩ 1 none = none := by decide
example : anzeigeNachBeschau ⟨2026, 3, 1⟩ true true false = some .strafverfolgung ∧
    anzeigeNachBeschau ⟨2026, 3, 1⟩ false false false = some .bezirksverwaltungsbehoerde ∧
    anzeigeNachBeschau ⟨2026, 3, 1⟩ false true true = some .bezirksverwaltungsbehoerde ∧
    anzeigeNachBeschau ⟨2026, 3, 1⟩ false true false = some .keiner ∧
    anzeigeNachBeschau ⟨2009, 4, 1⟩ true true false = none := by decide
example : verguetungGerundet ⟨2019, 8, 1⟩ 5004 = some 5000 ∧ verguetungGerundet ⟨2019, 8, 1⟩ 5005 = some 5010 ∧
    verguetungGerundet ⟨2019, 7, 31⟩ 5004 = none := by decide
example : obduktionZulaessig ⟨2026, 3, 1⟩ true false false true true true = some true ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false true true true true true = some true ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false true false true true true = some false ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false true true true true = some false ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ true false false false false true = some true ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ true false false false false false = some false := by decide
example : unterbrechen ⟨2026, 3, 1⟩ true .ja = some .ja ∧ unterbrechen ⟨2026, 3, 1⟩ true .nein = some .nein ∧
    unterbrechen ⟨2026, 3, 1⟩ true .offen = some .offen ∧ unterbrechen ⟨2026, 3, 1⟩ false .ja = some .nein := by decide
example : gemeindeStelltKostenlos ⟨2026, 3, 1⟩ true true = some true ∧ gemeindeStelltKostenlos ⟨2026, 3, 1⟩ false true = some false ∧
    gemeindeStelltKostenlos ⟨2026, 3, 1⟩ true false = some false ∧ transportDurchBehoerde ⟨2026, 3, 1⟩ false true = some true ∧
    transportDurchBehoerde ⟨2026, 3, 1⟩ true true = some false ∧ transportDurchBehoerde ⟨2026, 3, 1⟩ false false = some false ∧
    niederschriftVollstaendig ⟨2026, 3, 1⟩ true true true true = some true ∧
    niederschriftVollstaendig ⟨2026, 3, 1⟩ false true true true = some false ∧
    niederschriftVollstaendig ⟨2026, 3, 1⟩ true false true true = some false ∧
    niederschriftVollstaendig ⟨2026, 3, 1⟩ true true false true = some false ∧
    niederschriftVollstaendig ⟨2026, 3, 1⟩ true true true false = some false := by decide

end AustrianLawLean.KtnBStG.Anzeige
