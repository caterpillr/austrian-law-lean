import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Garagengesetz 2008: kraftbetriebene Parkeinrichtungen und Betrieb (§§ 9, 11 bis 16, 18 bis 20, 23, 24 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026: § 9 `LWI40001279`, § 11 `LWI40001281`, § 12 `LWI40001282`,
§ 13 `LWI40001283`, § 14 `LWI40001284`, § 15 `LWI40001285`, § 16 `LWI40001286`, § 18 `LWI40001288`, § 19 `LWI40016500`
(seit 14. Dezember 2023; davor `LWI40001289`), § 20 `LWI40001290`, § 23 `LWI40001293`, § 24 `LWI40001294`. Die übrigen
Fassungen beginnen im RIS am 1. Jänner 2014. Stammfassung LGBl. für Wien Nr. 34/2009.

Zitate:
* **§ 9 Abs 3:** „Die Errichtung und wesentliche Änderung von kraftbetriebenen Parkeinrichtungen bedarf der Erstellung von Unterlagen für die kraftbetriebenen Parkeinrichtungen (§ 10) und einer Abnahmeprüfung (§ 12) sowie einer Anzeige (§ 13) bei der Behörde. Automatische Parksysteme bedürfen überdies einer Vorprüfung (§ 11).“
* **§ 9 Abs 4 Z 6:** „die Erhöhung der Beanspruchungen auf das Bauwerk durch die Einwirkungen (Kräfte) infolge des Betriebes der kraftbetriebenen Parkeinrichtung um mehr als 10% bezogen auf die Angaben bei der Errichtung der kraftbetriebenen Parkeinrichtung.“
* **§ 11 Abs 3:** „Nach Vorliegen des Gutachtens über die Vorprüfung darf mit der Bauausführung des automatischen Parksystems begonnen werden.“
* **§ 13 Abs 3 Z 2:** „der Austausch gleichartiger Bauteile einer kraftbetriebenen Parkeinrichtung.“
* **§ 19:** „Der Gebrauch von offenem Licht und Feuer wie auch das Rauchen sind innerhalb der Anlagen zum Einstellen von Kraftfahrzeugen verboten.“
* **§ 23 Abs 2:** „Kraftbetriebene Parkeinrichtungen sind in Abständen von 12 Monaten zu überprüfen. Die genannte Frist darf um maximal 3 Monate überschritten werden. Der Stichtag für die nächst fällige regelmäßige Überprüfung bleibt dadurch unberührt.“
* **§ 24 Abs 3:** „Die Behörde hat kraftbetriebene Parkeinrichtungen mit Bescheid zu sperren, wenn sie“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit `stichtag` geben für einen Tag vor dem 1. Jänner 2014 (Beginn der Fassungen im RIS) `none`. § 19 gilt in
der geltenden Fassung seit 14. Dezember 2023; vorher stand in Abs 2 ein Lagerungsverbot, das es heute nicht mehr gibt
(`lagerungsverbotVor2023`). Übergangsfälle des § 62 (Verfahren 2009, Altbewilligungen) sind nicht modelliert; das Inkrafttreten
der Stammfassung LGBl. Nr. 34/2009 ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim VwGH und beim LVwG Wien mit der Norm `"GaragenG Wr 2008"` (VwGH 40 Treffer, LVwG 35); keiner der gesehenen
Rechtssätze betrifft §§ 9 bis 24. Die Entscheidungstexte sind nicht durchsucht.

## Befunde

* **Mehr als zehn Prozent, nicht zehn (`beanspruchung_zehn_prozent`):** Eine Erhöhung der Kräfte um genau 10 vH ist nicht
  wesentlich, 10,1 vH schon.
* **Ziviltechniker dürfen die Vorprüfung nicht machen (`vorpruefung_nur_aufzugspruefer`):** Nach dem Wortlaut sind sie nur für
  Abnahme- und regelmäßige Überprüfungen nicht-automatisch bewegter Einrichtungen zugelassen.
* **Der letzte Tag liegt drei Monate nach dem Jahresstichtag (`ueberpruefung_grenze`):** Der nächste Stichtag richtet sich
  weiter nach dem Bezugstag, nicht nach dem Tag der verspäteten Überprüfung.

## Nicht modelliert

* § 9 Abs 1: Pflicht, dem Gesetz zu entsprechen: ohne eigene Voraussetzung.
* § 9 Abs 2: ‚durch Berechtigte‘: die Berechtigung richtet sich nach anderen Vorschriften.
* § 10 (Inhalt der Unterlagen und Unterschriften), § 17 und § 22 (allgemeine Betreiberpflichten), § 21, § 25 (Prüfbuch).
* § 13 Abs 2 (Hinterlegung im Prüfbuch), § 19 Satz 1 (die Verbote selbst), § 20 Abs 1 bis 3, § 23 Abs 3, § 24 Abs 2 (Meldung und
  Gutachten nach Unfällen).
* Die Gefährdungs- und Sicherheitsbegriffe (Stand der Technik, § 16 Abs 1; § 18 Widerspruch zu § 6) sind Eingaben.
-/
-- Modultabelle: §§ 9, 11 bis 16, 18 bis 20, 23, 24 Wiener Garagengesetz 2008 | `beanspruchung_zehn_prozent`, `vorpruefung_nur_aufzugspruefer`, `ueberpruefung_grenze`

namespace AustrianLawLean.WrGarG.Parkeinrichtungen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Gilt das Gesetz (in der Fassung des RIS) am Stichtag? -/
def abRis (stichtag : Datum) : Bool := !Datum.lt stichtag ⟨2014, 1, 1⟩

/-! ## § 9: Wesentliche Änderung und nötige Schritte -/

/-- Was an einer kraftbetriebenen Parkeinrichtung geändert wird. -/
structure Aenderung where
  anzahlStellplaetze : Bool
  nennlast : Bool
  /-- Funktioneller Ablauf oder Sicherheitseinrichtungen im Bereich der Ein- und Ausfahrtsräume. -/
  ablaufOderSicherheit : Bool
  artDerBenuetzung : Bool
  antriebsart : Bool
  /-- Beanspruchung des Bauwerks bei der Errichtung (beliebige Einheit). -/
  kraftBisher : Nat
  /-- Beanspruchung nach der Änderung. -/
  kraftNeu : Nat
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Z 6: Erhöhung um mehr als 10 vH der Angaben bei der Errichtung (ganzzahlig: 10 · neu > 11 · bisher). -/
def beanspruchungErhoeht (bisher neu : Nat) : Bool := decide (11 * bisher < 10 * neu)

/-- § 9 Abs 4: Wesentlich ist jede der sechs Änderungen. -/
def wesentlich (a : Aenderung) : Bool :=
  a.anzahlStellplaetze || a.nennlast || a.ablaufOderSicherheit || a.artDerBenuetzung || a.antriebsart ||
    beanspruchungErhoeht a.kraftBisher a.kraftNeu

/-- Keine der sechs Änderungen, aber Erhöhung der Kräfte: genau 10 vH nicht wesentlich, darüber wesentlich. -/
theorem beanspruchung_zehn_prozent :
    wesentlich ⟨false, false, false, false, false, 1000, 1100⟩ = false ∧
    wesentlich ⟨false, false, false, false, false, 1000, 1101⟩ = true ∧
    wesentlich ⟨false, false, false, false, false, 1000, 900⟩ = false ∧
    wesentlich ⟨false, false, false, false, true, 1000, 1000⟩ = true := by decide

/-- Art der Parkeinrichtung. -/
inductive Systemart where
  | nichtAutomatisch
  | teilweiseAutomatisch
  | automatisch
  deriving DecidableEq, Repr

/-- Was zu tun ist. -/
structure Schritte where
  unterlagen : Bool
  vorpruefung : Bool
  abnahmepruefung : Bool
  anzeige : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 3 und § 13 Abs 3: Errichtung und wesentliche Änderung brauchen Unterlagen, Abnahmeprüfung und Anzeige; automatische
Parksysteme überdies eine Vorprüfung. Sonstige Änderungen und der Austausch gleichartiger Bauteile
(`gleichartigerAustausch`) brauchen keine Anzeige. Ob für sonstige Änderungen die anderen Schritte verlangt sind, sagt Abs 3
nicht (Lesart: Abs 3 nennt nur die wesentliche Änderung, also ist kein Schritt verlangt). -/
def schritte (art : Systemart) (errichtung wesentlicheAenderung gleichartigerAustausch : Bool) : Schritte :=
  let noetig := errichtung || wesentlicheAenderung
  { unterlagen := noetig, vorpruefung := noetig && (art == .automatisch), abnahmepruefung := noetig,
    anzeige := noetig && (errichtung || !gleichartigerAustausch) }

/-- Nur automatische Systeme brauchen eine Vorprüfung, und nur bei Errichtung oder wesentlicher Änderung. -/
theorem vorpruefung_gdw (art : Systemart) (e w g : Bool) :
    (schritte art e w g).vorpruefung = true ↔ (e = true ∨ w = true) ∧ art = .automatisch := by
  cases art <;> cases e <;> cases w <;> cases g <;> decide

theorem garagen_schritte_beispiele :
    schritte .teilweiseAutomatisch true false false = ⟨true, false, true, true⟩ ∧
    schritte .automatisch false true false = ⟨true, true, true, true⟩ ∧
    schritte .automatisch false false false = ⟨false, false, false, false⟩ ∧
    (schritte .nichtAutomatisch false true true).anzeige = false := by decide

/-- § 11 Abs 3: Mit der Bauausführung eines automatischen Systems darf erst nach dem Gutachten über die Vorprüfung begonnen
werden (notwendige Bedingung; baurechtliche Bewilligungen sind nicht Teil dieser Regel). -/
def baubeginnNichtGesperrt (art : Systemart) (gutachtenVorpruefung : Bool) : Bool :=
  art != .automatisch || gutachtenVorpruefung

theorem automatisch_ohne_gutachten_kein_baubeginn :
    baubeginnNichtGesperrt .automatisch false = false ∧ baubeginnNichtGesperrt .automatisch true = true ∧
    baubeginnNichtGesperrt .nichtAutomatisch false = true := by decide

/-! ## §§ 12 und 15: Wer prüfen darf -/

/-- Art der Überprüfung. -/
inductive Pruefung where
  | vorpruefung
  | abnahme
  | regelmaessig
  | ausserordentlich
  deriving DecidableEq, Repr

/-- Wer prüft. -/
inductive Pruefer where
  /-- Aufzugsprüfer oder Aufzugsprüferin nach dem Wiener Aufzugsgesetz 2006. -/
  | aufzugspruefer
  /-- Ziviltechniker einschlägiger Fachgebiete oder technisches Büro einschlägiger Fachrichtung im Rahmen ihrer Befugnisse. -/
  | ziviltechnikerOderTechnischesBuero
  | sonstige
  deriving DecidableEq, Repr

/-- § 15 und § 23 Abs 4: Aufzugsprüfer für alles; Ziviltechniker und technische Büros nur für Abnahme- und regelmäßige
Überprüfungen nicht-automatisch bewegter Einrichtungen. Die außerordentliche Überprüfung ordnet § 23 Abs 4 für den
Aufzugsprüfer an. -/
def darfPruefen (art : Systemart) (p : Pruefung) : Pruefer → Bool
  | .aufzugspruefer => true
  | .ziviltechnikerOderTechnischesBuero =>
      art == .nichtAutomatisch && (p == .abnahme || p == .regelmaessig)
  | .sonstige => false

/-- Die Vorprüfung macht nur der Aufzugsprüfer. -/
theorem vorpruefung_nur_aufzugspruefer (art : Systemart) (p : Pruefer) :
    darfPruefen art .vorpruefung p = true ↔ p = .aufzugspruefer := by
  cases art <;> cases p <;> decide

theorem pruefer_beispiele :
    darfPruefen .nichtAutomatisch .abnahme .ziviltechnikerOderTechnischesBuero = true ∧
    darfPruefen .teilweiseAutomatisch .abnahme .ziviltechnikerOderTechnischesBuero = false ∧
    darfPruefen .nichtAutomatisch .ausserordentlich .ziviltechnikerOderTechnischesBuero = false ∧
    darfPruefen .nichtAutomatisch .regelmaessig .sonstige = false := by decide

/-! ## §§ 12, 14, 16: Gutachten, Betrieb, Krafträder -/

/-- § 12 Abs 5: Das Gutachten über die Abnahmeprüfung wird ausgestellt, wenn die gesetzmäßige Ausführung festgestellt wird und
Mängelfreiheit besteht. -/
def abnahmeGutachten (gesetzmaessig mangelfrei : Bool) : Bool := gesetzmaessig && mangelfrei

/-- § 14: Mit Anzeige unter Anschluss des Gutachtens über die Abnahmeprüfung ist der Betrieb zulässig. Fehlt eines davon,
fehlt die Voraussetzung (vgl. § 24 Abs 3 Z 4, Sperre bei Betrieb vor der Anzeige). `true` heißt nur: § 14 ist erfüllt; §§ 18
und 24 können den Betrieb dennoch ausschließen. Vor dem Gesetz rechtskräftig bewilligte Einrichtungen bleiben nach § 62 Abs 4
unberührt (`altbewilligung`: `none`, das alte Recht ist nicht gelesen). -/
def betriebZulaessig (stichtag : Datum) (altbewilligung anzeigeErstattet gutachtenAngeschlossen : Bool) : Option Bool :=
  if !abRis stichtag || altbewilligung then none else some (anzeigeErstattet && gutachtenAngeschlossen)

/-- § 16 Abs 2: Krafträder oder Fahrräder auf Lastaufnahmemitteln nur, wenn vom Errichter vorgesehen und gegen unbeabsichtigtes
Bewegen wirksam gesichert. `true` heißt nur: diese notwendigen Voraussetzungen liegen vor. -/
def zweiradAbstellenNichtAusgeschlossen (vomErrichterVorgesehen gesichert : Bool) : Bool := vomErrichterVorgesehen && gesichert

theorem betrieb_und_zweirad :
    betriebZulaessig ⟨2026, 1, 1⟩ false true true = some true ∧ betriebZulaessig ⟨2026, 1, 1⟩ false true false = some false ∧
    betriebZulaessig ⟨2013, 12, 31⟩ false true true = none ∧ betriebZulaessig ⟨2026, 1, 1⟩ true false false = none ∧ zweiradAbstellenNichtAusgeschlossen true false = false ∧
    zweiradAbstellenNichtAusgeschlossen true true = true ∧ abnahmeGutachten true false = false ∧
    abnahmeGutachten true true = true := by decide

/-! ## § 23: Regelmäßige Überprüfung -/

/-- Der n-te Stichtag (n = 1, 2, …) nach dem ersten Bezugstag, in Abständen von 12 Monaten. Welcher Tag den Rhythmus beginnt,
sagt § 23 nicht; Eingabe `bezug`. -/
def stichtag (bezug : Datum) (n : Nat) : Datum := Datum.plusMonate bezug (12 * n)

/-- § 23 Abs 2 Satz 2: letzter Tag der zulässigen Überschreitung, drei Monate nach dem Stichtag. -/
def spaetestensRechnerisch (bezug : Datum) (n : Nat) : Datum := Datum.plusMonate (stichtag bezug n) 3

/-- § 23 Abs 2: War die Überprüfung am Tag `tag` noch nicht zu spät? Eine Untergrenze (zu früh) prüft die Funktion nicht. Fällt der letzte Tag auf einen freien Tag, ist die
Verschiebung nach § 33 Abs 2 AVG eine offene Lesart (die Frist ist eine Pflicht zum Überprüfenlassen, keine Verfahrensfrist).
Ein Prüftag vor dem Bezugstag oder vor dem 1. Jänner 2014 ist keine zulässige Eingabe (`none`). -/
def ueberpruefungRechtzeitig (stand bezug : Datum) (n : Nat) (tag : Datum) : Option Wertung :=
  if !abRis stand || !abRis tag || Datum.lt tag bezug then none
  else some (rechtzeitigMitOderOhneVerschiebung (spaetestensRechnerisch bezug n) tag)

/-- Bezug 15. März 2025: erster Stichtag 15. März 2026, spätestens 15. Juni 2026 (ein Montag). Am 15. Juni noch rechtzeitig, am
16. Juni nicht. -/
theorem ueberpruefung_grenze :
    stichtag ⟨2025, 3, 15⟩ 1 = ⟨2026, 3, 15⟩ ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 15⟩ 1 ⟨2026, 6, 15⟩ = some .ja ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 15⟩ 1 ⟨2026, 6, 16⟩ = some .nein ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 15⟩ 2 ⟨2027, 6, 15⟩ = some .ja ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 15⟩ 1 ⟨2025, 3, 14⟩ = none ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2012, 3, 15⟩ 1 ⟨2013, 12, 31⟩ = none := by decide +kernel

/-- Fällt der letzte Tag auf einen Sonntag (14. Juni 2026), ist der folgende Montag offen. -/
theorem ueberpruefung_sonntag :
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 14⟩ 1 ⟨2026, 6, 15⟩ = some .offen ∧
    ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 14⟩ 1 ⟨2026, 6, 14⟩ = some .ja := by decide +kernel

/-! ## § 24: Außerbetriebnahme und Sperre -/

/-- Zustände, die eine Sperre auslösen (§ 24 Abs 3 Z 1 bis 4). -/
structure Zustand where
  /-- Mangelhaft **und** nicht betriebssicher (Z 1 verlangt beides). -/
  mangelhaftUndUnsicher : Bool
  gefahrOderUnzumutbar : Bool
  nichtVorschriftsmaessigUeberprueft : Bool
  betriebVorAnzeige : Bool
  /-- Augenscheinlich keine Gefahr für Leben oder Gesundheit von Menschen. -/
  augenscheinlichKeineGefahr : Bool
  deriving DecidableEq, Repr

/-- Folge für die Behörde. -/
inductive Sperre where
  | keinGrund
  /-- Sie hat zu sperren. -/
  | sperren
  /-- Sie darf von der sofortigen Sperre absehen. -/
  | absehenMoeglich
  deriving DecidableEq, Repr

/-- § 24 Abs 3: Sperre bei jedem der vier Gründe; besteht augenscheinlich keine Gefahr, darf von der **sofortigen** Sperre
abgesehen werden. -/
def sperre (z : Zustand) : Sperre :=
  if z.mangelhaftUndUnsicher || z.gefahrOderUnzumutbar || z.nichtVorschriftsmaessigUeberprueft || z.betriebVorAnzeige then
    if z.augenscheinlichKeineGefahr then .absehenMoeglich else .sperren
  else .keinGrund

theorem garagen_sperre_beispiele :
    sperre ⟨false, false, false, true, false⟩ = .sperren ∧ sperre ⟨false, false, true, false, true⟩ = .absehenMoeglich ∧
    sperre ⟨false, false, false, false, false⟩ = .keinGrund ∧ sperre ⟨true, false, false, false, false⟩ = .sperren := by decide

/-- § 24 Abs 4: Dem Antrag auf Aufhebung sind je nach Sperrgrund das Gutachten (Z 1 bis 3) und die Anzeige (Z 4) anzuschließen. -/
def belegeVollstaendig (z : Zustand) (gutachten anzeige : Bool) : Bool :=
  (!(z.mangelhaftUndUnsicher || z.gefahrOderUnzumutbar || z.nichtVorschriftsmaessigUeberprueft) || gutachten) &&
    (!z.betriebVorAnzeige || anzeige)

/-- § 24 Abs 1: Wer eine Einrichtung als nicht betriebssicher erkennt, muss sie unverzüglich außer Betrieb setzen; sie darf
erst nach Behebung wieder benützt werden. Gesperrte dürfen erst nach Aufhebung der Sperre wieder benützt werden (Abs 4). -/
def benuetzungNichtGesperrt (nichtBetriebssicherErkannt behoben gesperrt sperreAufgehoben : Bool) : Bool :=
  (!nichtBetriebssicherErkannt || behoben) && (!gesperrt || sperreAufgehoben)

theorem belege_und_benuetzung :
    belegeVollstaendig ⟨false, false, false, true, false⟩ true false = false ∧
    belegeVollstaendig ⟨false, false, false, true, false⟩ false true = true ∧
    belegeVollstaendig ⟨true, false, false, false, false⟩ false true = false ∧
    benuetzungNichtGesperrt false false true false = false ∧ benuetzungNichtGesperrt true true false false = true ∧
    benuetzungNichtGesperrt true false false false = false := by decide

/-! ## §§ 18 bis 20: Betrieb der Anlagen -/

/-- § 18: Widerspricht der Betrieb § 6, hat die Behörde ihn zu untersagen; die Untersagung ist auf Antrag aufzuheben, wenn
ausreichende Vorkehrungen getroffen sind. `ja`: Der Betrieb ist zu untersagen oder bleibt untersagt. Widerspruch und Genügen
der Vorkehrungen sind Wertungen. -/
def untersagt (widerspruchZuParagraph6 : Wertung) (antragAufAufhebung : Bool) (vorkehrungenGenuegen : Wertung) : Wertung :=
  Wertung.und widerspruchZuParagraph6
    (Wertung.nicht (Wertung.und (Wertung.ofBool antragAufAufhebung) vorkehrungenGenuegen))

/-- § 19 Satz 2: Die Verbote sind im Inneren anzuschlagen, bei Anlagen mit mehr als 1.600 m² Nutzfläche auch vor der Einfahrt. -/
def anschlagVorEinfahrt (nutzflaecheM2 : Nat) : Bool := decide (1600 < nutzflaecheM2)

/-- § 19 Abs 2 in der Fassung bis 13. Dezember 2023: In Anlagen durften leicht brennbare Gegenstände, brandfördernde Stoffe
und brennbare Flüssigkeiten und Gase (außer in Kraftstoffbehältern) nicht gelagert werden. Seit 14. Dezember 2023 steht das
nicht mehr im § 19; ob andere Vorschriften dasselbe verlangen, ist nicht gelesen (`none`). -/
def lagerungsverbotVor2023 (stichtag : Datum) : Option Bool :=
  if !abRis stichtag then none else if Datum.lt stichtag ⟨2023, 12, 14⟩ then some true else none

theorem garagen_betrieb_beispiele :
    untersagt .ja false .ja = .ja ∧ untersagt .ja true .ja = .nein ∧ untersagt .nein false .nein = .nein ∧
    anschlagVorEinfahrt 1600 = false ∧ anschlagVorEinfahrt 1601 = true ∧
    lagerungsverbotVor2023 ⟨2023, 12, 13⟩ = some true ∧ lagerungsverbotVor2023 ⟨2023, 12, 14⟩ = none := by decide

-- § 23: Der Bezugstag selbst ist ein zulässiger Prüftag.
example : ueberpruefungRechtzeitig ⟨2026, 1, 1⟩ ⟨2025, 3, 15⟩ 1 ⟨2025, 3, 15⟩ = some .ja := by decide +kernel

end AustrianLawLean.WrGarG.Parkeinrichtungen
