import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Feuerwehrgesetz 2019: Kostenersatz, Entschädigung und Strafrahmen

Fassung: RIS, Burgenländisches Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20001250, Bgld. Feuerwehrgesetz 2019, Bgld. FwG 2019, LGBl.Nr. 100/2019).
Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 64 Abs 1** (`LBG40021963`): „Soweit gesetzlich nichts anderes festgelegt ist, hat jeder, in dessen Interesse die Feuerwehr tätig wird, der Feuerwehr die dadurch entstehenden Kosten zu ersetzen, es sei denn, die
  Feuerwehr wird 1. bei Bränden, 2. bei Elementarereignissen zur Setzung von Erstmaßnahmen zur Abwehr von drohender und zur Beseitigung unmittelbarer Gefahr oder 3. bei Unfällen und akuten Notfällen zur Rettung von
  Menschen und Tieren tätig. Die Kosten für im Rahmen von Einsätzen gemäß Abs. 1 Z 1 nach den Grundsätzen der Notwendigkeit und Zweckmäßigkeit verbrauchten Sondereinsatzmittel und Verbrauchsgüter (zB Schaummittel,
  Löschpulver, Löschgase, Atemfilter, Atemluft, Bindemittel für Chemikalien, Betriebsmittel usw.) sind jedenfalls zu ersetzen.“
* **§ 64 Abs 3** (`LBG40021963`): „Wer vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der den Einsatz einer Feuerwehr bedingt, oder wer ohne hinreichenden Grund das Ausrücken einer Feuerwehr veranlasst,
  hat der Feuerwehr die Kosten des Einsatzes und die dabei der Feuerwehr entstandenen Schäden unter Bedachtnahme auf die einschlägigen zivilrechtlichen Vorschriften zu ersetzen.“
* **§ 64 Abs 4** (`LBG40021963`, gekürzt): „Die Gemeinde, in der der Einsatzort liegt, hat einer pflichtbereichsfremden Feuerwehr die Kosten für ihre beim Einsatz verbrauchten Sondereinsatzmittel und Verbrauchsgüter
  […] über Aufforderung zu ersetzen, sofern 1. ihr Einsatz auf Grund einer Anordnung der Behörde oder des Feuerwehr-Einsatzleiters (§§ 5 und 33) erfolgte und 2. keine Kostenersatzpflicht Dritter gemäß Abs. 1, 2 oder 3 besteht.“
* **§ 65 Abs 1 Satz 1 und 2** (`LBG40021964`): „Der Feuerwehrdienst ist von den Mitgliedern der Freiwilligen Feuerwehren grundsätzlich unentgeltlich zu leisten, jedoch kann ihnen im Einzelfall bei Einsätzen im Rahmen der örtlichen
  Feuer- und Gefahrenpolizei von der Standortgemeinde auf Antrag ein nachgewiesener Verdienstentgang oder ein glaubhaft gemachter Einkommensverlust, den sie bei Einsätzen, erlitten haben, ersetzt werden. Anträge auf Entschädigung
  sind bei der Standortgemeinde innerhalb eines Jahres unter Anschluss der erforderlichen Nachweise und Belege einzubringen.“
* **§ 65 Abs 2 Satz 2** (`LBG40021964`): „Der Ersatz der erlittenen Schäden ist vom Feuerwehrmitglied unverzüglich, längstens jedoch 14 Tage nach Beendigung des Einsatzes, der Übung oder der Ausbildungsveranstaltung, unter Anschluss der
  erforderlichen Nachweise und Belege beim Ersatzpflichtigen zu beantragen.“
* **§ 65 Abs 3 Satz 1** (`LBG40021964`): „Der Landesfeuerwehrverband ist verpflichtet, mit Zustimmung der Landesregierung für die Mitglieder der Freiwilligen Feuerwehren zur Deckung der aus deren Tätigkeit allenfalls
  entstandenen Schadenersatzansprüche eine Haftpflichtversicherung mit einer Mindestversicherungssumme von drei Millionen Euro abzuschließen.“
* **§ 82** (`LBG40021981`): „(1) Sofern keine gerichtlich strafbare Handlung vorliegt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 1 500 Euro zu bestrafen, wer vorsätzlich
  1. den Einsatz einer Feuerwehr in Erfüllung der ihr gemäß § 23 obliegenden Aufgaben behindert oder vereitelt; 2. die Hilfe der Feuerwehr missbräuchlich oder mutwillig in Anspruch nimmt; […] (2) Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Bgld. FwG 2019 §64" --gericht Vwgh` und `ris.py judikatur "Feuerwehrgesetz §64" --gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehr Kostenersatz Einsatz" --gericht Justiz` (0 Treffer). Zu §§ 64, 65 oder 82 wurde kein Rechtssatz gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Kostenfrei sind nur Brand, Erstmaßnahmen bei Elementarereignissen und Rettung (`kostenfolge_alle_nur_sonstiges`):** Wer die Feuerwehr bei einem Elementarereignis über die Erstmaßnahmen hinaus in Anspruch nimmt (etwa das spätere Auspumpen eines Kellers),
  zahlt die Kosten; im Tiroler Landes-Feuerwehrgesetz 2001 ist jeder Einsatz bei „Elementarereignissen“ kostenfrei (`TirLFG.Kosten.Anlass.kostenersatz`). Der Vergleich beider Gesetze am selben Einsatz steht im Fall dieser Familie.
* **Beim Brand sind die Sondereinsatzmittel jedenfalls zu ersetzen (`brand_nur_sondereinsatzmittel`):** Der Einsatz selbst ist kostenfrei, die verbrauchten Sondereinsatzmittel nicht; das Modell nennt dafür die Kostenfolge `nurSondereinsatzmittel`.
* **Fristen der Entschädigung (`antrag_fristen_grenzen`):** Der Antrag auf Verdienstentgang ist innerhalb eines Jahres, der auf Ersatz persönlicher Sachwerte binnen 14 Tagen nach dem Einsatz zu stellen. Der Wortlaut des Abs 1 nennt den Beginn der Jahresfrist nicht; das Modell nimmt als **Lesart** das Ende des Einsatzes an.
* **Versicherungssumme (`versicherung_grenze`):** Drei Millionen Euro sind noch ausreichend, ein Cent weniger nicht.

## Nicht modelliert

* § 62 und § 63 (Kosten des Feuerwehrwesens, Finanzierung des Landesfeuerwehrverbands), § 64 Abs 2 und Abs 5 bis 7 (Brandsicherheitswache, Betriebsfeuerwehr, Verfahren, Tarifordnung), § 65 Abs 1 Satz 3 (überörtliche Einsätze) und Abs 2 Satz 1, 3 und 4, § 66, § 17 (Entschädigung bei Hilfeleistung und Duldung), § 82 Abs 1 Z 3 bis 8.
* Der Betrag des Kostenersatzes und die Beweislast; was „grob fahrlässig“, „ohne hinreichenden Grund“, „missbräuchlich“ und „mutwillig“ bedeuten (Wertungen, hier Parameter); der Beginn der Frist des § 65 Abs 1 im Wortlaut.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldFwG.Kosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 64: Kostenersatz -/

/-- Anlass der Tätigkeit der Feuerwehr (§ 64 Abs 1). -/
inductive Anlass where
  /-- Brand (Z 1). -/
  | brand
  /-- Elementarereignis, Erstmaßnahmen zur Abwehr drohender und Beseitigung unmittelbarer Gefahr (Z 2). -/
  | elementarErstmassnahme
  /-- Elementarereignis, weitere Tätigkeit nach den Erstmaßnahmen (etwa das spätere Auspumpen eines Kellers). -/
  | elementarWeitere
  /-- Unfall oder akuter Notfall zur Rettung von Menschen und Tieren (Z 3). -/
  | rettung
  /-- Jede andere Tätigkeit im Interesse einer Person. -/
  | sonstigesInteresse
  deriving DecidableEq, Repr

/-- Kostenfolge der Tätigkeit nach Abs 1. -/
inductive Kostenfolge where
  /-- Die Feuerwehr tätig ohne Kostenersatz. -/
  | keine
  /-- Der Einsatz ist kostenfrei, die verbrauchten Sondereinsatzmittel und Verbrauchsgüter sind „jedenfalls zu ersetzen“ (Abs 1 Satz 2; nur bei Z 1). -/
  | nurSondereinsatzmittel
  /-- Alle entstehenden Kosten sind zu ersetzen. -/
  | alle
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Kostenfolge nach dem Anlass. -/
def Anlass.kostenfolge : Anlass → Kostenfolge
  | .brand => .nurSondereinsatzmittel
  | .elementarErstmassnahme => .keine
  | .rettung => .keine
  | .elementarWeitere => .alle
  | .sonstigesInteresse => .alle

/-- Befund: Alle Kosten sind zu ersetzen genau bei den Anlässen, die nicht unter Z 1 bis 3 fallen. -/
theorem kostenfolge_alle_nur_sonstiges (a : Anlass) :
    a.kostenfolge = .alle ↔ (a = .elementarWeitere ∨ a = .sonstigesInteresse) := by
  cases a <;> decide

/-- Befund: Nur beim Brand ist die Kostenfolge „nur Sondereinsatzmittel“. -/
theorem brand_nur_sondereinsatzmittel (a : Anlass) : a.kostenfolge = .nurSondereinsatzmittel ↔ a = .brand := by
  cases a <;> decide

/-- § 64 Abs 3: Kostenersatz des Verursachers: „vorsätzlich oder grob fahrlässig“ (Wertung) oder „ohne hinreichenden Grund“ ausgerückt (Wertung); verbunden durch „oder“. Ein `ja` heißt: Einsatzkosten und Schäden sind zu ersetzen. -/
def verursacherErsatz (vorsatzOderGrobeFahrlaessigkeit ohneHinreichendenGrund : Wertung) : Wertung :=
  Wertung.oder vorsatzOderGrobeFahrlaessigkeit ohneHinreichendenGrund

/-- § 64 Abs 4: Muss die Gemeinde des Einsatzortes der pflichtbereichsfremden Feuerwehr die Sondereinsatzmittel ersetzen? Pflichtbereichsfremde Feuerwehr, Einsatz auf Anordnung der Behörde oder des Einsatzleiters, keine Kostenersatzpflicht Dritter. -/
def gemeindeErsetztSondermittel (pflichtbereichsfremd angeordnet dritteErsatzpflichtig : Bool) : Bool :=
  pflichtbereichsfremd && angeordnet && !dritteErsatzpflichtig

/-- Befund: Ist ein Dritter nach Abs 1 bis 3 ersatzpflichtig, entfällt die Pflicht der Gemeinde (für jede Kombination der übrigen Tatsachen). -/
theorem gemeinde_nicht_bei_dritten (p a : Bool) : gemeindeErsetztSondermittel p a true = false := by
  simp [gemeindeErsetztSondermittel]

/-- Beispiele (alle Ausgänge): Brand: nur Sondereinsatzmittel; weitere Hilfe nach einem Unwetter: alle Kosten; Rettung: keine; die Gemeinde ersetzt bei Anordnung und fehlendem Dritten, nicht bei fehlender Anordnung. -/
theorem kosten_beispiele :
    Anlass.brand.kostenfolge = .nurSondereinsatzmittel ∧ Anlass.elementarWeitere.kostenfolge = .alle ∧ Anlass.rettung.kostenfolge = .keine ∧
    Anlass.elementarErstmassnahme.kostenfolge = .keine ∧ verursacherErsatz .nein .nein = .nein ∧ verursacherErsatz .nein .offen = .offen ∧
    verursacherErsatz .ja .offen = .ja ∧ gemeindeErsetztSondermittel true true false = true ∧ gemeindeErsetztSondermittel true false false = false := by
  decide

/-! ## § 65: Entschädigung und Versicherungsschutz -/

/-- § 65 Abs 1 Satz 2: Der Antrag auf Entschädigung wird „innerhalb eines Jahres“ eingebracht. **Lesart:** Das Jahr beginnt mit dem Ende des Einsatzes (der Wortlaut nennt den Fristbeginn nicht) und endet am Jahrestag; der Jahrestag zählt noch mit. -/
def entschaedigungsantragRechtzeitig (einsatzende antrag : Datum) : Bool := Datum.le antrag (Datum.plusJahre einsatzende 1)

/-- § 65 Abs 2 Satz 2: Der Ersatz der Schäden an persönlichen Sachwerten ist „längstens jedoch 14 Tage nach Beendigung des Einsatzes“ zu beantragen: spätestens am 14. Tag danach. -/
def sachschadenantragRechtzeitig (ende antrag : Datum) : Bool := Datum.le antrag (Datum.plusTage ende 14)

/-- § 65 Abs 3 Satz 1: Die Mindestversicherungssumme der Haftpflichtversicherung: drei Millionen Euro, in Cent. -/
def versicherungssummeAusreichend (summeCent : Nat) : Bool := decide (300000000 ≤ summeCent)

/-- Beispiel (beide Seiten der Fristen und der Summe): Endet der Einsatz am 10. Juni 2026, ist der Antrag auf Verdienstentgang am 10. Juni 2027 noch, am 11. Juni 2027 nicht mehr rechtzeitig; der auf Ersatz persönlicher Sachwerte am 24. Juni 2026 noch,
    am 25. Juni 2026 nicht mehr. Drei Millionen Euro genügen, ein Cent weniger nicht. -/
theorem antrag_fristen_grenzen :
    entschaedigungsantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2027, 6, 10⟩ = true ∧ entschaedigungsantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2027, 6, 11⟩ = false ∧
    sachschadenantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 24⟩ = true ∧ sachschadenantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 25⟩ = false := by
  unfold entschaedigungsantragRechtzeitig sachschadenantragRechtzeitig
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiel (Summe, beide Seiten). -/
theorem versicherung_grenze : versicherungssummeAusreichend 300000000 = true ∧ versicherungssummeAusreichend 299999999 = false := by decide

/-! ## § 82: Verwaltungsübertretungen -/

/-- § 82 Abs 1 und 2: Liegt eine Verwaltungsübertretung nach § 82 vor? Nur bei Vorsatz (oder dessen Versuch), „sofern keine gerichtlich strafbare Handlung vorliegt“. Ein `false` heißt: keine Verwaltungsübertretung nach dieser Bestimmung
    (das sagt nichts über andere Vorschriften). -/
def verwaltungsuebertretung (vorsaetzlich gerichtlichStrafbar : Bool) : Bool := vorsaetzlich && !gerichtlichStrafbar

/-- § 82 Abs 1: Höchststrafe in Cent: 1 500 Euro. -/
def hoechststrafeCent : Nat := 150000

/-- Beispiel (alle Ausgänge): Vorsätzlich ohne gerichtliche Strafbarkeit ist strafbar, fahrlässig nicht, bei gerichtlicher Strafbarkeit nicht; der Rahmen ist 1 500 Euro. -/
theorem uebertretung_beispiele :
    verwaltungsuebertretung true false = true ∧ verwaltungsuebertretung false false = false ∧ verwaltungsuebertretung true true = false ∧
    hoechststrafeCent = 1500 * 100 := by
  decide

end AustrianLawLean.BgldFwG.Kosten
