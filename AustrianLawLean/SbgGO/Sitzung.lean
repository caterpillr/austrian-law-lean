import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.SbgGO.Gemeinderat
import AustrianLawLean.AVG.Angehoerige

/-!
# Salzburger Gemeindeordnung 2019: Einberufung auf Verlangen, dringliche Anträge, Befangenheit

Keine Rechtsauskunft. Siehe README.

Das Gesetz nennt das Organ „Gemeindevertretung“.

Quelle: RIS, Salzburger Gemeindeordnung 2019, Gesetzesnummer 20001240, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 30 (`LSB40032154`, früher `LSB40023445`), § 32 (`LSB40023447`).

Zitate (wörtlich, Auszüge):

* **§ 30 Abs 1:** „Die Bürgermeisterin oder der Bürgermeister muss die Gemeindevertretung unverzüglich, spätestens jedoch für
  einen Tag in den nächsten zwei Wochen einberufen, wenn es unter Angabe des begehrten Verhandlungsgegenstandes von wenigstens
  einem Viertel der Mitglieder oder von der Aufsichtsbehörde verlangt wird.“
* **§ 30 Abs 7:** „Davon ausgenommen sind folgende Gegenstände:“
* **§ 30 Abs 7:** „Enthält der Gegenstand des Antrages, für den die dringliche Behandlung begehrt wird, finanzielle Belastungen,
  die über den Voranschlag hinausgehen, müssen zugleich Vorschläge darüber enthalten sein, wie der Mehraufwand zu decken ist.“
* **§ 30 Abs 8:** „wenn ein diesbezüglicher Antrag der Bürgermeisterin oder des Bürgermeisters spätestens zwei Tage vor der
  Sitzung den Fraktionen zukommt und die Gemeindevertretung dem zustimmt.“
* **§ 32 Abs 4:** „Ist die Gemeindevertretung infolge Befangenheit von Mitgliedern beschlussunfähig, sind unter sinngemäßer
  Anwendung von § 27 Abs 2 Ersatzmitglieder zu berufen“
* **§ 32 Abs 5:** „können von der Aufsichtsbehörde innerhalb von sechs Monaten ab Beschlussfassung auf Anregung eines Mitglieds
  der Gemeindevertretung oder von Amts wegen aufgehoben werden, wenn der Beschluss ohne die Stimmen der befangenen Mitglieder
  nicht zustande gekommen wäre“

## Geltungsbeginn

§ 30 gilt in der Fassung `LSB40032154` ab 23. Dezember 2026. Die frühere Fassung `LSB40023445` (ab 1. Jänner 2020) unterscheidet
sich in den hier modellierten Absätzen 1, 7 und 8 nicht; die Aufnahme auf Verlangen eines Viertels stand dort in Abs 5 (jetzt
Abs 5a; neu steht dort „einen (einzelnen)“). Die Funktionen zu § 30 antworten deshalb ab 1. Jänner 2020, § 32 gilt ab demselben Tag. Für frühere Tage `none`.

## Rechtsprechung

Abfrage „GdO Slbg 1994 §32“ (VwGH, 25. Dezember 2026): 0 Rechtssätze. Zur Gemeindeordnung 2019 nicht gesondert gesucht.

## Befunde

* Ein Antrag auf dringliche Behandlung scheidet bei sieben Gegenständen aus, etwa Voranschlag, Rechnungsabschluss und
  Gemeindeabgaben; bei sonstigen Gegenständen mit Mehraufwand braucht er einen Deckungsvorschlag (`deckung_noetig`).

## Lesarten

* „spätestens jedoch für einen Tag in den nächsten zwei Wochen“: der Sitzungstag liegt höchstens 14 Tage nach dem Verlangen.
* „Spätestens zwei Tage vor der Sitzung“ (Abs 8): zwei Tage vor dem Sitzungstag.
* Angehörige nach § 32 Abs 2: wie `AVG.Angehoerige.istAngehoeriger` (mit dem Fortwirken von Ehe, Lebensgemeinschaft und
  eingetragener Partnerschaft).
* „innerhalb von sechs Monaten ab Beschlussfassung“: sechs Kalendermonate.
* „ohne die Stimmen der befangenen Mitglieder“: nur die Stimmen fallen weg, die Beschlussfähigkeit ohne sie wird nicht geprüft.
* „einen (einzelnen) … Gegenstand“ (Abs 5a): Ob damit die Zahl der Verlangen begrenzt ist, bleibt offen; das Modell beurteilt
  einen Gegenstand.

## Nicht modelliert

* „unverzüglich“ (§ 30 Abs 1): `sitzungRechtzeitig` prüft nur die Höchstfrist für den Sitzungstag.
* § 30 Abs 8 Satz 2 (schriftliche Zusammenfassung bei zusätzlichen Punkten).
* § 30 Abs 2 bis 4 und 6 (gesetzwidrige Sitzung, Übermittlung, verkürzte Frist, Amtsberichte), Abs 5 (Festsetzung der
  Tagesordnung, Fragestunde).
* § 30 Abs 7: Debatte und Abstimmung selbst; die Zustimmung zur Änderung nach Abs 8 ist eine Eingabe.
* § 32 Abs 4 (Ersatzmitglieder und neue Sitzung bei Beschlussunfähigkeit wegen Befangenheit).
* § 32 Abs 3 ist als Wertung `nurGruppeninteresse` geführt; Zuziehung zur Auskunfterteilung (Abs 1) nicht.
-/

-- Modultabelle: §§ 30 Abs 1, 5a, 7, 8, 32 Sbg GdO 2019 | `deckung_noetig`

namespace AustrianLawLean.SbgGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.AVG.Angehoerige (Beziehung istAngehoeriger)

/-- Beginn der modellierten Fassungen der §§ 30 und 32. -/
def beginn30 : Datum := ⟨2020, 1, 1⟩

/-! ## § 30: Verlangen, Tagesordnung, dringliche Anträge -/

/-- § 30 Abs 1: unter Angabe des Verhandlungsgegenstandes von einem Viertel oder der Aufsichtsbehörde. -/
def verlangenGueltig (mitGegenstand aufsichtsbehoerde : Bool) (verlangende mitglieder : Nat) (stichtag : Datum) :
    Option Wertung :=
  seit beginn30 stichtag <|
    Wertung.und (Wertung.ofBool mitGegenstand)
      (Wertung.oder (Wertung.ofBool aufsichtsbehoerde)
        (AustrianLawLean.SbgGO.Gemeinderat.verlangenReicht verlangende mitglieder))

/-- § 30 Abs 1: Die Sitzung liegt in den nächsten zwei Wochen. -/
def sitzungRechtzeitig (verlangen sitzung : Datum) : Option Wertung :=
  seit beginn30 verlangen (binnenTagen verlangen sitzung 14)

/-- § 30 Abs 5 Satz 3 und Abs 5a: Die Tagesordnung ist zu ergänzen, wenn eine Fraktion das in ihrer rechtzeitig eingelangten
Stellungnahme verlangt oder wenn ein Viertel der Mitglieder einen Gegenstand des Wirkungsbereiches verlangt. -/
def aufzunehmen (imWirkungsbereich fraktionInRechtzeitigerStellungnahme : Bool) (verlangende mitglieder : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit beginn30 stichtag <|
    Wertung.oder (Wertung.ofBool fraktionInRechtzeitigerStellungnahme)
      (Wertung.und (Wertung.ofBool imWirkungsbereich)
        (pruefeZahl verlangende mitglieder (mindestensEinTeil 4 verlangende mitglieder)))

/-- § 30 Abs 7 Z 1 bis 7: die von der dringlichen Behandlung ausgenommenen Gegenstände. -/
inductive Gegenstand where
  | wahlBuergermeisterOderVorstehung | genehmigungsbeduerftig | gemeindeabgaben | ortspolizeilicheVerordnung
  | voranschlag | rechnungsabschluss | amtsleitung | sonstiger
  deriving DecidableEq, Repr

/-- Die formellen Voraussetzungen eines Antrags auf dringliche Behandlung. -/
structure Antrag where
  gegenstand : Gegenstand
  /-- Eingebracht spätestens zu Beginn der Sitzung. -/
  bisBeginn : Bool
  unterschrieben : Bool
  /-- Finanzielle Belastungen über den Voranschlag hinaus. -/
  mehraufwand : Bool
  /-- Vorschläge, wie der Mehraufwand gedeckt wird. -/
  deckungsvorschlag : Bool

/-- § 30 Abs 7: Der Antrag ist zur Abstimmung zu stellen. -/
def dringlichAbzustimmen (a : Antrag) (stichtag : Datum) : Option Bool :=
  seit beginn30 stichtag <|
    a.gegenstand == .sonstiger && a.bisBeginn && a.unterschrieben && (!a.mehraufwand || a.deckungsvorschlag)

/-- § 30 Abs 8: Änderung der Tagesordnung ohne Dringlichkeit: Antrag des Bürgermeisters, den Fraktionen spätestens zwei Tage vor
der Sitzung zugekommen, und Zustimmung der Gemeindevertretung. -/
def aenderungOhneDringlichkeit (vonBuergermeister zustimmung : Bool) (zugekommen sitzung : Datum) : Option Wertung :=
  seit beginn30 sitzung <|
    Wertung.und (Wertung.ofBool (vonBuergermeister && zustimmung)) (vorDemTagRueckwaerts sitzung zugekommen 2)

/-! ## § 32: Befangenheit -/

/-- Die Umstände eines Mitglieds. -/
structure Lage where
  /-- Z 1: selbst oder eine vertretene schutzberechtigte Person beteiligt. -/
  selbstOderVertretene : Bool
  /-- Z 1 mit Abs 2: ein Angehöriger beteiligt. -/
  angehoerigerBeteiligt : Wertung
  /-- Z 2: Bevollmächtigte einer Partei. -/
  bevollmaechtigt : Bool
  /-- Z 3: aus sonstigen wichtigen Gründen die Unbefangenheit in Zweifel zu ziehen. -/
  wichtigeGruende : Wertung
  /-- Abs 3: nur als Angehöriger einer Berufs- oder Bevölkerungsgruppe beteiligt. -/
  nurGruppeninteresse : Wertung

/-- § 32 Abs 1 und 3. Die Gruppenausnahme greift nicht für die Bevollmächtigung nach Z 2 (wer eine Partei vertritt, ist
nicht „lediglich“ als Gruppenangehöriger beteiligt; Lesart). -/
def befangen (l : Lage) (stichtag : Datum) : Option Wertung :=
  seit beginn30 stichtag <|
    Wertung.oder (Wertung.ofBool l.bevollmaechtigt)
      (Wertung.und (Wertung.nicht l.nurGruppeninteresse)
        (Wertung.oder (Wertung.ofBool l.selbstOderVertretene) (Wertung.oder l.angehoerigerBeteiligt l.wichtigeGruende)))

/-- § 32 Abs 2: die Angehörigen. -/
def angehoerig (b : Beziehung) (besteht : Bool) : Wertung := istAngehoeriger b besteht

/-- § 32 Abs 5: Aufhebbar ist ein gefasster Beschluss, der ohne die Stimmen der befangenen Mitglieder nicht zustande gekommen
wäre, innerhalb von sechs Monaten. Die Mehrheit rechnet `SbgGO.Gemeinderat.beschluss` (§ 35 Abs 1, mit Stichentscheid des
Vorsitzes): `ja` ohne den Vorsitz, `anwesend` mit ihm. `befangeneAnwesend` und `befangeneJa` zählen Mitglieder außer dem Vorsitz;
ein befangener Vorsitz ist nicht modelliert. Ein nicht angenommener Beschluss ergibt `nein`, unmögliche Zahlen `offen`. -/
def aufhebbar (anwesend ja befangeneAnwesend befangeneJa : Nat) (vorsitzJa : Bool) (beschlusstag entscheidung : Datum) :
    Option Wertung :=
  seit beginn30 beschlusstag <|
    if ja < befangeneJa ∨ anwesend ≤ befangeneAnwesend ∨ befangeneAnwesend < befangeneJa then .offen
    else
      match AustrianLawLean.SbgGO.Gemeinderat.beschluss ja anwesend vorsitzJa with
      | .offen => .offen
      | .abgelehnt => .nein
      | .angenommen =>
          match AustrianLawLean.SbgGO.Gemeinderat.beschluss (ja - befangeneJa) (anwesend - befangeneAnwesend) vorsitzJa with
          | .offen => .offen
          | .angenommen => .nein
          | .abgelehnt => Wertung.und (Wertung.ofBool (decide (0 < befangeneAnwesend)))
              (binnenMonaten beschlusstag entscheidung 6)

/-! ## Sätze und Beispiele -/

/-- Mehraufwand ohne Deckungsvorschlag: keine Abstimmung über die Dringlichkeit; mit Vorschlag schon.
Ausgewiesen an festen Werten. -/
theorem deckung_noetig :
    dringlichAbzustimmen ⟨.sonstiger, true, true, true, false⟩ ⟨2027, 3, 16⟩ = some false ∧
    dringlichAbzustimmen ⟨.sonstiger, true, true, true, true⟩ ⟨2027, 3, 16⟩ = some true ∧
    dringlichAbzustimmen ⟨.voranschlag, true, true, false, false⟩ ⟨2027, 3, 16⟩ = some false ∧
    dringlichAbzustimmen ⟨.gemeindeabgaben, true, true, false, false⟩ ⟨2027, 3, 16⟩ = some false ∧
    dringlichAbzustimmen ⟨.sonstiger, false, true, false, false⟩ ⟨2027, 3, 16⟩ = some false := by decide

/-- Viertel von 25 sind sieben; die Sitzung binnen zwei Wochen. -/
example : verlangenGueltig true false 7 25 ⟨2027, 3, 1⟩ = some .ja ∧
    verlangenGueltig true false 6 25 ⟨2027, 3, 1⟩ = some .nein ∧
    verlangenGueltig false true 25 25 ⟨2027, 3, 1⟩ = some .nein ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    sitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    aufzunehmen true false 7 25 ⟨2027, 3, 1⟩ = some .ja ∧ aufzunehmen false false 25 25 ⟨2027, 3, 1⟩ = some .nein ∧
    aufzunehmen true true 1 25 ⟨2027, 3, 1⟩ = some .ja := by decide +kernel

/-- Zwei Tage vor Donnerstag, dem 18. März 2027, ist Dienstag, der 16. März. -/
example : aenderungOhneDringlichkeit true true ⟨2027, 3, 16⟩ ⟨2027, 3, 18⟩ = some .ja ∧
    aenderungOhneDringlichkeit true true ⟨2027, 3, 17⟩ ⟨2027, 3, 18⟩ = some .nein ∧
    aenderungOhneDringlichkeit false true ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩ = some .nein := by decide +kernel

/-- 17 anwesend, neun dafür einschließlich des Vorsitzes, eine davon befangen: ohne sie acht von 16, bei Gleichstand entscheidet
der Vorsitz, der Beschluss steht. Stimmte der Vorsitz dagegen (zehn Ja ohne ihn, zwei befangen: acht von 15), ebenfalls; erst drei
befangene Ja (sieben von 14) heben die Mehrheit auf. Ein nie gefasster Beschluss ist nicht aufzuheben. -/
example : aufhebbar 17 8 1 1 true ⟨2027, 3, 16⟩ ⟨2027, 9, 16⟩ = some .nein ∧
    aufhebbar 17 10 3 3 false ⟨2027, 3, 16⟩ ⟨2027, 9, 16⟩ = some .ja ∧
    aufhebbar 17 10 3 3 false ⟨2027, 3, 16⟩ ⟨2027, 9, 17⟩ = some .nein ∧
    aufhebbar 17 10 2 2 false ⟨2027, 3, 16⟩ ⟨2027, 9, 16⟩ = some .nein ∧
    aufhebbar 17 5 1 0 false ⟨2027, 3, 16⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    aufhebbar 10 9 5 0 false ⟨2027, 3, 16⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    befangen ⟨false, angehoerig .ehegatte false, false, .nein, .nein⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    befangen ⟨false, .nein, true, .nein, .ja⟩ ⟨2027, 3, 16⟩ = some .ja ∧
    befangen ⟨false, .nein, false, .nein, .nein⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.SbgGO.Sitzung
