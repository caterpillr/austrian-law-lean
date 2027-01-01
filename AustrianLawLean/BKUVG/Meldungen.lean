import AustrianLawLean.BKUVG.Zeitraum

/-!
# Beamten-Kranken- und Unfallversicherung: Träger, Meldungen, Auskunft und Sonderregeln (§§ 9 bis 17, 30a, 30b B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 9 (`NOR40211568`), § 10 (`NOR40211569`), § 11 (`NOR40269766`), § 12 (`NOR40211571`), § 12a (`NOR12095474`), § 13 (`NOR40243376`),
§ 14 (`NOR40211573`), § 15 (`NOR12095477`), § 15a (`NOR40172684`), § 16 (`NOR12095478`), § 17 (`NOR40211574`), § 30a (`NOR40243379`), § 30b (`NOR40211588`).

Zitate:
* **§ 9 Abs 1:** „Träger der Kranken- und Unfallversicherung nach diesem Bundesgesetz für das gesamte Bundesgebiet ist die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau mit dem Sitz in Wien.“
* **§ 11 Abs 1:** „Die Dienstgeber (§ 13) haben jeden von ihnen beschäftigten, in der Kranken- oder Unfallversicherung Versicherten vor Arbeitsantritt bei der Versicherungsanstalt anzumelden und binnen sieben Tagen nach dem Ende der Pflichtversicherung bei dieser abzumelden.“
* **§ 12 Abs 1 Satz 1:** „innerhalb von sieben Tagen der Versicherungsanstalt zu melden.“
* **§ 12 Abs 3 Satz 2:** „Die Meldung hat mittels elektronischer Datenfernübertragung bis Ende Februar des folgenden Kalenderjahres zu erfolgen.“
* **§ 15:** „Die Leistungsempfänger sind verpflichtet, jede Änderung in den für den Fortbestand ihrer Bezugsberechtigung maßgebenden Verhältnissen sowie jede Änderung ihres Wohnsitzes binnen zwei Wochen der Versicherungsanstalt zu melden.“
* **§ 17 Abs 1:** „längstens binnen 14 Tagen wahrheitsgemäß Auskunft zu erteilen.“
* **§ 17 Abs 3 Satz 1 und Abs 4:** „alle für die Versicherung bedeutsamen Änderungen binnen einer Woche zu melden.“
* **§ 30b:** „ist für die Beiträge in der Krankenversicherung für die im § 1 Abs. 1 Z 18, 29 und 30 genannten Pensionisten (Übergangsgeldbezieher) § 73 ASVG anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §11"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer. Die übrigen Paragraphen dieses Moduls nicht abgefragt.

## Spannungen

**Wortlautfragen (nicht entschieden):**
* § 30a Abs 1 zählt § 1 Abs 1 Z 17 bis 19, 21 bis 33 und 37 bis 39 sowie Abs 6 auf, die Überschrift des Abschnitts VI nennt Z 17 bis 19, 21 bis 30, 31 bis 33 und 37 bis 39. Das Modell folgt dem Text des Paragraphen.

## Befunde

* **Anmelden vor Arbeitsantritt, Abmelden binnen sieben Tagen (`bkuvg_dienstgeber_fristen`).**
* **Wer selbst versichert ist oder sich weiterversichert, meldet Änderungen binnen einer Woche, andere binnen zwei Wochen (`bkuvg_eigene_meldefristen`).**

## Annahmen

* „Binnen n Tagen“ oder Wochen: der Tag des Ereignisses zählt nicht mit; bei einem freien Fristende bleibt die Rechtzeitigkeit zwischen dem rechnerischen und dem nächsten Werktag offen.
* Die Anmeldung „vor Arbeitsantritt“ ist rechtzeitig, wenn sie spätestens am Tag des Antritts erstattet wird; ob sie an diesem Tag vor dem Antritt war, ist Eingabe (`amAntrittstagVorher`).
* Welche Änderungen maßgebend oder bedeutsam sind, ist Eingabe.

## Nicht modelliert

* Die Satzungsbestimmung nach § 11 Abs 4 (fallweise Beschäftigte): Eingabe.
* Die Bestimmungen des ASVG, die § 30a für anwendbar erklärt (§§ 10, 11, 33, 53, 57, 58, 59, 63, 64 bis 66, 67, 70, 78, 79, 82): nur die Liste; ihr Inhalt steht in den ASVG-Modulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 17, 30a, 30b B-KUVG (Versicherungsanstalt, Meldefristen der Dienstgeber und Versicherten, Dienstgeber, ASVG-Verweise) | `bkuvg_dienstgeber_fristen`, `bkuvg_eigene_meldefristen`, `bkuvg_dienstgeber`, `bkuvg_asvg_anwendung`

namespace AustrianLawLean.BKUVG.Meldungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.BKUVG.Pflichtversicherung
open AustrianLawLean.BKUVG.Zeitraum

/-! ## Die Versicherungsanstalt (§§ 9, 10) -/

/-- § 9 Abs 1: Träger für das ganze Bundesgebiet.
    @key p9/abs1
    @nicht-modelliert p9/abs2: Zugehörigkeit zum Dachverband, ohne Rechtsfolge für Versicherte
    @nicht-modelliert p9/abs3: Berechtigung, Einrichtungen zu errichten und zu betreiben
    @nicht-modelliert p10/abs1/satz1: Rechtsstellung der Anstalt
    @nicht-modelliert p10/abs1/satz2: Wappen
    @key p10/abs2 -/
def traeger : String := "Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau (Sitz Wien)"

/-! ## Meldungen der Dienstgeber (§§ 11, 12) -/

/-- § 11 Abs 1: Anmeldung vor Arbeitsantritt.
    @key p11/abs1 -/
def anmeldungRechtzeitig (antritt anmeldung : Datum) (amAntrittstagVorher : Bool) : Bool :=
  anmeldung.lt antritt || (anmeldung == antritt && amAntrittstagVorher)

/-- § 11 Abs 1: Abmeldung binnen sieben Tagen nach dem Ende der Pflichtversicherung.
    @key p11/abs1 -/
def abmeldungRechtzeitig (ende abmeldung : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (ende.plusTage 7) abmeldung

/-- § 11 Abs 2: Zwei Schritte bei den Dienstgebern der Z 25 bis 37. Schritt 1 vor Arbeitsantritt, Schritt 2 mit der Beitragsgrundlagenmeldung des Aufnahmemonats.
    @key p11/abs2/satz1 @key p11/abs2/z1 @key p11/abs2/z2 -/
def zweiSchritte (nr : Nr) : Bool := ([.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z34c, .z 35, .z 36, .z 37, .z 29, .z 30] : List Nr).contains nr

/-- § 11 Abs 3: Ohne elektronische Anmeldung ist sie binnen sieben Tagen ab Beginn der Pflichtversicherung elektronisch nachzuholen.
    @key p11/abs3 -/
def nachholfristEnde (beginn : Datum) : Datum := beginn.plusTage 7

/-- § 11 Abs 4: Bei fallweise Beschäftigten (weniger als eine Woche, unregelmäßig tageweise) kann die Satzung die Frist erst mit dem Ersten des Folgemonats beginnen lassen.
    @key p11/abs4 -/
def fristbeginnFallweise (satzung : Bool) (beschaeftigungstag : Datum) : Datum :=
  if satzung then (monatsletzter beschaeftigungstag).folgetag else beschaeftigungstag

/-- § 11 Abs 5: Lehrlinge und freie Dienstnehmer folgen den Meldebestimmungen der Dienstnehmer.
    @key p11/abs5 -/
def meldetWieDienstnehmer (nr : Nr) : Bool := nr == .z 38 || nr == .abs6

/-- § 12 Abs 1: Änderungen binnen sieben Tagen; der Wechsel des Abfertigungssystems ist jedenfalls zu melden.
    @key p12/abs1/satz1 @key p12/abs1/satz2 -/
def aenderungZuMelden (bedeutsam abfertigungswechsel vonAbs2Umfasst : Bool) : Bool := abfertigungswechsel || (bedeutsam && !vonAbs2Umfasst)

/-- § 12 Abs 1: Frist von sieben Tagen. -/
def aenderungsmeldungRechtzeitig (aenderung meldung : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (aenderung.plusTage 7) meldung

/-- § 12 Abs 3: Adresse der Arbeitsstätte (Stand 31. Dezember oder letzter Beschäftigungstag) bis Ende Februar des Folgejahres.
    @key p12/abs3/satz1 @key p12/abs3/satz2 
    @nicht-modelliert p12/abs2/satz1: monatliche Beitragsgrundlagenmeldung, Inhalt ohne eigene Rechnung
    @nicht-modelliert p12/abs2/satz2: Frist ist das Ende der Einzahlungsfrist nach § 23 (Fälligkeit im Modul der Krankenversicherungsbeiträge)
    @nicht-modelliert p12a/t1: Befragung der Kammerzugehörigen 1996, abgelaufen -/
def arbeitsstaettenmeldungEnde (jahr : Nat) : Datum := ⟨jahr + 1, 2, Datum.tageImMonat (jahr + 1) 2⟩

/-- § 12 Abs 4: Für die Dienstgeber der Z 25 bis 37 (auch ihre Lehrlinge und freien Dienstnehmer) gilt § 34 ASVG statt der Abs 1 bis 3.
    @key p12/abs4/satz1 @key p12/abs4/satz2 -/
def meldungNachAsvg (zifferDienstgeber : Nat) : Bool := decide (25 ≤ zifferDienstgeber) && decide (zifferDienstgeber ≤ 37)

/-! ## Wer Dienstgeber ist (§ 13) -/

/-- Der Dienstgeber nach § 13 Abs 1. -/
inductive Dienstgeber where
  /-- Die anstellende Körperschaft. -/
  | anstellendeKoerperschaft
  /-- Die Einrichtung, die den Dienstvertrag geschlossen hat. -/
  | vertragsEinrichtung
  /-- Die Österreichische Salinen Aktiengesellschaft. -/
  | salinen
  /-- Wer den Betrieb auf eigene Rechnung führt. -/
  | betriebsinhaber
  /-- Der Bund. -/
  | bund
  /-- Die pensionsgewährende Körperschaft oder Einrichtung. -/
  | pensionsEinrichtung
  /-- Der pensionsauszahlende Versicherungsträger. -/
  | versicherungstraeger
  /-- Die Universität. -/
  | universitaet
  /-- GeoSphere Austria. -/
  | geosphere
  /-- § 13 Abs 1 nennt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 13 Abs 1.
    @key p13/abs1/satz1 @key p13/abs1/z1 @key p13/abs1/z2 @key p13/abs1/z2a @key p13/abs1/z3 @key p13/abs1/z4 @key p13/abs1/z5
    @key p13/abs1/z6 @key p13/abs1/z7 @key p13/abs1/z8 -/
def dienstgeber (nr : Nr) : Dienstgeber :=
  if nr == .z 1 || nr == .z 17 then .anstellendeKoerperschaft
  else if ([.z 2, .z 4, .z 5, .z 22] : List Nr).contains nr then .vertragsEinrichtung
  else if nr == .z14a then .salinen
  else if ([.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37, .z 38, .abs6] : List Nr).contains nr then .betriebsinhaber
  else if nr == .z 3 then .bund
  else if ([.z 7, .z 12, .z14b, .z34c, .z 36] : List Nr).contains nr then .pensionsEinrichtung
  else if ([.z 18, .z 29, .z 30] : List Nr).contains nr then .versicherungstraeger
  else if nr == .z 19 || nr == .z 21 then .universitaet
  else if nr == .z 39 then .geosphere
  else .nichtGeregelt

/-- § 13 Abs 2: Wer die Dienstgeberpflichten bei Funktionen erfüllt. -/
inductive Pflichtenstelle where
  /-- Bund oder Land (Nationalrat, Bundesrat, Landtag, Landesregierung, Landesschulrat, Regierung, Verfassungsgerichtshof, Vollzugskommission). -/
  | bundOderLand
  /-- Die Gemeinde. -/
  | gemeinde
  /-- Die Dienststelle für Bewährungshilfe oder private Vereinigung. -/
  | bewaehrungshilfe
  /-- Das Unterrichtsministerium. -/
  | unterrichtsministerium
  /-- § 13 Abs 2 nennt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 13 Abs 2.
    @key p13/abs2/satz1 @key p13/abs2/z1 @key p13/abs2/z2 @key p13/abs2/z3 @key p13/abs2/z4 
    @nicht-modelliert p13/abs3: bei den genannten Zuschlägen hat die ausgegliederte Einrichtung die Pflichten; Eingabe ist ohne Rechnung -/
def pflichtenstelle (nr : Nr) (gemeindevertretung : Bool) : Pflichtenstelle :=
  if ([.z 8, .z 9, .z 11, .z 15, .z 16] : List Nr).contains nr then .bundOderLand
  else if nr == .z 10 then (if gemeindevertretung then .gemeinde else .bundOderLand)
  else if nr == .z 13 then .bewaehrungshilfe
  else if nr == .z 23 then .unterrichtsministerium
  else .nichtGeregelt

/-! ## Leistungsempfänger, Formen, Auskunft (§§ 14 bis 17) -/

/-- § 14: Was die Dienstgeber (bei Pensionen die auszahlenden Stellen) unverzüglich bekanntgeben müssen: Beginn und Ende der Pensionistenversicherung und Rentenumstände.
    @key p14/abs1 @key p14/abs2 -/
def unverzueglichZuMelden (nr : Nr) (rentenumstaende : Bool) : Bool :=
  ([.z 7, .z 12, .z14b, .z 18, .z 29, .z 30, .z34c, .z 36] : List Nr).contains nr || rentenumstaende

/-- § 15: Leistungsempfänger melden jede Änderung in den maßgebenden Verhältnissen und jeden Wohnsitzwechsel binnen zwei Wochen.
    @key p15/t1 -/
def leistungsempfaengerRechtzeitig (aenderung meldung : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (aenderung.plusTage 14) meldung

/-- Was die Meldung nach §§ 11 und 12 ausweist. -/
structure Meldung where
  /-- Elektronisch erstattet. -/
  elektronisch : Bool
  /-- Alle wesentlichen Angaben enthalten. -/
  vollstaendig : Bool
  /-- Nachweisbar unverschuldeter Ausfall wesentlicher Teile der Datenfernübertragung. -/
  ausfall : Bool

/-- § 15a Abs 1 und 3: Ordnungsgemäß erstattet?
    @key p15a/abs1/satz1 @key p15a/abs1/satz2 @key p15a/abs3 @key p15a/abs2 -/
def ordnungsgemaess (m : Meldung) : Bool := m.vollstaendig && (m.elektronisch || m.ausfall)

/-- § 16 Satz 1: Auskunft des Dienstgebers auf Anfrage binnen zwei Wochen.
    @key p16/t1/satz1 @nicht-modelliert p16/t1/satz2: Ermächtigung der Anstalt, Dienstgebern Auskünfte zu geben -/
def dienstgeberauskunftRechtzeitig (anfrage auskunft : Datum) : Wertung := rechtzeitigMitOderOhneVerschiebung (anfrage.plusTage 14) auskunft

/-- Wer eine eigene Auskunfts- oder Meldepflicht hat (§ 17). -/
inductive Pflichtiger where
  /-- Versicherte und Leistungsempfänger: Auskunft binnen 14 Tagen (Abs 1). -/
  | versicherter
  /-- Selbstversicherte nach § 7a: Änderungen binnen einer Woche (Abs 3). -/
  | selbstversicherter
  /-- Weiterversicherte nach § 7b: Änderungen binnen einer Woche (Abs 4). -/
  | weiterversicherter
  deriving DecidableEq, Repr

/-- § 17 Abs 1, 3 und 4: Frist in Tagen.
    @key p17/abs1 @key p17/abs3/satz1 @key p17/abs4 -/
def fristTage : Pflichtiger → Nat
  | .versicherter => 14
  | .selbstversicherter | .weiterversicherter => 7

/-- § 17: Rechtzeitig? -/
def auskunftRechtzeitig (p : Pflichtiger) (ereignis meldung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (ereignis.plusTage (fristTage p)) meldung

/-- § 17 Abs 2 und 3 Satz 2: Auskunft über den Zusatzbeitrag für Angehörige; Meldungen Selbstversicherter wirken auch in der Pensionsversicherung.
    @key p17/abs2 @key p17/abs3/satz2 -/
def wirktFuerPv (p : Pflichtiger) : Bool := p == .selbstversicherter

/-! ## Sonderregeln für Vertragsbedienstete und andere (§§ 30a, 30b) -/

/-- § 30a Abs 1: Für diese Personen gelten die dort aufgezählten Bestimmungen des ASVG (§§ 10 Abs 7, 11 Abs 2, 33 Abs 1 zweiter Satz, 53, 57, 58 Abs 1, 4 und 6, 59 Abs 1, 63, 63a,
    64 bis 66, 70 Abs 2 bis 4, 78 Abs 1 und 3 je zweiter Satz, 79 Abs 2, 82) neben dem Ersten Teil.
    @key p30a/abs1 -/
def asvgAnzuwenden (nr : Nr) : Bool :=
  ([.z 17, .z 18, .z 19, .z 21, .z 22, .z 23, .z 24, .z 25, .z 26, .z 27, .z 28, .z 29, .z 30, .z 31, .z 32, .z 33, .z 37, .z 38, .z 39, .abs6] : List Nr).contains nr

/-- § 30a Abs 1a: Bei diesen Verhältnissen tritt in § 41a ASVG die BVAEB an die Stelle der Gesundheitskasse.
    @key p30a/abs1a/satz1 @key p30a/abs1a/satz2 -/
def bvaebStattOegk (nr : Nr) (lehreOderAbs6UnterDiesen : Bool) : Bool :=
  ([.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37] : List Nr).contains nr || ((nr == .z 38 || nr == .abs6) && lehreOderAbs6UnterDiesen)

/-- § 30a Abs 2: Haftung nach §§ 67 und 67a ff ASVG und Abschnitt VIII gilt für diese.
    @key p30a/abs2/satz1 @key p30a/abs2/satz2 -/
def haftungAsvg (nr : Nr) (lehreOderAbs6UnterDiesen : Bool) : Bool :=
  ([.z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z 37] : List Nr).contains nr || ((nr == .z 38 || nr == .abs6) && lehreOderAbs6UnterDiesen)

/-- § 30b: Beiträge der Pensionisten und Übergangsgeldbezieher der Z 18, 29 und 30 nach § 73 ASVG.
    @key p30b/t1 -/
def beitragNachPar73 (nr : Nr) : Bool := nr == .z 18 || nr == .z 29 || nr == .z 30

/-! ## Beispiele -/

/-- Befund: Anmeldung vor Antritt, Abmeldung binnen sieben Tagen; der 11. Jänner 2027 ist ein Montag. -/
theorem bkuvg_dienstgeber_fristen :
    anmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ false = true ∧ anmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true = true ∧
    anmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ false = false ∧ anmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ true = false ∧
    abmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = ja ∧ abmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = nein ∧
    abmeldungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 11⟩ = offen ∧ nachholfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 11⟩ ∧
    fristbeginnFallweise true ⟨2027, 1, 20⟩ = ⟨2027, 2, 1⟩ ∧ fristbeginnFallweise false ⟨2027, 1, 20⟩ = ⟨2027, 1, 20⟩ ∧
    arbeitsstaettenmeldungEnde 2027 = ⟨2028, 2, 29⟩ ∧ arbeitsstaettenmeldungEnde 2026 = ⟨2027, 2, 28⟩ ∧
    aenderungsmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = ja ∧ aenderungsmeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = nein ∧
    dienstgeberauskunftRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = ja ∧ dienstgeberauskunftRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = nein := by
  decide +kernel

/-- Befund: Selbst- und Weiterversicherte haben eine Woche, sonst zwei Wochen. -/
theorem bkuvg_eigene_meldefristen :
    auskunftRechtzeitig .versicherter ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = ja ∧ auskunftRechtzeitig .versicherter ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = nein ∧
    auskunftRechtzeitig .selbstversicherter ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ = ja ∧ auskunftRechtzeitig .selbstversicherter ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = nein ∧
    auskunftRechtzeitig .weiterversicherter ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ = nein ∧ leistungsempfaengerRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = ja ∧
    leistungsempfaengerRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = nein ∧ wirktFuerPv .selbstversicherter = true ∧ wirktFuerPv .weiterversicherter = false := by
  decide +kernel

/-- Befund: Dienstgeber und Pflichtenstelle je Gruppe. -/
theorem bkuvg_dienstgeber :
    dienstgeber (.z 1) = .anstellendeKoerperschaft ∧ dienstgeber (.z 17) = .anstellendeKoerperschaft ∧ dienstgeber (.z 5) = .vertragsEinrichtung ∧
    dienstgeber .z14a = .salinen ∧ dienstgeber (.z 25) = .betriebsinhaber ∧ dienstgeber (.z 3) = .bund ∧ dienstgeber (.z 7) = .pensionsEinrichtung ∧
    dienstgeber (.z 18) = .versicherungstraeger ∧ dienstgeber (.z 21) = .universitaet ∧ dienstgeber (.z 39) = .geosphere ∧
    dienstgeber (.z 8) = .nichtGeregelt ∧ pflichtenstelle (.z 8) false = .bundOderLand ∧ pflichtenstelle (.z 10) true = .gemeinde ∧
    pflichtenstelle (.z 10) false = .bundOderLand ∧ pflichtenstelle (.z 13) false = .bewaehrungshilfe ∧
    pflichtenstelle (.z 23) false = .unterrichtsministerium ∧ pflichtenstelle (.z 1) false = .nichtGeregelt := by
  decide

/-- Beispiele zu den Meldungen. -/
theorem bkuvg_meldungen_formen :
    zweiSchritte (.z 25) = true ∧ zweiSchritte (.z 1) = false ∧ meldetWieDienstnehmer (.z 38) = true ∧ meldetWieDienstnehmer .abs6 = true ∧
    meldetWieDienstnehmer (.z 1) = false ∧ aenderungZuMelden false true false = true ∧ aenderungZuMelden true false false = true ∧
    aenderungZuMelden true false true = false ∧ aenderungZuMelden false false false = false ∧ meldungNachAsvg 25 = true ∧ meldungNachAsvg 37 = true ∧
    meldungNachAsvg 24 = false ∧ meldungNachAsvg 38 = false ∧ unverzueglichZuMelden (.z 7) false = true ∧ unverzueglichZuMelden (.z 1) false = false ∧ unverzueglichZuMelden (.z 1) true = true ∧
    ordnungsgemaess ⟨true, true, false⟩ = true ∧ ordnungsgemaess ⟨false, true, true⟩ = true ∧ ordnungsgemaess ⟨false, true, false⟩ = false ∧
    ordnungsgemaess ⟨true, false, false⟩ = false := by decide

/-- Befund: Welche Gruppen dem ASVG folgen. -/
theorem bkuvg_asvg_anwendung :
    asvgAnzuwenden (.z 17) = true ∧ asvgAnzuwenden (.z 1) = false ∧ asvgAnzuwenden (.z 20) = false ∧ asvgAnzuwenden .abs6 = true ∧
    bvaebStattOegk (.z 25) false = true ∧ bvaebStattOegk .abs6 true = true ∧ bvaebStattOegk .abs6 false = false ∧
    bvaebStattOegk (.z 17) true = false ∧ haftungAsvg (.z 37) false = true ∧ haftungAsvg .z34ab false = false ∧ haftungAsvg (.z 38) true = true ∧
    beitragNachPar73 (.z 18) = true ∧ beitragNachPar73 (.z 29) = true ∧ beitragNachPar73 (.z 7) = false := by decide

/-- Tabelle je Ziffer: Dienstgeber und Pflichtenstelle. -/
theorem bkuvg_tabelle_dienstgeber :
    musterNr.map dienstgeber =
      [AustrianLawLean.BKUVG.Meldungen.Dienstgeber.anstellendeKoerperschaft, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.vertragsEinrichtung,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.bund, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.vertragsEinrichtung,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.vertragsEinrichtung, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.pensionsEinrichtung, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.pensionsEinrichtung,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.anstellendeKoerperschaft, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.versicherungstraeger,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.universitaet, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.universitaet, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.vertragsEinrichtung,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.versicherungstraeger, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.versicherungstraeger,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.pensionsEinrichtung,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.geosphere, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.salinen,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.pensionsEinrichtung, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber,
      AustrianLawLean.BKUVG.Meldungen.Dienstgeber.pensionsEinrichtung, AustrianLawLean.BKUVG.Meldungen.Dienstgeber.betriebsinhaber] ∧
    musterNr.map (pflichtenstelle · false) =
      [AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bewaehrungshilfe, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.unterrichtsministerium, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt] ∧
    musterNr.map (pflichtenstelle · true) =
      [AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.gemeinde,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bewaehrungshilfe, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.bundOderLand,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.unterrichtsministerium, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt,
      AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt, AustrianLawLean.BKUVG.Meldungen.Pflichtenstelle.nichtGeregelt] := by decide

/-- Tabelle der Ziffernkreise der Meldungen und der ASVG-Anwendung. -/
theorem bkuvg_tabelle_asvg :
    musterNr.filter asvgAnzuwenden =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 17, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 18,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 19, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 21,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 22, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 23,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 24, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 38,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 39, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.abs6] ∧
    musterNr.filter zweiSchritte =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 36, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34c] ∧
    musterNr.filter (bvaebStattOegk · false) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab] ∧
    musterNr.filter (bvaebStattOegk · true) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 38,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.abs6] ∧
    musterNr.filter (haftungAsvg · false) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37] ∧
    musterNr.filter (haftungAsvg · true) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 38, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.abs6] ∧
    musterNr.filter (unverzueglichZuMelden · false) =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 7, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 12,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 18, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 36,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z14b, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34c] ∧
    musterNr.filter beitragNachPar73 =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 18, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30] := by decide

end AustrianLawLean.BKUVG.Meldungen
