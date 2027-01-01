import AustrianLawLean.ASVG.Bescheid367
import AustrianLawLean.ASVG.Schiedskommissionen344
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Beamten-Kranken- und Unfallversicherung: Vertragspartner, Verfahren und Datenverarbeitung (§§ 128, 129, 159a bis 159g B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 128 (`NOR40211598`), § 129 (`NOR40154147`), § 159a (`NOR40203962`), § 159b (`NOR40211627`), § 159d (`NOR40027233`),
§ 159e (`NOR40211628`), § 159f (`NOR40123309`), § 159g (`NOR40161893`).

Für Ärztinnen, Apotheken und andere Vertragspartner gilt der Sechste Teil des ASVG, für das Verfahren der Siebente Teil, jeweils mit den hier
gerechneten Abweichungen. Bescheid und Klagefrist sind importiert (`ASVG.Bescheid367`, `ASGG.Sozialklage67`), die Kommissionen aus
`ASVG.Schiedskommissionen344`.

Zitate:
* **§ 128 Z 4:** „keine gesamtvertraglichen Honorarvereinbarungen auf regionaler Ebene nach § 342 Abs. 2b ASVG abgeschlossen werden dürfen.“
* **§ 129 Z 1:** „jedenfalls ein Bescheid zu erlassen ist;“
* **§ 129 Z 2:** „§ 414 Abs. 2 und 3 ASVG nicht anzuwenden ist.“
* **§ 159a Satz 1:** „als dies zur Erfüllung der ihr gesetzlich übertragenen Aufgaben eine wesentliche Voraussetzung ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

§ 129 am 1. Jänner 2027 beim OGH und VwGH abgefragt (0 Rechtssätze); die übrigen Paragraphen nicht abgefragt.

## Spannungen

### Die „sonstige Leistung“ in § 129 Z 1

**Art:** Unschärfe. **Wortlaut:** § 129 Z 1 spricht von einer „sonstigen Leistung aus der Unfallversicherung“ mit Ausnahme der Rehabilitation (§ 88 Z 1
lit b), ohne die Leistungen zu nennen, neben denen die anderen „sonstige“ sind. **Gelesen:** wie in § 367 Abs 1 ASVG die Leistungen außer
Unfallheilbehandlung, Körperersatzstücken und Versehrtengeld; für diese gilt § 367 ASVG, für die Rehabilitation ist der Bescheid ohne Verlangen
offen. **Gegenlesart:** Jede Unfallleistung außer der Rehabilitation; dann bekämen auch Heilbehandlung, Hilfsmittel und Versehrtengeld jedenfalls
einen Bescheid. **Rechtsprechung:** keine gefunden. **Modell:** die erste Lesart; in ihr bleibt die Rehabilitation auch bei Ablehnung und
Verlangen offen.

## Annahmen

1. § 128 Z 2 nennt ‚die‘ Kommissionen nach §§ 344 bis 346 ASVG; ob sie die Anstalt beteiligt, wird als Eingabe genommen.
2. Ob eine Angelegenheit Leistungssache ist, ist hier vorausgesetzt (`ASVG.Verfahrensarten354` ordnet sie nach dem ASVG).

## Nicht modelliert

* @nicht-modelliert p159f/t1: Sprachliche Gleichbehandlung; folgt daraus keine Rechtsfolge, die ein Ergebnis ändert.
* @nicht-modelliert p159g/t1: Nennt nur umgesetzte Richtlinien; für die Anwendung folgt daraus nichts Berechenbares.
* @nicht-modelliert p159g/z1: Wie `p159g/t1`.
* @nicht-modelliert p159g/z2: Wie `p159g/t1`.
* @nicht-modelliert p159g/z3: Wie `p159g/t1`.
* @nicht-modelliert p159d/abs3: Verordnungsermächtigung für das Verfahren der Übermittlung; eine Verordnung dazu ist nicht ausgewertet.
* @nicht-modelliert p159e/abs3/satz1: Wie oben, Verordnungsermächtigung.

## Mutationsprüfung

`tools/mutiere.py`: 31 von 31 gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128, 129, 159a bis 159g B-KUVG | `bkuvg_keine_regionale_honorarvereinbarung`, `bkuvg_unfallrente_immer_mit_bescheid`, `bkuvg_daten_nur_fuer_leistungen`

namespace AustrianLawLean.BKUVG.VertragspartnerVerfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Bescheid367 (Verlauf)
open AustrianLawLean.ASVG.Schiedskommissionen344 (Organ)

/-! ## Vertragspartner (§ 128) -/

/-- § 128 Z 1: Der Bundesärzteausschuss (§ 340 ASVG) berät auch grundsätzliche Fragen zwischen der Anstalt und den freiberuflichen Ärztinnen
    und Gruppenpraxen.
    @key p128/z1 -/
def bundesaerzteausschussBeraet (grundsaetzlicheFrage betrifftAnstaltUndAerzte : Bool) : Bool := grundsaetzlicheFrage && betrifftAnstaltUndAerzte

/-- § 128 Z 2: Sind die paritätische Schiedskommission, die Landesschiedskommission und die Bundesschiedskommission auch bei Beteiligung der
    Anstalt zuständig? Für ordentliche Gerichte sagt Z 2 nichts (`offen`).
    @key p128/t1/satz1
    @key p128/z2 -/
def kommissionAuchZustaendig (o : Organ) : Wertung :=
  match o with
  | .paritaetischeSchiedskommission | .landesschiedskommission | .bundesschiedskommission => ja
  | .ordentlichesGericht => offen

/-- § 128 Z 3: Den Primärversorgungsvertrag schließt die Anstalt selbst.
    @key p128/z3 -/
def primaerversorgungsvertragDurchDieAnstalt : Bool := true

/-- § 128 Z 4: Regionale gesamtvertragliche Honorarvereinbarungen nach § 342 Abs 2b ASVG sind unzulässig.
    @key p128/z4 -/
def regionaleHonorarvereinbarung : Wertung := nein

/-! ## Verfahren (§ 129) -/

/-- Die Leistungen der Unfallversicherung nach § 88. -/
inductive Leistung88 where
  | unfallheilbehandlung
  | rehabilitation
  | koerperersatzHilfsmittel
  | versehrtenrente
  | versehrtengeld
  | witwenbeihilfe
  | bestattungskosten
  | hinterbliebenenrente
  deriving DecidableEq, Repr

/-- § 129 Z 1 mit § 367 Abs 1 ASVG: Ist über den Antrag oder die amtswegige Feststellung ein Bescheid zu erlassen? (siehe Spannungen)
    @key p129/z1 -/
def bescheid129 (l : Leistung88) (v : Verlauf) : Wertung :=
  match l with
  | .unfallheilbehandlung | .koerperersatzHilfsmittel | .versehrtengeld => ASVG.Bescheid367.bescheid .unfallKleinleistung v
  | .rehabilitation => offen
  | .versehrtenrente | .witwenbeihilfe | .bestattungskosten | .hinterbliebenenrente => ja

/-- § 129 Z 2: Kein Laienrichtersenat nach § 414 Abs 2 und 3 ASVG am Bundesverwaltungsgericht.
    @key p129/z2 -/
def senat129 : Bool := false

/-- Klagefrist (§ 129 Satz 1 mit Siebentem Teil ASVG, § 67 Abs 2 ASGG): vier Wochen in Kranken- und Unfallversicherungssachen.
    @key p129/t1/satz1 -/
def klage129 (zustellung : ZPO.Fristberechnung125.Kalendertag) (aufgegeben : Datum) (belehrtBis : Option Datum) : Wertung :=
  ASGG.Sozialklage67.klageRechtzeitig zustellung .sonstige aufgegeben belehrtBis

/-! ## Datenverarbeitung (§§ 159a, 159b, 159d, 159e) -/

/-- § 159a Satz 1: Die Anstalt darf verarbeiten, soweit es für ihre gesetzlichen Aufgaben eine wesentliche Voraussetzung ist; andernfalls
    sagt § 159a nichts (`offen`, andere Rechtsgrundlagen sind nicht beurteilt). Satz 2: Dazu zählt die Übermittlung der Daten zu den
    Kostenbeiträgen nach § 27a KAKuG und zur Kammerzugehörigkeit (§ 45a AKG).
    @key p159a/t1/satz1
    @key p159a/t1/satz2 -/
def verarbeitungErlaubt (wesentlicheVoraussetzung spitalsbeitragOderKammerdaten : Bool) : Wertung :=
  if wesentlicheVoraussetzung || spitalsbeitragOderKammerdaten then ja else offen

/-- § 159b: Versicherungsnummer und Ordnungsbegriffe dürfen für Zwecke der Sozialversicherung und des Arbeitsmarktservice verwendet werden;
    für andere Zwecke sagt § 159b nichts.
    @key p159b/t1 -/
def nummerVerwendbar (zweckSozialversicherungOderAms : Bool) : Wertung := if zweckSozialversicherungOderAms then ja else offen

/-- § 159d Abs 1: Über wen übermittelt die Abgabenbehörde Name, Versicherungsnummer und Anschrift? Personen, für die Familienbeihilfe nach
    § 2 Abs 1 lit b, c oder f oder § 8 Abs 4 bis 7 FLAG besteht, und deren Anspruchsberechtigte.
    @key p159d/abs1/satz1
    @key p159d/abs1/z1
    @key p159d/abs1/z2 -/
def uebermittelt159d (beihilfeKind anspruchsberechtigtFuerEinSolches : Bool) : Bool := beihilfeKind || anspruchsberechtigtFuerEinSolches

/-- Wofür übermittelte Daten verwendet werden sollen. -/
inductive Verwendungszweck where
  | bestandVonLeistungen
  | umfangVonLeistungen
  | beitragspflicht
  | anderer
  deriving DecidableEq, Repr

/-- § 159d Abs 2: Verwendung nur zur Feststellung von Bestand und Umfang von Leistungen.
    @key p159d/abs2 -/
def verwendbar159d : Verwendungszweck → Bool
  | .bestandVonLeistungen | .umfangVonLeistungen => true
  | .beitragspflicht | .anderer => false

/-- § 159e Abs 1: Übermittlung an Anstalt und pensionsauszahlende Stellen zu Personen, die eine ausländische Rente (§ 22b Abs 1) beziehen oder
    bezogen haben und Anspruch auf Leistungen eines Krankenversicherungsträgers haben.
    @key p159e/abs1/satz1
    @key p159e/abs1/z1
    @key p159e/abs1/z2
    @key p159e/abs1/z3 -/
def uebermittelt159e (bezogAuslandsrente anspruchKv : Bool) : Bool := bezogAuslandsrente && anspruchKv

/-- § 159e Abs 2: Nur für Leistungen und Beitragspflichten; Abs 3 Satz 2: elektronisch über den Dachverband.
    @key p159e/abs2
    @key p159e/abs3/satz2 -/
def verwendbar159e : Verwendungszweck → Bool
  | .anderer => false
  | _ => true

/-- § 159e Abs 3 Satz 2: die Form der Übermittlung. -/
def elektronischUeberDachverband : Bool := true

/-! ## Sätze -/

/-- § 128 Z 4. -/
theorem bkuvg_keine_regionale_honorarvereinbarung : regionaleHonorarvereinbarung = nein ∧ primaerversorgungsvertragDurchDieAnstalt = true :=
  ⟨rfl, rfl⟩

/-- § 129 Z 1: Bei der Versehrtenrente kommt es auf den Verlauf nicht an, immer ein Bescheid; bei der Heilbehandlung nur auf Verlangen. -/
theorem bkuvg_unfallrente_immer_mit_bescheid (v : Verlauf) : bescheid129 .versehrtenrente v = ja ∧ bescheid129 .witwenbeihilfe v = ja ∧
    bescheid129 .bestattungskosten v = ja ∧ bescheid129 .hinterbliebenenrente v = ja ∧
    bescheid129 .unfallheilbehandlung ⟨false, true, false⟩ = nein := by
  exact ⟨rfl, rfl, rfl, rfl, by decide⟩

/-- § 159d Abs 2, § 159e Abs 2: Für Beitragspflichten nur die Daten zur ausländischen Rente, für anderes keine. -/
theorem bkuvg_daten_nur_fuer_leistungen : verwendbar159d .beitragspflicht = false ∧ verwendbar159e .beitragspflicht = true ∧
    verwendbar159d .anderer = false ∧ verwendbar159e .anderer = false := ⟨rfl, rfl, rfl, rfl⟩

/-! ## Beispiele -/

example : bundesaerzteausschussBeraet true true = true ∧ bundesaerzteausschussBeraet true false = false ∧
    bundesaerzteausschussBeraet false true = false ∧ kommissionAuchZustaendig .paritaetischeSchiedskommission = ja ∧
    kommissionAuchZustaendig .landesschiedskommission = ja ∧ kommissionAuchZustaendig .bundesschiedskommission = ja ∧
    kommissionAuchZustaendig .ordentlichesGericht = offen ∧ senat129 = false := by decide

example : bescheid129 .unfallheilbehandlung ⟨false, true, true⟩ = ja ∧ bescheid129 .koerperersatzHilfsmittel ⟨false, true, false⟩ = nein ∧
    bescheid129 .versehrtengeld ⟨true, false, false⟩ = ja ∧ bescheid129 .rehabilitation ⟨false, true, true⟩ = offen := by decide

/-- Zustellung Montag 4. Jänner 2027: vier Wochen enden Montag 1. Februar. -/
example : klage129 ⟨⟨2027, 1, 4⟩, by decide⟩ ⟨2027, 2, 1⟩ none = ja ∧ klage129 ⟨⟨2027, 1, 4⟩, by decide⟩ ⟨2027, 2, 2⟩ none = nein ∧
    klage129 ⟨⟨2027, 1, 4⟩, by decide⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 2, 2⟩) = ja := by decide +kernel

example : verarbeitungErlaubt true false = ja ∧ verarbeitungErlaubt false true = ja ∧ verarbeitungErlaubt false false = offen ∧
    nummerVerwendbar true = ja ∧ nummerVerwendbar false = offen ∧ uebermittelt159d true false = true ∧ uebermittelt159d false true = true ∧
    uebermittelt159d false false = false ∧ verwendbar159d .bestandVonLeistungen = true ∧
    verwendbar159d .umfangVonLeistungen = true ∧ uebermittelt159e true true = true ∧ uebermittelt159e true false = false ∧
    uebermittelt159e false true = false ∧ verwendbar159e .bestandVonLeistungen = true ∧ verwendbar159e .umfangVonLeistungen = true ∧
    elektronischUeberDachverband = true := by decide

end AustrianLawLean.BKUVG.VertragspartnerVerfahren
