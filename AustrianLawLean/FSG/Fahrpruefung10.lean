import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.FSG.Gesundheit8

/-!
# Fahrprüfung: Zulassung, Stoff, Ablauf, Täuschung, Prüfungsfahrzeug (§§ 10 bis 12 FSG)

Was entfällt bei der Fahrprüfung, was muss die praktische Prüfung umfassen, was passiert bei Schummeln, und mit welchem Fahrzeug darf man antreten? Zulassung, Wartefristen und Wiedererteilung
ohne Gutachten rechnet `FSG/Pruefung`.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 10 (`NOR40172239`) FSG, § 11 (`NOR40277401`), § 12 (`NOR40277338`), Gesetzesnummer `10012723`. Gelesen sind diese Fassungen; für frühere Zeiten sagt das Modell
nichts. Ausgenommen ist die Wiederholung der Theorieprüfung: `wiederholungNachTheorie` rechnet über `FSG/Pruefung` auch die älteren Sperren.

§ 10 Abs 3 FSG: „Der Nachweis der in Abs. 2 genannten Schulung entfällt für Bewerber, 1. die gemäß § 119 (in Landwirtschaftsschulen), § 120 (bei öffentlichen Dienststellen) oder § 122a KFG 1967
(als Lehrling zum Berufskraftfahrer) ausgebildet wurden oder 2. die eine in einem Nicht-EWR-Staat erteilte gültige Lenkberechtigung für die betreffende Klasse besitzen oder besessen haben.“

§ 10 Abs 4 FSG (Schlussteil): „Ist die Lenkberechtigung durch eine Entziehungsdauer von mehr als 18 Monaten erloschen oder sind seit dem Erlöschen der Lenkberechtigung durch Fristablauf oder
Verzicht mehr als 18 Monate vergangen und wird die Wiedererteilung der Lenkberechtigung für die gleiche Klasse beantragt, so hat die Behörde von einer theoretischen Prüfung abzusehen, wenn nicht
auf Grund konkreter Bedenken anzunehmen ist, dass der Antragsteller nicht mehr ausreichende theoretische Kenntnisse besitzt.“

§ 11 Abs 6 FSG (Auszug): „Kandidaten, die im Rahmen der theoretischen Fahrprüfung 1. unerlaubte technische Hilfsmittel verwenden oder verwendet haben und 2. sich dabei der Unterstützung durch andere
nicht im Prüfungsraum befindlicher Personen bedienen und 3. deren theoretische Fahrprüfung aus diesem Grund abgebrochen und/oder negativ bewertet wurde, dürfen diese Prüfung nicht vor Ablauf von
18 Monaten wiederholen. Es ist verboten, unerlaubte technische Unterstützung im Sinne der Z 1 und 2 für Kandidaten für die theoretische Fahrprüfung anzubieten, zu organisieren oder durchzuführen.“

§ 12 Abs 2 FSG: „Die Prüfung von Bewerbern um eine Lenkberechtigung, ausgenommen für die Klassen A1, A2, A und F, ist auf Fahrzeugen der angestrebten Klasse abzunehmen, die 1. den Bestimmungen des
§ 112 Abs. 3 KFG 1967 über Schulfahrzeuge entsprechen und nicht auch in eine andere Klasse fallen, 2. zur Verwendung im Rahmen von Übungsfahrten (§ 122 KFG 1967) oder Ausbildungsfahrten (§ 19
FSG) bestimmt waren. Die Prüfung für die Klasse C1 kann auch auf einem Kraftfahrzeug der Klasse C und die Prüfung für die Klasse D1 kann auch auf einem Kraftfahrzeug der Klasse D abgelegt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

**Befund:** Die lange Sperre von 18 Monaten nach dem Schummeln bei der Theorieprüfung verlangt alle drei Merkmale zugleich: Hilfsmittel, Hilfe von außen und Abbruch oder negative Bewertung deshalb.
Fehlt eines, gilt für eine nicht bestandene Prüfung die Wartezeit von zwölf Tagen.

## Rechtsprechung

* **VwGH Ra 2015/11/0019** (10. Juni 2015, `ECLI:AT:VWGH:2015:RA2015110019.L05`): »Das Absehen vom Erfordernis der erfolgreichen Ablegung der theoretischen Fahrprüfung ist folglich auf die in § 10 Abs. 4 zweiter und dritter Satz
  FSG 1997 genannten Fallkonstellationen beschränkt.« Darum antwortet `theorieAbsehen` außerhalb dieser Fälle nicht `ja`.

## Annahmen

* **Lesart:** § 12 Abs 2 Z 1 und 2 stehen ohne „und“ oder „oder“ nebeneinander. Erfüllt das Fahrzeug beide, ist es zulässig, erfüllt es keine, nicht; sonst bleibt es offen.
* Die 18 Monate nach § 10 Abs 4 Schlussteil werden am Tag des Antrags gemessen.

## Nicht modelliert

* @nicht-modelliert 10012723/p10/abs1/satz1: Die fachliche Befähigung wird durch die Fahrprüfung nachgewiesen; als Voraussetzung der Erteilung in `FSG/Erteilung`.
* @nicht-modelliert 10012723/p10/abs1/satz2: Inhalt des Gutachtens: nur befähigt oder nicht.
* @nicht-modelliert 10012723/p10/abs2/satz1: Zulassung zur Theorie rechnet `FSG/Pruefung` (`zulassungTheorie`).
* @nicht-modelliert 10012723/p10/abs2/z1: Teil von `FSG.Pruefung.zulassungTheorie`.
* @nicht-modelliert 10012723/p10/abs2/z2: Teil von `FSG.Pruefung.zulassungTheorie`.
* @nicht-modelliert 10012723/p10/abs2/z3: Teil von `FSG.Pruefung.zulassungTheorie`.
* @nicht-modelliert 10012723/p10/abs2/s1/satz1: Kein gesonderter Nachweis der Theorieausbildung.
* @nicht-modelliert 10012723/p10/abs2/s1/satz2: Zulassung zur Praxis rechnet `FSG/Pruefung` (`zulassungPraxis`).
* @nicht-modelliert 10012723/p10/abs4/satz2: Absehen vom Gutachten rechnet `FSG/Pruefung` (`ohneGutachtenWiedererteilung`).
* @nicht-modelliert 10012723/p10/abs4/z1: Teil von `FSG.Pruefung.ohneGutachtenWiedererteilung`.
* @nicht-modelliert 10012723/p10/abs4/z2: Teil von `FSG.Pruefung.ohneGutachtenWiedererteilung`.
* @nicht-modelliert 10012723/p10/abs4/z3: Teil von `FSG.Pruefung.ohneGutachtenWiedererteilung`.
* @nicht-modelliert 10012723/p11/abs2/satz1: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z1: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z2: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z3/satz1: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z3/lita: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z3/litb: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z3/litc: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z3/litd: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs2/z3/lite: Prüfungsstoff (nur Rahmen).
* @nicht-modelliert 10012723/p11/abs3/satz1: Praxis erst nach bestandener Theorie, Teil von `FSG.Pruefung.zulassungPraxis`.
* @nicht-modelliert 10012723/p11/abs3/satz4: Pflicht der Begleitperson, Unfällen durch Eingreifen vorzubeugen, soweit möglich.
* @nicht-modelliert 10012723/p11/abs4a/satz1: Die Verlängerung auf 90 Minuten rechnet `FSG/Pruefung` (`pruefungsfahrtMitGrundqualifikation`).
* @nicht-modelliert 10012723/p11/abs4a/satz4: Bestätigung und Registereintrag durch den Prüfer.
* @nicht-modelliert 10012723/p11/abs6/satz1: Die zwölf Tage rechnet `FSG/Pruefung` (`wiederholungErlaubt`).
* @nicht-modelliert 10012723/p11/abs6/satz2: Die 18 Monate Gültigkeit der Theorie rechnet `FSG/Pruefung` (`theorieGiltNoch`).
* @nicht-modelliert 10012723/p11/abs6a/satz1: Pflicht zur Prüfungsgebühr, Höhe durch Verordnung.
* @nicht-modelliert 10012723/p11/abs6a/satz2: Wem die Gebühr zufließt.
* @nicht-modelliert 10012723/p11/abs6a/satz3: Keine Kommissionsgebühren, ohne Bedingung.
* @nicht-modelliert 10012723/p11/abs7/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p11/abs7/z1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p11/abs7/z2: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p11/abs7/z3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p11/abs7/z4: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p11/abs7/z5: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p11/abs7/z6: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p12/abs2/s1: Prüfung für C1 auf C und D1 auf D rechnet `FSG/Pruefung` (`pruefungsfahrzeugKlasse`).
* @nicht-modelliert 10012723/p12/abs4/satz1: Verordnungsermächtigung (Werte in der FSG-PV).
* @nicht-modelliert 10012723/p12/abs4/z1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p12/abs4/z2: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p12/abs4/z3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p12/abs4/z4: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 12 FSG (Entfall der Schulung, Theorie bei Wiedererteilung, praktische Prüfung, Schummeln, Kostenblatt, Prüfungsfahrzeug) | `fsg_theorie_absehen_grenzen`, `fsg_sperre_alle_drei`, `fsg_fahrzeug_faelle`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Fahrpruefung10

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.FSG.Gutachten (Ausspruch)

/-- § 10 Abs 1 Satz 3: Dürfen die Namen der Sachverständigen am `tag` bekanntgegeben werden? Erst am Tag der Prüfung.

* @key 10012723/p10/abs1/satz3 -/
def namenBekanntgebbar (pruefungstag tag : Datum) : Bool := Datum.le pruefungstag tag

/-- § 10 Abs 3 und Abs 4 Satz 1: Entfällt der Nachweis der Schulung? Bei Ausbildung nach §§ 119, 120 oder 122a KFG, bei (früherer) Nicht-EWR-Berechtigung für die Klasse oder wenn die
    Lenkberechtigung erloschen ist; sonst sagen diese Absätze nichts.

* @key 10012723/p10/abs3/satz1
* @key 10012723/p10/abs3/z1
* @key 10012723/p10/abs3/z2
* @key 10012723/p10/abs4/satz1 -/
def schulungsnachweisEntfaellt (kfgAusgebildet nichtEwrBerechtigung erloschen : Bool) : Wertung :=
  if kfgAusgebildet || nichtEwrBerechtigung || erloschen then .ja else .offen

/-- § 10 Abs 4 Schlussteil: Ist von der theoretischen Prüfung abzusehen? Nach Entziehung von mehr als 18 Monaten oder mehr als 18 Monate nach Erlöschen durch Fristablauf oder Verzicht, bei gleicher
    Klasse und ohne konkrete Bedenken. In anderen Fällen sagt die Regel nichts.

* @key 10012723/p10/abs4/s1 -/
def theorieAbsehen (entziehungUeber18Monate durchFristOderVerzicht : Bool) (erloschen antrag : Datum) (gleicheKlasse : Bool) (konkreteBedenken : Wertung) : Wertung :=
  if (entziehungUeber18Monate || (durchFristOderVerzicht && Datum.lt (Datum.plusMonate erloschen 18) antrag)) && gleicheKlasse then nicht konkreteBedenken
  else .offen

/-- § 11 Abs 1: Die Fahrprüfung besteht aus der theoretischen und der praktischen Prüfung; bestanden ist sie erst mit beiden.

* @key 10012723/p11/abs1 -/
def fahrpruefungBestanden (theorie praxis : Wertung) : Wertung := und theorie praxis

/-- § 11 Abs 2 Z 3 lit f: Braucht die Klasse die zusätzlichen technischen Kenntnisse?

* @key 10012723/p11/abs2/z3/litf -/
def technischeZusatzkenntnisse (k : Klasse) : Bool :=
  match k with
  | .BE | .C1 | .C | .CE | .C1E | .D1 | .D | .DE | .D1E | .F => true
  | .AM | .A1 | .A2 | .A | .B => false

/-- § 11 Abs 3 Satz 2: Ist das Kraftfahrzeug der praktischen Prüfung zulässig? Zum Verkehr zugelassen, in der beantragten Klasse, unter Berücksichtigung einer beantragten Beschränkung.

* @key 10012723/p11/abs3/satz2 -/
def pruefungsfahrzeugZugelassen (zumVerkehrZugelassen beantragteKlasse beschraenkungBeruecksichtigt : Bool) : Bool :=
  zumVerkehrZugelassen && beantragteKlasse && beschraenkungBeruecksichtigt

/-- § 11 Abs 3 Satz 3: Das Fahrzeug muss eine richtige Beurteilung ermöglichen und § 12 entsprechen.

* @key 10012723/p11/abs3/satz3 -/
def fahrzeugGeeignet (ermoeglichtBeurteilung entsprichtParagraf12 : Wertung) : Wertung := und ermoeglichtBeurteilung entsprichtParagraf12

/-- § 11 Abs 4: Hat die praktische Prüfung alles umfasst? Überprüfungen am Fahrzeug, Fahrübungen und eine genügend lange Prüfungsfahrt, auch auf Straßen mit starkem Verkehr.

* @key 10012723/p11/abs4/satz1
* @key 10012723/p11/abs4/z1
* @key 10012723/p11/abs4/z2
* @key 10012723/p11/abs4/z3 -/
def praktischeVollstaendig (k : Klasse) (ueberpruefungen fahruebungen starkerVerkehr : Bool) (minuten : Nat) : Bool :=
  ueberpruefungen && fahruebungen && starkerVerkehr && Pruefung.pruefungsfahrtGenuegt k minuten

/-- § 11 Abs 4a Satz 2: Die verlängerte Fahrt muss inner- und außerorts führen.

* @key 10012723/p11/abs4a/satz2 -/
def verlaengerteFahrtUmfasst (innerorts ausserorts : Bool) : Bool := innerorts && ausserorts

/-- § 11 Abs 4a Satz 3: Als Prüfungsfahrt für die Klasse zählen die ersten 45 Minuten, gesondert beurteilt.

* @key 10012723/p11/abs4a/satz3 -/
def minutenFuerKlasse (gesamtMinuten : Nat) : Nat := min gesamtMinuten 45

/-- Was dem Kandidaten nach der Prüfung zu geben ist. -/
inductive Mitteilung where
  | ergebnis
  | begruendung
  | pruefungsprotokoll
  deriving DecidableEq, Repr

/-- § 11 Abs 5: immer das Ergebnis; bei Nichtbestehen die Begründung, nach der praktischen Prüfung auch den Durchschlag des Protokolls.

* @key 10012723/p11/abs5/satz1
* @key 10012723/p11/abs5/satz2 -/
def mitteilungen (bestanden praktisch : Bool) : List Mitteilung :=
  if bestanden then [.ergebnis]
  else if praktisch then [.ergebnis, .begruendung, .pruefungsprotokoll]
  else [.ergebnis, .begruendung]

/-- § 11 Abs 6 Satz 3: Darf die theoretische Prüfung am `heute` wiederholt werden, wenn sie am Tag `abbruch` nicht bestanden oder abgebrochen wurde? Die lange Sperre nur, wenn alle drei Merkmale
    vorliegen; sonst die Wartezeit für nicht bestandene Prüfungen.

* @key 10012723/p11/abs6/satz3
* @key 10012723/p11/abs6/z1
* @key 10012723/p11/abs6/z2
* @key 10012723/p11/abs6/z3
* @key 10012723/p11/abs6/s1/satz1 -/
def wiederholungNachTheorie (hilfsmittel hilfeVonAussen abbruchOderNegativDeshalb : Bool) (abbruch heute : Datum) : Wertung :=
  if hilfsmittel && hilfeVonAussen && abbruchOderNegativDeshalb then Pruefung.taeuschungWiederholungErlaubt abbruch heute
  else Pruefung.wiederholungErlaubt abbruch heute

/-- § 11 Abs 6 Schlussteil Satz 2: Verboten ist, unerlaubte technische Unterstützung anzubieten, zu organisieren oder durchzuführen.

* @key 10012723/p11/abs6/s1/satz2 -/
def unterstuetzungVerboten (bietetAn organisiert fuehrtDurch : Bool) : Bool := bietetAn || organisiert || fuehrtDurch

/-- Eine Kostenart des Verfahrens. -/
inductive Kosten where
  | verfahren
  | pruefungsgebuehr
  | amtsaerztlicheUntersuchung
  deriving DecidableEq, Repr

/-- § 11 Abs 6b: Gehört der Posten auf das Kostenblatt? Alles außer der amtsärztlichen Untersuchung, die direkt bezahlt wird.

* @key 10012723/p11/abs6b/satz1
* @key 10012723/p11/abs6b/satz2 -/
def aufKostenblatt (k : Kosten) : Bool := k != .amtsaerztlicheUntersuchung

/-- § 12 Abs 1 Satz 1: Braucht es die schriftliche Zustimmung des Zulassungsbesitzers? Nur wenn das Fahrzeug weder dem Kandidaten noch einer Fahrschule gehört.

* @key 10012723/p12/abs1/satz1 -/
def zustimmungNoetig (gehoertKandidat gehoertFahrschule : Bool) : Bool := !(gehoertKandidat || gehoertFahrschule)

/-- § 12 Abs 1 Satz 2: Muss der Kandidat ein Ausgleichfahrzeug beistellen? Wenn er „beschränkt geeignet“ ist.

* @key 10012723/p12/abs1/satz2 -/
def ausgleichfahrzeugBeizustellen (a : Ausspruch) : Bool := Gesundheit8.ausgleichfahrzeugBereitzustellen a

/-- § 12 Abs 2 Satz 1: Ist das Prüfungsfahrzeug nach Klasse, Z 1 und Z 2 zulässig? Für A1, A2, A und F sagt der Absatz nichts.

* @key 10012723/p12/abs2/satz1
* @key 10012723/p12/abs2/z1
* @key 10012723/p12/abs2/z2 -/
def fahrzeugNachParagraf12 (angestrebt fahrzeug : Klasse) (schulfahrzeugNurEineKlasse uebungsOderAusbildungsfahrten : Bool) : Wertung :=
  match angestrebt with
  | .A1 | .A2 | .A | .F => .offen
  | _ =>
    if !Pruefung.pruefungsfahrzeugKlasse angestrebt fahrzeug then .nein
    else if schulfahrzeugNurEineKlasse && uebungsOderAusbildungsfahrten then .ja
    else if !schulfahrzeugNurEineKlasse && !uebungsOderAusbildungsfahrten then .nein
    else .offen

/-- Theorie bei Wiedererteilung: erst mehr als 18 Monate nach Fristablauf, sonst sagt die Regel nichts; konkrete Bedenken verhindern das Absehen. -/
theorem fsg_theorie_absehen_grenzen :
    theorieAbsehen false true ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ true .nein = .ja ∧
    theorieAbsehen false true ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ true .nein = .offen ∧
    theorieAbsehen true false ⟨2025, 6, 10⟩ ⟨2025, 8, 1⟩ true .nein = .ja ∧
    theorieAbsehen true false ⟨2025, 6, 10⟩ ⟨2025, 8, 1⟩ false .nein = .offen ∧
    theorieAbsehen true false ⟨2025, 6, 10⟩ ⟨2025, 8, 1⟩ true .ja = .nein ∧
    theorieAbsehen false false ⟨2020, 6, 10⟩ ⟨2026, 8, 1⟩ true .nein = .offen := by
  decide

/-- Die Sperre von 18 Monaten braucht alle drei Merkmale; sonst darf man nach zwölf Tagen wieder antreten. -/
theorem fsg_sperre_alle_drei :
    wiederholungNachTheorie true true true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ = .nein ∧
    wiederholungNachTheorie true true false ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧
    wiederholungNachTheorie true false true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧
    wiederholungNachTheorie false true true ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩ = .ja := by
  decide +kernel

/-- Prüfungsfahrzeug: falsche Klasse nein, C1 auf C zulässig, nur eines der beiden Merkmale offen, Motorräder und F nicht hier. -/
theorem fsg_fahrzeug_faelle :
    fahrzeugNachParagraf12 .B .B true true = .ja ∧ fahrzeugNachParagraf12 .B .B true false = .offen ∧ fahrzeugNachParagraf12 .B .B false true = .offen ∧
    fahrzeugNachParagraf12 .B .B false false = .nein ∧ fahrzeugNachParagraf12 .B .C true true = .nein ∧ fahrzeugNachParagraf12 .C1 .C true true = .ja ∧
    fahrzeugNachParagraf12 .D1 .D true true = .ja ∧ fahrzeugNachParagraf12 .A .B true true = .offen ∧ fahrzeugNachParagraf12 .F .B false false = .offen ∧
    zustimmungNoetig false false = true ∧ zustimmungNoetig true false = false ∧ zustimmungNoetig false true = false ∧
    ausgleichfahrzeugBeizustellen .beschraenktGeeignet = true ∧ ausgleichfahrzeugBeizustellen .geeignet = false := by
  decide

/-- Umfang der praktischen Prüfung und Unterlagen. -/
theorem fsg_praxis_umfang :
    praktischeVollstaendig .B true true true 25 = true ∧ praktischeVollstaendig .B true true true 24 = false ∧
    praktischeVollstaendig .B false true true 25 = false ∧ praktischeVollstaendig .B true false true 25 = false ∧
    praktischeVollstaendig .B true true false 25 = false ∧ praktischeVollstaendig .C true true true 44 = false ∧
    minutenFuerKlasse 90 = 45 ∧ minutenFuerKlasse 40 = 40 ∧ verlaengerteFahrtUmfasst true false = false ∧ verlaengerteFahrtUmfasst true true = true ∧
    mitteilungen true true = [.ergebnis] ∧ mitteilungen false false = [.ergebnis, .begruendung] ∧
    mitteilungen false true = [.ergebnis, .begruendung, .pruefungsprotokoll] := by
  decide

/-- Namen der Sachverständigen, Entfall der Schulung, Zusatzkenntnisse, Verbot, Kostenblatt. -/
theorem fsg_sonstiges :
    namenBekanntgebbar ⟨2026, 5, 4⟩ ⟨2026, 5, 3⟩ = false ∧ namenBekanntgebbar ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ = true ∧
    schulungsnachweisEntfaellt true false false = .ja ∧ schulungsnachweisEntfaellt false true false = .ja ∧ schulungsnachweisEntfaellt false false true = .ja ∧
    schulungsnachweisEntfaellt false false false = .offen ∧ technischeZusatzkenntnisse .BE = true ∧ technischeZusatzkenntnisse .F = true ∧
    technischeZusatzkenntnisse .B = false ∧ fahrpruefungBestanden .ja .nein = .nein ∧ fahrpruefungBestanden .ja .ja = .ja ∧
    pruefungsfahrzeugZugelassen true true false = false ∧ pruefungsfahrzeugZugelassen true true true = true ∧ fahrzeugGeeignet .ja .nein = .nein ∧
    unterstuetzungVerboten false true false = true ∧ unterstuetzungVerboten false false false = false ∧
    aufKostenblatt .pruefungsgebuehr = true ∧ aufKostenblatt .amtsaerztlicheUntersuchung = false := by
  decide

/-- Nach Täuschung mit Hilfe von außen gilt die Sperre der Täuschung, sonst die gewöhnliche Wiederholung. -/
theorem fsg_wiederholung_beide_wege :
    wiederholungNachTheorie true true true ⟨2025, 6, 10⟩ ⟨2026, 10, 1⟩ = .ja ∧
    wiederholungNachTheorie false false false ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ = .ja ∧
    wiederholungNachTheorie false false false ⟨2026, 12, 10⟩ ⟨2026, 12, 22⟩ = .nein := by
  decide +kernel

end AustrianLawLean.FSG.Fahrpruefung10
