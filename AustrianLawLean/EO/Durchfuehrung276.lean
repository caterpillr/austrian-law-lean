import AustrianLawLean.EO.Versteigerungsort274
import AustrianLawLean.EO.Verwertung269
import AustrianLawLean.EO.Termin177
import AustrianLawLean.EO.Saeumnis55a

/-!
# Durchführung der Versteigerung, Versteigerung im Internet und Sofortkauf (§§ 276, 277, 277a EO)

Wer die gepfändeten Gegenstände versteigert, wie sie auszubieten sind und dass die Bieter kein Vadium erlegen (§ 276), die Sonderbestimmungen für die Versteigerung im Internet (§ 277: Voraussetzungen, vorerst nur einige Gegenstände, Angaben und Bietfrist, Beilagen, Höchstgebot und Sniper-Programme) und der Sofortkauf im Internet (§ 277a).

Den Versteigerungsort liest das Modul als `Versteigerungsort274.Ort274`; ob ein Versteigerer zu bestellen ist, sagt `Versteigerungsort274.versteigerer274`. Was dem Vollstreckungsorgan aufgetragen ist, gilt über `Fahrnis249.regel249b` (§ 249b Abs 1) für den, der vollzieht. Den Preis des Sofortkaufs (‚den Schätzwert um ein Viertel übersteigt‘, gleich lautend mit § 271 Satz 1) rechnet `Verwertung269.preis271`, den Vergleich mit § 271 zeigt `sofortkauf277a_wie_271`. Das Vadium bei Liegenschaften (§ 179 Abs 2) kommt aus `Termin177.pflicht179`. Die Bietfrist rechnet `Saeumnis55a.fristEnde56`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 276 (`NOR40233775`), § 277 (`NOR40233777`), § 277a (`NOR40233778`).

Zitierte Normen außerhalb der Fassung: EO § 56 (`NOR40237076`, in `Saeumnis55a`), § 179 (`NOR40233698`, in `Termin177`), § 249b (`NOR40233809`, in `Fahrnis249`), § 271 (`NOR40233772`, in `Verwertung269`), § 274 (`NOR40233773`, in `Versteigerungsort274`); nur zitiert: § 279 (`NOR40237123`, Abs 1 ist nach § 277 Abs 2 nicht anzuwenden).

Zitate:
* **§ 276 EO:**
  * § 276 Abs 1: „Die gepfändeten Gegenstände werden durch das Vollstreckungsorgan, bei der Versteigerung im Versteigerungshaus durch einen Bediensteten des Versteigerungshauses und bei einer Versteigerung im Internet durch einen Versteigerer, das Vollstreckungsorgan oder durch den Leiter der Auktionshalle versteigert.“
  * § 276 Abs 2: „Bei der Versteigerung sind die Pfandstücke einzeln, oder wenn größere Mengen gleichartiger Gegenstände zum Verkauf gelangen, auch partienweise unter Angabe des Schätzwerts, der im Rahmen der Schätzung überprüften Betriebstauglichkeit des Gegenstands und des geringsten Gebots auszubieten.“
  * § 276 Abs 3: „Die Bieter brauchen kein Vadium zu erlegen.“
* **§ 277 EO:**
  * § 277 Abs 1 Satz 1: „Die gepfändeten Gegenstände dürfen erst dann im Internet ausgeboten werden, wenn sie“
  * § 277 Abs 1 Z 1: „geschätzt sind und“
  * § 277 Abs 1 Z 2: „sich in Verwahrung oder Verkaufsverwahrung befinden oder sonst gewährleistet ist, dass die Gegenstände dem Ersteher übergeben werden können.“
  * § 277 Abs 2: „Sind mehrere Gegenstände zu versteigern und ist anzunehmen, dass der erzielte Erlös einiger Gegenstände zur Befriedigung der vollstreckbaren Forderungen sämtlicher mittels Verkaufes Exekution führender Gläubiger und zur Deckung aller Nebengebühren dieser Forderungen sowie der Kosten der Exekution hinreicht, so sind vorerst nur diese zu versteigern; § 279 Abs. 1 ist nicht anzuwenden.“
  * § 277 Abs 3 Satz 1: „Bei der Versteigerung ist anzugeben:“
  * § 277 Abs 3 Z 1: „der zu versteigernde Gegenstand,“
  * § 277 Abs 3 Z 2: „das geringste Gebot,“
  * § 277 Abs 3 Z 3: „der Schätzwert und die im Rahmen der Schätzung überprüfte Betriebstauglichkeit des Gegenstands,“
  * § 277 Abs 3 Z 4 Satz 1: „eine Frist, bis zu welchem Zeitpunkt Gebote zulässig sind.“
  * § 277 Abs 3 Z 4 Satz 2: „Diese Frist darf sieben Tage nicht unter- und vier Wochen nicht überschreiten,“
  * § 277 Abs 3 Z 5: „der Hinweis, ob der Ersteher eine Versendung des Gegenstands auf seine Kosten verlangen kann,“
  * § 277 Abs 3 Z 6: „die Adresse des Lagerungsorts des Gegenstandes und ein Hinweis, ob und wann er besichtigt werden kann,“
  * § 277 Abs 3 Z 7: „ein Hinweis auf den Gewährleistungsausschluss und darauf, dass es kein Rücktrittsrecht gibt und dass die Versendung auf Gefahr des Erstehers erfolgt, sowie“
  * § 277 Abs 3 Z 8: „ein Hinweis auf die Möglichkeit eines Sofortkaufs und den dafür nach § 277a zu zahlenden Preis oder ein Hinweis auf den Ausschluss eines Sofortkaufs.“
  * § 277 Abs 4: „Der Bekanntmachung ist eine Beschreibung und zumindest ein Foto des Pfandstücks und ein vorhandenes schriftliches Schätzgutachten anzuschließen.“
  * § 277 Abs 5 Satz 1: „Bei Internetversteigerungen kann vorgesehen werden, dass das vom Bieter abgegebene Gebot ein Höchstgebot ist, innerhalb dessen Gebote als abgegeben gelten, bis das von einem anderen Bieter abgegebene Gebot übertroffen wird.“
  * § 277 Abs 5 Satz 2: „Unzulässig ist die Abgabe von Geboten mittels eines automatisierten Datenverarbeitungsprogramms, das die Gebote beobachtet und unmittelbar vor Ablauf der Frist, innerhalb der Gebote zulässig sind, ein Gebot abgibt, das im Rahmen einer oberen Grenze nach Möglichkeit das aktuelle Höchstgebot überbietet, sodass dem Bieter, der das Programm verwendet, der Zuschlag erteilt wird (Sniper-Programm).“
  * § 277 Abs 5 Satz 3: „Gebote von Personen, die ein solches Programm verwenden, sind unwirksam.“
* **§ 277a EO:**
  * § 277a Satz 1: „Solange kein Gebot abgegeben wurde, kann bei einer Versteigerung im Internet der Gegenstand unter Entfall der Versteigerung zu einem Preis, der den Schätzwert um ein Viertel übersteigt, erworben werden.“
  * § 277a Satz 2: „Dem Käufer ist der Zuschlag zu erteilen.“
  * § 277a Satz 3: „Ein Sofortkauf kann vom Vollstreckungsorgan ausgeschlossen werden.“
  * § 277a Satz 4: „Dies ist den Parteien bei Übermittlung des Versteigerungsediktes bekannt zu geben.“
* **§ 279 EO** (nur zitiert):
  * § 279 Abs 1: „Die Versteigerung wird geschlossen, sobald der erzielte Erlös zur Befriedigung der vollstreckbaren Forderungen sämtlicher mittels Verkaufes Exekution führender Gläubiger und zur Deckung aller Nebengebühren dieser Forderungen sowie der Kosten der Exekution hinreicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 276 (0 Treffer), § 277 (0 Treffer), § 277a (0 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

Frühere Fassungen (Geltung nach RIS): § 276 von 1989 bis 30. 6. 1996 (`NOR12021201`), von 1. 7. 1996 bis 29. 2. 2008 (`NOR12038161`) und von 1. 3. 2008 bis 30. 6. 2021 (`NOR40096473`). § 277 regelte bis 30. 6. 2021 anderes (`NOR12021202` bis 30. 6. 1996, `NOR12038162` bis 30. 6. 2021); die Sonderbestimmungen für das Internet stehen dort erst seit 1. 7. 2021. § 277a galt von 1. 3. 2008 bis 1. 1. 2017 (`NOR40096474`) und von 2. 1. 2017 bis 30. 6. 2021 (`NOR40187905`); eine ältere Fassung gibt es nicht.

## Spannungen

Keine: zu §§ 276 bis 277a verzeichnet das RIS keine Rechtsprechung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚durch einen Versteigerer, das Vollstreckungsorgan oder durch den Leiter der Auktionshalle‘ (§ 276 Abs 1):** Wer von den dreien im Internet versteigert, regelt Abs 1 nicht; über Justiz-Auktion.at ist nach § 274 Abs 2 Schlussteil Satz 1 kein Versteigerer zu bestellen (`versteigerer276_justiz`).
* **‚anzunehmen‘ (§ 277 Abs 2):** Der Vergleich der Beträge ist Rechnung, die Annahme Wertung; reicht der erwartete Erlös rechnerisch nicht, ist nichts anzunehmen (`vorerst277_grenze`).
* **‚sieben Tage nicht unter- und vier Wochen nicht überschreiten‘ (§ 277 Abs 3 Z 4):** Gezählt wird vom Beginn der Versteigerung im Internet (Annahme); der Beginntag zählt nicht. Ob das Ende der vier Wochen an einem freien Tag rückt, sagt der Text nicht. Die vier Wochen sind eine Höchstdauer, die bei der Festlegung einzuplanen ist; das Modell rechnet einen bloßen Zeitablauf ohne Verschiebung (`bietfrist277_feiertag`; Lesart, Gegenlesart § 126 Abs 2 ZPO, siehe `Fristart78`).
* **‚um ein Viertel übersteigt‘ (§ 277a Satz 1):** genau oder mindestens fünf Viertel des Schätzwerts, wie in § 271 (`Verwertung269.Lesart271`).
* **‚Solange kein Gebot abgegeben wurde‘ (§ 277a Satz 1):** kein ‚nur‘; nach dem ersten Gebot sagt Satz 1 nichts (‚nicht geregelt‘), wie `Verwertung269.sofortkauf271` nach Beginn der Versteigerung.

## Befunde

Das Modul `Durchfuehrung276` bildet §§ 276, 277 und 277a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 276 Abs 1 mit § 274 Abs 2 (`versteigerer276_justiz`):** Für alle Vollzieher: auf Justiz-Auktion.at versteigert kein Versteigerer, auf einer anderen Plattform darf er es.
* **§ 276 Abs 3 mit § 179 (`vadium276_beispiele`):** Bei Fahrnissen braucht kein Bieter ein Vadium (keine Pflicht, ‚ausgeschlossen‘), bei Liegenschaften jeder nicht befreite Bieter.
* **§ 276 Abs 2 mit § 277 Abs 3 (`angaben276_in_277`):** Für alle Angaben: was beim Ausbieten nach § 276 Abs 2 anzugeben ist, ist auch im Internet nach § 277 Abs 3 anzugeben.
* **§ 277 Abs 2 (`vorerst277_grenze`):** Erlös gleich Forderungen, Nebengebühren und Kosten: es kommt auf die Annahme an; ein Cent weniger: alle Gegenstände dürfen versteigert werden.
* **§ 277 Abs 3 Z 4 (`bietfrist277_feiertag`):** Beginn Samstag, 28. 11. 2026: sechs Tage sind zu kurz, sieben genügen; das Ende der vier Wochen fällt auf Samstag, 26. 12. (Stefanitag): bis 26. 12. ‚ja‘, ab 27. 12. ‚nein‘.
* **§ 277a mit § 271 (`sofortkauf277a_wie_271`):** Für alle Schätzwerte und Preise rechnet der Sofortkauf im Internet vor dem ersten Gebot und ohne Ausschluss wie § 271 vor Beginn der Versteigerung für eine Sache ohne Liebhaberwert.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`); ‚erst dann … wenn‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`); ‚vorerst nur diese‘ = für die anderen `ausgeschlossen`; ‚unzulässig‘ und ‚unwirksam‘ = `ausgeschlossen`; ‚brauchen kein Vadium‘ = keine Pflicht (`ausgeschlossen`); Schweigen des Textes = ‚nicht geregelt‘.
* Beträge in Cent. Ort, Schätzung, Verwahrung, Auswahl der Gegenstände, gemachte Angaben, geprüfte Betriebstauglichkeit, Beschreibung, Zahl der Fotos, vorhandenes und angeschlossenes Gutachten, Gebote, Ausschluss und Tage sind Tatsachen; ‚größere Mengen gleichartiger Gegenstände‘, ‚gewährleistet‘, ‚anzunehmen‘ und ob ein Programm ein Sniper-Programm ist, sind Wertungen.
* Die Betriebstauglichkeit ist nur anzugeben, wenn sie im Rahmen der Schätzung geprüft wurde.
* Der Erlös nach § 277 Abs 2 ist der erwartete Erlös der ausgewählten Gegenstände.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Durchfuehrung276`. Erster Lauf: 72 Mutanten, 66 gültig, 58 getötet, 8 überlebt, 6 ungültig (Fehler in einer Definition). Sieben Überlebende waren echt: sechs Listenmutanten in `angaben277` (eine Ziffer fehlt oder steht doppelt) und `bietfrist277` mit ‚höchstens‘ statt ‚vor‘ dem Beginn für `none`; seither prüfen `fehlend277_beispiele` die volle Liste im Internet ohne Angaben und `bietfrist277_feiertag` ein Ende am Tag des Beginns. Nachlauf `--def angaben277 --def bietfrist277`: 25 Mutanten, 22 gültig, 22 getötet, 0 überlebt, 3 ungültig. Gleichwertig bleibt `vorerst277` mit vertauschten Nebengebühren und Kosten: `reicht277` addiert beide.

Ohne gültigen Mutanten des Werkzeugs: `weise276`, `vadium276`, `anwendung279_277`, `hoechstgebot277`, `gebot277`, `ausschluss277a`; ihre Fälle prüfen die Beispielsätze.

Nachlauf nach dem Review (`weise276` ohne größere Mengen ‚nicht geregelt‘; `--def weise276`, `-j 1`): 0 Mutanten; die Fälle prüft `vadium276_beispiele`.

## Nicht modelliert

Alle Stellen der §§ 276, 277 und 277a sind abgebildet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 276, 277, 277a EO | `versteigerer276_justiz`, `angaben276_in_277`, `vorerst277_grenze`, `bietfrist277_feiertag`, `sofortkauf277a_wie_271`

namespace AustrianLawLean.EO.Durchfuehrung276

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Pfaendung253 (Partei253)
open AustrianLawLean.EO.Termin177 (Bieter179)
open AustrianLawLean.EO.Versteigerungsort274 (Ort274 versteigerer274)

/-! ## Durchführung der Versteigerung (§ 276) -/

/-- Wer versteigert (§ 276 Abs 1). -/
inductive Person276 where
  /-- Das Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Ein Bediensteter des Versteigerungshauses. -/
  | bediensteterHaus
  /-- Ein Versteigerer. -/
  | versteigerer
  /-- Der Leiter der Auktionshalle. -/
  | leiterHalle
  deriving DecidableEq, Repr

/-- **§ 276 Abs 1 mit § 274 Abs 2 und § 249b Abs 1:** Versteigert er die gepfändeten Gegenstände? Im Versteigerungshaus ein Bediensteter des Hauses. Im Internet ein Versteigerer (über Justiz-Auktion.at ist keiner zu bestellen, `Versteigerungsort274.versteigerer274`: `ausgeschlossen`), das Vollstreckungsorgan oder der Leiter der Auktionshalle. Sonst das Vollstreckungsorgan. Das Vollstreckungsorgan für den, der vollzieht, über `Fahrnis249.regel249b`; sonst sagt Abs 1 nichts.
    * @key p276/abs1 -/
def versteigerer276 (v : Vollzieher249b) (o : Ort274) : Person276 → Ausgang
  | .vollstreckungsorgan => if o = .versteigerungshaus then .nichtGeregelt else regel249b v .besteht
  | .bediensteterHaus => if o = .versteigerungshaus then .besteht else .nichtGeregelt
  | .versteigerer =>
    match o with
    | .internet _ => if versteigerer274 o = .ausgeschlossen then .ausgeschlossen else .besteht
    | _ => .nichtGeregelt
  | .leiterHalle =>
    match o with
    | .internet _ => .besteht
    | _ => .nichtGeregelt

/-- Wie die Pfandstücke ausgeboten werden (§ 276 Abs 2). -/
inductive Weise276 where
  /-- Einzeln. -/
  | einzeln
  /-- Partienweise. -/
  | partienweise
  deriving DecidableEq, Repr

/-- **§ 276 Abs 2:** Sind die Pfandstücke so auszubieten? Einzeln: `besteht`. Partienweise ‚auch‘, wenn größere Mengen gleichartiger Gegenstände zum Verkauf gelangen (Wertung): Befugnis (`besteht`); sonst sagt Abs 2 nichts (kein ‚nur‘, ‚nicht geregelt‘).
    * @key p276/abs2 -/
def weise276 (mengen : Wertung) : Weise276 → Ausgang
  | .einzeln => .besteht
  | .partienweise => folgeWenn mengen

/-- Die Angaben beim Ausbieten (§ 276 Abs 2) und bei der Versteigerung im Internet (§ 277 Abs 3). -/
inductive Angabe277 where
  /-- Der zu versteigernde Gegenstand (§ 277 Abs 3 Z 1). -/
  | gegenstand
  /-- Das geringste Gebot (§ 276 Abs 2, § 277 Abs 3 Z 2). -/
  | geringstesGebot
  /-- Der Schätzwert (§ 276 Abs 2, § 277 Abs 3 Z 3). -/
  | schaetzwert
  /-- Die im Rahmen der Schätzung überprüfte Betriebstauglichkeit (§ 276 Abs 2, § 277 Abs 3 Z 3). -/
  | betriebstauglichkeit
  /-- Die Frist, bis zu der Gebote zulässig sind (§ 277 Abs 3 Z 4). -/
  | bietfrist
  /-- Der Hinweis, ob der Ersteher die Versendung auf seine Kosten verlangen kann (§ 277 Abs 3 Z 5). -/
  | versendung
  /-- Adresse des Lagerungsorts und Hinweis auf die Besichtigung (§ 277 Abs 3 Z 6). -/
  | lagerort
  /-- Hinweis auf Gewährleistungsausschluss, fehlendes Rücktrittsrecht und Gefahr der Versendung (§ 277 Abs 3 Z 7). -/
  | gewaehrleistung
  /-- Hinweis auf den Sofortkauf und seinen Preis oder auf dessen Ausschluss (§ 277 Abs 3 Z 8). -/
  | sofortkauf
  deriving DecidableEq, Repr

/-- **§ 276 Abs 2:** Die Angaben beim Ausbieten: Schätzwert und geringstes Gebot; die Betriebstauglichkeit, wenn sie im Rahmen der Schätzung überprüft wurde (Tatsache).
    * @key p276/abs2 -/
def angaben276 (geprueft : Bool) : List Angabe277 :=
  [.schaetzwert, .geringstesGebot] ++ (if geprueft then [.betriebstauglichkeit] else [])

/-- **§ 277 Abs 3 Satz 1 und Z 1 bis 8:** Die Angaben bei der Versteigerung im Internet: alle Ziffern; die Betriebstauglichkeit, wenn sie geprüft wurde.
    * @key p277/abs3/satz1
    * @key p277/abs3/z1
    * @key p277/abs3/z2
    * @key p277/abs3/z3
    * @key p277/abs3/z4/satz1
    * @key p277/abs3/z5
    * @key p277/abs3/z6
    * @key p277/abs3/z7
    * @key p277/abs3/z8 -/
def angaben277 (geprueft : Bool) : List Angabe277 :=
  [.gegenstand, .geringstesGebot, .schaetzwert] ++ (if geprueft then [.betriebstauglichkeit] else []) ++
    [.bietfrist, .versendung, .lagerort, .gewaehrleistung, .sofortkauf]

/-- **§ 276 Abs 2 und § 277 Abs 3:** Welche Angaben fehlen? Im Internet die des § 277 Abs 3, sonst die des § 276 Abs 2, jeweils ohne die gemachten.
    * @key p276/abs2
    * @key p277/abs3/satz1 -/
def fehlend277 (o : Ort274) (geprueft : Bool) (gemacht : List Angabe277) : List Angabe277 :=
  let soll := match o with
    | .internet _ => angaben277 geprueft
    | _ => angaben276 geprueft
  soll.filter (fun a => !gemacht.contains a)

/-- Was versteigert wird, für die Frage nach dem Vadium. -/
inductive Gut276 where
  /-- Gepfändete bewegliche Sachen (§ 276). -/
  | fahrnis
  /-- Eine Liegenschaft; der Bieter nach § 179 Abs 2. -/
  | liegenschaft (b : Bieter179)
  deriving DecidableEq, Repr

/-- **§ 276 Abs 3 mit § 179 Abs 2:** Hat der Bieter ein Vadium zu erlegen? Bei Fahrnissen ‚brauchen‘ die Bieter keines: keine Pflicht (`ausgeschlossen`). Bei Liegenschaften § 179 Abs 2 (`Termin177.pflicht179`).
    * @key p276/abs3 -/
def vadium276 : Gut276 → Ausgang
  | .fahrnis => .ausgeschlossen
  | .liegenschaft b => Termin177.pflicht179 b

/-! ## Versteigerung im Internet (§ 277) -/

/-- **§ 277 Abs 1:** Dürfen die Gegenstände im Internet ausgeboten werden? ‚erst dann …, wenn‘ sie geschätzt sind (Z 1, Tatsache) und sich in Verwahrung oder Verkaufsverwahrung befinden (Tatsache) oder sonst die Übergabe an den Ersteher gewährleistet ist (Z 2, Wertung): notwendige Bedingung; fehlt sie, `ausgeschlossen`. An anderen Orten sagt Abs 1 nichts.
    * @key p277/abs1/satz1
    * @key p277/abs1/z1
    * @key p277/abs1/z2 -/
def ausbieten277 (o : Ort274) (geschaetzt verwahrt : Bool) (gewaehrleistet : Wertung) : Ausgang :=
  match o with
  | .internet _ => notwendigeBedingung ((Wertung.ofBool geschaetzt).und ((Wertung.ofBool verwahrt).oder gewaehrleistet))
  | _ => .nichtGeregelt

/-- **§ 277 Abs 2 (Rechnung):** Reicht der erwartete Erlös der ausgewählten Gegenstände (Cent) für die Forderungen aller Gläubiger, die mittels Verkaufes Exekution führen, die Nebengebühren und die Kosten (Cent)? -/
def reicht277 (erloes : Nat) (forderungen : List Nat) (nebengebuehren kosten : Nat) : Bool :=
  decide (forderungen.sum + nebengebuehren + kosten ≤ erloes)

/-- **§ 277 Abs 2 Halbsatz 1:** Ist der Gegenstand vorerst zu versteigern? Im Internet: reicht der erwartete Erlös der ausgewählten Gegenstände (`reicht277`) und ist das anzunehmen (Wertung), so sind vorerst nur diese zu versteigern (ausgewählt: `besteht`; die anderen: `ausgeschlossen`); reicht er rechnerisch nicht, sagt Abs 2 nichts. An anderen Orten sagt Abs 2 nichts.
    * @key p277/abs2 -/
def vorerst277 (o : Ort274) (ausgewaehlt : Bool) (erloes : Nat) (forderungen : List Nat) (nebengebuehren kosten : Nat)
    (anzunehmen : Wertung) : Ausgang :=
  let w := if reicht277 erloes forderungen nebengebuehren kosten then anzunehmen else .nein
  match o with
  | .internet _ => if ausgewaehlt then folgeWenn w else ausschlussWenn w
  | _ => .nichtGeregelt

/-- **§ 277 Abs 2 Halbsatz 2:** Ist § 279 Abs 1 (Schluss der Versteigerung, sobald der Erlös reicht) anzuwenden? Im Internet ‚nicht anzuwenden‘ (`ausgeschlossen`); an anderen Orten sagt § 277 nichts.
    * @key p277/abs2 -/
def anwendung279_277 (o : Ort274) : Ausgang :=
  match o with
  | .internet _ => .ausgeschlossen
  | _ => .nichtGeregelt

/-- **§ 277 Abs 3 Z 4 Satz 2:** Ist die Frist bis zum Tag ende, vom Beginn der Versteigerung im Internet an gerechnet, zulässig? Mindestens sieben Tage (der Beginntag zählt nicht) und nicht mehr als vier Wochen; die vier Wochen sind eine Höchstdauer, die an einem freien Tag nicht rückt (`Fristart78.Art78.zeitablauf`, über `Saeumnis55a.fristEnde56`): bis zum Ende `ja`, danach `nein`. Ein Ende vor dem Beginn ist unmöglich (`none`).
    * @key p277/abs3/z4/satz2 -/
def bietfrist277 (k : Fristkalender) (beginn ende : KalenderTag) : Option Wertung :=
  if ende.val.toTag < beginn.val.toTag then none
  else some ((Wertung.ofBool (decide (beginn.val.toTag + 7 ≤ ende.val.toTag))).und
    ((Saeumnis55a.fristEnde56 .zeitablauf k beginn 28).rechtzeitig ende.val.toTag))

/-- Was der Bekanntmachung anzuschließen ist (§ 277 Abs 4). -/
inductive Beilage277 where
  /-- Eine Beschreibung des Pfandstücks. -/
  | beschreibung
  /-- Zumindest ein Foto. -/
  | foto
  /-- Das vorhandene schriftliche Schätzgutachten. -/
  | gutachten
  deriving DecidableEq, Repr

/-- **§ 277 Abs 4:** Welche Beilagen fehlen? Die Beschreibung, wenn keine angeschlossen ist; ein Foto, wenn keines angeschlossen ist (Zahl der Fotos); das Gutachten, wenn ein schriftliches vorhanden, aber nicht angeschlossen ist (Tatsachen).
    * @key p277/abs4 -/
def fehlendeBeilagen277 (beschreibung : Bool) (fotos : Nat) (gutachtenVorhanden gutachtenAngeschlossen : Bool) : List Beilage277 :=
  (if beschreibung then [] else [.beschreibung]) ++ (if fotos = 0 then [.foto] else []) ++
    (if gutachtenVorhanden && !gutachtenAngeschlossen then [.gutachten] else [])

/-- **§ 277 Abs 5 Satz 1:** Kann vorgesehen werden, dass das Gebot ein Höchstgebot ist? Bei Internetversteigerungen Befugnis (`besteht`); an anderen Orten sagt Satz 1 nichts.
    * @key p277/abs5/satz1 -/
def hoechstgebot277 (o : Ort274) : Ausgang :=
  match o with
  | .internet _ => .besteht
  | _ => .nichtGeregelt

/-- **§ 277 Abs 5 Satz 2 und 3:** Sind die Gebote einer Person unzulässig und unwirksam? Im Internet, wenn sie ein Sniper-Programm verwendet (Wertung, ob das Programm eines ist): `ausgeschlossen`, für alle ihre Gebote, nicht nur die durch das Programm abgegebenen; sonst sagen Satz 2 und 3 nichts.
    * @key p277/abs5/satz2
    * @key p277/abs5/satz3 -/
def gebot277 (o : Ort274) (sniper : Wertung) : Ausgang :=
  match o with
  | .internet _ => ausschlussWenn sniper
  | _ => .nichtGeregelt

/-! ## Sofortkauf (§ 277a) -/

/-- **§ 277a Satz 1 bis 3:** Kann der Gegenstand unter Entfall der Versteigerung zu diesem Preis (Cent) erworben werden, mit Zuschlag an den Käufer (Satz 2)? Bei einer Versteigerung im Internet, solange kein Gebot abgegeben wurde (Tatsache), zu einem Preis, der den Schätzwert um ein Viertel übersteigt (`Verwertung269.preis271`): `besteht`. Hat das Vollstreckungsorgan den Sofortkauf ausgeschlossen (Satz 3, Tatsache): `ausgeschlossen`. Nach dem ersten Gebot und an anderen Orten sagt § 277a nichts. Schätzwert null: `none`.
    * @key p277a/t1/satz1
    * @key p277a/t1/satz2
    * @key p277a/t1/satz3 -/
def sofortkauf277a (o : Ort274) (gebotAbgegeben ausgeschlossen : Bool) (schaetzwert preis : Nat) : Option Ausgang :=
  match Verwertung269.preis271 schaetzwert preis with
  | none => none
  | some w =>
    match o with
    | .internet _ => if ausgeschlossen then some .ausgeschlossen else if gebotAbgegeben then some .nichtGeregelt else some (folgeWenn w)
    | _ => some .nichtGeregelt

/-- **§ 277a Satz 3 mit § 249b Abs 1:** Kann der, der vollzieht, den Sofortkauf ausschließen? Bei einer Versteigerung im Internet Befugnis des Vollstreckungsorgans (über `Fahrnis249.regel249b`); sonst sagt Satz 3 nichts.
    * @key p277a/t1/satz3 -/
def ausschluss277a (v : Vollzieher249b) (o : Ort274) : Ausgang :=
  match o with
  | .internet _ => regel249b v .besteht
  | _ => .nichtGeregelt

/-- **§ 277a Satz 4:** Ist der Ausschluss dieser Person bei Übermittlung des Versteigerungsedikts bekannt zu geben? Den Parteien (Gläubiger, Verpflichteter), wenn der Sofortkauf ausgeschlossen wurde (Tatsache): `besteht`; sonst sagt Satz 4 nichts.
    * @key p277a/t1/satz4 -/
def bekanntgabe277a (ausgeschlossen : Bool) (p : Partei253) : Ausgang :=
  if ausgeschlossen && p != .sonstiger then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- Der Gerichtsvollzieher als Vollstreckungsorgan. -/
def musterGv276 : Vollzieher249b := .organ .gerichtsvollzieher .nein .nein

/-- **§ 276 Abs 1 (Beispiele):** Im Versteigerungshaus ein Bediensteter des Hauses, nicht das Vollstreckungsorgan; am Ort der Gegenstände und in der Auktionshalle das Vollstreckungsorgan; im Internet alle drei, auf Justiz-Auktion.at kein Versteigerer. -/
theorem versteigerer276_beispiele :
    versteigerer276 musterGv276 .versteigerungshaus .bediensteterHaus = .besteht ∧
    versteigerer276 musterGv276 .versteigerungshaus .vollstreckungsorgan = .nichtGeregelt ∧
    versteigerer276 musterGv276 .ortDerGegenstaende .vollstreckungsorgan = .besteht ∧
    versteigerer276 musterGv276 .auktionshalle .vollstreckungsorgan = .besteht ∧
    versteigerer276 musterGv276 .auktionshalle .leiterHalle = .nichtGeregelt ∧
    versteigerer276 musterGv276 .ortDerGegenstaende .bediensteterHaus = .nichtGeregelt ∧
    versteigerer276 musterGv276 .ortDerGegenstaende .versteigerer = .nichtGeregelt ∧
    versteigerer276 musterGv276 (.internet .andere) .versteigerer = .besteht ∧
    versteigerer276 musterGv276 (.internet .justizAuktion) .versteigerer = .ausgeschlossen ∧
    versteigerer276 musterGv276 (.internet .justizAuktion) .leiterHalle = .besteht ∧
    versteigerer276 musterGv276 (.internet .justizAuktion) .vollstreckungsorgan = .besteht ∧
    versteigerer276 (.verwalter .ja) .ortDerGegenstaende .vollstreckungsorgan = .nichtGeregelt := by decide

/-- **§ 276 Abs 1 mit § 274 Abs 2:** Für alle Vollzieher: auf Justiz-Auktion.at versteigert kein Versteigerer, auf einer anderen Plattform darf er es. -/
theorem versteigerer276_justiz (v : Vollzieher249b) :
    versteigerer276 v (.internet .justizAuktion) .versteigerer = .ausgeschlossen ∧
    versteigerer276 v (.internet .andere) .versteigerer = .besteht := by
  constructor <;> rfl

/-- **§ 276 Abs 2 und 3 (Beispiele):** Einzeln immer; partienweise bei größeren Mengen gleichartiger Gegenstände, sonst sagt Abs 2 nichts. Fahrnis: kein Vadium; Liegenschaft: der sonstige Bieter muss, der Staat nicht. -/
theorem vadium276_beispiele :
    weise276 .nein .einzeln = .besteht ∧ weise276 .ja .partienweise = .besteht ∧
    weise276 .nein .partienweise = .nichtGeregelt ∧ weise276 .offen .partienweise = .offen ∧
    vadium276 .fahrnis = .ausgeschlossen ∧ vadium276 (.liegenschaft .sonstiger) = .besteht ∧
    vadium276 (.liegenschaft .staatOderLand) = .ausgeschlossen := by decide

/-- **§ 276 Abs 2 mit § 277 Abs 3:** Für alle Angaben: was nach § 276 Abs 2 anzugeben ist, ist auch nach § 277 Abs 3 anzugeben. -/
theorem angaben276_in_277 (geprueft : Bool) (a : Angabe277) : a ∈ angaben276 geprueft → a ∈ angaben277 geprueft := by
  cases geprueft <;> cases a <;> simp [angaben276, angaben277]

/-- **§ 276 Abs 2 und § 277 Abs 3 (Beispiele):** Am Ort der Gegenstände fehlt ohne Angaben Schätzwert und geringstes Gebot, mit geprüfter Betriebstauglichkeit auch diese; im Internet ohne Angaben alle Ziffern, sonst fehlt, was nicht angegeben ist. -/
theorem fehlend277_beispiele :
    fehlend277 .ortDerGegenstaende false [] = [.schaetzwert, .geringstesGebot] ∧
    fehlend277 .ortDerGegenstaende true [.schaetzwert, .geringstesGebot] = [.betriebstauglichkeit] ∧
    fehlend277 (.internet .justizAuktion) false
      [.gegenstand, .geringstesGebot, .schaetzwert, .bietfrist, .versendung, .lagerort, .gewaehrleistung] = [.sofortkauf] ∧
    fehlend277 (.internet .justizAuktion) false [] =
      [.gegenstand, .geringstesGebot, .schaetzwert, .bietfrist, .versendung, .lagerort, .gewaehrleistung, .sofortkauf] ∧
    fehlend277 (.internet .andere) true
      [.gegenstand, .geringstesGebot, .schaetzwert, .bietfrist, .versendung, .lagerort, .gewaehrleistung, .sofortkauf] =
      [.betriebstauglichkeit] := by decide

/-- **§ 277 Abs 1 (Beispiele):** Geschätzt und verwahrt: nicht ausgeschlossen; ungeschätzt: ausgeschlossen; nicht verwahrt, Übergabe gewährleistet: nicht ausgeschlossen, offen: `offen`; außerhalb des Internets nichts. -/
theorem ausbieten277_beispiele :
    ausbieten277 (.internet .justizAuktion) true true .nein = .nichtGeregelt ∧
    ausbieten277 (.internet .justizAuktion) false true .ja = .ausgeschlossen ∧
    ausbieten277 (.internet .andere) true false .ja = .nichtGeregelt ∧
    ausbieten277 (.internet .andere) true false .nein = .ausgeschlossen ∧
    ausbieten277 (.internet .andere) true false .offen = .offen ∧
    ausbieten277 .auktionshalle false false .nein = .nichtGeregelt := by decide

/-- **§ 277 Abs 2 (Grenze):** Forderungen 600 und 300 Euro, Nebengebühren 50, Kosten 50 Euro (zusammen 1 000 Euro): Erlös der Auswahl 1 000 Euro und anzunehmen: vorerst nur die Auswahl; ein Cent weniger: Abs 2 sagt nichts; die Annahme offen: `offen`. § 279 Abs 1 gilt im Internet nicht. -/
theorem vorerst277_grenze :
    vorerst277 (.internet .justizAuktion) true 100000 [60000, 30000] 5000 5000 .ja = .besteht ∧
    vorerst277 (.internet .justizAuktion) false 100000 [60000, 30000] 5000 5000 .ja = .ausgeschlossen ∧
    vorerst277 (.internet .justizAuktion) false 99999 [60000, 30000] 5000 5000 .ja = .nichtGeregelt ∧
    vorerst277 (.internet .justizAuktion) true 99999 [60000, 30000] 5000 5000 .ja = .nichtGeregelt ∧
    vorerst277 (.internet .andere) false 100000 [60000, 30000] 5000 5000 .offen = .offen ∧
    vorerst277 (.internet .andere) false 100000 [60000, 30000] 5000 5000 .nein = .nichtGeregelt ∧
    vorerst277 .auktionshalle false 100000 [60000, 30000] 5000 5000 .ja = .nichtGeregelt ∧
    anwendung279_277 (.internet .andere) = .ausgeschlossen ∧ anwendung279_277 .auktionshalle = .nichtGeregelt := by decide

/-- **§ 277 Abs 3 Z 4 (Feiertag):** Beginn am Samstag, 28. November 2026: Ende am 4. 12. zu früh, am 5. 12. genügt es; die vier Wochen enden am Samstag, 26. Dezember (Stefanitag): bis 26. 12. `ja`, ab 27. 12. `nein`. Ende am Tag des Beginns: `nein`; ein Ende vor dem Beginn: `none`. -/
theorem bietfrist277_feiertag :
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 12 4) = some .nein ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 12 5) = some .ja ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 12 26) = some .ja ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 12 27) = some .nein ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 12 28) = some .nein ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 12 29) = some .nein ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 11 28) = some .nein ∧
    bietfrist277 kalender2026 (kt 2026 11 28) (kt 2026 11 27) = none := by decide

/-- **§ 277 Abs 4 und 5 (Beispiele):** Ohne Foto fehlt das Foto; ein vorhandenes, nicht angeschlossenes Gutachten fehlt; ein nicht vorhandenes nicht. Höchstgebot im Internet; Sniper-Programm: alle Gebote der Person unwirksam. -/
theorem beilagen277_beispiele :
    fehlendeBeilagen277 true 1 false false = [] ∧ fehlendeBeilagen277 true 0 false false = [.foto] ∧
    fehlendeBeilagen277 false 2 true false = [.beschreibung, .gutachten] ∧
    fehlendeBeilagen277 true 1 true true = [] ∧
    hoechstgebot277 (.internet .andere) = .besteht ∧ hoechstgebot277 .versteigerungshaus = .nichtGeregelt ∧
    gebot277 (.internet .justizAuktion) .ja = .ausgeschlossen ∧ gebot277 (.internet .justizAuktion) .nein = .nichtGeregelt ∧
    gebot277 (.internet .andere) .offen = .offen ∧ gebot277 .auktionshalle .ja = .nichtGeregelt := by decide

/-- **§ 277a (Beispiele):** Schätzwert 400 Euro: Sofortkauf zu 500 Euro vor dem ersten Gebot; zu 450 Euro nicht; nach dem ersten Gebot sagt Satz 1 nichts; ausgeschlossen: `ausgeschlossen`; in der Auktionshalle nichts; Schätzwert null: `none`. Ausschluss durch den Gerichtsvollzieher im Internet; Bekanntgabe an die Parteien. -/
theorem sofortkauf277a_beispiele :
    sofortkauf277a (.internet .justizAuktion) false false 40000 50000 = some .besteht ∧
    sofortkauf277a (.internet .justizAuktion) false false 40000 45000 = some .nichtGeregelt ∧
    sofortkauf277a (.internet .justizAuktion) true false 40000 50000 = some .nichtGeregelt ∧
    sofortkauf277a (.internet .andere) false true 40000 50000 = some .ausgeschlossen ∧
    sofortkauf277a .auktionshalle false false 40000 50000 = some .nichtGeregelt ∧
    sofortkauf277a (.internet .andere) false false 0 50000 = none ∧
    ausschluss277a musterGv276 (.internet .justizAuktion) = .besteht ∧ ausschluss277a musterGv276 .auktionshalle = .nichtGeregelt ∧
    bekanntgabe277a true .verpflichteter = .besteht ∧ bekanntgabe277a true .glaeubiger = .besteht ∧
    bekanntgabe277a true .sonstiger = .nichtGeregelt ∧ bekanntgabe277a false .glaeubiger = .nichtGeregelt := by decide

/-- **§ 277a mit § 271:** Für alle Plattformen, Schätzwerte und Preise: vor dem ersten Gebot und ohne Ausschluss rechnet der Sofortkauf im Internet wie § 271 vor Beginn der Versteigerung für eine Sache ohne Liebhaberwert. -/
theorem sofortkauf277a_wie_271 (p : Versteigerungsort274.Plattform274) (schaetzwert preis : Nat) :
    sofortkauf277a (.internet p) false false schaetzwert preis = Verwertung269.sofortkauf271 false .nein schaetzwert preis := by
  unfold sofortkauf277a Verwertung269.sofortkauf271
  cases Verwertung269.preis271 schaetzwert preis with
  | none => rfl
  | some w => cases w <;> rfl

end AustrianLawLean.EO.Durchfuehrung276
