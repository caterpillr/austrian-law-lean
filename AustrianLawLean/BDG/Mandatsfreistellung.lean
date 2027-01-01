import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Politische Mandate, Wahlwerbung und Außerdienststellung (§§ 17 bis 19 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 17 (`NOR40220036`), § 18 (`NOR12110119`), § 19 (`NOR40250334`). Eine kundgemachte
künftige Fassung gibt es nicht.

Personenkreis: Beamtinnen und Beamte des Bundes (§ 1). Vertragsbedienstete, Landes- und Gemeindebeamte und Richter
fallen nicht darunter.

Zitate:
* **§ 17 Abs 1 Satz 1 BDG:** „Soweit im § 19 Abs. 1 Z 1 nicht anderes bestimmt ist, ist dem Beamten, der Mitglied des
  Nationalrates, des Bundesrates oder eines Landtages ist, die zur Ausübung seines Mandates erforderliche
  Dienstfreistellung in dem von ihm beantragten prozentuellen Ausmaß der regelmäßigen Wochendienstzeit unter
  anteiliger Kürzung seiner Bezüge zu gewähren.“
* **§ 17 Abs 3 BDG:** „ist jedoch abweichend von Abs. 1 für die Dauer der Mandatsausübung unter Entfall der Bezüge außer
  Dienst zu stellen, wenn er dies beantragt.“
* **§ 17 Abs 4 Schlussteil Satz 4 BDG:** „Verweigert ein Beamter nach Z 1 seine Zustimmung für die Zuweisung eines seiner
  bisherigen Verwendung möglichst gleichwertigen Arbeitsplatzes, so ist er mit Ablauf der zweimonatigen Frist unter
  Entfall der Bezüge außer Dienst zu stellen.“
* **§ 18 BDG:** „Dem Beamten, der sich um das Amt des Bundespräsidenten oder um ein Mandat im Nationalrat, im
  Europäischen Parlament oder in einem Landtag bewirbt, ist ab der Einbringung des Wahlvorschlages bei der zuständigen
  Wahlbehörde bis zur Bekanntgabe des amtlichen Wahlergebnisses die erforderliche freie Zeit zu gewähren.“
* **§ 19 Abs 2 BDG:** „Abweichend vom Abs. 1 Z 2 lit. a können Universitätslehrer eine Tätigkeit in Forschung und Lehre
  und die Prüfungstätigkeit auch während der Zugehörigkeit zum Europäischen Parlament fortsetzen. Die Dienstbezüge für
  diese Tätigkeiten dürfen jedoch in Summe 25% der Bezüge eines Universitätslehrers nicht übersteigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 17 wurde die Trefferliste (VwGH, 9 Treffer) gesehen, zu §§ 18 und 19 nicht abgefragt. Keine Aussage der
Rechtsprechung ändert eine Funktion.

**Wortlautfragen**
* § 17 Abs 4 Z 1 lit b verweist auf die Unzulässigkeit „in einer sonstigen Verwendung auf Grund der Feststellung des
  Unvereinbarkeitsausschusses“; ob eine solche Feststellung vorliegt, ist Eingabe.

## Befunde

* **Mandat oder Außerdienststellung (`bdg_dienststellung_beispiele`):** Wer Mitglied von Nationalrat, Bundesrat oder Landtag
  ist, bekommt die beantragte Dienstfreistellung bei anteilig gekürzten Bezügen, auf Antrag die Außerdienststellung;
  wer Klubobmann im Nationalrat oder Mitglied der Landesregierung ist, ist kraft Gesetzes außer Dienst.

**Annahmen:** Die Fristen der §§ 17 und 18 zählen kalendermäßig. „Bis zur Bekanntgabe des amtlichen Wahlergebnisses“
schließt den Tag der Bekanntgabe ein.

## Nicht modelliert

@nicht-modelliert p17/abs1/satz2: Dienstplanerleichterungen sind nach dienstlichem Interesse zu gewähren; ein bestimmter Anspruch folgt nicht
@nicht-modelliert p17/abs2/satz3: Über- und Unterschreitungen im Durchrechnungszeitraum sind zulässig; das Ausmaß ist offen
@nicht-modelliert p17/abs2/satz5: die Stellungnahme der Kommission nach Art 59b B-VG ändert keine Rechte
@nicht-modelliert p17/abs4/s1/satz2: Trachten nach Teilbeschäftigung im gewählten Umfang begründet keinen Anspruch
@nicht-modelliert p17/abs5/satz2: Stellungnahme der Kommission ist Verfahren

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18, 19 BDG (Dienstfreistellung für Mandatare, Wahlwerbung, Außerdienststellung) | `bdg_dienststellung_beispiele`, `bdg_zuweisung_beispiele`, `bdg_freie_zeit_beispiele`, `bdg_europaparlament_beispiele`

namespace AustrianLawLean.BDG.Mandatsfreistellung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Die Funktionen (§§ 17, 19 BDG) -/

/-- Die politische Funktion, um die es geht. -/
inductive Funktion where
  /-- Bundespräsident. -/
  | bundespraesident
  /-- Mitglied der Bundesregierung. -/
  | bundesregierung
  /-- Staatssekretär. -/
  | staatssekretaer
  /-- Präsident des Rechnungshofes. -/
  | praesidentRechnungshof
  /-- Präsident des Nationalrates. -/
  | praesidentNationalrat
  /-- Obmann eines Klubs des Nationalrates. -/
  | klubobmann
  /-- Mitglied der Volksanwaltschaft. -/
  | volksanwalt
  /-- Mitglied einer Landesregierung. -/
  | landesregierung
  /-- Landesvolksanwalt. -/
  | landesvolksanwalt
  /-- Landesrechnungshofdirektor. -/
  | landesrechnungshof
  /-- Mitglied des Europäischen Parlaments. -/
  | europaparlament
  /-- Mitglied der Kommission (Wortlaut: „Kommission der Europäischen Gemeinschaften“). -/
  | euKommission
  /-- Mitglied des Nationalrates. -/
  | nationalrat
  /-- Mitglied des Bundesrates. -/
  | bundesrat
  /-- Mitglied eines Landtages. -/
  | landtag
  deriving DecidableEq, Repr

/-- § 19 Abs 1: Ist der Beamte für die Dauer der Funktion kraft Gesetzes unter Entfall der Bezüge außer Dienst? Ja für die
    Funktionen der Z 1 und 2, nicht für die bloßen Mandate des § 17.

    @key p19/abs1/satz1, p19/abs1/z1, p19/abs1/z2/lita, p19/abs1/z2/litb, p19/abs1/s1 -/
def ausserDienstKraftGesetzes : Funktion → Bool
  | .nationalrat | .bundesrat | .landtag => false
  | _ => true

/-- Die dienstrechtliche Stellung während der Funktion. -/
inductive Stellung where
  /-- Außer Dienst unter Entfall der Bezüge. -/
  | ausserDienst
  /-- Dienstfreistellung in diesem Prozentsatz der Wochendienstzeit mit anteiliger Bezugskürzung. -/
  | freigestellt (prozent : Nat)
  deriving DecidableEq, Repr

/-- §§ 17 Abs 1 und 3, 19 Abs 1: Die Stellung während der Funktion. Mandatare bekommen die beantragte Dienstfreistellung;
    stellen sie den Antrag auf Außerdienststellung, sind sie außer Dienst. Die übrigen Funktionen des § 19 Abs 1 führen
    immer außer Dienst.

    @key p17/abs1/satz1, p17/abs3 -/
def dienststellung (f : Funktion) (beantragtesProzent : Nat) (antragAusserDienst : Bool) : Stellung :=
  if ausserDienstKraftGesetzes f || antragAusserDienst then .ausserDienst else .freigestellt beantragtesProzent

/-- Beispiele: Mandat mit und ohne Antrag, Klubobmann und Landesregierungsmitglied außer Dienst. -/
theorem bdg_dienststellung_beispiele :
    dienststellung .nationalrat 40 false = .freigestellt 40 ∧ dienststellung .bundesrat 30 true = .ausserDienst ∧
    dienststellung .landtag 20 false = .freigestellt 20 ∧ dienststellung .klubobmann 40 false = .ausserDienst ∧
    dienststellung .landesregierung 40 false = .ausserDienst ∧ dienststellung .europaparlament 40 false = .ausserDienst ∧
    dienststellung .euKommission 0 false = .ausserDienst ∧ dienststellung .bundespraesident 0 false = .ausserDienst := by
  decide

/-- § 17 Abs 2: Für welchen Zeitraum wird der Prozentsatz im Vorhinein festgelegt? Je Kalenderjahr, bei Lehrpersonen je
    Schuljahr; ab Angelobung bis Ausscheiden.

    @key p17/abs2/satz1, p17/abs2/satz2 -/
inductive Festlegungszeitraum where
  /-- Kalenderjahr. -/
  | kalenderjahr
  /-- Schuljahr. -/
  | schuljahr
  deriving DecidableEq, Repr

/-- § 17 Abs 2 Satz 2: Der Zeitraum. -/
def festlegungszeitraum (lehrperson : Bool) : Festlegungszeitraum := if lehrperson then .schuljahr else .kalenderjahr

/-- § 17 Abs 2 Satz 4 und Abs 6: Wem ist das Ausmaß der Dienstfreistellung mitzuteilen? Mitglieder des National- und des
    Bundesrates der Kommission nach Art 59b B-VG; Landtagsmitglieder nur der nach Art 95 Abs 5 B-VG geschaffenen
    Einrichtung, wenn es eine gibt (dann für Satz 5 und die Stellungnahme).

    @key p17/abs2/satz4, p17/abs6 -/
def mitteilungAnKommission (f : Funktion) : Bool := f == .nationalrat || f == .bundesrat

/-- Beispiele: Kalender- oder Schuljahr und die Mitteilung. -/
theorem bdg_festlegung_beispiele :
    festlegungszeitraum false = .kalenderjahr ∧ festlegungszeitraum true = .schuljahr ∧
    mitteilungAnKommission .nationalrat = true ∧ mitteilungAnKommission .bundesrat = true ∧
    mitteilungAnKommission .landtag = false := by
  decide

/-! ## Zuweisung eines anderen Arbeitsplatzes (§ 17 Abs 4 und 5 BDG) -/

/-- Warum die Weiterbeschäftigung auf dem bisherigen Arbeitsplatz nicht möglich ist. -/
inductive Unvereinbar where
  /-- Z 1 lit a: Staatsanwalt, Exekutivdienst, öffentlicher Sicherheitsdienst, militärischer, Finanz- oder
      Bodenschätzungsdienst. -/
  | berufsgruppe
  /-- Z 1 lit b: Feststellung des Unvereinbarkeitsausschusses. -/
  | ausschussFeststellung
  /-- Z 2: nur unter erheblicher Beeinträchtigung des Dienstbetriebes. -/
  | dienstbetrieb
  deriving DecidableEq, Repr

/-- § 17 Abs 4 Schlussteil Satz 1: Bis wann ist ein anderer Arbeitsplatz zuzuweisen? Innerhalb von zwei Monaten: bei Z 1
    lit a ab der Anzeige des Dienstverhältnisses an den Präsidenten des Vertretungskörpers, bei lit b ab der Entscheidung
    des Unvereinbarkeitsausschusses, bei Z 2 ab Beginn der Funktion.

    @key p17/abs4/satz1, p17/abs4/z1/lita, p17/abs4/z1/litb, p17/abs4/z2, p17/abs4/s1/satz1 -/
def zuweisungsfristEnde (grund : Unvereinbar) (anzeige entscheidung funktionsbeginn : Datum) : Datum :=
  plusMonate (match grund with
    | .berufsgruppe => anzeige
    | .ausschussFeststellung => entscheidung
    | .dienstbetrieb => funktionsbeginn) 2

/-- § 17 Abs 4 Schlussteil Satz 4: Muss außer Dienst gestellt werden, weil die Zustimmung zum möglichst gleichwertigen
    Arbeitsplatz verweigert wird? Nur bei Z 1 (lit a und b).

    @key p17/abs4/s1/satz4 -/
def ausserDienstBeiVerweigerung (grund : Unvereinbar) (verweigert : Bool) : Bool :=
  verweigert && grund != .dienstbetrieb

/-- § 17 Abs 4 Schlussteil Satz 3: Sind §§ 38 bis 40 (Versetzung, Verwendungsänderung) bei dieser Zuweisung
    anzuwenden? Nein.

    @key p17/abs4/s1/satz3 -/
def versetzungsregelnAnwendbar (zuweisungNachAbs4 : Bool) : Wertung :=
  if zuweisungNachAbs4 then .nein else .offen

/-- § 17 Abs 5 Satz 1: Muss die Dienstbehörde mit Bescheid entscheiden? Wenn über die Zuweisung kein Einvernehmen
    erzielt wird.

    @key p17/abs5/satz1 -/
def bescheidNoetig (einvernehmen : Bool) : Bool := !einvernehmen

/-- Beispiele: die drei Fristbeginne und die Verweigerung. -/
theorem bdg_zuweisung_beispiele :
    zuweisungsfristEnde .berufsgruppe ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = ⟨2027, 3, 10⟩ ∧
    zuweisungsfristEnde .ausschussFeststellung ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = ⟨2027, 4, 10⟩ ∧
    zuweisungsfristEnde .dienstbetrieb ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 10⟩ = ⟨2027, 5, 10⟩ ∧
    ausserDienstBeiVerweigerung .berufsgruppe true = true ∧ ausserDienstBeiVerweigerung .ausschussFeststellung true = true ∧
    ausserDienstBeiVerweigerung .dienstbetrieb true = false ∧ ausserDienstBeiVerweigerung .berufsgruppe false = false ∧
    versetzungsregelnAnwendbar true = .nein ∧ versetzungsregelnAnwendbar false = .offen ∧
    bescheidNoetig false = true ∧ bescheidNoetig true = false := by
  decide

/-! ## Wahlwerbung (§ 18 BDG) -/

/-- Wofür sich jemand bewirbt. -/
inductive Kandidatur where
  /-- Bundespräsident. -/
  | bundespraesident
  /-- Nationalrat. -/
  | nationalrat
  /-- Europäisches Parlament. -/
  | europaparlament
  /-- Landtag. -/
  | landtag
  /-- Anderes, etwa Bundesrat oder Gemeinderat. -/
  | andere
  deriving DecidableEq, Repr

/-- § 18: Ist die erforderliche freie Zeit zu gewähren? Für die genannten Wahlen ab Einbringung des Wahlvorschlags bis zur
    Bekanntgabe des amtlichen Ergebnisses ja; außerhalb dieser Zeit nein nach § 18; für andere Wahlen sagt § 18 nichts
    (`offen`). Wie viel Zeit „erforderlich“ ist, ist eine Wertung.

    @key p18/t1 -/
def freieZeitZurWahlwerbung (k : Kandidatur) (tag einbringung bekanntgabe : Datum) : Wertung :=
  if k == .andere then .offen
  else Wertung.ofBool (le einbringung tag && le tag bekanntgabe)

/-- Beispiele (Einbringung 1. September, Ergebnis 5. Oktober 2027): beide Grenzen, andere Wahl offen. -/
theorem bdg_freie_zeit_beispiele :
    freieZeitZurWahlwerbung .nationalrat ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 10, 5⟩ = .ja ∧
    freieZeitZurWahlwerbung .europaparlament ⟨2027, 8, 31⟩ ⟨2027, 9, 1⟩ ⟨2027, 10, 5⟩ = .nein ∧
    freieZeitZurWahlwerbung .landtag ⟨2027, 10, 5⟩ ⟨2027, 9, 1⟩ ⟨2027, 10, 5⟩ = .ja ∧
    freieZeitZurWahlwerbung .bundespraesident ⟨2027, 10, 6⟩ ⟨2027, 9, 1⟩ ⟨2027, 10, 5⟩ = .nein ∧
    freieZeitZurWahlwerbung .andere ⟨2027, 9, 10⟩ ⟨2027, 9, 1⟩ ⟨2027, 10, 5⟩ = .offen := by
  decide

/-! ## Universitätslehrer im Europäischen Parlament (§ 19 Abs 2 BDG) -/

/-- § 19 Abs 2: Halten die Dienstbezüge für Forschung, Lehre und Prüfungen während der Mitgliedschaft im Europäischen
    Parlament die Grenze von 25 Prozent der Bezüge eines Universitätslehrers ein? `summe` und `vergleichsbezug` in Cent.

    @key p19/abs2/satz1, p19/abs2/satz2 -/
def euTaetigkeitBezugEingehalten (summe vergleichsbezug : Nat) : Bool := decide (summe * 4 ≤ vergleichsbezug)

/-- Beispiele: genau ein Viertel ist erlaubt, ein Cent mehr nicht. -/
theorem bdg_europaparlament_beispiele :
    euTaetigkeitBezugEingehalten 150000 600000 = true ∧ euTaetigkeitBezugEingehalten 150001 600000 = false ∧
    euTaetigkeitBezugEingehalten 0 600000 = true := by
  decide

end AustrianLawLean.BDG.Mandatsfreistellung
