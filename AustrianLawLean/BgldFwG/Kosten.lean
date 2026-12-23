import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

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

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Bgld. FwG 2019 §64" --gericht Vwgh` und `ris.py judikatur "Feuerwehrgesetz §64" --gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehr Kostenersatz Einsatz" --gericht Justiz` (0 Treffer). Zu §§ 64, 65 oder 82 wurde kein Rechtssatz gefunden. Dieses Modul trifft keine Rechtsprechungsaussage. Am 22. Dezember 2026 zusätzlich beim OGH (Rechtssätze) mit den Suchworten ‚Feuerwehr Kostenersatz‘ und ‚Feuerwehreinsatz Kosten‘ gesucht: keine Treffer. Zum Vorgängergesetz (Bgld. FeuerwehrG 1994) hat der VwGH am 12. 12. 2013, 2012/06/0172, ausgesprochen, dass es keine Bestimmung über die Geltendmachung der Kostenersatzansprüche im Verwaltungsweg enthält; das Modell stützt sich nicht darauf.

## Befunde

* **Nach § 64 Abs 1 sind nur Erstmaßnahmen und Rettung ganz kostenfrei (der Verursacher nach Abs 3 haftet daneben):** Beim Brand ist zwar der Einsatz kostenfrei, die verbrauchten Sondereinsatzmittel und Verbrauchsgüter sind aber „jedenfalls zu ersetzen“
  (Kostenfolge `nurSondereinsatzmittel`). Wer die Feuerwehr bei einem Elementarereignis über die Erstmaßnahmen hinaus in Anspruch nimmt (etwa das spätere Auspumpen eines Kellers),
  zahlt alle Kosten; im Tiroler Landes-Feuerwehrgesetz 2001 ist jeder Einsatz bei „Elementarereignissen“ kostenfrei (`TirLFG.Kosten.Anlass.kostenersatz`).
* **Fristen der Entschädigung (`antrag_fristen_grenzen`, `antrag_feiertag_offen`):** Der Antrag auf Verdienstentgang (Einsätze im Rahmen der örtlichen Feuer- und Gefahrenpolizei) ist innerhalb eines Jahres, der auf Ersatz persönlicher Sachwerte unverzüglich, längstens binnen 14 Tagen nach dem Einsatz zu stellen.
  Den Beginn der Jahresfrist nennt Abs 1 nicht; gerechnet werden das Ende des Einsatzes und das Bekanntwerden des Entgangs, bei Abweichung `offen`. Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht: Dazwischen ist das Ergebnis `offen`.
* **Versicherungssumme (`versicherung_grenze`):** Drei Millionen Euro sind noch ausreichend, ein Cent weniger nicht.

## Nicht modelliert

* § 62 und § 63 (Kosten des Feuerwehrwesens, Finanzierung des Landesfeuerwehrverbands), § 64 Abs 2 und Abs 5 bis 7 (Brandsicherheitswache, Betriebsfeuerwehr, Verfahren, Tarifordnung), § 65 Abs 1 Satz 3 (überörtliche Einsätze) und Abs 2 Satz 1, 3 und 4, § 66, § 17 (Entschädigung bei Hilfeleistung und Duldung), § 82 Abs 1 Z 3 bis 8.
* §§ 88 und 89 (Inkrafttreten am 1. Jänner 2020, Übergangsbestimmungen) enthalten keine Übergangsregel zu §§ 64, 65 und 82; ältere Sachverhalte (Bgld. FWG 1994) sind nicht modelliert; für Fristen mit Ende des Einsatzes vor dem 1. Jänner 2020 antwortet das Modell `offen`.
* Der Betrag des Kostenersatzes und die Beweislast; was „grob fahrlässig“, „ohne hinreichenden Grund“, „missbräuchlich“ und „mutwillig“ bedeuten (Wertungen, hier Parameter); welcher Beginn der Jahresfrist des § 65 Abs 1 gilt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 64, 65, 82 Bgld. FwG 2019 | `antrag_feiertag_offen`, `antrag_fristen_grenzen`

namespace AustrianLawLean.BgldFwG.Kosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Beginn der Geltung des Bgld. FwG 2019 (§ 88): 1. Jänner 2020. Davor antwortet das Modell bei den Fristen nicht. -/
def giltAb : Datum := ⟨2020, 1, 1⟩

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

/-- Ausgewiesen (entfaltet die Definition): Alle Kosten sind zu ersetzen genau bei den Anlässen, die nicht unter Z 1 bis 3 fallen. -/
theorem kostenfolge_alle_nur_sonstiges (a : Anlass) :
    a.kostenfolge = .alle ↔ (a = .elementarWeitere ∨ a = .sonstigesInteresse) := by
  cases a <;> decide

example := kostenfolge_alle_nur_sonstiges .elementarWeitere

/-- Ausgewiesen (entfaltet die Definition): Nur beim Brand ist die Kostenfolge „nur Sondereinsatzmittel“. -/
theorem brand_nur_sondereinsatzmittel (a : Anlass) : a.kostenfolge = .nurSondereinsatzmittel ↔ a = .brand := by
  cases a <;> decide

example := brand_nur_sondereinsatzmittel .brand

/-- Ausgewiesen (entfaltet die Definition): Ganz kostenfrei sind nur die Erstmaßnahmen beim Elementarereignis und die Rettung; der Brand ist es nicht. -/
theorem kostenfolge_keine_gdw (a : Anlass) : a.kostenfolge = .keine ↔ (a = .elementarErstmassnahme ∨ a = .rettung) := by
  cases a <;> decide

example := kostenfolge_keine_gdw .rettung

/-- § 64 Abs 3: Kostenersatz des Verursachers: „vorsätzlich oder grob fahrlässig“ (Wertung) oder „ohne hinreichenden Grund“ ausgerückt (Wertung); verbunden durch „oder“. Ein `ja` heißt: Einsatzkosten und Schäden sind zu ersetzen. -/
def verursacherErsatz (vorsatzOderGrobeFahrlaessigkeit ohneHinreichendenGrund : Wertung) : Wertung :=
  Wertung.oder vorsatzOderGrobeFahrlaessigkeit ohneHinreichendenGrund

/-- § 64 Abs 4: Muss die Gemeinde des Einsatzortes der pflichtbereichsfremden Feuerwehr die Sondereinsatzmittel ersetzen? Pflichtbereichsfremde Feuerwehr, Einsatz auf Anordnung der Behörde oder des Einsatzleiters, keine Kostenersatzpflicht Dritter, und „über Aufforderung“. -/
def gemeindeErsetztSondermittel (pflichtbereichsfremd angeordnet dritteErsatzpflichtig aufgefordert : Bool) : Bool :=
  pflichtbereichsfremd && angeordnet && !dritteErsatzpflichtig && aufgefordert

/-- Ausgewiesen (entfaltet die Definition): Ist ein Dritter nach Abs 1 bis 3 ersatzpflichtig, entfällt die Pflicht der Gemeinde (für jede Kombination der übrigen Tatsachen). -/
theorem gemeinde_nicht_bei_dritten (p a f : Bool) : gemeindeErsetztSondermittel p a true f = false := by
  simp [gemeindeErsetztSondermittel]

example := gemeinde_nicht_bei_dritten true true true

/-- Beispiele (alle Ausgänge): Brand: nur Sondereinsatzmittel; weitere Hilfe nach einem Unwetter: alle Kosten; Rettung: keine; die Gemeinde ersetzt bei Anordnung, fehlendem Dritten und Aufforderung, nicht ohne Anordnung oder ohne Aufforderung. -/
theorem kosten_beispiele :
    Anlass.brand.kostenfolge = .nurSondereinsatzmittel ∧ Anlass.elementarWeitere.kostenfolge = .alle ∧ Anlass.rettung.kostenfolge = .keine ∧
    Anlass.elementarErstmassnahme.kostenfolge = .keine ∧ verursacherErsatz .nein .nein = .nein ∧ verursacherErsatz .nein .offen = .offen ∧
    verursacherErsatz .ja .offen = .ja ∧ gemeindeErsetztSondermittel true true false true = true ∧ gemeindeErsetztSondermittel true false false true = false ∧
    gemeindeErsetztSondermittel true true false false = false := by
  decide

/-! ## § 65: Entschädigung und Versicherungsschutz -/

/-- § 65 Abs 1 Satz 2: Der Antrag auf Entschädigung wird „innerhalb eines Jahres“ eingebracht. Den Beginn nennt der Wortlaut nicht; gerechnet werden beide Lesarten: Ende des Einsatzes und Entstehen oder Bekanntwerden des Verdienstentgangs
    (`entgangBekannt`). Stimmen sie überein, ist das das Ergebnis, sonst `offen`; ebenso, wenn der Einsatz vor dem Geltungsbeginn endete. Ob das Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, ist offen (`Fristende.rechtzeitigMitOderOhneVerschiebung`). -/
def entschaedigungsantragRechtzeitig (einsatzende entgangBekannt antrag : Datum) : Wertung :=
  if Datum.lt einsatzende giltAb then .offen else
  let abEinsatz := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre einsatzende 1) antrag
  let abKenntnis := rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre entgangBekannt 1) antrag
  if abEinsatz = abKenntnis then abEinsatz else .offen

/-- § 65 Abs 2 Satz 2: Der Ersatz der Schäden an persönlichen Sachwerten ist „unverzüglich, längstens jedoch 14 Tage nach Beendigung des Einsatzes“ zu beantragen. Beides muss erfüllt sein: „unverzüglich“ ist eine Wertung, die 14 Tage sind die Höchstfrist
    (Verschiebung eines Endes an einem freien Tag offen). `offen` bei Ende vor dem Geltungsbeginn. -/
def sachschadenantragRechtzeitig (ende antrag : Datum) (unverzueglich : Wertung) : Wertung :=
  if Datum.lt ende giltAb then .offen else
  Wertung.und unverzueglich (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ende 14) antrag)

/-- § 65 Abs 3 Satz 1: Die Mindestversicherungssumme der Haftpflichtversicherung: drei Millionen Euro, in Cent. -/
def versicherungssummeAusreichend (summeCent : Nat) : Bool := decide (300000000 ≤ summeCent)

/-- Beispiel (beide Seiten der Fristen): Endet der Einsatz am 10. Juni 2026, ist der Antrag auf Verdienstentgang am 10. Juni 2027 (Donnerstag) noch, am 11. Juni 2027 nicht mehr rechtzeitig; der auf Ersatz persönlicher Sachwerte, unverzüglich gestellt,
    am 24. Juni 2026 noch, am 25. Juni 2026 nicht mehr. Ohne „unverzüglich“ genügt auch die Einhaltung der 14 Tage nicht. -/
theorem antrag_fristen_grenzen :
    entschaedigungsantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 10⟩ ⟨2027, 6, 10⟩ = .ja ∧ entschaedigungsantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 10⟩ ⟨2027, 6, 11⟩ = .nein ∧
    entschaedigungsantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 9, 1⟩ ⟨2027, 6, 11⟩ = .offen ∧ entschaedigungsantragRechtzeitig ⟨2019, 6, 10⟩ ⟨2019, 6, 10⟩ ⟨2019, 7, 1⟩ = .offen ∧
    sachschadenantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 24⟩ .ja = .ja ∧ sachschadenantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 25⟩ .ja = .nein ∧
    sachschadenantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 24⟩ .nein = .nein ∧ sachschadenantragRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 6, 24⟩ .offen = .offen := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiel (Fristende am Feiertag): Endet der Einsatz am 11. Dezember 2026, ist der 14. Tag der 25. Dezember 2026. Ein Antrag am 28. Dezember (Montag) ist `offen` (je nachdem, ob das Ende rückt), am 29. Dezember verspätet. -/
theorem antrag_feiertag_offen :
    sachschadenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 25⟩ .ja = .ja ∧ sachschadenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 28⟩ .ja = .offen ∧
    sachschadenantragRechtzeitig ⟨2026, 12, 11⟩ ⟨2026, 12, 29⟩ .ja = .nein := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiel (Summe, beide Seiten). -/
theorem versicherung_grenze : versicherungssummeAusreichend 300000000 = true ∧ versicherungssummeAusreichend 299999999 = false := by decide

/-! ## § 82: Verwaltungsübertretungen -/

/-- Die Tathandlung nach § 82 Abs 1. Die Z 3 bis 8 sind nicht modelliert. -/
inductive Tathandlung where
  /-- Z 1: den Einsatz einer Feuerwehr in Erfüllung der Aufgaben nach § 23 behindern oder vereiteln. -/
  | behindern
  /-- Z 2: die Hilfe der Feuerwehr missbräuchlich oder mutwillig in Anspruch nehmen. -/
  | missbrauch
  /-- Jede andere Handlung (darunter Z 3 bis 8). -/
  | andere
  deriving DecidableEq, Repr

/-- § 82 Abs 1 Z 1 und 2, Abs 2 (Versuch strafbar): Verwaltungsübertretung bei Vorsatz, „sofern keine gerichtlich strafbare Handlung vorliegt“. `none` heißt: Für andere Handlungen sagt das Modell nichts (die Z 3 bis 8 sind nicht modelliert). -/
def verwaltungsuebertretung (tat : Tathandlung) (vorsaetzlich gerichtlichStrafbar : Bool) : Option Bool :=
  match tat with
  | .andere => none
  | _ => some (vorsaetzlich && !gerichtlichStrafbar)

/-- § 82 Abs 1: Höchststrafe in Cent: 1 500 Euro. -/
def hoechststrafeCent : Nat := 150000

/-- Beispiel (alle Ausgänge): Vorsätzlich ohne gerichtliche Strafbarkeit ist das Behindern strafbar, fahrlässig nicht, bei gerichtlicher Strafbarkeit nicht; zu anderen Handlungen sagt das Modell nichts; der Rahmen ist 1 500 Euro. -/
theorem uebertretung_beispiele :
    verwaltungsuebertretung .behindern true false = some true ∧ verwaltungsuebertretung .missbrauch false false = some false ∧ verwaltungsuebertretung .behindern true true = some false ∧
    verwaltungsuebertretung .andere true false = none ∧ hoechststrafeCent = 1500 * 100 := by
  decide

/-- Ein Einsatz oder Ende am 31. Dezember 2019 bleibt `offen`, am 1. Jänner 2020 rechnet das Modell. -/
theorem burgenland_antraege_geltungsbeginn :
    entschaedigungsantragRechtzeitig ⟨2019, 12, 31⟩ ⟨2019, 12, 31⟩ ⟨2020, 1, 2⟩ = .offen ∧
    entschaedigungsantragRechtzeitig ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ = .ja ∧
    sachschadenantragRechtzeitig ⟨2019, 12, 31⟩ ⟨2020, 1, 2⟩ .ja = .offen ∧
    sachschadenantragRechtzeitig ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .ja = .ja := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.BgldFwG.Kosten
