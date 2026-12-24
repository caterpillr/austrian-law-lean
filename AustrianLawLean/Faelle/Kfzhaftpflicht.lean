import AustrianLawLean.EKHG.Haftung
import AustrianLawLean.StVO.Alkohol
import AustrianLawLean.VersVG.Obliegenheit
import AustrianLawLean.KHVG.Versicherungssumme
import AustrianLawLean.KHVG.Obliegenheit
import AustrianLawLean.KHVG.Direktanspruch
import AustrianLawLean.KHVG.Laufzeit

/-!
# Fall 4.9: Der geliehene Pkw, der Alkohol und die Radfahrerin

## Sachverhalt

Hanna Berger hat seit dem 15. März 2026 für ihren Pkw eine Kfz-Haftpflichtversicherung. Am Abend des
4. Dezember 2026 leiht ihr Bruder Ben den Wagen. Ben hat 1,1 ‰ Blutalkohol, biegt ab und übersieht die
Radfahrerin Rita. Rita wird verletzt; ihr Personenschaden beträgt 180 000 Euro, ihr Fahrrad kostet
3000 Euro. Hanna hat von Bens Alkohol nichts gemerkt und konnte es auch nicht merken. Ben wird mit
einer Strafverfügung wegen der Alkoholfahrt bestraft; sie wird rechtskräftig. Der Versicherer erfährt
am 10. Dezember von der Alkoholfahrt und kündigt Hanna am 20. Dezember.

Wer haftet Rita? Muss sie den Schaden selbst beim Fahrer eintreiben, obwohl die Versicherung
leistungsfrei ist? Was kann die Versicherung von Ben zurückholen, und was von Hanna? Was ändert sich,
wenn Ben zusätzlich keinen Führerschein hatte, wenn der Versicherer nicht binnen eines Monats gekündigt
hätte, oder wenn der Vertrag schon im September beendet worden wäre? Und wann hätte Hanna den Vertrag
ohne all das selbst kündigen können?

## Was der Fall zeigt

Der Fall verbindet das EKHG (Halterhaftung), die Alkoholregeln der StVO und das KHVG mit dem
allgemeinen Versicherungsvertragsrecht (VersVG § 6).

* **Hanna haftet als Halterin ohne Verschulden (`fall_ekhg`):** Der Unfall geschah beim Betrieb, es gibt
  keinen Entlastungsgrund nach § 9 EKHG: Das EKHG weist die Haftung der Halterin zu (§ 5 Abs 1 EKHG).
  Ritas Personenschaden liegt weit unter dem Kapitalhöchstbetrag des § 15 Abs 1 EKHG und innerhalb des
  Personenteils der gesetzlichen Versicherungssumme (`fall_summe`: 7 790 000 Euro Pauschalsumme, 183 000
  Euro Schaden voll gedeckt).
* **Die Leistungsfreiheit trifft nur Hanna und Ben, nicht Rita (`fall_direktanspruch`):** Ben hatte 1,1 ‰,
  das ist Stufe § 99 Abs 1b StVO und bei rechtskräftiger Feststellung eine Verletzung der Obliegenheit
  nach § 5 Abs 1 Z 5 KHVG (`fall_alkohol`). Der Versicherer hat binnen eines Monats gekündigt und ist
  damit nach § 6 VersVG im Innenverhältnis leistungsfrei. Rita kann ihre 183 000 Euro trotzdem direkt beim
  Versicherer verlangen (§ 24 Abs 1, § 26 KHVG).
* **Der Regress ist klein und trifft nur Ben (`fall_regress`):** Der Versicherer kann von den gezahlten
  183 000 Euro höchstens 11 000 Euro zurückfordern (§ 7 Abs 1 KHVG), und nur von Ben, der die
  Leistungsfreiheit herbeigeführt hat (§ 11 Abs 3 KHVG). Hanna bleibt gedeckt, weil sie die Verletzung
  ohne Verschulden nicht erkennen konnte (§ 5 Abs 3 KHVG). Hatte Ben auch keine Lenkberechtigung (Z 4),
  sind es zwei Verletzungen und bis zu 22 000 Euro (`fall_zweite_obliegenheit`).
* **Ohne Kündigung kein Regress (`fall_ohne_kuendigung`):** Hätte der Versicherer nicht binnen eines
  Monats gekündigt, wäre er auch nach § 6 Abs 1 Satz 3 VersVG nicht leistungsfrei. Ritas Anspruch bliebe
  gleich.
* **Variante: Vertrag bereits beendet (`fall_nachfrist`):** Beendete der Versicherer den Vertrag zum
  30. September und zeigte das am 1. Oktober an, bleibt er Rita gegenüber bis 1. Jänner 2027 verpflichtet,
  danach nicht mehr (Lesart zum Tagesende in `KHVG/Direktanspruch.lean`).
* **Hannas Kündigung (`fall_laufzeit`):** Ohne die Kündigung des Versicherers liefe der Vertrag vom
  15. März 2026 bis zum 1. April 2027; Hanna müsste bis zum 28. Februar 2027 schriftlich kündigen, sonst
  verlängert er sich um ein Jahr (strengere Lesart zu „spätestens einen Monat vor Ablauf“, Standard des
  Modells, siehe `KHVG/Laufzeit.lean`, Annahme 2; nur als Analogie zu OGH RS0028133 gestützt, keine
  Rechtsprechung zu § 14 KHVG). Nach der milderen Gegenlesart reichte noch der 1. März
  (`fall_laufzeit_grenze`). Am 2. März ist die Kündigung nach beiden Lesarten zu spät. Der 28. Februar 2027
  ist ein Sonntag: Sicher rechtzeitig ist die Kündigung nur, wenn sie bis Samstag, 27. Februar, zugeht, weil eine
  zurückgerechnete Frist auch schon am vorangehenden Werktag enden kann (hier nicht gerechnet, Issue #932).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
KHVG 1994 § 5 (`NOR12154630`), § 7 (`NOR40030063`), § 9 (`NOR40256446`), § 11 (`NOR12154636`), § 14
(`NOR12154638`), § 24 (`NOR12156063`), § 26 (`NOR12154650`); VersVG § 6 (`NOR40138451`); EKHG §§ 1, 5, 9,
15; StVO § 5 und § 99 (siehe `StVO/Alkohol.lean`).

## Nicht modelliert

* Das Verschulden von Ben und Rita (Mitverschulden nach § 7 EKHG, § 1304 ABGB; hier ist Rita ohne
  Mitverschulden), Schmerzengeld im Einzelnen, Rentenansprüche.
* Ob die Strafverfügung die Alkoholfahrt tatsächlich „feststellt“ (§ 5 Abs 4 KHVG; hier als gegeben
  angenommen), Bens Strafe und Führerscheinentzug (siehe `StVO/Alkohol.lean`, `FSG/Entziehung.lean`).
* Der Ausgleich zwischen Hanna und Ben nach der Zahlung (§ 11 EKHG, § 896 ABGB) und die Rechte der
  Versicherung gegen Ben aus der Geschäftsführung ohne Auftrag für ihre Regulierungskosten.
* Der Verkehrsopfer-Entschädigungsfonds, wenn Hanna keine Versicherung hätte (§ 59 KFG: Pflicht, Folgen im
  Einzelnen nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.9: EKHG, StVO § 5, KHVG §§ 5, 7, 11, 14, 24, 26, VersVG § 6 | `fall_direktanspruch`, `fall_regress`, `fall_nachfrist`

namespace AustrianLawLean.Faelle.Kfzhaftpflicht

open KHVG

/-- Ritas Personenschaden: 180 000 Euro in Cent. -/
def personenschaden : Nat := 18000000

/-- Ritas Sachschaden (Fahrrad): 3000 Euro in Cent. -/
def sachschaden : Nat := 300000

/-- Hannas Pkw: ein Fahrzeug nach § 9 Abs 3 Z 4 KHVG. -/
def pkw : Versicherungssumme.Fahrzeug := { art := .sonstiges }

/-- Teil 1: Der Unfall geschah beim Betrieb des Pkw (Höchstgeschwindigkeit weit über 10 km/h), es gibt
    keinen Entlastungsgrund: Das EKHG ist anwendbar und die Halterin haftet. Der Haftende ist nach § 5
    Abs 1 EKHG der Halter. Ritas Personenschaden liegt unter dem Kapitalhöchstbetrag des § 15 Abs 1 Z 1
    EKHG. -/
theorem fall_ekhg :
    EKHG.Haftung.pruefe
      { art := .kraftfahrzeug, beimBetrieb := true, schaden := .verletzung,
        bauartHoechstgeschwindigkeit := 180 }
      { sonstUnabwendbar := false, verhaltenGeschaedigterDritterOderTier := false,
        gebotenSorgfaltBeachtet := false, ausserordentlicheBetriebsgefahr := false,
        fehlerOderVersagen := false } = .haftet ∧
    EKHG.Haftung.haftender .kraftfahrzeug = .halter ∧
    EKHG.Haftung.kapitalBegrenzt personenschaden = personenschaden := by
  decide

/-- Teil 2: Die gesetzliche Versicherungssumme für den Pkw: 7 790 000 Euro Pauschalsumme. Personen-
    und Sachschaden bleiben unter ihren Teilen (6 450 000 und 1 340 000 Euro): Alles ist gedeckt. -/
theorem fall_summe :
    Versicherungssumme.pauschal pkw = 779000000 ∧
    Versicherungssumme.gedeckt pkw personenschaden sachschaden 0 = personenschaden + sachschaden := by
  decide

/-- Bens Messung: 1,1 ‰ Blutalkohol (in Hundertstelpromille). -/
def messung : StVO.Alkohol.Messung := .blut 110

/-- Teil 3: 1,1 ‰ sind eine Übertretung nach § 99 Abs 1b StVO (800 bis 3700 Euro). Bei rechtskräftiger
    Feststellung ist die Obliegenheit nach § 5 Abs 1 Z 5 KHVG verletzt; ohne Feststellung nicht. -/
theorem fall_alkohol :
    StVO.Alkohol.stufe {} messung = .stvo99Abs1b ∧
    StVO.Alkohol.sanktion {} messung = .geldstrafe ⟨800, 3700⟩ ∧
    Obliegenheit.alkoholVerletzt {} messung true = true ∧
    Obliegenheit.alkoholVerletzt {} messung false = false := by
  decide

/-- Der Versicherer erfährt am 10. Dezember 2026 von der Alkoholfahrt und kündigt am 20. Dezember
    (binnen eines Monats). Grobe Fahrlässigkeit, Bedingungen zugegangen. -/
def verletzung : VersVG.Obliegenheit.Verletzung :=
  { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
    kenntnis := ⟨2026, 12, 10⟩, kuendigung := some ⟨2026, 12, 20⟩ }

/-- Gesamtschaden Ritas in Cent. -/
def schaden : Nat := personenschaden + sachschaden

/-- Teil 4: Rita kann den gesamten Schaden beim Versicherer verlangen, mit und ohne Leistungsfreiheit,
    solange dem Dritten gegenüber Versicherungsschutz besteht (der Vertrag ist nicht beendet). -/
theorem fall_direktanspruch :
    KHVG.Direktanspruch.deckungGegenueberDrittem none none (AVG.Fristen.tagNr 2026 12 4) = true ∧
    KHVG.Direktanspruch.anspruch true true schaden (Versicherungssumme.pauschal pkw)
      = .versichererHaftetBis 18300000 ∧
    KHVG.Direktanspruch.anspruch false true schaden (Versicherungssumme.pauschal pkw)
      = .versichererHaftetBis 18300000 := by
  decide

/-- Teil 5: Der Versicherer ist nach § 6 VersVG leistungsfrei (Kündigung binnen eines Monats), aber der
    Regress ist auf 11 000 Euro gedeckelt und trifft nur Ben. Hanna bleibt gedeckt (Verletzung ohne
    Verschulden nicht erkennbar), Ben nicht. -/
theorem fall_regress :
    Obliegenheit.pruefe .alkoholSuchtgift true verletzung schaden = .leistungsfreiBis 1100000 ∧
    Direktanspruch.regress schaden 1100000 true = 1100000 ∧
    Direktanspruch.regress schaden 1100000 false = 0 ∧
    Obliegenheit.bleibtGedeckt .alkoholSuchtgift false false = true ∧
    Obliegenheit.bleibtGedeckt .alkoholSuchtgift true false = false := by
  decide

/-- Variante: Ben hatte auch keine Lenkberechtigung (Z 4): zwei Verletzungen, je bis 11 000 Euro, im
    Versicherungsfall höchstens 22 000 Euro; der Regress beträgt 22 000 Euro. -/
theorem fall_zweite_obliegenheit :
    Obliegenheit.pruefe .lenkerBerechtigt false verletzung schaden = .leistungsfreiBis 1100000 ∧
    Obliegenheit.gedeckelt [schaden, schaden] = 2200000 ∧
    Direktanspruch.regress schaden (Obliegenheit.gedeckelt [schaden, schaden]) true = 2200000 := by
  decide

/-- Variante: Der Versicherer hat nicht gekündigt: keine Leistungsfreiheit nach § 6 Abs 1 Satz 3
    VersVG, kein Regress. Ritas Anspruch bleibt gleich. -/
theorem fall_ohne_kuendigung :
    Obliegenheit.pruefe .alkoholSuchtgift true { verletzung with kuendigung := none } schaden
      = .keineLeistungsfreiheit ∧
    Direktanspruch.anspruch false true schaden (Versicherungssumme.pauschal pkw)
      = .versichererHaftetBis 18300000 := by
  decide

/-- Variante: Der Vertrag wurde zum 30. September 2026 beendet, die Anzeige nach § 61 Abs 4 KFG
    erfolgte am 1. Oktober. Ein Unfall am 4. Dezember liegt in der Nachfrist (bis 1. Jänner 2027): Rita
    ist gedeckt; ein Unfall am 2. Jänner 2027 nicht mehr (dann: kein Versicherungsschutz, Folgen nicht
    modelliert). -/
theorem fall_nachfrist :
    Direktanspruch.deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) (some ⟨2026, 10, 1⟩)
      (AVG.Fristen.tagNr 2026 12 4) = true ∧
    Direktanspruch.deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) (some ⟨2026, 10, 1⟩)
      (AVG.Fristen.tagNr 2027 1 2) = false ∧
    Direktanspruch.anspruch false false schaden (Versicherungssumme.pauschal pkw)
      = .keinVersicherungsschutz := by
  decide

/-- Hannas Vertrag: Beginn 15. März 2026, erste Laufzeit bis 1. April 2027. Schriftliche Kündigung am
    28. Februar 2027 rechtzeitig, am 1. März nach der strengeren Lesart des Modells zu spät, am 2. März zu
    spät (dann Verlängerung um ein Jahr). -/
theorem fall_laufzeit :
    Laufzeit.ersteLaufzeitEnde ⟨2026, 3, 15⟩ = ⟨2027, 4, 1⟩ ∧
    Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    Laufzeit.nachAblauf false (Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true)
      = .verlaengert ∧
    Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true = false ∧
    Laufzeit.nachAblauf false (Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 2⟩ true)
      = .verlaengert := by
  decide

/-- Issue 77: Bei Ablauf am 1. April 2027 ist die Kündigung am 28. Februar nach beiden Lesarten rechtzeitig
    (das gilt unabhängig von der Lesart); am 1. März nur nach der milderen Gegenlesart, nicht nach der strengeren
    Lesart des Modells (keine Rechtsprechung zu § 14 KHVG, nur Analogie zu OGH RS0028133). -/
theorem fall_laufzeit_grenze :
    Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    Laufzeit.kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 2, 28⟩ true = true ∧
    Laufzeit.kuendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = false ∧
    Laufzeit.kuendigungRechtzeitigMilde ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ true = true := by
  decide

/-- Versicherungspflicht: Hannas zugelassener Pkw ist pflichtig (§ 59 Abs 1 KFG). -/
theorem fall_pflicht :
    Direktanspruch.pflicht true false false false false = .versicherungspflicht := by decide

end AustrianLawLean.Faelle.Kfzhaftpflicht
