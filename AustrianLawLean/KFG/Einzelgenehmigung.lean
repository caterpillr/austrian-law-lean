import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Genehmigung von Fahrzeugen: Type, Einzelgenehmigung und Ausnahmen (§§ 28, 29, 31, 32 und 34a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 28 (`NOR40277007`), § 29 (`NOR40277012`), § 31 (`NOR40277015`), § 32 (`NOR40277016`), § 34a (`NOR40277018`).

* **Serienauto:** Es ist mit seiner Type genehmigt. Sind seine Daten in der Genehmigungsdatenbank, muss der Besitzer nichts beantragen. Zum Auto aus dem Ausland siehe `KFG.Autoimport`.
* **Einzelgenehmigung** braucht ein Einzelstück, ein stark umgebautes Auto oder eines, für das kein Typenschein zu bekommen ist. Darüber entscheidet der Landeshauptmann.
* **Rechtsanspruch:** Entspricht das Fahrzeug den Vorschriften, muss die Behörde es genehmigen.
* **Beim Verkauf** gilt die Genehmigung weiter. Sie hängt am Auto, nicht am Besitzer.
* **Auflasten und ablasten:** Auf Antrag setzt die Behörde ein niedrigeres Gesamtgewicht fest, meist bis hinunter auf 80 % des technisch möglichen, nie aber mehr als die gesetzliche Höchstgrenze.
* **Seit wann:** Diese Fassung gilt seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze, VwGH / OGH / VfGH): `KFG 1967 §28` 12 / 0 / 1, `§29` 3 / 0 / 0, `§31` 10 / 2 / 1, `§32` 0, `§34a` 0, alle gelesen.

* **VwGH Ra 2019/11/0107, 26. 11. 2020** (`ECLI:AT:VWGH:2020:RA2019110107.L04`): Die Einzelgenehmigung hängt am Fahrzeug. Mit dem Auto gehen auch ihre Rechte und Pflichten auf den Käufer über, ohne dass der Verkäufer etwas tun muss.
* **VwGH 86/11/0039, 8. 10. 1986** (`ECLI:AT:VWGH:1986:1986110039.X01`): Könnte ein Lkw technisch mehr tragen, als er rechtlich darf, hindert das die Genehmigung nicht.
* **OGH RS0065566, 23. 11. 1989** (`ECLI:AT:OGH0002:1989:RS0065566`): Ein Sachverständiger, der ein unsicheres Fahrzeug wissentlich positiv begutachtet, begeht Amtsmissbrauch.
* **VfGH V33/87, 1. 10. 1987** (`ECLI:AT:VFGH:1987:V33.1987`): Eine Anordnung in einem Runderlass an alle Landeshauptmänner zu § 28 Abs 3 ist rechtlich eine Verordnung.

## Zweifel

* **Drei Monate (§ 34a):** Die Frist läuft ab dem Einlangen des Antrags (§ 73 Abs 1 AVG). Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, rechnet das Modell nach § 33 Abs 2 AVG auf den nächsten Werktag. Dass diese Regel auch für Entscheidungsfristen der Behörde gilt, ist eine Lesart.
* **Kosten nach einem Abbruch:** § 31 Abs 4 regelt nur den Fall schwerer Mängel. Ob ein fertiges Gutachten auch ohne sie zu bezahlen ist, sagt er nicht. Das Modell gibt `offen` an.
* **Anhänger bis 3.500 kg:** Die Behörde „kann“ das Gesamtgewicht auch zwischen 60 % und 80 % festsetzen. Einen Anspruch darauf nennt der Text nicht, das Modell gibt `offen` an.
* **Ausnahmegenehmigung:** Auch wenn alle Bedingungen erfüllt sind, „kann“ der Landeshauptmann sie erteilen. Das Modell sagt nur, ob sie möglich ist.

## Nicht modelliert

* @nicht-modelliert 10011384/p28/abs1/satz2: Anmerkung des RIS.
* @nicht-modelliert 10011384/p28/abs3: Welche Daten, Bedingungen und Auflagen die Behörde festsetzt.
* @nicht-modelliert 10011384/p28/abs3a/satz1: Höchstwerte nach der Bauart; die gesetzlichen Grenzen stehen in `KFG.MasseUndGewichte`.
* @nicht-modelliert 10011384/p28/abs3a/satz3: Gewicht bei Starrdeichselanhängern als Summe aus Stütz- und Achslasten.
* @nicht-modelliert 10011384/p28/abs3a/satz5: Bandbreite bei Anhängern bis 3.500 kg.
* @nicht-modelliert 10011384/p28/abs3a/satz6: Festsetzen innerhalb der Bandbreite.
* @nicht-modelliert 10011384/p28/abs3a/satz7: Anmerkung des RIS.
* @nicht-modelliert 10011384/p28/abs4: Sattelzug und Anhänger werden getrennt genehmigt.
* @nicht-modelliert 10011384/p28/abs5: Einachszugmaschinen und Kettenfahrzeuge.
* @nicht-modelliert 10011384/p28/abs6: Aufbauten und Geräte.
* @nicht-modelliert 10011384/p28/abs7: Fahrzeuge nur nach internationalen Vereinbarungen.
* @nicht-modelliert 10011384/p28/abs8: Widerruf alter Genehmigungen, wenn die Verkehrssicherheit gefährdet ist.
* @nicht-modelliert 10011384/p28/abs9: Falsch als typengleich angebotene Fahrzeuge.
* @nicht-modelliert 10011384/p29/abs1/satz1: Was eine Type ist.
* @nicht-modelliert 10011384/p29/abs1/satz4: Gilt auch für Fahrgestelle.
* @nicht-modelliert 10011384/p29/abs1/satz5: Nationale Typengenehmigung nur außerhalb der EU-Regeln.
* @nicht-modelliert 10011384/p29/abs1/satz6: Anmerkung des RIS.
* @nicht-modelliert 10011384/p29/abs2/satz2: Heeresfahrzeuge mit Zustimmung des Verteidigungsministers.
* @nicht-modelliert 10011384/p29/abs2/satz3: Antrag nur durch Hersteller oder Bevollmächtigten.
* @nicht-modelliert 10011384/p29/abs2/satz4: Mehrere Bevollmächtigte.
* @nicht-modelliert 10011384/p29/abs3: Gutachten vor der Typengenehmigung.
* @nicht-modelliert 10011384/p29/abs4: Typenprüfung.
* @nicht-modelliert 10011384/p29/abs5: Inhalt des Bescheids.
* @nicht-modelliert 10011384/p29/abs6/satz1: Gutachter bei Heeresfahrzeugen.
* @nicht-modelliert 10011384/p29/abs7: Ermächtigung für eine Verordnung.
* @nicht-modelliert 10011384/p29/abs8: Anzeige, wenn eine Type nicht mehr gebaut wird.
* @nicht-modelliert 10011384/p31/abs2/satz2: Gutachten vor der Einzelgenehmigung.
* @nicht-modelliert 10011384/p31/abs3: Einzelprüfung.
* @nicht-modelliert 10011384/p31/abs4/satz2: Vermerk eines abgebrochenen Verfahrens.
* @nicht-modelliert 10011384/p31/abs5: Inhalt des Bescheids und Eintrag in die Datenbank.
* @nicht-modelliert 10011384/p31/abs6/satz2: Verfahren bei Heeresfahrzeugen.
* @nicht-modelliert 10011384/p31/abs6/satz3: Gutachter bei Heeresfahrzeugen.
* @nicht-modelliert 10011384/p31/abs6/satz4: Zustimmung des Verteidigungsministers.
* @nicht-modelliert 10011384/p31/abs7: Ermächtigung für eine Verordnung.
* @nicht-modelliert 10011384/p32: Der Hersteller zeigt Änderungen an einer Type an; der Minister prüft Serienfahrzeuge.
* @nicht-modelliert 10011384/p34a/abs1/satz1: Antrag des Herstellers auf eine Ausnahme für auslaufende Serien.
* @nicht-modelliert 10011384/p34a/abs1/satz2: Begründung des Antrags.
* @nicht-modelliert 10011384/p34a/abs1/satz3: Liste der Fahrgestellnummern.
* @nicht-modelliert 10011384/p34a/abs2/satz1: Antrag für ein einzelnes Fahrzeug.
* @nicht-modelliert 10011384/p34a/abs2/satz2: Begründung des Antrags.
* @nicht-modelliert 10011384/p34a/abs5: Aufheben der Zulassungssperre nach der Ausnahme.
* @nicht-modelliert 10011384/p34a/abs6: Ermächtigung für eine Verordnung.
* @nicht-modelliert 10011384/p34a/abs7: Statistik und Meldung an die EU.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 28, 29, 31, 32, 34a KFG: Typen- und Einzelgenehmigung (wann nötig, wer entscheidet, gilt beim Verkauf weiter, Ablasten ab 80 %, Ausnahme für auslaufende Serien) | `einzelgenehmigung_wann`, `genehmigung_bleibt`, `gewicht_auf_antrag`, `auslaufende_serie`

namespace AustrianLawLean.KFG.Einzelgenehmigung

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)

/-! ### Genehmigung -/

/-- Lage des Fahrzeugs. -/
inductive Lage where
  /-- Z 1: Es gehört keiner genehmigten Type an. -/
  | keineType
  /-- Z 2: Wesentliche technische Merkmale der Type wurden verändert. -/
  | wesentlichVeraendert
  /-- Serienfahrzeug einer genehmigten Type. Z 3: `keinTypenscheinZuBekommen` ist nachgewiesen. -/
  | serienfahrzeug (keinTypenscheinZuBekommen : Bool)
  /-- Z 4: Type des Bundesheers, das Fahrzeug ist ausgemustert. -/
  | ausgemustertesHeeresfahrzeug
  deriving DecidableEq, Repr

/-- § 31 Abs 1: Ist eine Einzelgenehmigung überhaupt möglich?
    * @key 10011384/p31/abs1/satz1
    * @key 10011384/p31/abs1/z1
    * @key 10011384/p31/abs1/z2
    * @key 10011384/p31/abs1/z3
    * @key 10011384/p31/abs1/z4 -/
def einzelgenehmigungMoeglich : Lage → Bool
  | .serienfahrzeug nachgewiesen => nachgewiesen
  | _ => true

/-- § 28 Abs 1 Satz 1: Muss die Behörde die Einzelgenehmigung auf Antrag erteilen? Ja, wenn sie möglich ist und das Fahrzeug den Vorschriften entspricht.
    * @key 10011384/p28/abs1/satz1 -/
def genehmigungspflicht (antrag : Bool) (l : Lage) (entspricht : Wertung) : Wertung := if antrag && einzelgenehmigungMoeglich l then entspricht else .nein

/-- Worüber entschieden wird. -/
inductive Gegenstand where
  | type
  | einzelnesFahrzeug
  /-- Einzelnes Fahrzeug des Bundesheers (§ 97 Abs 1). -/
  | einzelnesHeeresfahrzeug
  deriving DecidableEq, Repr

/-- Behörde. -/
inductive Behoerde where
  | minister
  | landeshauptmann
  deriving DecidableEq, Repr

/-- §§ 29 Abs 2, 31 Abs 2 und 6: Wer entscheidet über die Genehmigung?
    * @key 10011384/p29/abs2/satz1
    * @key 10011384/p31/abs2/satz1
    * @key 10011384/p31/abs6/satz1 -/
def zustaendig : Gegenstand → Behoerde
  | .type | .einzelnesHeeresfahrzeug => .minister
  | .einzelnesFahrzeug => .landeshauptmann

/-- Was nach der Genehmigung geschieht. -/
inductive Ereignis where
  | verkauf
  /-- Der Hersteller oder sein Vertreter wechselt. -/
  | andererHersteller
  /-- Tausch gegen ein genehmigtes Teil. `gleichwertig`: mindestens gleich wirksam und ohne schlechtere Eigenschaften. -/
  | genehmigtesTeilGetauscht (gleichwertig : Bool)
  /-- Heeresfahrzeug, das nicht mehr für das Heer bestimmt ist. -/
  | heerMustertAus
  deriving DecidableEq, Repr

/-- §§ 28 Abs 2, 29 Abs 1 Satz 2 und 3, 29 Abs 6 Satz 2, 31 Abs 6 Satz 5: Gilt die Genehmigung danach noch? Bei einem nicht gleichwertigen Teil sagt § 29 nur, dass seine Regel nicht greift; was dann gilt, richtet sich nach § 33 (siehe `KFG.Tuning`).
    * @key 10011384/p28/abs2
    * @key 10011384/p29/abs1/satz2
    * @key 10011384/p29/abs1/satz3
    * @key 10011384/p29/abs6/satz2
    * @key 10011384/p31/abs6/satz5 -/
def giltWeiter : Ereignis → Wertung
  | .verkauf | .andererHersteller => .ja
  | .genehmigtesTeilGetauscht gleichwertig => if gleichwertig then .ja else .offen
  | .heerMustertAus => .nein

/-- § 31 Abs 4 Satz 1: Kostet die Prüfung auch etwas, wenn der Antragsteller das Verfahren abbricht? Ja, wenn schwere Mängel festgestellt sind und das Gutachten zur Sicherheit schon erstellt ist. Ohne schwere Mängel sagt der Satz nichts (`offen`). Ohne Gutachten gibt es nichts zu ersetzen.
    * @key 10011384/p31/abs4/satz1 -/
def kostenTrotzAbbruch (schwereMaengel gutachtenErstellt : Bool) : Wertung := if !gutachtenErstellt then .nein else if schwereMaengel then .ja else .offen

/-! ### Gesamtgewicht auf Antrag -/

/-- Fahrzeug für das Gesamtgewicht auf Antrag. -/
inductive Fahrzeug where
  | uebliches
  | anhaenger
  | schulfahrzeug
  | schausteller
  deriving DecidableEq, Repr

/-- § 28 Abs 3a Satz 2: Wie viel Prozent des Höchstgewichts sind auf Antrag mindestens festzusetzen? -/
def mindestprozent : Fahrzeug → Nat
  | .uebliches | .anhaenger => 80
  | .schulfahrzeug => 60
  | .schausteller => 30

/-- § 28 Abs 3a Satz 2 und 4: Setzt die Behörde dieses Gesamtgewicht (`wunsch`) auf Antrag fest? `hoechstgewicht`: was das Fahrzeug nach seiner Bauart tragen kann. `grenze`: höchstes erlaubtes Gewicht nach § 4 Abs 7. Alles in kg. Liegt schon der Prozentwert über dieser Grenze, ist die Grenze selbst festzusetzen. Bei Anhängern bis 3.500 kg darf die Behörde bis auf 60 % gehen.
    * @key 10011384/p28/abs3a/satz2
    * @key 10011384/p28/abs3a/satz4 -/
def gewichtAufAntrag (f : Fahrzeug) (hoechstgewicht grenze wunsch : Nat) : Wertung :=
  if hoechstgewicht < wunsch || grenze < wunsch then .nein
  else if min (mindestprozent f * hoechstgewicht) (100 * grenze) ≤ 100 * wunsch then .ja
  else if f == .anhaenger && hoechstgewicht ≤ 3500 && 60 * hoechstgewicht ≤ 100 * wunsch then .offen
  else .nein

/-! ### Ausnahme für auslaufende Serien (§ 34a) -/

/-- § 34a Abs 3 und Abs 2 Satz 3: Ist eine Ausnahme für ein Auto möglich, dessen Type neue Vorschriften nicht mehr erfüllt? `stueck`: Zahl der Fahrzeuge samt diesem; `hoechstens`: erlaubte Zahl.
    * @key 10011384/p34a/abs3/satz1
    * @key 10011384/p34a/abs3/z1
    * @key 10011384/p34a/abs3/z2
    * @key 10011384/p34a/abs3/z3
    * @key 10011384/p34a/abs2/satz3 -/
def ausnahmeMoeglich (dringendeGruende : Wertung) (rechtLaesstZu : Bool) (stueck hoechstens : Nat) : Wertung := if rechtLaesstZu && decide (stueck ≤ hoechstens) then dringendeGruende else .nein

/-- § 34a Abs 1 Satz 4: Bis wann entscheidet der Minister über den Antrag des Herstellers? Drei Monate ab Einlangen (§ 73 Abs 1 AVG). Das ist der gerechnete letzte Tag; fällt er auf einen freien Tag, siehe `ausnahmeEntscheidungWerktag`.
    * @key 10011384/p34a/abs1/satz4 -/
def ausnahmeEntscheidungBis (eingelangt : Datum) : Datum := eingelangt.plusMonate 3

/-- § 34a Abs 1 Satz 4 mit § 33 Abs 2 AVG: Dasselbe, auf den nächsten Werktag verschoben. `k`: die Feiertage. -/
def ausnahmeEntscheidungWerktag (k : AVG.Fristen.Kalender) (eingelangt : Datum) : Nat := AVG.Fristen.fristEndeMonate k eingelangt 3

/-- § 34a Abs 4: Wie hoch ist die Verwaltungsabgabe in Euro? Beim Landeshauptmann geht es immer um ein einziges Fahrzeug.
    * @key 10011384/p34a/abs4/satz1
    * @key 10011384/p34a/abs4/z1 -/
def abgabeEuro (b : Behoerde) (fahrzeuge : Nat) : Nat :=
  match b with
  | .landeshauptmann => 50
  | .minister => if fahrzeuge ≤ 10 then 75 else 100

/-! ### Sätze -/

/-- **Einzelgenehmigung:** möglich bei Einzelstücken, starkem Umbau, ausgemusterten Heeresfahrzeugen und wenn kein Typenschein zu bekommen ist. Entspricht das Auto den Vorschriften, besteht ein Anspruch. -/
theorem einzelgenehmigung_wann :
    einzelgenehmigungMoeglich .keineType = true ∧ einzelgenehmigungMoeglich .wesentlichVeraendert = true ∧ einzelgenehmigungMoeglich .ausgemustertesHeeresfahrzeug = true ∧ einzelgenehmigungMoeglich (.serienfahrzeug true) = true ∧ einzelgenehmigungMoeglich (.serienfahrzeug false) = false ∧
    genehmigungspflicht true .keineType .ja = .ja ∧ genehmigungspflicht true .keineType .nein = .nein ∧ genehmigungspflicht true .keineType .offen = .offen ∧ genehmigungspflicht true (.serienfahrzeug false) .ja = .nein ∧ genehmigungspflicht false .keineType .ja = .nein := by decide

/-- **Wer entscheidet:** über das einzelne Auto der Landeshauptmann, über Typen und Heeresfahrzeuge der Minister. Bei schweren Mängeln kostet die Prüfung auch, wenn man abbricht. -/
theorem einzelgenehmigung_behoerde :
    zustaendig .einzelnesFahrzeug = .landeshauptmann ∧ zustaendig .type = .minister ∧ zustaendig .einzelnesHeeresfahrzeug = .minister ∧ kostenTrotzAbbruch true true = .ja ∧ kostenTrotzAbbruch false true = .offen ∧ kostenTrotzAbbruch true false = .nein ∧ kostenTrotzAbbruch false false = .nein := by decide

/-- **Verkauf:** Die Genehmigung gilt für den Käufer weiter, auch nach dem Tausch gegen ein gleichwertiges genehmigtes Teil. -/
theorem genehmigung_bleibt :
    giltWeiter .verkauf = .ja ∧ giltWeiter .andererHersteller = .ja ∧ giltWeiter (.genehmigtesTeilGetauscht true) = .ja ∧ giltWeiter (.genehmigtesTeilGetauscht false) = .offen ∧ giltWeiter .heerMustertAus = .nein := by decide

/-- **Gesamtgewicht:** Ein Auto mit 4.000 kg Höchstgewicht lässt sich auf 3.500 kg ablasten, eines mit 4.500 kg nicht. Trägt ein Lkw 30.000 kg, sind aber nur 18.000 kg erlaubt, werden 18.000 kg festgesetzt. Bei Anhängern bis 3.500 kg darf die Behörde weiter gehen. -/
theorem gewicht_auf_antrag :
    gewichtAufAntrag .uebliches 4000 18000 3500 = .ja ∧ gewichtAufAntrag .uebliches 4375 18000 3500 = .ja ∧ gewichtAufAntrag .uebliches 4376 18000 3500 = .nein ∧ gewichtAufAntrag .uebliches 4500 18000 3500 = .nein ∧ gewichtAufAntrag .uebliches 4000 18000 4001 = .nein ∧ gewichtAufAntrag .uebliches 20000 18000 18001 = .nein ∧ gewichtAufAntrag .uebliches 30000 18000 18000 = .ja ∧ gewichtAufAntrag .uebliches 30000 18000 17999 = .nein ∧ gewichtAufAntrag .schulfahrzeug 40000 18000 18000 = .ja ∧
    gewichtAufAntrag .schulfahrzeug 10000 18000 6000 = .ja ∧ gewichtAufAntrag .schulfahrzeug 10000 18000 5999 = .nein ∧ gewichtAufAntrag .schausteller 10000 18000 3000 = .ja ∧ gewichtAufAntrag .schausteller 10000 18000 2999 = .nein ∧
    gewichtAufAntrag .anhaenger 3500 18000 2800 = .ja ∧ gewichtAufAntrag .anhaenger 3500 18000 2100 = .offen ∧ gewichtAufAntrag .anhaenger 3500 18000 2099 = .nein ∧ gewichtAufAntrag .anhaenger 3510 18000 2200 = .nein ∧ gewichtAufAntrag .anhaenger 3501 18000 2101 = .nein ∧ gewichtAufAntrag .uebliches 3500 18000 3500 = .ja ∧ gewichtAufAntrag .uebliches 20000 18000 18000 = .ja ∧ gewichtAufAntrag .uebliches 3500 18000 2100 = .nein := by decide

/-- **Auslaufende Serie:** Eine Ausnahme ist nur in der erlaubten Stückzahl und aus dringenden Gründen möglich. Sie kostet 50, 75 oder 100 Euro. -/
theorem auslaufende_serie :
    ausnahmeMoeglich .ja true 10 10 = .ja ∧ ausnahmeMoeglich .ja true 11 10 = .nein ∧ ausnahmeMoeglich .ja false 1 10 = .nein ∧ ausnahmeMoeglich .offen true 1 10 = .offen ∧ ausnahmeMoeglich .nein true 1 10 = .nein ∧ ausnahmeEntscheidungBis ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩ ∧ ausnahmeEntscheidungBis ⟨2027, 1, 17⟩ = ⟨2027, 4, 17⟩ ∧ ausnahmeEntscheidungWerktag {} ⟨2027, 1, 17⟩ = Datum.toTag ⟨2027, 4, 19⟩ ∧
    abgabeEuro .landeshauptmann 1 = 50 ∧ abgabeEuro .minister 10 = 75 ∧ abgabeEuro .minister 11 = 100 := by decide +kernel

end AustrianLawLean.KFG.Einzelgenehmigung
