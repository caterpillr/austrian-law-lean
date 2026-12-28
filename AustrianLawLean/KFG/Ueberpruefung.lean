import AustrianLawLean.Grundlagen.Wertung

/-!
# Überprüfung durch die Behörde und Kontrolle auf der Straße (§§ 56 bis 58 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 56 (`NOR40279589`), § 57 (`NOR40190163`), § 58 (`NOR40277034`).

* **Vorladung zur Überprüfung:** Die Behörde muss ein Fahrzeug überprüfen, wenn es konkrete Bedenken gibt. Ist es seit mehr als zwölf Jahren zugelassen, kann sie es auch ohne Bedenken tun.
* **Kosten der Überprüfung:** Sie zahlen nur bei schweren Mängeln, auf eigenen Antrag, bei einem versäumten Termin oder wenn die Überprüfung das nächste Pickerl ersetzt.
* **Kontrolle:** Die Polizei darf jederzeit an Ort und Stelle prüfen. Zu einem Prüfort müssen Sie fahren, wenn er höchstens 10 km neben Ihrem Weg liegt.
* **Kosten der Kontrolle:** Auf der Straße zahlen Sie nur bei schweren Mängeln und nur, wenn Einrichtungen zum Prüfen benützt wurden.
* **Kennzeichen weg:** Das geht sofort nur bei Gefahr im Verzug, auch bei einem unzulässig lauten Auto.
* **Seit wann:** § 56 gilt in dieser Fassung seit 30. Juli 2026, § 57 seit 20. Mai 2018, § 58 seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §56 Abs1`, `§57`, `§57 Abs7`, `§57 Abs8`, `§58 Abs1`, `§58 Abs2`, `§58 Abs3` beim VwGH, § 56 beim BVwG, nur Rechtssätze): 7, 13, 1, 8, 9, 1, 1 und 0 Treffer.

* **VwGH 92/11/0182, 17. 11. 1992** (`ECLI:AT:VWGH:1992:1992110182.X02`): »Bedenken im Sinne des § 56 Abs 1 KFG müssen begründet sein, das heißt ihre Grundlage in konkreten Umständen haben«. Das Alter allein reicht dafür nicht (`X01`). Die Beschwerde blieb dennoch erfolglos, weil ein älteres Gutachten Mängel zeigte. Die Regel über zwölf Jahre alte Fahrzeuge kam erst später.
* **VwGH 2012/11/0007, 24. 1. 2012** (`ECLI:AT:VWGH:2012:2012110007.X02`): Die Behörde hatte »lediglich auf den "optisch desolaten Zustand" des Fahrzeuges hingewiesen«. Das allein genügt nicht. Die Beschwerde blieb dennoch erfolglos, weil das Fahrzeug über zwölf Jahre alt war und die Vorladung damit zulässig. Ob die Behörde nach versäumten Vorführungen die Zulassung aufhebt, liegt in ihrem Ermessen (`X01`).
* **VwGH 2001/11/0037, 30. 5. 2001** (`ECLI:AT:VWGH:2001:2001110037.X02`): Kennzeichen und Zulassungsschein dürfen bei der Kontrolle nur weg, wenn der Mangel »sich augenscheinlich als so schwer erweist«, dass eine Unfallsituation zu befürchten ist. So auch VwGH 2005/11/0125, 29. 9. 2005 (`ECLI:AT:VWGH:2005:2005110125.X01`), zu einem auf 6 cm tiefergelegten Auto.

## Zweifel

* **10 km:** Das Gesetz misst vom Weg zum Fahrziel, nicht vom Ort der Kontrolle. Wie der Umweg zu messen ist (Luftlinie oder Straße), sagt es nicht. Das Modell nimmt die Zahl als Eingabe.
* **Versäumter Termin:** Der Kostenersatz nennt den „vereinbarten“ Prüftermin. Ob dazu auch eine Vorladung zählt, der man nicht zugestimmt hat, ist offen.
* **Verweis:** § 56 Abs 4 verweist auf „Abs. 1 vierter Satz“. Gezählt wird dabei die Überprüfung auf eigenen Antrag; so rechnet das Modell.

## Nicht modelliert

* @nicht-modelliert 10011384/p56/abs1/s1/satz2: Statt des Gutachtens der Behörde kann ein Pickerl-Gutachten verlangt werden.
* @nicht-modelliert 10011384/p56/abs1a/satz2: Der Landeshauptmann kann die Vorladungen übernehmen.
* @nicht-modelliert 10011384/p56/abs1a/satz3: Er ist dann auch für die Folgen zuständig.
* @nicht-modelliert 10011384/p56/abs1a/satz4: Seit 30. Juli 2026 geht das auch bei Bedenken nach Abs 1.
* @nicht-modelliert 10011384/p56/abs1b/satz2: Mitteilung an die ausländische Behörde.
* @nicht-modelliert 10011384/p56/abs2: Überprüfung einer Fahrzeugart durch den Minister.
* @nicht-modelliert 10011384/p56/abs3: Verordnung für eine Fahrzeugart.
* @nicht-modelliert 10011384/p56/abs4/satz3: Wem der Kostenersatz zufließt.
* @nicht-modelliert 10011384/p56/abs4/satz4: Höhe durch Verordnung.
* @nicht-modelliert 10011384/p57/abs1: Inhalt des Gutachtens.
* @nicht-modelliert 10011384/p57/abs5: Vorführen, reinigen, Genehmigungsdokument mitbringen, Zugang zu den Daten.
* @nicht-modelliert 10011384/p57/abs6/satz1: Eintragung in die Zulassungsevidenz.
* @nicht-modelliert 10011384/p57/abs9: Verordnung über die Prüfung.
* @nicht-modelliert 10011384/p58/abs1/satz3: Anzeige an die Behörde, wenn das Fahrzeug offensichtlich nicht mehr verwendet werden kann.
* @nicht-modelliert 10011384/p58/abs2/satz4: Verordnung über die Gefahr im Verzug.
* @nicht-modelliert 10011384/p58/abs2/satz5: Aufgehobene Absätze.
* @nicht-modelliert 10011384/p58/abs4/satz4: Wem der Kostenersatz zufließt.
* @nicht-modelliert 10011384/p58/abs4/satz5: Höhe durch Verordnung.
* @nicht-modelliert 10011384/p58/abs5: Aufgaben der ASFINAG.
* Wer die Überprüfung macht: `KFG.Pruefstellen`. Lkw und Busse: `KFG.Unterwegskontrolle`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 56 bis 58 KFG: Vorladung zur Überprüfung, Kosten, Folgen von Mängeln, Kontrolle auf der Straße, Abnahme der Kennzeichen | `alter_allein_nur_ermessen`, `ueberpruefung_kosten`, `termin_absagen_drei_werktage`, `kontrolle_zehn_kilometer`

namespace AustrianLawLean.KFG.Ueberpruefung

open Grundlagen.Wertung (Wertung)

/-! ### Wann die Behörde überprüft (§ 56) -/

/-- Warum überprüft wird. -/
inductive Anlass where
  /-- Konkrete Umstände: nicht verkehrssicher, zu laut, zu viel Abgas oder nicht vorschriftsmäßig. -/
  | konkreteBedenken
  /-- Bedenken nach einem schweren Unfallschaden; ein positives Pickerl-Gutachten oder die Rechnung über die Reparatur liegt vor. -/
  | unfallschadenBehoben
  /-- Der Zulassungsbesitzer oder der Besitzer eines nicht zugelassenen Fahrzeugs beantragt es. -/
  | eigenerAntrag
  | ersuchenAusAusland
  /-- Keine Bedenken; seit der ersten Zulassung sind so viele volle Jahre vergangen und, wenn `mehr`, noch mindestens ein Tag. -/
  | nurAlter (jahre : Nat) (mehr : Bool)
  deriving DecidableEq, Repr

/-- § 56 Abs 1 bis 1b: Muss die Behörde überprüfen? `offen`: Sie kann.
    * @key 10011384/p56/abs1/satz1
    * @key 10011384/p56/abs1/z1
    * @key 10011384/p56/abs1/z2
    * @key 10011384/p56/abs1/z3
    * @key 10011384/p56/abs1/s1/satz1
    * @key 10011384/p56/abs1/s1/satz3
    * @key 10011384/p56/abs1/s1/satz4
    * @key 10011384/p56/abs1a/satz1
    * @key 10011384/p56/abs1b/satz1 -/
def ueberpruefen : Anlass → Wertung
  | .konkreteBedenken | .eigenerAntrag | .ersuchenAusAusland => .ja
  | .unfallschadenBehoben => .offen
  | .nurAlter j mehr => if 12 < j || (j == 12 && mehr) then .offen else .nein

/-- § 56 Abs 1c: Ist die Zulassung aufzuheben, weil eine aufgetragene Bestätigung fehlt? Hier hat die Behörde kein Ermessen.
    * @key 10011384/p56/abs1c/satz1
    * @key 10011384/p56/abs1c/satz2 -/
def aufhebenOhneBestaetigung (aufgetragen fristVorbei vorgelegt : Bool) : Bool := aufgetragen && fristVorbei && !vorgelegt

/-! ### Kosten (§ 56 Abs 4 bis 6) -/

/-- Was für die Kosten zählt. -/
structure Kostenlage where
  schwereMaengel : Bool
  /-- Das Gutachten kam von einem ermächtigten Betrieb, nicht von der Prüfstelle des Landes. -/
  vonErmaechtigtem : Bool
  eigenerAntrag : Bool
  /-- Die Überprüfung fiel positiv aus und ersetzt das nächste Pickerl. -/
  ersetztPickerl : Bool
  deriving DecidableEq, Repr

/-- § 56 Abs 4 und 5: Ist für die Überprüfung ein Kostenersatz zu zahlen?
    * @key 10011384/p56/abs4/satz1
    * @key 10011384/p56/abs4/satz2
    * @key 10011384/p56/abs5/satz2 -/
def kostenersatz (k : Kostenlage) : Bool := (k.schwereMaengel && !k.vonErmaechtigtem) || k.eigenerAntrag || k.ersetztPickerl

/-- § 56 Abs 5 Satz 1: Ersetzt die Überprüfung das nächste Pickerl? `imFenster`: Sie fällt in die Zeit, in der auch das Pickerl gemacht werden könnte, und vor die nächste Begutachtung.
    * @key 10011384/p56/abs5/satz1 -/
def ersetztBegutachtung (positiv imFenster : Bool) : Bool := positiv && imFenster

/-- § 56 Abs 6: Kostet der versäumte Termin? `werktageVorher`: Zahl der Werktage zwischen Absage und Termin, `none` ohne Absage.
    * @key 10011384/p56/abs6 -/
def versaeumterTerminKostet (werktageVorher : Option Nat) : Bool :=
  match werktageVorher with
  | none => true
  | some n => decide (n < 3)

/-! ### Folgen (§ 57 Abs 6 bis 8) -/

/-- Zustand nach der Prüfung. -/
inductive Zustand where
  | inOrdnung
  /-- Mangel, der weder die Sicherheit betrifft noch die Umwelt übermäßig belastet. -/
  | nurVorschriftswidrig
  /-- Nicht verkehrs- und betriebssicher oder übermäßig laut oder schmutzig. -/
  | unsicherOderZuLaut
  /-- Weiterfahren gefährdet die Verkehrssicherheit, es besteht Gefahr im Verzug. -/
  | gefahrImVerzug
  deriving DecidableEq, Repr

/-- Was die Behörde verfügt. -/
inductive Folge where
  | sperreAufheben
  | maengelBeheben
  | neuerlichVorfuehren
  | scheinUndTafelnAbnehmen
  /-- Sperre in der Genehmigungsdatenbank: Das Fahrzeug kann nicht zugelassen werden. -/
  | zulassungssperre
  deriving DecidableEq, Repr

/-- § 57 Abs 6 Satz 2, Abs 7 und 8: Folgen der Überprüfung.
    * @key 10011384/p57/abs6/satz2
    * @key 10011384/p57/abs7/satz1
    * @key 10011384/p57/abs7/satz2
    * @key 10011384/p57/abs8/satz1
    * @key 10011384/p57/abs8/satz2 -/
def folgen (z : Zustand) (zugelassen gesperrt : Bool) : List Folge :=
  match z with
  | .inOrdnung => if gesperrt then [.sperreAufheben] else []
  | .nurVorschriftswidrig => [.maengelBeheben] ++ (if zugelassen then [] else [.zulassungssperre])
  | .unsicherOderZuLaut => [.maengelBeheben, .neuerlichVorfuehren] ++ (if zugelassen then [] else [.zulassungssperre])
  | .gefahrImVerzug => [.maengelBeheben, .neuerlichVorfuehren] ++ (if zugelassen then [.scheinUndTafelnAbnehmen] else []) ++ [.zulassungssperre]

/-! ### Kontrolle an Ort und Stelle (§ 58) -/

/-- Was die Kontrolle ergibt. -/
inductive Kontrollbefund where
  | nichts
  /-- Ein Mangel ohne augenscheinliche Unfallgefahr, etwa ein defektes Licht. -/
  | mangel
  /-- Ein Mangel, bei dem Weiterfahren die Verkehrssicherheit gefährdet und Gefahr im Verzug besteht. -/
  | unfallgefahr
  /-- Zu laut oder schmutzig wegen eines nicht genehmigten Umbaus oder schadhafter Teile, etwa gesteuerte Fehlzündungen, mit Gefahr im Verzug. -/
  | unzulaessigLaut
  /-- Zu laut oder schmutzig, aber ohne Gefahr im Verzug. -/
  | lautOhneGefahr
  deriving DecidableEq, Repr

/-- § 58 Abs 1 und 2: Nimmt die Polizei Zulassungsschein und Kennzeichentafeln sofort ab? Prüfen darf sie jederzeit, ohne Verdacht.
    * @key 10011384/p58/abs1/satz1
    * @key 10011384/p58/abs1/satz2
    * @key 10011384/p58/abs2/satz1
    * @key 10011384/p58/abs2/satz2
    * @key 10011384/p58/abs2/satz3 -/
def sofortAbnehmen : Kontrollbefund → Bool
  | .unfallgefahr | .unzulaessigLaut => true
  | .nichts | .mangel | .lautOhneGefahr => false

/-- § 58 Abs 3: Muss der Lenker auf Verlangen der Polizei zum Prüfort fahren? `anlass`: Das Fahrzeug ist zu laut oder schmutzig oder wichtige Teile scheinen beeinträchtigt. `meterVomWeg`: Entfernung des Prüforts vom Weg zum Fahrziel.
    * @key 10011384/p58/abs3/satz1
    * @key 10011384/p58/abs3/z1
    * @key 10011384/p58/abs3/z2
    * @key 10011384/p58/abs3/s1 -/
def mussZumPruefort (anlass geeigneterOrt : Bool) (meterVomWeg : Nat) : Bool := anlass && geeigneterOrt && decide (meterVomWeg ≤ 10000)

/-- Wer den Kostenersatz bei der Kontrolle entrichtet. -/
inductive Zahler where
  | niemand
  | zulassungsbesitzer
  /-- Der Lenker, als Vertreter des abwesenden Zulassungsbesitzers. -/
  | lenkerAlsVertreter
  deriving DecidableEq, Repr

/-- § 58 Abs 4 Satz 1 bis 3: Wer zahlt an Ort und Stelle für die Benützung der Prüfeinrichtungen? `einrichtungenBenuetzt`: Sie wurden zur Verfügung gestellt und benützt. Wird nicht gleich gezahlt, schreibt die Behörde den Betrag vor.
    * @key 10011384/p58/abs4/satz1
    * @key 10011384/p58/abs4/satz2
    * @key 10011384/p58/abs4/satz3 -/
def zahler (schwereMaengel einrichtungenBenuetzt besitzerOderVertreterAnwesend : Bool) : Zahler :=
  if !(schwereMaengel && einrichtungenBenuetzt) then .niemand else if besitzerOderVertreterAnwesend then .zulassungsbesitzer else .lenkerAlsVertreter

/-! ### Sätze -/

/-- **Altes Auto:** Ohne Bedenken darf die Behörde erst nach mehr als zwölf Jahren überprüfen, und auch dann muss sie nicht. Bei konkreten Bedenken muss sie. -/
theorem alter_allein_nur_ermessen :
    ueberpruefen (.nurAlter 12 false) = .nein ∧ ueberpruefen (.nurAlter 12 true) = .offen ∧ ueberpruefen (.nurAlter 13 false) = .offen ∧ ueberpruefen (.nurAlter 11 true) = .nein ∧
    ueberpruefen .konkreteBedenken = .ja ∧ (∀ j m, ueberpruefen (.nurAlter j m) ≠ .ja) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, fun j m => ?_⟩
  show (if _ then Wertung.offen else Wertung.nein) ≠ _
  split <;> decide

/-- **Unfallauto:** Mit Reparaturrechnung oder neuem Pickerl-Gutachten kann die Überprüfung entfallen. Auf Antrag und auf Ersuchen aus dem Ausland ist sie zu machen. -/
theorem unfallauto_ueberpruefung : ueberpruefen .unfallschadenBehoben = .offen ∧ ueberpruefen .eigenerAntrag = .ja ∧ ueberpruefen .ersuchenAusAusland = .ja := by decide

/-- **Bestätigung nicht vorgelegt:** Dann ist die Zulassung aufzuheben. -/
theorem bestaetigung_fehlt : aufhebenOhneBestaetigung true true false = true ∧ aufhebenOhneBestaetigung true true true = false ∧ aufhebenOhneBestaetigung true false false = false ∧ aufhebenOhneBestaetigung false true false = false := by decide

/-- **Kosten:** Ohne schwere Mängel kostet eine von der Behörde angeordnete Überprüfung nichts, außer sie ersetzt das Pickerl. -/
theorem ueberpruefung_kosten :
    kostenersatz ⟨false, false, false, false⟩ = false ∧ kostenersatz ⟨true, false, false, false⟩ = true ∧ kostenersatz ⟨true, true, false, false⟩ = false ∧ kostenersatz ⟨false, false, true, false⟩ = true ∧
    kostenersatz ⟨false, false, false, true⟩ = true ∧ ersetztBegutachtung true true = true ∧ ersetztBegutachtung true false = false ∧ ersetztBegutachtung false true = false := by decide

/-- **Termin absagen:** drei Werktage vorher ist es kostenlos, zwei Werktage vorher nicht mehr. -/
theorem termin_absagen_drei_werktage : versaeumterTerminKostet (some 3) = false ∧ versaeumterTerminKostet (some 2) = true ∧ versaeumterTerminKostet none = true := by decide

/-- **Folgen:** Ein bloßer Formmangel führt nicht zu einer neuen Vorführung. Kennzeichen und Schein sind nur bei Gefahr im Verzug sofort weg. -/
theorem ueberpruefung_folgen :
    folgen .inOrdnung true false = [] ∧ folgen .inOrdnung false true = [.sperreAufheben] ∧ folgen .nurVorschriftswidrig true false = [.maengelBeheben] ∧ folgen .nurVorschriftswidrig false false = [.maengelBeheben, .zulassungssperre] ∧
    folgen .unsicherOderZuLaut true false = [.maengelBeheben, .neuerlichVorfuehren] ∧ folgen .unsicherOderZuLaut false false = [.maengelBeheben, .neuerlichVorfuehren, .zulassungssperre] ∧
    folgen .gefahrImVerzug true false = [.maengelBeheben, .neuerlichVorfuehren, .scheinUndTafelnAbnehmen, .zulassungssperre] ∧ folgen .gefahrImVerzug false false = [.maengelBeheben, .neuerlichVorfuehren, .zulassungssperre] := by decide

/-- **Polizeikontrolle:** Ein gewöhnlicher Mangel kostet nicht sofort die Kennzeichen. Augenscheinliche Unfallgefahr und ein unzulässig lauter Umbau bei Gefahr im Verzug schon. -/
theorem kontrolle_kennzeichen_weg :
    sofortAbnehmen .unfallgefahr = true ∧ sofortAbnehmen .unzulaessigLaut = true ∧ sofortAbnehmen .mangel = false ∧ sofortAbnehmen .lautOhneGefahr = false ∧ sofortAbnehmen .nichts = false := by decide

/-- **Umweg zur Prüfstelle:** höchstens 10 km vom Weg zum Ziel, und nur mit einem Anlass. -/
theorem kontrolle_zehn_kilometer :
    mussZumPruefort true true 10000 = true ∧ mussZumPruefort true true 10001 = false ∧ mussZumPruefort false true 500 = false ∧ mussZumPruefort true false 500 = false := by decide

/-- **Wer zahlt bei der Kontrolle:** nur bei schweren Mängeln und nur, wenn Prüfeinrichtungen benützt wurden. Fährt jemand anderer, zahlt er für den Zulassungsbesitzer. -/
theorem kontrolle_wer_zahlt : (∀ e a, zahler false e a = .niemand) ∧ (∀ a, zahler true false a = .niemand) ∧ zahler true true true = .zulassungsbesitzer ∧ zahler true true false = .lenkerAlsVertreter := by decide

end AustrianLawLean.KFG.Ueberpruefung
