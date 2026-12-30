import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Zuweisung zum Zivildienst: Fristen und Hindernisse (§§ 8, 9, 12, 12a, 22 Abs 1a, 56 Abs 2 ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 8 (`NOR40282452`), § 9 (`NOR40282453`),
§ 12 (`NOR40282454`), § 12a (`NOR40282455`), § 22 (`NOR40282459`), § 56 (`NOR40068481`). Zum Vergleich: § 12a Abs 1 in der bis 28. Dezember
2026 geltenden Fassung (`NOR40068156`, aufgehoben durch BGBl. I Nr. 126/2026; zum Inkrafttreten siehe `ZDG.Verlaengerung`).

Zitate:
* **§ 8 Abs 2 ZDG:** „Zivildienstpflichtige, die zum ordentlichen Zivildienst zugewiesen werden sollen, haben einen Anspruch darauf, dass der
  Zuweisungsbescheid von der Zivildienstserviceagentur spätestens sechs Wochen vor dem Tag des vorgesehenen Dienstantrittes genehmigt wird, es
  sei denn, die Einhaltung dieser Frist wäre nicht mit dem Zweck des Einsatzes vereinbar.“ und „Die Genehmigung des Zuweisungsbescheides durch
  die Zivildienstserviceagentur ist bis zu drei Werktage vor dem Tag des vorgesehenen Dienstantritts zulässig, sofern der Zivildienstpflichtige
  zugestimmt hat und mit der Auszahlung der ihm für den ersten Monat der Dienstleistung gebührenden Pauschalvergütung an dem dem Dienstantritt
  folgenden Monatsersten einverstanden ist.“
* **§ 8 Abs 4 ZDG:** „Im Falle der bescheidmäßigen Anerkennung zusätzlicher Plätze durch den Landeshauptmann („Aufstockung“), steht ab dem der
  Rechtskraft dieses Bescheides nächstfolgenden Monatsersten für die Anzahl der zusätzlich zugesprochenen Plätze neun Monate kein
  Zivildienstgeld gemäß § 28 Abs. 3 und 4 zu.“
* **§ 9 Abs 2 ZDG:** „Der Zivildienstpflichtige darf keiner Einrichtung zugewiesen werden, bei der er im Zeitpunkt der Zuweisung erwerbstätig
  ist oder bei der er die Erwerbstätigkeit vor weniger als einem Jahr vor der Zuweisung beendet hat.“
* **§ 12 ZDG:** „Von einer Zuweisung sind ausgeschlossen: 1. Zivildienstpflichtige, über die eine Freiheitsstrafe verhängt worden ist und die
  einen Strafaufschub oder eine Strafunterbrechung bewilligt erhielten, für die Dauer dieses Aufschubes oder dieser Unterbrechung, sowie
  Personen, die sich in Haft befinden oder sonst auf behördliche Anordnung angehalten werden, für die Dauer dieser Haft oder dieser
  Anhaltung,“ und Z 2 „Zivildienstpflichtige, die, erforderlichenfalls nach der Feststellung des gemäß § 19 Abs. 2 zuständigen Amtsarztes
  geistig oder körperlich zu jedem Zivildienst dauernd oder vorübergehend unfähig sind und bei denen die Herstellung der Dienstfähigkeit in
  absehbarer Zeit nicht zu erwarten ist, für die Dauer der Dienstunfähigkeit.“
* **§ 12a Abs 1 ZDG (bis 28. Dezember 2026):** „Zivildienstpflichtige sind zur Leistung des ordentlichen Zivildienstes nicht mehr heranzuziehen, wenn sie im Ausland
  mindestens zwei Jahre Entwicklungshilfedienst im Sinne des Entwicklungshelfergesetzes, BGBl. Nr. 574/1983, geleistet haben und ihnen dies von
  dem für Angelegenheiten der Entwicklungszusammenarbeit zuständigen Bundesminister bestätigt wird.“ **Abs 2:** „Zivildienstpflichtige, die
  neben der österreichischen Staatsbürgerschaft auch die Staatsangehörigkeit eines anderen Staates besitzen und in dem anderen Staat ihren
  Wehr- oder Zivildienst (Wehrersatzdienst) abgeleistet haben, sind – unbeschadet bestehender zwischenstaatlicher Vereinbarungen – zur Leistung des
  ordentlichen Zivildienstes nicht mehr heranzuziehen.“
* **§ 22 Abs 1a ZDG:** „Tritt der Zivildienstpflichtige seinen Dienst nach Abs. 1 nicht innerhalb von 30 Tagen an, ohne durch Krankheit,
  Beeinträchtigung oder sonstige begründete Hindernisse abgehalten zu sein, so hat die Zivildienstserviceagentur den Zuweisungsbescheid zu
  beheben.“
* **§ 56 Abs 2 ZDG:** „Zivildienstpflichtige, die ihren Aufenthalt für länger als sechs Monate in das Ausland verlegen, haben ihre
  Aufenthaltsadresse unverzüglich der Zivildienstserviceagentur und der örtlich zuständigen österreichischen Vertretungsbehörde zu melden. Die
  Rückverlegung des Aufenthaltes in das Inland ist vom Zivildienstpflichtigen binnen drei Wochen der Zivildienstserviceagentur zu melden. Dies
  gilt jedoch nicht für Zivildienstpflichtige,“ 1. „deren dauernde Untauglichkeit für jeden Zivildienst festgestellt worden ist oder“ 2. „die
  ihren ordentlichen Zivildienst vollständig geleistet haben und denen kein Bereitstellungsschein (§ 21a Abs. 2) ausgefolgt worden ist.“
* **§ 8 Abs 3 Satz 1 ZDG:** „Außer in den Fällen des § 4 Abs. 1 Z 2 dürfen Zivildienstpflichtige der Einrichtung in keiner größeren Anzahl
  zugewiesen werden, als der Rechtsträger durch Bedarfsanmeldung beantragt.“
* **§ 8 Abs 5 Satz 1 ZDG:** „Einrichtungen, die von einem Streik oder einer Aussperrung betroffen sind, dürfen keine Zivildienstpflichtigen
  zugewiesen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Module geben, soweit die frühere Fassung anders war, für ältere Fälle `none`: § 8 Abs 4 (Aufstockung) seit 1. Jänner 2023
(`NOR40211680` kennt sie nicht), § 22 Abs 1a seit 1. November 2010 (`NOR40122086`). § 8 Abs 2 steht in der bis 18. Juli 2024 geltenden
Fassung (`NOR40249160`) gleich, § 9 Abs 2 in der bis 31. Oktober 2010 geltenden (`NOR40014269`), § 12 Z 1 und 2 in `NOR40068155`, § 56 Abs 2 in
`NOR40014319` (Meldung damals an das Bundesministerium). § 8 Abs 2 Satz 3 und Abs 3 lauteten bis 30. September 2013 anders
(`NOR40122078`); `genehmigungZulaessig` und `aufnahmeZulaessig` geben dafür `none`. § 56 Abs 2 steht seit dem 1. Oktober 2005 in `NOR40068481`;
`meldepflichtig` gibt für frühere Verlegungen `none`. § 12a steht in `NOR40068156` seit 1. Jänner 2006.

## Rechtsprechung

* VwGH 23. 4. 1996, 95/11/0337 (ECLI:AT:VWGH:1996:1995110337.X01): »§ 8 Abs 2 ZDG räumt dem Zivildienstpflichtigen ein subjektives Recht
  auf Einhaltung der dort genannten Fristen ein.« Das Unterschreiten wegen des Zwecks des Einsatzes ist im Zuweisungsbescheid zu begründen
  (dort zur früheren Fassung; Anwendung).
* VwGH 17. 3. 2005, 2004/11/0252 (ECLI:AT:VWGH:2005:2004110252.X01): »Der Zuweisung zum ordentlichen Zivildienst steht nur ein
  rechtskräftiger Bescheid, mit dem ein Aufschub oder eine Befreiung bewilligt worden ist, rechtlich entgegen« (ein bloßer Antrag nicht;
  nicht Teil der Funktionen dieses Moduls).

Abgefragt beim VwGH (nur Rechtssätze): „ZDG 1986 §8“ (16 Treffer), „§9“ (11), „§12“ (2), „§12a“ (0), „§22“ (2), „§56“ (0).

## Befunde

* **Entwicklungshilfedienst befreit nicht mehr (`nichtMehrHeranzuziehen`).** § 12a Abs 1 ist aufgehoben. Ob jemand, der die zwei Jahre samt
  Bestätigung schon vorher geleistet hat, befreit bleibt, sagt der Text nicht: das Ergebnis ist dann `none`.
* **Sechs Wochen, rückwärts gerechnet (`genehmigung_offen_nur_am_freien_tag`).** Der letzte Tag der Frist liegt 42 Tage vor dem Dienstantritt.
  Fällt er auf einen freien Tag, ist zwischen dem vorangehenden Arbeitstag und ihm offen, ob die Genehmigung noch rechtzeitig ist (Lesart: der
  Text ordnet weder eine Vor- noch eine Nachverlegung an).
* **Genau ein Jahr genügt, nach der hier gewählten Lesart (`erwerb_grenze`).** Am Tag, der dem Ende nach einem Jahr entspricht, gilt das
  Ausscheiden nicht mehr als „vor weniger als einem Jahr“. Wie der Abstand zu zählen ist, sagt der Text nicht.

## Nicht modelliert

* § 8 Abs 1 und Abs 3 Satz 2 bis 7, § 8a: Auswahl der Einrichtung, Bedarfsanmeldung; § 9 Abs 1 (Fähigkeiten, Gutachten; seit BGBl. I Nr. 126/2026 auch Weitergabe an
  Führerschein- und Waffenbehörde und Pflicht zur Untersuchung), § 8 Abs 1 (bevorzugte Zuweisung, Ermessen), § 12 letzter Satz (Beschwerde), § 10 Abs 3 und 4 (Zuweisung
  ‚möglichst innerhalb von sechs Monaten‘ und Pflicht der Bundesregierung zu genügend Plätzen: kein Anspruch und keine Rechtsfolge im Text,
  siehe `ZDG.Dauer`), § 11 (Inhalt des Bescheids).
* Die Fiktion des § 22 Abs 1a Satz 2 (keine gesonderte Feststellung der nicht einrechenbaren Zeit).
* Ob der Zweck des Einsatzes mit der Sechswochenfrist vereinbar ist (Wertung) und wie Werktage zwischen Genehmigung und Antritt gezählt werden
  (Eingabe `werktage`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 12, 12a, 22 Abs 1a, 56 Abs 2 ZDG | `genehmigung_offen_nur_am_freien_tag`, `erwerb_grenze`, `meldepflicht_gdw`

namespace AustrianLawLean.ZDG.Zuweisung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Genehmigung des Zuweisungsbescheids (§ 8 Abs 2) -/

/-- § 8 Abs 2 Satz 1: der letzte Tag, sechs Wochen (42 Tage) vor dem Dienstantritt, als Tageszahl. -/
def genehmigungStichtag (antritt : Datum) : Tag := antritt.toTag - 42

/-- § 8 Abs 2 Satz 1: Ist die Genehmigung am Tag `genehmigt` rechtzeitig? `ja` bis zum letzten Werktag, der nicht nach dem rechnerischen
    Tag liegt, `nein` nach dem rechnerischen Tag, dazwischen `offen` (Lesart zur Rückwärtsfrist). Für Daten vor 2000 `offen` (die Tagesrechnung reicht nicht so weit zurück).
    @key 10005603/p8/abs2/satz1
    @nicht-modelliert 10005603/p8/abs2/satz2: Zustellung des Bescheids, Verfahrensschritt ohne hier geregelte Folge.
    @nicht-modelliert 10005603/p8/abs1: Zuständigkeit und Auswahl der Einrichtung (Ermessen mit Vorrang bestimmter Bereiche). -/
def genehmigungRechtzeitig (k : Fristkalender) (genehmigt antritt : Datum) : Wertung :=
  if genehmigt.jahr < 2000 ∨ antritt.jahr < 2000 then .offen
  else if genehmigt.toTag ≤ vorangehenderTagAvg k (genehmigungStichtag antritt) then .ja
  else if genehmigungStichtag antritt < genehmigt.toTag then .nein
  else .offen

/-- § 8 Abs 2 Satz 3 (drei Werktage) und Abs 3 (Ausnahme des § 4 Abs 1 Z 2) gelten in dieser Gestalt seit dem 1. Oktober 2013
    (`NOR40154844`; davor, `NOR40122078`: Unterschreiten der Frist um vier Wochen, keine Ausnahme). -/
def abNovelle2013 : Datum := ⟨2013, 10, 1⟩

/-- Was § 8 Abs 2 über eine Genehmigung sagt. -/
structure Genehmigung where
  /-- Tag der Genehmigung. -/
  genehmigt : Datum
  /-- Tag des vorgesehenen Dienstantritts. -/
  antritt : Datum
  /-- Um wie viele Werktage die Genehmigung vor dem Dienstantritt liegt: Werktage vom Tag der Genehmigung (mitgezählt, wenn er ein
      Werktag ist) bis zum Vortag des Antritts. -/
  werktage : Nat
  /-- § 8 Abs 2 Satz 1 letzter Halbsatz: Die Frist wäre mit dem Zweck des Einsatzes nicht vereinbar (Wertung). -/
  zweckWidersprichtFrist : Wertung
  /-- § 8 Abs 2 Satz 3: Der Zivildienstpflichtige hat zugestimmt. -/
  zugestimmt : Bool
  /-- § 8 Abs 2 Satz 3: Er ist mit der Auszahlung am folgenden Monatsersten einverstanden. -/
  auszahlungEinverstanden : Bool

/-- § 8 Abs 2: Entspricht die Genehmigung dem Gesetz? Rechtzeitig nach Satz 1 oder vom Zweck gedeckt oder bis drei Werktage vorher mit
    Zustimmung und Einverständnis (Satz 3).
    @key 10005603/p8/abs2/satz3 -/
def genehmigungZulaessig (k : Fristkalender) (g : Genehmigung) : Option Wertung :=
  if Datum.lt g.genehmigt abNovelle2013 then none
  else some ((genehmigungRechtzeitig k g.genehmigt g.antritt).oder
    (g.zweckWidersprichtFrist.oder
      (Wertung.ofBool (Datum.lt g.genehmigt g.antritt && decide (3 ≤ g.werktage) && g.zugestimmt && g.auszahlungEinverstanden))))

/-- Befund: Liegt die Genehmigung nach dem
    rechnerischen Tag, ist sie verspätet. -/
theorem genehmigung_nach_stichtag_nein (k : Fristkalender) (g a : Datum) (h : genehmigungStichtag a < g.toTag)
    (hv : vorangehenderTagAvg k (genehmigungStichtag a) ≤ genehmigungStichtag a) (hj : ¬(g.jahr < 2000 ∨ a.jahr < 2000)) :
    genehmigungRechtzeitig k g a = .nein := by
  unfold genehmigungRechtzeitig
  rw [ite_eq_right hj, ite_eq_right (Nat.not_le.mpr (Nat.lt_of_le_of_lt hv h)), ite_eq_left h]

/-- Befund: Offen ist die Antwort nur zwischen dem vorangehenden Werktag und dem rechnerischen Tag. -/
theorem genehmigung_offen_nur_am_freien_tag (k : Fristkalender) (g a : Datum) (h : genehmigungRechtzeitig k g a = .offen)
    (hj : ¬(g.jahr < 2000 ∨ a.jahr < 2000)) :
    vorangehenderTagAvg k (genehmigungStichtag a) < g.toTag ∧ g.toTag ≤ genehmigungStichtag a := by
  unfold genehmigungRechtzeitig at h
  rw [ite_eq_right hj] at h
  split at h
  · cases h
  · rename_i h1
    split at h
    · cases h
    · rename_i h2
      exact ⟨Nat.lt_of_not_le h1, Nat.le_of_not_lt h2⟩

/-- Befund: Mit Zustimmung und Einverständnis genügen drei Werktage, unabhängig von der Sechswochenfrist. -/
theorem drei_werktage_genuegen (k : Fristkalender) (g : Genehmigung) (h3 : 3 ≤ g.werktage) (hz : g.zugestimmt = true)
    (ha : g.auszahlungEinverstanden = true) (ht : Datum.lt g.genehmigt abNovelle2013 = false)
    (hv : Datum.lt g.genehmigt g.antritt = true) : genehmigungZulaessig k g = some .ja := by
  unfold genehmigungZulaessig
  rw [ht]
  have : Wertung.ofBool (Datum.lt g.genehmigt g.antritt && decide (3 ≤ g.werktage) && g.zugestimmt && g.auszahlungEinverstanden) = .ja := by
    simp [Wertung.ofBool, h3, hz, ha, hv]
  rw [this]
  cases genehmigungRechtzeitig k g.genehmigt g.antritt <;> cases g.zweckWidersprichtFrist <;> rfl

/-- Beispiele zum Antritt am Montag, 1. März 2027: Der rechnerische Tag ist Montag, der 18. Jänner 2027. Bis dahin rechtzeitig, am
    19. Jänner nicht mehr. -/
example :
    genehmigungRechtzeitig kalender2026 ⟨2027, 1, 18⟩ ⟨2027, 3, 1⟩ = .ja ∧
    genehmigungRechtzeitig kalender2026 ⟨2027, 1, 19⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

/-- Beispiel zur Lesart: Zum Antritt am Sonntag, 28. Februar 2027, ist der rechnerische Tag der 17. Jänner 2027, ein Sonntag. Am Freitag, dem
    15. Jänner, ist die Genehmigung rechtzeitig, am Samstag und Sonntag offen, am Montag verspätet. -/
example :
    genehmigungRechtzeitig kalender2026 ⟨2027, 1, 15⟩ ⟨2027, 2, 28⟩ = .ja ∧
    genehmigungRechtzeitig kalender2026 ⟨2027, 1, 16⟩ ⟨2027, 2, 28⟩ = .offen ∧
    genehmigungRechtzeitig kalender2026 ⟨2027, 1, 17⟩ ⟨2027, 2, 28⟩ = .offen ∧
    genehmigungRechtzeitig kalender2026 ⟨2027, 1, 18⟩ ⟨2027, 2, 28⟩ = .nein := by
  decide +kernel

/-- Beispiel zu § 8 Abs 2 Satz 3, Antritt Montag, 1. März 2027: Der Donnerstag, 25. Februar, ist der dritte Werktag davor (Samstag, Freitag,
    Donnerstag), am Freitag sind es nur noch zwei. -/
example :
    genehmigungZulaessig kalender2026 ⟨⟨2027, 2, 25⟩, ⟨2027, 3, 1⟩, 3, .nein, true, true⟩ = some .ja ∧
    genehmigungZulaessig kalender2026 ⟨⟨2027, 2, 26⟩, ⟨2027, 3, 1⟩, 2, .nein, true, true⟩ = some .nein := by
  decide +kernel

/-! ## Aufstockung: kein Zivildienstgeld (§ 8 Abs 4) -/

/-- § 8 Abs 4: der „der Rechtskraft dieses Bescheides nächstfolgenden Monatsersten“; auch bei Rechtskraft an einem Monatsersten der des Folgemonats. -/
def naechsterMonatserster (d : Datum) : Datum := plusMonate ⟨d.jahr, d.monat, 1⟩ 1

/-- § 8 Abs 4 (Satz zur Aufstockung) gilt seit dem 1. Jänner 2023 (§ 76a Abs 5; die Fassung bis 31. Dezember 2022, `NOR40211680`, kennt
    ihn nicht). -/
def abAufstockung : Datum := ⟨2023, 1, 1⟩

/-- § 8 Abs 4: Steht für die zusätzlichen Plätze am Tag `tag` kein Zivildienstgeld zu? Neun Monate ab dem nächstfolgenden Monatsersten.
    `none`, wenn der Bescheid vor dem 1. Jänner 2023 rechtskräftig wurde (Lesart zum Übergang).
    @key 10005603/p8/abs4 -/
def zivildienstgeldGesperrt (rechtskraft tag : Datum) : Option Bool :=
  if Datum.lt rechtskraft abAufstockung then none
  else some (Datum.le (naechsterMonatserster rechtskraft) tag && Datum.lt tag (plusMonate (naechsterMonatserster rechtskraft) 9))

/-- Befund und Beispiele: Rechtskraft am 1. März 2027: Die Sperre beginnt erst am 1. April und endet mit dem 31. Dezember 2027; der März
    selbst zählt nicht. -/
example :
    zivildienstgeldGesperrt ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some false ∧
    zivildienstgeldGesperrt ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some true ∧
    zivildienstgeldGesperrt ⟨2027, 3, 1⟩ ⟨2027, 12, 31⟩ = some true ∧
    zivildienstgeldGesperrt ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = some false ∧
    zivildienstgeldGesperrt ⟨2022, 12, 31⟩ ⟨2023, 3, 1⟩ = none := by
  decide +kernel

/-! ## Aufnahme durch die Einrichtung (§ 8 Abs 3 Satz 1 und Abs 5) -/

/-- § 8 Abs 5 und Abs 3: Dürfen der Einrichtung `neu` weitere Zivildienstpflichtige zugewiesen werden? Nie bei Streik oder Aussperrung; in
    den Fällen des § 4 Abs 1 Z 2 (`fallZ2`) oder bis zu der durch Bedarfsanmeldung beantragten Zahl (`angemeldet`, davon `belegt` besetzt)
    ja. Darüber hinaus nein, außer es gilt die Mitteilung nach Satz 6 (`zweiDrittelMitteilung`): Dann bedarf es keiner Bedarfsanmeldung, und
    die Obergrenze (zugelassene Plätze) ist hier nicht geführt (`none`). Vor dem 1. Oktober 2013 `none`.
    @key 10005603/p8/abs3/satz1
    @key 10005603/p8/abs3/satz7
    @key 10005603/p8/abs5/satz1
    @nicht-modelliert 10005603/p8/abs3/satz2-6: Antragstellung der Gemeinde, Aufforderung zur Bedarfsanmeldung, Wünsche und die Pflicht, nach der Mitteilung zuzuweisen (Erfordernisse des Zivildienstes).
    @nicht-modelliert 10005603/p8/abs5/satz2: Aufhebungsvermerk. -/
def aufnahmeZulaessig (tag : Datum) (streikOderAussperrung fallZ2 zweiDrittelMitteilung : Bool) (angemeldet belegt neu : Nat) : Option Bool :=
  if Datum.lt tag abNovelle2013 then none
  else if streikOderAussperrung then some false
  else if fallZ2 || decide (belegt + neu ≤ angemeldet) then some true
  else if zweiDrittelMitteilung then none
  else some false

/-- Befund: Während eines Streiks oder einer Aussperrung hilft auch die Ausnahme des § 4 Abs 1 Z 2 nicht. -/
theorem streik_sperrt (tag : Datum) (h : Datum.lt tag abNovelle2013 = false) (z2 m : Bool) (a b n : Nat) :
    aufnahmeZulaessig tag true z2 m a b n = some false := by simp [aufnahmeZulaessig, h]

/-- Beispiele: bis zur angemeldeten Zahl, darüber nicht, außer im Fall des § 4 Abs 1 Z 2; mit der Mitteilung darüber hinaus nicht entschieden. -/
example :
    aufnahmeZulaessig ⟨2027, 3, 1⟩ false false false 5 3 2 = some true ∧ aufnahmeZulaessig ⟨2027, 3, 1⟩ false false false 5 3 3 = some false ∧
    aufnahmeZulaessig ⟨2027, 3, 1⟩ false true false 5 3 3 = some true ∧ aufnahmeZulaessig ⟨2027, 3, 1⟩ false false true 0 0 1 = none ∧
    aufnahmeZulaessig ⟨2013, 9, 30⟩ false false false 5 3 2 = none ∧ aufnahmeZulaessig ⟨2013, 10, 1⟩ false false false 5 3 2 = some true := by
  decide +kernel

/-! ## Erwerbstätigkeit bei der Einrichtung (§ 9 Abs 2) -/

/-- Erwerbstätigkeit bei der Einrichtung, der zugewiesen werden soll. -/
inductive Erwerb where
  /-- Keine frühere oder laufende Erwerbstätigkeit bei dieser Einrichtung. -/
  | nie
  /-- Im Zeitpunkt der Zuweisung erwerbstätig. -/
  | laufend
  /-- Beendet am genannten Tag. -/
  | beendet (ende : Datum)

/-- § 9 Abs 2: Darf der Zivildienstpflichtige dieser Einrichtung am Tag `zuweisung` zugewiesen werden, soweit es auf die Erwerbstätigkeit
    ankommt? „Vor weniger als einem Jahr“ beendet heißt: das Jahr seit dem Ende ist noch nicht um (Lesart des Modells: Das Jahr ist am Tag
    Ende plus ein Jahr um; 29. Februar auf den 28.).
    @key 10005603/p9/abs2
    @nicht-modelliert 10005603/p9/abs1: Eignung nach den Fähigkeiten, ‚soweit wie möglich‘, und Gutachten: Wertung der Behörde.
    @nicht-modelliert 10005603/p9/abs4: Mitwirkung von Behörden.
    @nicht-modelliert 10005603/p9/abs2/satz2: Aufhebungsvermerk. -/
def erwerbHindertNicht (e : Erwerb) (zuweisung : Datum) : Bool :=
  match e with
  | .nie => true
  | .laufend => false
  | .beendet ende => Datum.le (plusJahre ende 1) zuweisung

/-- Befund: Genau ein Jahr nach dem Ende darf zugewiesen werden, am Tag davor nicht. -/
theorem erwerb_grenze :
    erwerbHindertNicht (.beendet ⟨2026, 3, 1⟩) ⟨2027, 3, 1⟩ = true ∧
    erwerbHindertNicht (.beendet ⟨2026, 3, 1⟩) ⟨2027, 2, 28⟩ = false ∧
    erwerbHindertNicht .laufend ⟨2027, 2, 28⟩ = false ∧
    erwerbHindertNicht .nie ⟨2027, 2, 28⟩ = true := by
  decide +kernel

/-! ## Ausschluss und Nichtheranziehung (§§ 12, 12a) -/

/-- Umstände der §§ 12 und 12a. -/
structure Hindernisse where
  /-- § 12 Z 1: Strafaufschub oder Strafunterbrechung einer verhängten Freiheitsstrafe läuft. -/
  strafaufschub : Bool
  /-- § 12 Z 1: in Haft oder sonst auf behördliche Anordnung angehalten. -/
  angehalten : Bool
  /-- § 12 Z 2: zu jedem Zivildienst unfähig. -/
  dienstunfaehig : Bool
  /-- § 12 Z 2: Die Herstellung der Dienstfähigkeit ist in absehbarer Zeit nicht zu erwarten (Wertung). -/
  keineBaldigeHerstellung : Wertung
  /-- § 12a Abs 1: geleisteter Entwicklungshilfedienst im Ausland in ganzen Monaten. -/
  entwicklungshilfeMonate : Nat
  /-- § 12a Abs 1: Der zuständige Bundesminister hat den Dienst bestätigt. -/
  ministerBestaetigung : Bool
  /-- § 12a Abs 2: auch Staatsangehöriger eines anderen Staates. -/
  zweiteStaatsangehoerigkeit : Bool
  /-- § 12a Abs 2: dort Wehr- oder Zivildienst abgeleistet. -/
  dienstImAnderenStaat : Bool

/-- § 12 Z 1 und 2: Ist der Pflichtige derzeit von einer Zuweisung ausgeschlossen? Z 2 verlangt beides: Unfähigkeit und keine baldige
    Herstellung.
    @key 10005603/p12/z1
    @key 10005603/p12 -/
def ausgeschlossen (h : Hindernisse) : Wertung :=
  (Wertung.ofBool (h.strafaufschub || h.angehalten)).oder ((Wertung.ofBool h.dienstunfaehig).und h.keineBaldigeHerstellung)

/-- § 12a Abs 1 und 2: Ist der Pflichtige am Tag `stichtag` zum ordentlichen Zivildienst **nicht mehr** heranzuziehen? Zwei Jahre
    Entwicklungshilfedienst mit Bestätigung, oder Doppelstaatsbürger mit abgeleistetem Dienst im anderen Staat. Zwischenstaatliche
    Vereinbarungen bleiben unberührt. Vor dem 1. Jänner 2006 `none` (andere Regel, `NOR12063477`). Seit 29. Dezember 2026 gibt es Abs 1
    nicht mehr; wer nur dessen Voraussetzungen erfüllt, erhält `none` (Übergang nicht geregelt).
    @key 10005603/p12a/abs2 -/
def nichtMehrHeranzuziehen (stichtag : Datum) (h : Hindernisse) : Option Bool :=
  let abs1 := decide (24 ≤ h.entwicklungshilfeMonate) && h.ministerBestaetigung
  let abs2 := h.zweiteStaatsangehoerigkeit && h.dienstImAnderenStaat
  if Datum.lt stichtag ⟨2006, 1, 1⟩ then none
  else if Datum.lt stichtag Verlaengerung.abNovelle2026 then some (abs1 || abs2)
  else if abs2 then some true else if abs1 then none else some false

/-- Muster: kein Hindernis. -/
def musterHindernisse : Hindernisse :=
  { strafaufschub := false, angehalten := false, dienstunfaehig := false, keineBaldigeHerstellung := .nein, entwicklungshilfeMonate := 0,
    ministerBestaetigung := false, zweiteStaatsangehoerigkeit := false, dienstImAnderenStaat := false }

/-- Beispiele: ohne Umstände weder ausgeschlossen noch befreit; in Haft ausgeschlossen; dienstunfähig mit offener Prognose offen; 24 Monate mit
    Bestätigung befreit (vor dem 29. Dezember 2026), 23 nicht, ohne Bestätigung nicht; die Staatsangehörigkeit allein genügt nicht. -/
example :
    ausgeschlossen musterHindernisse = .nein ∧
    ausgeschlossen { musterHindernisse with angehalten := true } = .ja ∧
    ausgeschlossen { musterHindernisse with strafaufschub := true } = .ja ∧
    ausgeschlossen { musterHindernisse with dienstunfaehig := true, keineBaldigeHerstellung := .offen } = .offen ∧
    ausgeschlossen { musterHindernisse with dienstunfaehig := true, keineBaldigeHerstellung := .ja } = .ja ∧
    nichtMehrHeranzuziehen ⟨2026, 3, 1⟩ { musterHindernisse with entwicklungshilfeMonate := 24, ministerBestaetigung := true } = some true ∧
    nichtMehrHeranzuziehen ⟨2026, 3, 1⟩ { musterHindernisse with entwicklungshilfeMonate := 23, ministerBestaetigung := true } = some false ∧
    nichtMehrHeranzuziehen ⟨2026, 3, 1⟩ { musterHindernisse with entwicklungshilfeMonate := 24 } = some false ∧
    nichtMehrHeranzuziehen ⟨2027, 3, 1⟩ { musterHindernisse with zweiteStaatsangehoerigkeit := true } = some false ∧
    nichtMehrHeranzuziehen ⟨2027, 3, 1⟩ { musterHindernisse with zweiteStaatsangehoerigkeit := true, dienstImAnderenStaat := true } = some true
    ∧ nichtMehrHeranzuziehen ⟨2005, 12, 31⟩ musterHindernisse = none ∧ nichtMehrHeranzuziehen ⟨2006, 1, 1⟩ musterHindernisse = some false ∧
    nichtMehrHeranzuziehen ⟨2026, 12, 29⟩ { musterHindernisse with entwicklungshilfeMonate := 24, ministerBestaetigung := true } = none ∧
    nichtMehrHeranzuziehen ⟨2026, 12, 28⟩ { musterHindernisse with entwicklungshilfeMonate := 24, ministerBestaetigung := true } = some true ∧
    nichtMehrHeranzuziehen ⟨2027, 3, 1⟩ musterHindernisse = some false := by
  decide +kernel

/-! ## Nichtantritt: Behebung des Bescheids (§ 22 Abs 1a) -/

/-- § 22 Abs 1a: Die Regel mit 30 Tagen steht seit dem 1. November 2010 im Gesetz (`NOR40122086`; bis 14. August 2018 „Behinderung“ statt
    „Beeinträchtigung“). Für früher vorgesehenen Dienstantritt gibt das Modell `none`. -/
def abNichtantritt : Datum := ⟨2010, 11, 1⟩

/-- § 22 Abs 1a: Ist der Zuweisungsbescheid zu beheben? `angetreten` ist der tatsächliche Antritt, `none` wenn keiner bisher. Entschieden wird
    am Tag `heute`: erst nach Ablauf der 30 Tage. Fällt ihr Ende auf einen freien Tag, sagt der Text nichts über eine Verschiebung (§ 33
    Abs 2 AVG): dazwischen `offen`. `keinHindernis` ist die Wertung, dass keine Krankheit, Beeinträchtigung oder sonstiges begründetes
    Hindernis vorliegt. Vor dem 1. November 2010 `none`.
    @key 10005603/p22/abs1a/satz1
    @nicht-modelliert 10005603/p12a/t1: Abs 1 ist aufgehoben (BGBl. I Nr. 126/2026); für die Zeit davor siehe die Funktion zum Stichtag.
    @nicht-modelliert 10005603/p22/abs6: Nachweisfristen beim Freiwilligendienst, siehe `ZDG.Freiwilligendienst.nachweisRechtzeitig`.
    @nicht-modelliert 10005603/p22/abs1: Pflicht zum Antritt; die Folge des Nichtantritts steht in Abs 1a und in § 60 (bis 28. Dezember 2026 auch § 63).
    @nicht-modelliert 10005603/p22/abs1a/satz2: Verfahrensregel zur Feststellung nicht einrechenbarer Zeiten.
    @nicht-modelliert 10005603/p22/abs2/satz1-2: Allgemeine Dienstpflichten; die Grenze der Weisung steht in `ZDG.Strafen` (§ 22 Abs 2 Satz 3, § 64).
    @nicht-modelliert 10005603/p22/abs3: Schulungspflicht ‚soweit nötig‘.
    @nicht-modelliert 10005603/p22/abs4: Verhaltenspflicht, unbestimmt.
    @nicht-modelliert 10005603/p22/abs5: Zusatzleistungen ‚soweit im Interesse des Dienstes erforderlich‘. -/
def zuBeheben (antritt : Datum) (angetreten : Option Datum) (heute : Datum) (keinHindernis : Wertung) : Option Wertung :=
  if Datum.lt antritt abNichtantritt then none
  else
    let rechtzeitigAngetreten : Wertung := match angetreten with
      | some t => rechtzeitigMitOderOhneVerschiebung (plusTage antritt 30) t
      | none => .nein
    some ((rechtzeitigAngetreten.oder (rechtzeitigMitOderOhneVerschiebung (plusTage antritt 30) heute)).nicht.und keinHindernis)

/-- Beispiele: Antritt 1. März 2027, der 30. Tag ist der 31. März. Antritt am 31. März: kein Grund zur Behebung; ohne Antritt am 31. März noch
    nicht, am 1. April je nach Hindernis; ein Antritt erst am 1. April hindert nicht. -/
example :
    zuBeheben ⟨2027, 3, 1⟩ (some ⟨2027, 3, 31⟩) ⟨2027, 4, 1⟩ .ja = some .nein ∧
    zuBeheben ⟨2027, 3, 1⟩ none ⟨2027, 3, 31⟩ .ja = some .nein ∧
    zuBeheben ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ .ja = some .ja ∧
    zuBeheben ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) ⟨2027, 4, 1⟩ .ja = some .ja ∧
    zuBeheben ⟨2027, 3, 1⟩ none ⟨2027, 4, 1⟩ .nein = some .nein ∧
    zuBeheben ⟨2010, 10, 31⟩ none ⟨2010, 12, 31⟩ .ja = none ∧
    zuBeheben ⟨2010, 11, 1⟩ none ⟨2010, 12, 31⟩ .ja = some .ja ∧
    zuBeheben ⟨2027, 4, 1⟩ (some ⟨2027, 5, 3⟩) ⟨2027, 5, 4⟩ .ja = some .offen ∧
    zuBeheben ⟨2027, 4, 1⟩ (some ⟨2027, 5, 4⟩) ⟨2027, 5, 4⟩ .ja = some .ja := by
  decide +kernel

/-! ## Meldung bei Auslandsaufenthalt (§ 56 Abs 2) -/

/-- Lage des Zivildienstpflichtigen für § 56 Abs 2. -/
structure Auslandsaufenthalt where
  /-- Geplante oder tatsächliche Dauer in Tagen ab der Verlegung. -/
  tage : Nat
  /-- Tag der Verlegung in das Ausland. -/
  beginn : Datum
  /-- § 56 Abs 2 Z 1: dauernde Untauglichkeit für jeden Zivildienst festgestellt. -/
  dauerndUntauglich : Bool
  /-- § 56 Abs 2 Z 2: ordentlicher Zivildienst vollständig geleistet. -/
  vollstaendigGeleistet : Bool
  /-- § 56 Abs 2 Z 2: Bereitstellungsschein ausgefolgt. -/
  bereitstellungsschein : Bool

/-- § 56 Abs 2 Z 1 und 2: Ist der Pflichtige von den Meldepflichten ausgenommen?
    @key 10005603/p56/abs2/satz3
    @key 10005603/p56/abs2/z1
    @key 10005603/p56/abs2/z2
    @nicht-modelliert 10005603/p56/abs1: Technische Vorgabe für die Meldeabfrage. -/
def meldefrei (a : Auslandsaufenthalt) : Bool :=
  a.dauerndUntauglich || (a.vollstaendigGeleistet && !a.bereitstellungsschein)

/-- § 56 Abs 2 steht in dieser Gestalt seit dem 1. Oktober 2005 (`NOR40068481`). -/
def abMeldung : Datum := ⟨2005, 10, 1⟩

/-- § 56 Abs 2 Satz 1: Besteht die Meldepflicht für die Auslandsadresse? Aufenthalt länger als sechs Monate (gerechnet vom Beginn der
    Verlegung) und keine Ausnahme. Vor dem 1. Oktober 2005 `none` (damals Meldung an das Bundesministerium, `NOR40014319`).
    @key 10005603/p56/abs2/satz1 -/
def meldepflichtig (a : Auslandsaufenthalt) : Option Bool :=
  if Datum.lt a.beginn abMeldung then none
  else some (decide ((plusMonate a.beginn 6).toTag < a.beginn.toTag + a.tage) && !meldefrei a)

/-- § 56 Abs 2 Satz 2: Ist die Rückverlegung in das Inland am Tag `gemeldet` rechtzeitig gemeldet? Binnen drei Wochen ab der Rückverlegung; ob
    ein Fristende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG), ist offen gelassen.
    @key 10005603/p56/abs2/satz2 -/
def rueckmeldungRechtzeitig (rueckkehr gemeldet : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (plusTage rueckkehr 21) gemeldet

/-- Ausgewiesen (folgt aus der Definition): Meldepflicht besteht genau dann, wenn der Aufenthalt länger als sechs Monate dauert und keine Ausnahme greift. -/
theorem meldepflicht_gdw (a : Auslandsaufenthalt) (h : Datum.lt a.beginn abMeldung = false) :
    meldepflichtig a = some true ↔ (plusMonate a.beginn 6).toTag < a.beginn.toTag + a.tage ∧ meldefrei a = false := by
  simp [meldepflichtig, h]

/-- Beispiele: Verlegung am 1. März 2027, sechs Monate sind der 1. September 2027 (184 Tage). Genau sechs Monate genügen nicht, ein Tag mehr
    schon; wer alles geleistet hat und keinen Bereitstellungsschein hat, meldet nicht. Die Rückkehr am 1. März 2027 ist bis 22. März zu melden. -/
example :
    meldepflichtig ⟨184, ⟨2027, 3, 1⟩, false, false, false⟩ = some false ∧
    meldepflichtig ⟨185, ⟨2027, 3, 1⟩, false, false, false⟩ = some true ∧
    meldepflichtig ⟨400, ⟨2027, 3, 1⟩, false, true, false⟩ = some false ∧
    meldepflichtig ⟨400, ⟨2027, 3, 1⟩, false, true, true⟩ = some true ∧
    meldepflichtig ⟨400, ⟨2027, 3, 1⟩, true, false, false⟩ = some false ∧
    meldepflichtig ⟨400, ⟨2005, 9, 30⟩, false, false, false⟩ = none ∧
    meldepflichtig ⟨400, ⟨2005, 10, 1⟩, false, false, false⟩ = some true ∧
    rueckmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧
    rueckmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein := by
  decide +kernel

end AustrianLawLean.ZDG.Zuweisung
