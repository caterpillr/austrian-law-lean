import AustrianLawLean.StVG.UnterbringungAbsehen

/-!
# Krisenintervention, Verfahren und Festnahme beim vorläufigen Absehen (§§ 157g bis 157k StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 157g (`NOR40250242`), § 157h (`NOR40250243`), § 157i (`NOR40250244`), § 157j (`NOR40250245`), § 157k (`NOR40250246`).

Die Bestimmungen gelten seit 1. März 2023 (§ 181 Abs 32); davor geben alle Funktionen ‚nicht geregelt‘ bzw. keine Antwort.

Zitate:
* **§ 157g StVG:**
  * § 157g Abs 1: „Anstelle eines Widerrufs hat das Gericht das vorläufige Absehen vom Vollzug (§ 157a) für eine Dauer von höchstens drei Monaten auszusetzen und die strafrechtliche Unterbringung vorübergehend in Vollzug zu setzen, wenn angenommen werden kann, dass durch die Behandlung und Betreuung in einem forensisch-therapeutischen Zentrum, in einer öffentlichen Krankenanstalt für Psychiatrie oder in einer öffentlichen Krankenanstalt mit einer Abteilung für Psychiatrie während dieser Zeit der Zustand des Betroffenen so weit gebessert werden kann, dass eine Fortsetzung des vorläufigen Absehens vom Vollzug wieder möglich ist.“
  * § 157g Abs 2 Satz 1: „Die Krisenintervention hat in jener Anstalt zu erfolgen, in der der Betroffene zuletzt strafrechtlich untergebracht war.“
  * § 157g Abs 2 Satz 2: „War er bisher noch nicht strafrechtlich untergebracht, so ist er zur Krisenintervention in jene Anstalt aufzunehmen, die für den Vollzug einer vorläufigen strafrechtlichen Unterbringung zuständig wäre (§ 432 Abs. 2 StPO), wobei an die Stelle der Nähe zum Gericht die Nähe zum gewöhnlichen Aufenthalt des Betroffenen tritt.“
  * § 157g Abs 2 Satz 3: „Für einen Wechsel des Unterbringungsortes gilt § 161.“
* **§ 157h StVG:**
  * § 157h Abs 1 Satz 1: „Das Gericht kann die Krisenintervention nach Einholung eines Gutachtens eines Sachverständigen der Psychiatrie, vorzugsweise eines solchen, der auch für das Fachgebiet psychiatrische Kriminalprognostik eingetragen ist, oder, sofern ein solcher nicht oder nicht rechtzeitig zur Verfügung steht, eines Sachverständigen der klinischen Psychologie bis auf insgesamt sechs Monate verlängern.“
  * § 157h Abs 1 Satz 2: „Es hat die Krisenintervention vor Ablauf ihrer festgesetzten Dauer aufzuheben, wenn ihr Zweck früher erreicht ist.“
  * § 157h Abs 2: „Erweist sich die Krisenintervention als nicht erfolgreich, hat das Gericht das vorläufige Absehen vom Vollzug zu widerrufen und die Unterbringung vollziehen zu lassen.“
* **§ 157i StVG:**
  * § 157i Satz 1: „Wird gegen eine Person, deren strafrechtliche Unterbringung angeordnet ist, ein Ermittlungsverfahren geführt, hat die Staatsanwaltschaft das erkennende Gericht unverzüglich zu verständigen.“
  * § 157i Satz 2: „Über den Fortgang des Verfahrens ist es auf dem Laufenden zu halten.“
  * § 157i Satz 3: „Aufgrund dessen hat das erkennende Gericht zu prüfen, ob es erforderlich ist, die festgelegten Bedingungen anzupassen, eine Krisenintervention zu veranlassen oder das vorläufige Absehen zu widerrufen und die strafrechtliche Unterbringung in Vollzug zu setzen.“
* **§ 157j StVG:**
  * § 157j Abs 1: „Über eine Krisenintervention (§ 157g), einen Widerruf des vorläufigen Absehens vom Vollzug der strafrechtlichen Unterbringung (§ 157f), eine Änderung oder Aufhebung der Bedingungen (§ 157b Abs. 3) sowie eine Verlängerung der Probezeit (§ 157a Abs. 5) entscheidet der Vorsitzende des erkennenden Gerichts mit Beschluss.“
  * § 157j Abs 2: „Vor der Entscheidung sind die Staatsanwaltschaft, der Betroffene, sein gesetzlicher Vertreter und der Bewährungshelfer zu hören.“
* **§ 157k StVG:**
  * § 157k Abs 1 Satz 1: „Ist auf Grund bestimmter Tatsachen anzunehmen, dass die Voraussetzungen für die Krisenintervention (§ 157g) oder für einen Widerruf des vorläufigen Absehens vom Vollzug (§ 157f) vorliegen und“
  * § 157k Abs 1 Z 1: „der Betroffene aus diesem Grund flüchten oder sich verborgen halten werde (§ 173 Abs. 2 Z 1 und Abs. 3 StPO) oder“
  * § 157k Abs 1 Z 2: „dass die Begehung mit gerichtlicher Strafe bedrohter Handlungen mit schweren Folgen unmittelbar bevorstehe,“
  * § 157k Abs 1 Schlussteil Satz 1: „so kann der Betroffene auf Anordnung des erkennenden Gerichts festgenommen werden.“
  * § 157k Abs 1 Schlussteil Satz 2: „Er ist unverzüglich in das zuständige (§ 157g Abs. 2) forensisch-therapeutische Zentrum, in die zuständige öffentliche Krankenanstalt für Psychiatrie oder in die zuständige öffentliche Krankenanstalt mit einer Abteilung für Psychiatrie zu überstellen und dort wie bei einer Krisenintervention (§ 157h) zu behandeln.“
  * § 157k Abs 2: „Der Betroffene kann aufgrund einer Anordnung nach Abs. 1 bis zur gerichtlichen Entscheidung über die Krisenintervention oder den Widerruf des vorläufigen Absehens vom Vollzug, längstens aber einen Monat, im forensisch-therapeutischen Zentrum, in der öffentlichen Krankenanstalt für Psychiatrie oder in der öffentlichen Krankenanstalt mit einer Abteilung für Psychiatrie angehalten werden, wenn dies notwendig ist, um der Gefahr nach Abs. 1 Z 1 oder 2 zu begegnen; auf seinen Antrag entscheidet das Gericht unverzüglich über die Zulässigkeit dieser Anhaltung.“
  * § 157k Abs 3: „Im Übrigen gelten die Bestimmungen des 9. Hauptstücks der StPO sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026 (RIS). Rechtssätze (Justiz): §§ 157g bis 157k je 0 Treffer; VfGH § 157g 2 Rechtssätze (G113/2024, G15/2024, siehe `StVG.UnterbringungAbsehen`); VwGH 0. Entscheidungstexte (Justiz): ‚§ 157g StVG‘ 6 Treffer, ‚§ 157k StVG‘ 1 Treffer; VwGH und VfGH dazu nicht durchsucht. Gelesen:
* **OLG Linz 9Bs42/26d (2. März 2026) und 10Bs247/25g (5. November 2025):** Festnahme, Krisenintervention, Verlängerung und Widerruf nach nicht erfolgreicher Krisenintervention; sie geben die §§ 157g und 157h wie hier gerechnet wieder (nicht darüber hinaus ausgewertet).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Längstens einen Monat‘ (§ 157k Abs 2):** Der Text sagt nicht, wie der Monat gezählt wird. Das Modell gibt am selben Tag des Folgemonats ‚offen‘ aus.

## Befunde

* **Krisenintervention statt Widerruf (`stvgKriseninterventionDauer`):** höchstens drei Monate, mit Gutachten insgesamt bis sechs.
* **Anhaltung längstens einen Monat (`stvgFestnahmeUndAnhaltung`).**

**Annahmen:** Gefahr und Besserungsaussicht sind Wertungen; die Person wird nicht beurteilt. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p157g/abs2/satz3: Verweisung auf § 161 (Wechsel des Unterbringungsortes), Paket 6
* @nicht-modelliert p157k/abs3: sinngemäße Geltung des 9. Hauptstücks der StPO; allgemeine Verweisung ohne eigene Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157g bis 157k StVG (Krisenintervention, Zuständigkeit, Festnahme) | `stvgKriseninterventionDauer`, `stvgKriseninterventionZustaendigkeit`, `stvgFestnahmeUndAnhaltung`

namespace AustrianLawLean.StVG.Krisenintervention

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.UnterbringungAbsehen (massnahmenNovelle seit2023 Organ)

/-- § 157g Abs 1: Anstelle eines Widerrufs ist das Absehen auszusetzen und die Unterbringung vorübergehend zu vollziehen, wenn die Widerrufsvoraussetzungen vorliegen und
    die Behandlung den Zustand so weit bessern kann, dass die Fortsetzung des Absehens wieder möglich ist.
@key p157g/abs1 -/
def kriseninterventionAnordnen (tag : Datum) (widerrufsgrundLiegtVor besserungDurchBehandlungAnzunehmen : Wertung) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.und widerrufsgrundLiegtVor besserungDurchBehandlungAnzunehmen))

/-- § 157g Abs 1: Höchstdauer der angeordneten Krisenintervention drei Monate.
@key p157g/abs1 -/
def anordnungsdauerZulaessig (tag : Datum) (monate : Nat) : Folge := seit2023 tag (Folge.nurWenn (Wertung.ofBool (decide (monate ≤ 3))))

/-- Wo die Krisenintervention stattfindet. -/
inductive Anstalt where
  /-- Die Anstalt, in der zuletzt strafrechtlich untergebracht war. -/
  | zuletztUntergebracht
  /-- Die für die vorläufige Unterbringung zuständige Anstalt, mit der Nähe zum gewöhnlichen Aufenthalt. -/
  | wieVorlaeufigeUnterbringung
  deriving DecidableEq, Repr

/-- § 157g Abs 2 Satz 1 und 2: In welcher Anstalt?
@key p157g/abs2/satz1
@key p157g/abs2/satz2 -/
def anstaltDerKrisenintervention (tag : Datum) (bisherStrafrechtlichUntergebracht : Bool) : Option Anstalt :=
  if Datum.lt tag massnahmenNovelle then none
  else some (if bisherStrafrechtlichUntergebracht then .zuletztUntergebracht else .wieVorlaeufigeUnterbringung)

/-- § 157h Abs 1 Satz 1: Verlängerung bis insgesamt sechs Monate nach einem psychiatrischen Gutachten, oder eines klinisch-psychologischen, wenn kein psychiatrischer
    Sachverständiger oder nicht rechtzeitig zur Verfügung steht.
@key p157h/abs1/satz1 -/
def verlaengerungZulaessig (tag : Datum) (gesamtMonate : Nat) (psychiatrischesGutachten psychiatrieNichtVerfuegbar psychologischesGutachten : Bool) : Folge :=
  seit2023 tag (Folge.nurWenn (Wertung.ofBool (decide (gesamtMonate ≤ 6) && (psychiatrischesGutachten || (psychiatrieNichtVerfuegbar && psychologischesGutachten)))))

/-- § 157h Abs 1 Satz 2: Vor Ablauf aufheben, wenn der Zweck früher erreicht ist.
@key p157h/abs1/satz2 -/
def vorzeitigAufheben (tag : Datum) (zweckErreicht : Wertung) : Folge := seit2023 tag (Folge.angeordnet zweckErreicht)

/-- § 157h Abs 2: Erweist sich die Krisenintervention als nicht erfolgreich, ist das Absehen zu widerrufen.
@key p157h/abs2 -/
def widerrufNachErfolgloserIntervention (tag : Datum) (nichtErfolgreich : Wertung) : Folge := seit2023 tag (Folge.angeordnet nichtErfolgreich)

/-- § 157i Satz 1: Läuft ein Ermittlungsverfahren gegen eine Person mit angeordneter Unterbringung, verständigt die Staatsanwaltschaft unverzüglich das erkennende Gericht.
@key p157i/t1/satz1 -/
def gerichtVonErmittlungVerstaendigen (tag : Datum) (unterbringungAngeordnet ermittlungsverfahren : Bool) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.ofBool (unterbringungAngeordnet && ermittlungsverfahren)))

/-- § 157i Satz 2: Über den Fortgang ist das Gericht auf dem Laufenden zu halten.
@key p157i/t1/satz2 -/
def gerichtAuskunftHalten (tag : Datum) (unterbringungAngeordnet ermittlungsverfahren : Bool) : Folge :=
  gerichtVonErmittlungVerstaendigen tag unterbringungAngeordnet ermittlungsverfahren

/-- § 157i Satz 3: Aufgrund dessen prüft das Gericht Anpassung der Bedingungen, Krisenintervention oder Widerruf.
@key p157i/t1/satz3 -/
def gerichtPruefen (tag : Datum) (verstaendigt : Bool) : Folge := seit2023 tag (Folge.angeordnet (Wertung.ofBool verstaendigt))

/-- Die Entscheidungen, über die § 157j Abs 1 und § 157a Abs 2 Zuständigkeit sagen. -/
inductive Entscheidung where
  | krisenintervention
  | widerruf
  | bedingungenAendernOderAufheben
  | probezeitVerlaengern
  | vorlaeufigesAbsehen
  deriving DecidableEq, Repr

/-- § 157j Abs 1: Der Vorsitzende des erkennenden Gerichts entscheidet mit Beschluss; über das Absehen selbst das erkennende Gericht (§ 157a Abs 2).
@key p157j/abs1 -/
def zustaendig (tag : Datum) (e : Entscheidung) : Option Organ :=
  if Datum.lt tag massnahmenNovelle then none
  else match e with
    | .vorlaeufigesAbsehen => some .erkennendesGericht
    | _ => some .vorsitzenderDesErkennendenGerichts

/-- Wer vor der Entscheidung nach § 157j Abs 1 zu hören ist. -/
inductive Anzuhoeren where
  | staatsanwaltschaft
  | betroffener
  | gesetzlicherVertreter
  | bewaehrungshelfer
  deriving DecidableEq, Repr

/-- § 157j Abs 2: Wer ist zu hören? Vertreter und Bewährungshelfer nur, wenn es einen gibt.
@key p157j/abs2 -/
def vorDerEntscheidungHoeren (tag : Datum) (hatGesetzlichenVertreter hatBewaehrungshelfer : Bool) : Option (List Anzuhoeren) :=
  if Datum.lt tag massnahmenNovelle then none
  else some ([Anzuhoeren.staatsanwaltschaft, .betroffener] ++ (if hatGesetzlichenVertreter then [.gesetzlicherVertreter] else [])
    ++ (if hatBewaehrungshelfer then [.bewaehrungshelfer] else []))

/-- § 157k Abs 1: Festnahme auf Anordnung des erkennenden Gerichts möglich (‚besteht‘: Befugnis), wenn aufgrund bestimmter Tatsachen die Voraussetzungen der
    Krisenintervention oder des Widerrufs anzunehmen sind und Flucht oder Verbergen aus diesem Grund oder eine unmittelbar bevorstehende Tat mit schweren Folgen droht.
@key p157k/abs1/satz1
@key p157k/abs1/z1
@key p157k/abs1/z2
@key p157k/abs1/s1/satz1 -/
def festnahmeZulaessig (tag : Datum) (voraussetzungenAnzunehmen fluchtOderVerbergen schwereTatUnmittelbarBevor : Wertung) (anordnungDesGerichts : Bool) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.und (Wertung.und voraussetzungenAnzunehmen (Wertung.oder fluchtOderVerbergen schwereTatUnmittelbarBevor))
    (Wertung.ofBool anordnungDesGerichts)))

/-- § 157k Abs 1 Schlussteil Satz 2: Nach der Festnahme unverzüglich in das zuständige Zentrum oder die Krankenanstalt überstellen und wie bei Krisenintervention behandeln.
@key p157k/abs1/s1/satz2 -/
def ueberstellenNachFestnahme (tag : Datum) (festgenommen : Bool) : Folge := seit2023 tag (Folge.angeordnet (Wertung.ofBool festgenommen))

/-- § 157k Abs 2: Anhaltung nur aufgrund einer Anordnung nach Abs 1, in einem der genannten Häuser (forensisch-therapeutisches Zentrum, öffentliche Krankenanstalt für Psychiatrie
    oder mit Abteilung für Psychiatrie), bis zur Entscheidung über Krisenintervention oder Widerruf, längstens einen Monat, und wenn notwendig, um der Gefahr nach Abs 1 Z 1 oder 2
    zu begegnen. Am selben Tag des Folgemonats offen.
@key p157k/abs2 -/
def anhaltungZulaessig (festnahme tag : Datum) (anordnungNachAbs1 inGenannterEinrichtung entschieden : Bool) (notwendig : Wertung) : Folge :=
  let frist : Wertung :=
    if Datum.lt tag (festnahme.plusMonate 1) then .ja else if Datum.lt (festnahme.plusMonate 1) tag then .nein else .offen
  seit2023 tag (Folge.wenn (Wertung.und (Wertung.ofBool (anordnungNachAbs1 && inGenannterEinrichtung && !entschieden)) (Wertung.und frist notwendig)))

/-- § 157k Abs 2 zweiter Halbsatz: Auf Antrag entscheidet das Gericht unverzüglich über die Zulässigkeit der Anhaltung.
@key p157k/abs2 -/
def unverzueglichUeberAnhaltungEntscheiden (tag : Datum) (antrag : Bool) : Folge := seit2023 tag (Folge.angeordnet (Wertung.ofBool antrag))

/-! ## Grenzfälle -/

/-- § 157g und § 157h: Dauer, Anstalt, Verlängerung mit Gutachten. -/
theorem stvgKriseninterventionDauer :
    kriseninterventionAnordnen ⟨2026, 12, 23⟩ .ja .ja = .besteht ∧ kriseninterventionAnordnen ⟨2026, 12, 23⟩ .nein .ja = .nichtGeregelt
      ∧ kriseninterventionAnordnen ⟨2026, 12, 23⟩ .ja .nein = .nichtGeregelt ∧ kriseninterventionAnordnen ⟨2023, 2, 28⟩ .ja .ja = .nichtGeregelt
      ∧ anordnungsdauerZulaessig ⟨2026, 12, 23⟩ 3 = .nichtAusgeschlossen ∧ anordnungsdauerZulaessig ⟨2026, 12, 23⟩ 4 = .ausgeschlossen
      ∧ anordnungsdauerZulaessig ⟨2023, 2, 28⟩ 4 = .nichtGeregelt ∧ anordnungsdauerZulaessig ⟨2023, 3, 1⟩ 3 = .nichtAusgeschlossen
      ∧ anstaltDerKrisenintervention ⟨2026, 12, 23⟩ true = some .zuletztUntergebracht
      ∧ anstaltDerKrisenintervention ⟨2023, 3, 1⟩ false = some .wieVorlaeufigeUnterbringung ∧ anstaltDerKrisenintervention ⟨2023, 2, 28⟩ true = none
      ∧ verlaengerungZulaessig ⟨2026, 12, 23⟩ 6 true false false = .nichtAusgeschlossen ∧ verlaengerungZulaessig ⟨2026, 12, 23⟩ 7 true false false = .ausgeschlossen
      ∧ verlaengerungZulaessig ⟨2026, 12, 23⟩ 4 false true true = .nichtAusgeschlossen ∧ verlaengerungZulaessig ⟨2026, 12, 23⟩ 4 false false true = .ausgeschlossen
      ∧ verlaengerungZulaessig ⟨2026, 12, 23⟩ 4 false true false = .ausgeschlossen
      ∧ vorzeitigAufheben ⟨2026, 12, 23⟩ .ja = .besteht ∧ vorzeitigAufheben ⟨2026, 12, 23⟩ .nein = .nichtGeregelt
      ∧ widerrufNachErfolgloserIntervention ⟨2026, 12, 23⟩ .ja = .besteht ∧ widerrufNachErfolgloserIntervention ⟨2026, 12, 23⟩ .nein = .nichtGeregelt := by decide

/-- § 157i und § 157j. -/
theorem stvgKriseninterventionZustaendigkeit :
    gerichtVonErmittlungVerstaendigen ⟨2026, 12, 23⟩ true true = .besteht ∧ gerichtVonErmittlungVerstaendigen ⟨2026, 12, 23⟩ false true = .nichtGeregelt
      ∧ gerichtVonErmittlungVerstaendigen ⟨2026, 12, 23⟩ true false = .nichtGeregelt ∧ gerichtAuskunftHalten ⟨2026, 12, 23⟩ true true = .besteht
      ∧ gerichtPruefen ⟨2026, 12, 23⟩ true = .besteht ∧ gerichtPruefen ⟨2026, 12, 23⟩ false = .nichtGeregelt
      ∧ zustaendig ⟨2026, 12, 23⟩ .krisenintervention = some .vorsitzenderDesErkennendenGerichts
      ∧ zustaendig ⟨2026, 12, 23⟩ .widerruf = some .vorsitzenderDesErkennendenGerichts
      ∧ zustaendig ⟨2026, 12, 23⟩ .bedingungenAendernOderAufheben = some .vorsitzenderDesErkennendenGerichts
      ∧ zustaendig ⟨2026, 12, 23⟩ .probezeitVerlaengern = some .vorsitzenderDesErkennendenGerichts
      ∧ zustaendig ⟨2026, 12, 23⟩ .vorlaeufigesAbsehen = some .erkennendesGericht ∧ zustaendig ⟨2023, 2, 28⟩ .widerruf = none
      ∧ vorDerEntscheidungHoeren ⟨2026, 12, 23⟩ false false = some [.staatsanwaltschaft, .betroffener]
      ∧ vorDerEntscheidungHoeren ⟨2026, 12, 23⟩ true false = some [.staatsanwaltschaft, .betroffener, .gesetzlicherVertreter]
      ∧ vorDerEntscheidungHoeren ⟨2023, 3, 1⟩ false true = some [.staatsanwaltschaft, .betroffener, .bewaehrungshelfer]
      ∧ vorDerEntscheidungHoeren ⟨2023, 2, 28⟩ false false = none := by decide

/-- § 157k: Festnahme am 31. Jänner 2027; der 28. Februar ist der Grenztag. -/
theorem stvgFestnahmeUndAnhaltung :
    festnahmeZulaessig ⟨2026, 12, 23⟩ .ja .ja .nein true = .besteht ∧ festnahmeZulaessig ⟨2026, 12, 23⟩ .ja .nein .ja true = .besteht
      ∧ festnahmeZulaessig ⟨2026, 12, 23⟩ .ja .nein .nein true = .nichtGeregelt ∧ festnahmeZulaessig ⟨2026, 12, 23⟩ .nein .ja .ja true = .nichtGeregelt
      ∧ festnahmeZulaessig ⟨2026, 12, 23⟩ .ja .ja .ja false = .nichtGeregelt ∧ festnahmeZulaessig ⟨2023, 2, 28⟩ .ja .ja .ja true = .nichtGeregelt
      ∧ ueberstellenNachFestnahme ⟨2026, 12, 23⟩ true = .besteht ∧ ueberstellenNachFestnahme ⟨2026, 12, 23⟩ false = .nichtGeregelt
      ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ true true false .ja = .besteht ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ true true false .ja = .offen
      ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ true true false .ja = .ausgeschlossen ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ true true true .ja = .ausgeschlossen
      ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ true true false .nein = .ausgeschlossen
      ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ false true false .ja = .ausgeschlossen
      ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ true false false .ja = .ausgeschlossen
      ∧ anhaltungZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ false true false .ja = .ausgeschlossen
      ∧ unverzueglichUeberAnhaltungEntscheiden ⟨2026, 12, 23⟩ true = .besteht
      ∧ unverzueglichUeberAnhaltungEntscheiden ⟨2026, 12, 23⟩ false = .nichtGeregelt := by decide

/-- Der erste Tag der Geltung. -/
theorem stvgKriseninterventionStichtag :
    zustaendig ⟨2023, 3, 1⟩ .widerruf = some .vorsitzenderDesErkennendenGerichts := by decide

end AustrianLawLean.StVG.Krisenintervention
