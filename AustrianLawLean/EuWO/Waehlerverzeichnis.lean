import AustrianLawLean.AVG.Fristen
import AustrianLawLean.EuWO.Wahlvorschlag

/-!
# Europawahl: Wählerverzeichnis, Einsicht, Berichtigung und Beschwerde (§§ 12 bis 18, 20, 21, 23, 24 EuWO)

Fassung: RIS, geltende Fassungen am 24. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 12 EuWO (`NOR40250906`): „(1) Jeder Wahlberechtigte ist in das Wählerverzeichnis des Ortes (der Gemeinde, des
Wahlsprengels) einzutragen, wo er am Stichtag, 24.00 Uhr, seinen Hauptwohnsitz hat. Für Wahlberechtigte mit
Hauptwohnsitz im Ausland bestimmt sich der Ort ihrer Eintragung in das Wählerverzeichnis nach den Angaben in der
Europa-Wählerevidenz.“

§ 13 EuWO (`NOR40250907`): „(1) Am einundzwanzigsten Tag nach dem Stichtag ist das Wählerverzeichnis in einem allgemein
zugänglichen Amtsraum durch einen Zeitraum von zehn Tagen zur öffentlichen Einsicht aufzulegen. In Gemeinden, in
denen Kundmachungen gemäß § 14 angeschlagen werden, kann der Einsichtszeitraum auf eine Woche verkürzt werden. In
diesen Fällen beginnt der Einsichtszeitraum am vierundzwanzigsten Tag nach dem Stichtag.“ Abs 2: die Tagesstunden
dürfen „– ausgenommen an Samstagen, Sonntagen und an gesetzlichen Feiertagen – nicht unter vier Stunden bemessen
sein“.

§ 14 EuWO (`NOR40250908`): „(1) In Gemeinden mit mehr als 10 000 Einwohnern ist vor dem Beginn des Einsichtszeitraums
in jedem Haus“ eine Kundmachung anzuschlagen. „(2) Solche Kundmachungen können auch in anderen Gemeinden
angeschlagen werden.“

§ 15 EuWO (`NOR40250909`): „(2) Der Antrag ist spätestens zwei Tage vor der Auflegung des Wählerverzeichnisses zu stellen
und verpflichtet zur Bezahlung von 50% der beiläufigen Herstellungskosten.“ „(5) Frühestens am zweiundzwanzigsten,
spätestens am dreizehnten Tag vor dem Wahltag haben die Gemeinden auf Antrag des zustellungsbevollmächtigten
Vertreters eines veröffentlichten Wahlvorschlags, oder auf Antrag einer vom zustellungsbevollmächtigten Vertreter
bevollmächtigten Person“ die Daten auszufolgen.

§ 16 EuWO (`NOR40152888`): „(1) Innerhalb des Einsichtszeitraums kann jeder Unionsbürger unter Angabe seines Namens und
seiner Wohnadresse gegen das Wählerverzeichnis schriftlich oder mündlich einen Berichtigungsantrag stellen.“ „(2)
Die Berichtigungsanträge sind bei der Amtsstelle gemäß § 13 Abs. 2 einzubringen und müssen dort vor Ablauf des
Einsichtszeitraums einlangen.“ „(4) Wer offensichtlich mutwillig Berichtigungsanträge stellt, begeht eine
Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 218 Euro, im Fall der
Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen zu bestrafen.“

§ 17 EuWO (`NOR40271267`): „(1) Die Gemeinde hat die Personen, gegen deren Aufnahme in das Wählerverzeichnis ein
Berichtigungsantrag gestellt wurde, hiervon unter gleichzeitiger Bekanntgabe der Gründe innerhalb von 24 Stunden
nach Einlangen des Berichtigungsantrages zu verständigen. Den Betroffenen steht es frei, binnen vier Tagen nach
Zustellung der Verständigung schriftlich oder mündlich Einwendungen bei der zur Entscheidung über den
Berichtigungsantrag berufenen Behörde vorzubringen.“

§ 18 EuWO (`NOR40250910`): „(1) Über einen Berichtigungsantrag hat binnen sechs Tagen nach Ende des Einsichtszeitraums
die Gemeindewahlbehörde zu entscheiden. § 7 AVG findet Anwendung.“

§ 20 EuWO (`NOR40152891`): „(1) Gegen die Entscheidung gemäß § 18 Abs. 1 können der Antragsteller sowie der von der
Entscheidung Betroffene binnen vier Tagen nach Zustellung der Entscheidung bei der Gemeinde schriftlich eine
Beschwerde einbringen.“ „(2) Über die Beschwerde hat binnen sechs Tagen nach ihrem Einlangen bei der Gemeinde das
Bundesverwaltungsgericht zu entscheiden.“

§ 21 EuWO (`NOR40250912`): „Auf die zu Beginn des Einsichtszeitraumes nach den Vorschriften des
Europa-Wählerevidenzgesetzes (§§ 7 bis 10) noch nicht entschiedenen Berichtigungsanträge und Beschwerden gegen
die Europa-Wählerevidenz sind die §§ 16 bis 20 anzuwenden.“

§ 23 EuWO (`NOR40250914`): „(1) Am zwanzigsten Tag nach dem Stichtag hat die Bundeswahlbehörde die Zahl der
wahlberechtigten Personen“ zu veröffentlichen. „(2) Desgleichen hat die Bundeswahlbehörde nach Abschluss der
Wählerverzeichnisse sowie am zweiten Tag vor dem Wahltag vorzugehen.“

§ 24 EuWO (`NOR40250915`): „(1) An der Wahl nehmen nur Wahlberechtigte teil, deren Namen im abgeschlossenen
Wählerverzeichnis enthalten sind.“

§ 84 EuWO (`NOR40137016`): „(1) Der Beginn und Lauf einer in diesem Bundesgesetz vorgesehenen Frist wird durch
Sonntage oder gesetzliche Feiertage nicht behindert. Das gleiche gilt für Samstage und den Karfreitag.“

## Geltungsbeginn

Die §§ 12, 13 (Abs 2, 3 und 5), 14, 15 (Abs 1 und 5), 18, 21 und 23 wurden mit dem Wahlrechtsänderungsgesetz 2023
oder kurz davor geändert (§ 91 Abs 16 und 17); das Modell führt nur die heutigen Fassungen. `einsichtszeitraum`
und `datenAusfolgung` liefern vor dem 1. Jänner 2024 `none`. Alle anderen Funktionen sind Rechenschritte ohne eigene
Datumsgrenze, auch `entscheidungRechtzeitig` (§ 18) und `nach16bis20` (§ 21). Die §§ 16 und 20 gelten in der
heutigen Fassung seit 1. Jänner 2014, § 17 Abs 1 ist seither unverändert (geändert wurde 2025 Abs 2).

## Lesarten

* „durch einen Zeitraum von zehn Tagen“ zählt den ersten Tag mit: Einsichtszeitraum vom 21. bis zum 30. Tag nach
  dem Stichtag; „eine Woche“ vom 24. bis zum 30. Tag. Beide enden damit am selben Tag (`ende_gleich`).
* Fristen „binnen n Tagen nach …“ enden mit dem n-ten Tag nach dem Ereignistag; § 84 Abs 1 verschiebt kein Ende.
* § 84 Abs 2: „Die Tage des Postlaufes werden in die Frist eingerechnet.“ Bei schriftlichen Eingaben (Einwendungen,
  Beschwerde) ist `tag` der Tag des Einlangens, nicht der Absendung (Lesart).
* § 21: „zu Beginn des Einsichtszeitraumes … noch nicht entschieden“: Eine Entscheidung am ersten Tag des
  Zeitraums gilt als zu Beginn noch offen.
* „innerhalb von 24 Stunden“ rechnet in Stunden ab dem Einlangen, die 24. Stunde eingeschlossen.
* „Ausdrucke … gegen Ersatz der Kosten“, „50% der beiläufigen Herstellungskosten“: Halbierung in Cent, ein halber
  Cent wird abgerundet (der Text sagt dazu nichts).
* Die Verständigung nach § 17 Abs 1 richtet sich an die Personen, deren Streichung beantragt ist („gegen deren
  Aufnahme“).

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim VfGH (Norm „EuropawahlO“: 15 Treffer, 8 Entscheidungen) und beim VwGH (Norm
„EuWO“ und „EuropawahlO“: keine Treffer). Zum Wählerverzeichnis:

* VfGH WI2/2014, 22. August 2014 (`ECLI:AT:VFGH:2014:WI2.2014`): »Im Verfahren über die Wahl zum Europäischen
  Parlament bestimmt sich die Wahlberechtigung hingegen nur mehr nach der Eintragung in das Wählerverzeichnis.«
  (`verzeichnisErfuellt`).

## Befunde

* Kurzer und langer Einsichtszeitraum enden am selben Tag, dem 30. nach dem Stichtag; verkürzt wird vorne
  (`ende_gleich`). Die Frist für Berichtigungsanträge endet damit für alle Gemeinden gleich.
* Für jeden Stichtag ab 2024 muss die Entscheidung über Berichtigungsanträge spätestens am 36. Tag nach dem Stichtag
  ergehen (`entscheidung_spaetestens`).
* Wer nicht im abgeschlossenen Verzeichnis steht, nimmt nicht teil, auch wenn er wahlberechtigt wäre; die Eintragung
  wird im Wahlanfechtungsverfahren nicht mehr auf ihre Richtigkeit geprüft (VfGH WI2/2014; die Teilnahme: `verzeichnisErfuellt`).

## Nicht modelliert

* @nicht-modelliert 10001436/p12/abs2: Streichung bei Eintragung an mehreren Orten und Verständigung: Vollzug ohne Frist oder Zahl ("unverzüglich").
* @nicht-modelliert 10001436/p13/abs3: Einsicht für jedermann und Online-Prüfung: Zugang ohne eigene Rechtsfolge.
* @nicht-modelliert 10001436/p13/abs4: Änderungen nur noch im Berichtigungsverfahren, mit Ausnahmen (offenkundige Unrichtigkeiten, Formgebrechen): Verbot, dessen Ausnahmen Wertungen sind.
* @nicht-modelliert 10001436/p13/abs5: Einsicht der Wahlbeobachter: Organisation.
* @nicht-modelliert 10001436/p14/abs1/satz2: QR-Code auf der Kundmachung: Gestaltung ohne Rechtsfolge für die Fristen.
* @nicht-modelliert 10001436/p15/abs5/satz2: Information der Betroffenen „in geeigneter Weise“: Wertung ohne Rechtsfolge.
* @nicht-modelliert 10001436/p15/abs5/satz3: Vorbehalt der Abs 1 bis 4: keine eigene Regel.
* @nicht-modelliert 10001436/p16/abs1/satz2: Inhalt des Verlangens (Aufnahme oder Streichung): kein Prüfschritt, `berichtigungZulaessig` entscheidet nicht über die Sache.
* @nicht-modelliert 10001436/p18/abs1/satz2: Verweis auf § 7 AVG (Befangenheit): in diesem Modul nicht gerechnet.
* @nicht-modelliert 10001436/p20/abs1/satz2: Verständigung des Beschwerdegegners und dessen Stellungnahme: „unverzüglich“ ohne Maß.
* @nicht-modelliert 10001436/p23/abs1/satz2: getrennter Ausweis der im Ausland Lebenden: Berichtsinhalt.
* @nicht-modelliert 10001436/p15/abs1: Antragsberechtigte Parteien, Ausfolgung spätestens am ersten Auflegungstag gegen Kostenersatz, Informationspflicht: die Frist des Antrags steht in Abs 2.
* @nicht-modelliert 10001436/p15/abs3: Nachträge „unter denselben Voraussetzungen“.
* @nicht-modelliert 10001436/p15/abs4: Herstellung mit Hilfe des ZeWaeR: Technik.
* @nicht-modelliert 10001436/p16/abs3: Form und Belege des Antrags; mangelhaft belegte Anträge sind entgegenzunehmen (in `berichtigungZulaessig` kein Hindernis); Zustellungsbevollmächtigung.
* @nicht-modelliert 10001436/p17/abs2: Geheimhaltung der Antragsteller.
* @nicht-modelliert 10001436/p18/abs2: Mitteilung der Entscheidung „unverzüglich“.
* @nicht-modelliert 10001436/p20/abs3: Verweis: die §§ 16 Abs 2 bis 4, 18 Abs 2 und 19 gelten auch für die Beschwerde; keine eigene Funktion.
* @nicht-modelliert 10001436/p24/abs2: „nur eine Stimme“: Zählregel, nicht modelliert.
* @nicht-modelliert 10001436/p24/abs3: Wahlinformation: Zustellung ohne Frist in Tagen.
* @nicht-modelliert 10001436/p24/abs4: Datenimport: Technik.
* Die Anlegung der Verzeichnisse und ihre technische Form (§ 11), Streichung bei doppelter Eintragung (§ 12 Abs 2),
  Kundmachungsinhalte (§ 13 Abs 2, § 14), Einsicht und Änderungsverbot (§ 13 Abs 3 bis 5), die Richtigstellung
  (§ 19), der Abschluss (§ 22) und die Geheimhaltung der Antragsteller (§ 17 Abs 2).
* § 7 AVG (Befangenheit) bei der Entscheidung (§ 18 Abs 1), die Belege (§ 16 Abs 3) und das Verfahren der
  Bezirksverwaltungsbehörde (VStG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12 bis 18, 20, 21, 23, 24 EuWO | `ende_gleich`, `entscheidung_spaetestens`, `waehlerverzeichnis_frist_grenze`

namespace AustrianLawLean.EuWO.Waehlerverzeichnis

/-- Inkrafttreten des Wahlrechtsänderungsgesetzes 2023 (§ 91 Abs 17): 1. Jänner 2024, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-! ## Einsichtszeitraum (§ 13 Abs 1 und 2, § 14) -/

/-- § 14 Abs 1: In Gemeinden mit mehr als 10 000 Einwohnern sind die Kundmachungen anzuschlagen.
    @key 10001436/p14/abs1/satz1 -/
def kundmachungPflicht (einwohner : Nat) : Bool := 10000 < einwohner

/-- § 14 Abs 1 und 2: ob in der Gemeinde angeschlagen wird: über 10 000 Einwohner immer (Pflicht), darunter nach
    Belieben der Gemeinde (`freiwillig`).
    @key 10001436/p14/abs2 -/
def angeschlagen (einwohner : Nat) (freiwillig : Bool) : Bool := kundmachungPflicht einwohner || freiwillig

/-- Grenze des § 14 Abs 1: 10 000 Einwohner sind noch nicht „mehr als 10 000“. -/
theorem waehlerverzeichnis_kundmachung_grenze : kundmachungPflicht 10000 = false ∧ kundmachungPflicht 10001 = true := by decide

/-- Erster und letzter Tag des Einsichtszeitraums als Tageszahlen. -/
structure Zeitraum where
  beginn : Nat
  ende : Nat
  deriving DecidableEq, Repr

/-- § 13 Abs 1: Der Einsichtszeitraum. `verkuerzt` setzt voraus, dass angeschlagen wird; ohne Anschlag ist die
    Verkürzung unzulässig (`none`). `none` auch für einen Stichtag vor 2024.
    @key 10001436/p13/abs1 -/
def einsichtszeitraum (stichtag : Nat) (angeschlagen verkuerzt : Bool) : Option Zeitraum :=
  if stichtag < inkrafttreten then none
  else if verkuerzt then
    if angeschlagen then some ⟨stichtag + 24, stichtag + 30⟩ else none
  else some ⟨stichtag + 21, stichtag + 30⟩

/-- Für jeden Stichtag: Beide Zeiträume enden am 30. Tag nach dem Stichtag; der lange dauert zehn Tage, der kurze
    sieben. -/
theorem ende_gleich (s : Nat) (h : inkrafttreten ≤ s) :
    einsichtszeitraum s true false = some ⟨s + 21, s + 30⟩ ∧
    einsichtszeitraum s true true = some ⟨s + 24, s + 30⟩ ∧
    (s + 30) + 1 - (s + 21) = 10 ∧ (s + 30) + 1 - (s + 24) = 7 := by
  have h' : ¬ s < inkrafttreten := by omega
  refine ⟨?_, ?_, by omega, by omega⟩ <;> simp [einsichtszeitraum, h']

/-- Ohne Anschlag keine Verkürzung. -/
theorem ohne_anschlag_keine_verkuerzung (s : Nat) : einsichtszeitraum s false true = none := by
  simp [einsichtszeitraum]

example : einsichtszeitraum (AVG.Fristen.tagNr 2024 3 26) true false =
    some ⟨AVG.Fristen.tagNr 2024 4 16, AVG.Fristen.tagNr 2024 4 25⟩ := by decide
example : einsichtszeitraum (AVG.Fristen.tagNr 2023 12 31) true false = none := by decide

/-- § 13 Abs 2: Die Tagesstunden dürfen an Werktagen „nicht unter vier Stunden bemessen sein“; an Samstagen,
    Sonntagen und Feiertagen (`frei`) kann die Einsicht unterbleiben (dann null Minuten zulässig, sonst ohne
    Mindestmaß). Die Dauer in Minuten.
    @key 10001436/p13/abs2 -/
def stundenZulaessig (frei : Bool) (minuten : Nat) : Bool := frei || 240 ≤ minuten

/-- Grenze der vier Stunden beidseitig. -/
theorem vier_stunden : stundenZulaessig false 240 = true ∧ stundenZulaessig false 239 = false ∧
    stundenZulaessig true 0 = true := by decide

/-! ## Ausdrucke (§ 15) und Berichte (§ 23) -/

/-- § 15 Abs 2: Der Antrag ist spätestens zwei Tage vor der Auflegung zu stellen. `beginn` ist der erste Tag der
    Auflegung.
    @key 10001436/p15/abs2 -/
def antragAusdruckRechtzeitig (beginn tag : Nat) : Bool := tag + 2 ≤ beginn

/-- § 15 Abs 2: 50 % der beiläufigen Herstellungskosten bei Antrag; der Rest beim Bezug (in Cent, Abrunden:
    Lesart). -/
def anzahlung (beilaeufigeKosten : Nat) : Nat := beilaeufigeKosten / 2

/-- § 15 Abs 2 Satz 2: die restlichen Kosten beim Bezug, gerechnet von den Kosten nach Bezug. -/
def restkosten (tatsaechlicheKosten bezahlt : Nat) : Nat := tatsaechlicheKosten - bezahlt

example : anzahlung 10001 = 5000 ∧ restkosten 10001 (anzahlung 10001) = 5001 := by decide
example : antragAusdruckRechtzeitig 100 98 = true ∧ antragAusdruckRechtzeitig 100 99 = false := by decide

/-- § 15 Abs 5: Die Daten werden frühestens am 22., spätestens am 13. Tag vor dem Wahltag ausgefolgt, und nur auf
    Antrag des Vertreters eines veröffentlichten Wahlvorschlags oder seiner Bevollmächtigten. Kostenersatz und
    Verwendungszweck sind nicht geprüft.
    @key 10001436/p15/abs5/satz1 -/
def datenAusfolgung (wahltag tag : Nat) (vertreterOderBevollmaechtigt : Bool) : Option Bool :=
  if wahltag < inkrafttreten then none
  else some (vertreterOderBevollmaechtigt && tag + 13 ≤ wahltag && wahltag ≤ tag + 22)

/-- Beide Grenzen des § 15 Abs 5, für jeden Wahltag ab 2024. -/
theorem datenAusfolgung_grenzen (w : Nat) (h : inkrafttreten ≤ w) (h23 : 23 ≤ w) :
    datenAusfolgung w (w - 22) true = some true ∧ datenAusfolgung w (w - 23) true = some false ∧
    datenAusfolgung w (w - 13) true = some true ∧ datenAusfolgung w (w - 12) true = some false ∧
    datenAusfolgung w (w - 22) false = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> simp [datenAusfolgung, h'] <;> omega

example : datenAusfolgung (AVG.Fristen.tagNr 2024 6 9) (AVG.Fristen.tagNr 2024 5 18) true = some true ∧
    datenAusfolgung (AVG.Fristen.tagNr 2024 6 9) (AVG.Fristen.tagNr 2024 5 28) true = some false ∧
    datenAusfolgung (AVG.Fristen.tagNr 2019 5 26) 0 true = none := by decide

/-- § 23 Abs 1 und 2: Tage, an denen die Bundeswahlbehörde die Zahl der Wahlberechtigten veröffentlicht: der 20.
    Tag nach dem Stichtag und der zweite Tag vor dem Wahltag (dazu nach Abschluss der Verzeichnisse, Tag offen).
    @key 10001436/p23/abs1/satz1
    @key 10001436/p23/abs2 -/
def berichtTage (stichtag wahltag : Nat) : List Nat := [stichtag + 20, wahltag - 2]

/-- Der erste Bericht liegt vor jedem Einsichtszeitraum. -/
theorem bericht_vor_einsicht (s : Nat) (a v : Bool) (z : Zeitraum) (h : einsichtszeitraum s a v = some z) :
    s + 20 < z.beginn := by
  simp only [einsichtszeitraum] at h
  split at h
  · cases h
  · split at h
    · split at h
      · cases h; show s + 20 < s + 24; omega
      · cases h
    · cases h; show s + 20 < s + 21; omega

/-! ## Teilnahme (§ 24 Abs 1) -/

/-- § 24 Abs 1: die Voraussetzung des abgeschlossenen Wählerverzeichnisses („nur“). Notwendig, nicht hinreichend:
    `false` heißt, keine Teilnahme; `true` sagt nur, dass diese Voraussetzung erfüllt ist. Nach VfGH WI2/2014 wird
    die Wahlberechtigung in der Wahl nicht mehr gesondert geprüft; daher liest die Funktion `_wahlberechtigt` nicht.
    @key 10001436/p24/abs1 -/
def verzeichnisErfuellt (imVerzeichnis _wahlberechtigt : Bool) : Bool := imVerzeichnis

/-- Ausgewiesen (entfaltet `verzeichnisErfuellt`): Die Wahlberechtigung ändert an dieser Voraussetzung nichts. -/
theorem verzeichnis_ohne_wahlberechtigung (v a b : Bool) : verzeichnisErfuellt v a = verzeichnisErfuellt v b := rfl

example : verzeichnisErfuellt true false = true ∧ verzeichnisErfuellt false true = false := by decide

/-! ## Berichtigungsantrag, Einwendungen, Entscheidung, Beschwerde (§§ 16 bis 18, 20, 21) -/

/-- § 16 Abs 1 und 2: Ein Berichtigungsantrag ist rechtzeitig und befugt, wenn ein Unionsbürger ihn mit Namen und
    Wohnadresse stellt und er innerhalb des Einsichtszeitraums bei der Amtsstelle einlangt. Der Antrag muss
    nicht die eigene Person betreffen, und mangelhafte Belege hindern die Entgegennahme nicht (§ 16 Abs 3).
    @key 10001436/p16/abs1/satz1
    @key 10001436/p16/abs2 -/
def berichtigungZulaessig (z : Zeitraum) (einlangen : Nat) (unionsbuerger nameUndAdresse : Bool) : Bool :=
  unionsbuerger && nameUndAdresse && z.beginn ≤ einlangen && einlangen ≤ z.ende

/-- Grenzen des Einsichtszeitraums, für jeden Zeitraum mit `beginn ≤ ende` und `0 < beginn`. -/
theorem berichtigung_grenzen (z : Zeitraum) (h : z.beginn ≤ z.ende) (hb : 0 < z.beginn) :
    berichtigungZulaessig z z.beginn true true = true ∧ berichtigungZulaessig z z.ende true true = true ∧
    berichtigungZulaessig z (z.beginn - 1) true true = false ∧
    berichtigungZulaessig z (z.ende + 1) true true = false ∧
    berichtigungZulaessig z z.ende false true = false ∧ berichtigungZulaessig z z.ende true false = false := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl⟩ <;> simp [berichtigungZulaessig] <;> omega

/-- § 16 Abs 4: Höchstmaß der Geldstrafe für offensichtlich mutwillige Anträge, in Cent. -/
def mutwillenHoechststrafeCent : Nat := 21800
/-- § 16 Abs 4: Höchstmaß der Ersatzfreiheitsstrafe, zwei Wochen in Tagen. -/
def mutwillenHoechstErsatzTage : Nat := 14

/-- § 16 Abs 4: eine verhängte Geldstrafe und Ersatzfreiheitsstrafe liegen im Rahmen.
    @key 10001436/p16/abs4 -/
def strafeImRahmen (cent ersatzTage : Nat) : Bool :=
  cent ≤ mutwillenHoechststrafeCent && ersatzTage ≤ mutwillenHoechstErsatzTage

example : strafeImRahmen 21800 14 = true ∧ strafeImRahmen 21801 14 = false ∧ strafeImRahmen 21800 15 = false := by
  decide

/-- Ist `tag` höchstens `tage` Tage nach `beginn`? § 84 Abs 1 verschiebt das Ende nicht (Tage als Tageszahlen). -/
def innerhalb (beginn tage tag : Nat) : Bool := beginn ≤ tag && tag ≤ beginn + tage

/-- § 17 Abs 1 Satz 1: Verständigung innerhalb von 24 Stunden nach dem Einlangen (Stunden).
    @key 10001436/p17/abs1/satz1 -/
def verstaendigungRechtzeitig (einlangenStunde verstaendigungStunde : Nat) : Bool :=
  einlangenStunde ≤ verstaendigungStunde && verstaendigungStunde ≤ einlangenStunde + 24

/-- § 17 Abs 1 Satz 2: Einwendungen binnen vier Tagen nach Zustellung der Verständigung. `tag`: Einlangen (§ 84 Abs 2).
    @key 10001436/p17/abs1/satz2 -/
def einwendungRechtzeitig (zustellung tag : Nat) : Bool := innerhalb zustellung 4 tag

/-- § 18 Abs 1: Entscheidung binnen sechs Tagen nach Ende des Einsichtszeitraums. `tag` vor dem Ende ist
    ebenfalls rechtzeitig (die Frist ist eine Höchstfrist).
    @key 10001436/p18/abs1/satz1 -/
def entscheidungRechtzeitig (z : Zeitraum) (tag : Nat) : Bool := tag ≤ z.ende + 6

/-- § 20 Abs 1: Beschwerde von Antragsteller oder Betroffenem, ‚schriftlich‘, binnen vier Tagen nach Zustellung der Entscheidung.
    `schriftlich`: die Beschwerde ist schriftlich eingebracht (eine mündliche genügt nicht). `tag`:
    Einlangen bei der Gemeinde (§ 84 Abs 2).
    @key 10001436/p20/abs1/satz1 -/
def beschwerdeZulaessig (antragstellerOderBetroffener schriftlich : Bool) (zustellung tag : Nat) : Bool :=
  antragstellerOderBetroffener && schriftlich && innerhalb zustellung 4 tag

/-- § 20 Abs 2: Das Bundesverwaltungsgericht entscheidet binnen sechs Tagen nach Einlangen bei der Gemeinde.
    @key 10001436/p20/abs2 -/
def bvwgRechtzeitig (einlangenGemeinde tag : Nat) : Bool := tag ≤ einlangenGemeinde + 6

/-- Grenze jeder Frist in Tagen beidseitig: der letzte Tag noch, der nächste nicht mehr. -/
theorem waehlerverzeichnis_frist_grenze (t : Nat) :
    einwendungRechtzeitig t (t + 4) = true ∧ einwendungRechtzeitig t (t + 5) = false ∧
    beschwerdeZulaessig true true t (t + 4) = true ∧ beschwerdeZulaessig true true t (t + 5) = false ∧
    beschwerdeZulaessig false true t t = false ∧ beschwerdeZulaessig true false t t = false ∧
    bvwgRechtzeitig t (t + 6) = true ∧ bvwgRechtzeitig t (t + 7) = false ∧
    verstaendigungRechtzeitig t (t + 24) = true ∧ verstaendigungRechtzeitig t (t + 25) = false := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl, ?_, ?_, ?_, ?_⟩ <;>
    simp [einwendungRechtzeitig, beschwerdeZulaessig, innerhalb, bvwgRechtzeitig, verstaendigungRechtzeitig] <;>
    omega

/-- Für jeden Stichtag und jeden zulässigen Zeitraum: Die Entscheidung nach § 18 ist am 36. Tag nach dem Stichtag
    noch rechtzeitig, am 37. nicht. -/
theorem entscheidung_spaetestens (s : Nat) (a v : Bool) (z : Zeitraum) (h : einsichtszeitraum s a v = some z) :
    entscheidungRechtzeitig z (s + 36) = true ∧ entscheidungRechtzeitig z (s + 37) = false := by
  have he : z.ende = s + 30 := by
    simp only [einsichtszeitraum] at h
    split at h
    · cases h
    · split at h
      · split at h
        · cases h; rfl
        · cases h
      · cases h; rfl
  simp only [entscheidungRechtzeitig, he, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

example : entscheidungRechtzeitig ⟨10, 19⟩ 25 = true ∧ verstaendigungRechtzeitig 5 4 = false ∧
    einwendungRechtzeitig 5 4 = false ∧ beschwerdeZulaessig true true 5 9 = true := by decide

/-- § 21: Die §§ 16 bis 20 gelten auch für die bei Beginn des Einsichtszeitraums noch nicht entschiedenen
    Berichtigungsanträge und Beschwerden gegen die Europa-Wählerevidenz (§§ 7 bis 10 EuWEG). `entschieden` ist der
    Tag der Entscheidung, `none` bedeutet noch offen.
    @key 10001436/p21 -/
def nach16bis20 (beginn : Nat) (entschieden : Option Nat) : Bool :=
  match entschieden with
  | none => true
  | some t => beginn ≤ t

/-- § 12 Abs 1: Der Ort der Eintragung: am Stichtag, 24.00 Uhr, der Hauptwohnsitz; bei Hauptwohnsitz im Ausland
    nach den Angaben der Europa-Wählerevidenz.
    @key 10001436/p12/abs1 -/
def eintragungsort (hauptwohnsitzImInland : Option String) (angabeEvidenz : String) : String :=
  hauptwohnsitzImInland.getD angabeEvidenz

example : eintragungsort (some "Graz") "Wien" = "Graz" ∧ eintragungsort none "Wien" = "Wien" := by decide
example : nach16bis20 10 none = true ∧ nach16bis20 10 (some 9) = false ∧ nach16bis20 10 (some 10) = true := by
  decide
example : berichtTage 100 200 = [120, 198] := by decide

end AustrianLawLean.EuWO.Waehlerverzeichnis
