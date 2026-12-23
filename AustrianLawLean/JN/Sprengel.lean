import AustrianLawLean.Grundlagen.Wertung

/-!
# Sprengel, Amtshandlungen und beauftragter Richter (§§ 32 bis 35 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 32 (`NOR12039776`), § 33 (`NOR12020810`), § 34 (`NOR12020811`), § 35 (`NOR12020812`).

§§ 34 und 35 gelten seit 1898, § 32 seit 1. Jänner 1998, § 33 seit 1. Mai 1983. Zu früheren Fassungen rechnet das Modul nicht.

Zitate:
* **§ 32 JN:**
  * § 32 Abs 1: „Jedes Gericht hat die zu seinem Wirkungskreis gehörenden Amtshandlungen innerhalb des ihm zugewiesenen Sprengels selbst vorzunehmen.“
  * § 32 Abs 2: „Jedoch dürfen, soweit im § 15 des Zustellgesetzes, BGBl. Nr. 200/1982, nicht anderes bestimmt ist, gerichtliche Amtshandlungen in Kasernen oder auf anderen militärisch genützten Liegenschaften nur nach vorgängiger Anzeige an den Kommandanten und unter Zuziehung eines von diesem beizugebenden Soldaten oder Bediensteten der Heeresverwaltung vorgenommen werden.“
  * § 32 Abs 3: „Zur Ausführung der gerichtlichen Verfügungen, die Personen betreffen, die Immunität genießen, ist die Vermittlung des Bundesministeriums für Auswärtige Angelegenheiten in Anspruch zu nehmen.“
  * § 32 Abs 4: „Das gilt auch, wenn gerichtliche Amtshandlungen gegen Personen, die der inländischen Gerichtsbarkeit unterliegen, in den Wohnungen von Personen vorzunehmen sind, die Immunität genießen.“
* **§ 33 JN:**
  * § 33 Satz 1: „Ein Gericht darf zur Vornahme der Amtshandlung die Grenzen seines Sprengels überschreiten, wenn Gefahr im Verzug ist, wenn eine Amtshandlung an der Grenze des Gerichtssprengels stattfinden soll oder wenn dies zur Sicherung der Unmittelbarkeit der Beweisaufnahme unter Bedachtnahme auf die Raschheit und die Sparsamkeit der Verfahrensführung geboten ist.“
  * § 33 Satz 2: „Das Gericht, in dessen Sprengel eine solche Amtshandlung vollzogen wird, ist hievon zu verständigen.“
* **§ 34 JN:**
  * § 34 Abs 1: „Die Vornahme gerichtlicher Handlungen durch den Präsidenten des Gerichtshofes oder durch den Vorsitzenden des Senates, welchem eine Rechtssache zur Verhandlung oder Entscheidung zugewiesen ist, oder die Übertragung gerichtlicher Handlungen an ein einzelnes Mitglied dieses Senates oder des zuständigen Gerichtshofes (beauftragter Richter) ist nur in den gesetzlich bestimmten und in den durch die Vorschriften über die innere Einrichtung und Geschäftsordnung der Gerichte bezeichneten Fällen zulässig.“
  * § 34 Abs 2: „Die Übertragung gerichtlicher Handlungen an ein Mitglied des Senates oder des zuständigen Gerichtshofes steht, wenn nicht durch die hierauf bezüglichen Vorschriften etwas anderes angeordnet oder insbesondere der Vorsitzende hiezu ermächtigt ist, nur dem zur Verhandlung und Entscheidung der Rechtssache berufenen Senate zu.“
* **§ 35 JN:**
  * § 35 Abs 1: „Richterliche Amtshandlungen, welche außerhalb einer mündlichen Verhandlung oder außerhalb einer Sitzung vorzunehmen sind, ohne dass die Bedingungen für ein deshalb an ein anderes Gericht zu stellendes Ersuchen vorhanden wären, sind im Verfahren vor Gerichtshöfen einem beauftragten Richter zu übertragen.“
  * § 35 Abs 2 Satz 1: „Beschlüsse eines beauftragten Richters können, sofern im Gesetze nichts anderes bestimmt ist, von dem Gerichte, welches den Auftrag ertheilt hat, auf Antrag oder von amtswegen abgeändert werden.“
  * § 35 Abs 2 Satz 2: „Vor der Entscheidung sind die zur Aufklärung des Sachverhaltes erforderlichen Erhebungen zu pflegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen ‚JN §32‘ (2 Treffer, alle gelesen), ‚JN §33‘ (4 Treffer, alle gelesen), ‚JN §34‘ und ‚JN §35‘ (je 0 Treffer unter dieser
Normbezeichnung), Justiz mit Text, 23. Dezember 2026. VwGH und VfGH: nicht abgefragt.
* § 33, OGH **RS0111132**: »Ob ein österreichisches Gericht die Staatsgrenzen überschreiten darf, ist nach völkerrechtlichen Regeln zu beurteilen.«
* Die übrigen Treffer betreffen Einzelfragen (Gefahr im Verzug beim mündlichen Testament, Wirkung gerichtlicher Entscheidungen
  außerhalb des Sprengels, ausländische Staaten als Personen mit Immunität) und ändern nichts am Modell.

## Annahmen

Gefahr im Verzug, die Grenzlage und die Gebotenheit für die Unmittelbarkeit sind Wertungen. Die Materialien sind nicht gelesen.

## Nicht modelliert

§ 15 des Zustellgesetzes, die Geschäftsordnung der Gerichte (Geo.) und die Überschreitung der Staatsgrenze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32 bis 35 JN, OGH RS0111132 | `jn33_ohne_grund_nicht`, `jn32_kaserne`, `jn34_uebertragung_durch_senat`

namespace AustrianLawLean.JN.Sprengel

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 32 Abs 1 und § 33 Satz 1: Darf das Gericht für eine Amtshandlung die Sprengelgrenze überschreiten? Die Staatsgrenze ist offen
    (RS0111132). Ohne einen der drei Gründe bleibt es beim Grundsatz des § 32 Abs 1.
    @key p32/abs1
    @key p33/t1/satz1 -/
def grenzueberschreitung (gefahrImVerzug handlungAnGrenze fuerUnmittelbarkeitGeboten : Wertung) (staatsgrenze : Bool) : Wertung :=
  if staatsgrenze then .offen else Wertung.oder gefahrImVerzug (Wertung.oder handlungAnGrenze fuerUnmittelbarkeitGeboten)

/-- § 33 Satz 2: Ist das Gericht eines anderen Sprengels zu verständigen?
    @key p33/t1/satz2 -/
def zuVerstaendigen (handelnderSprengel vollzugsSprengel : Nat) : Bool := handelnderSprengel != vollzugsSprengel

/-- § 32 Abs 2: Amtshandlung in einer Kaserne oder auf anderen militärisch genützten Liegenschaften; regelt § 15 ZustG etwas anderes,
    ist das offen.
    @key p32/abs2 -/
def militaerischeLiegenschaft (vorgaengigeAnzeige mitBeigegebenemSoldaten : Bool) (zustellgesetzRegeltAnders : Wertung) : Wertung :=
  match zustellgesetzRegeltAnders with
  | .nein => Wertung.ofBool (vorgaengigeAnzeige && mitBeigegebenemSoldaten)
  | _ => .offen

/-- § 32 Abs 3 und 4: Ist die Vermittlung des Außenministeriums in Anspruch zu nehmen? Bei Verfügungen gegen immune Personen, und bei
    Amtshandlungen gegen Personen der inländischen Gerichtsbarkeit in der Wohnung einer immunen Person.
    @key p32/abs3
    @key p32/abs4 -/
def vermittlungNoetig (betrifftImmunePerson inWohnungImmuner adressatUnterliegtGerichtsbarkeit : Bool) : Bool :=
  betrifftImmunePerson || (inWohnungImmuner && adressatUnterliegtGerichtsbarkeit)

/-- Wer eine gerichtliche Handlung vornimmt oder überträgt. -/
inductive Organ34 where
  | senat
  | vorsitzender
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Präsident, Vorsitzender oder beauftragter Richter nur in gesetzlich oder durch die Geschäftsordnung bezeichneten Fällen.
    @key p34/abs1 -/
def einzelhandlungZulaessig (gesetzlichBestimmt durchGeschaeftsordnungBezeichnet : Wertung) : Wertung :=
  Wertung.oder gesetzlichBestimmt durchGeschaeftsordnungBezeichnet

/-- § 34 Abs 2: Wer darf an ein Mitglied übertragen? Der Senat, soweit nichts anderes angeordnet ist; der Vorsitzende mit Ermächtigung.
    Eine andere Anordnung kann auch etwas anderes als eine Befugnis des Vorsitzenden enthalten, daher ist er dann offen.
    @key p34/abs2 -/
def uebertragungsbefugt (organ : Organ34) (vorsitzenderErmaechtigt andereAnordnung : Wertung) : Wertung :=
  match organ with
  | .senat => match andereAnordnung with
    | .nein => .ja
    | _ => .offen
  | .vorsitzender => Wertung.oder vorsitzenderErmaechtigt (Wertung.und andereAnordnung .offen)

/-- § 35 Abs 1: Im Verfahren vor Gerichtshöfen sind richterliche Amtshandlungen außerhalb von Verhandlung und Sitzung, für die kein
    Rechtshilfeersuchen nötig wäre, einem beauftragten Richter zu übertragen.
    @key p35/abs1 -/
def anBeauftragtenRichter (vorGerichtshof richterlich ausserhalbVerhandlungUndSitzung voraussetzungenFuerErsuchen : Bool) : Bool :=
  vorGerichtshof && richterlich && ausserhalbVerhandlungUndSitzung && !voraussetzungenFuerErsuchen

/-- § 35 Abs 2 Satz 1: Das beauftragende Gericht kann Beschlüsse des beauftragten Richters auf Antrag oder von Amts wegen abändern,
    sofern das Gesetz nichts anderes bestimmt.
    @key p35/abs2/satz1 -/
def abaenderbar (gesetzBestimmtAnderes : Wertung) : Wertung := gesetzBestimmtAnderes.nicht

/-- § 35 Abs 2 Satz 2: Vor der Entscheidung sind die nötigen Erhebungen zu pflegen.
    @key p35/abs2/satz2 -/
def entscheidungsreif (aufklaerungErforderlich erhebungenGepflogen : Bool) : Bool := !aufklaerungErforderlich || erhebungenGepflogen

/-! ## Sätze -/

/-- Ohne Gefahr, Grenzlage oder Unmittelbarkeit bleibt das Gericht in seinem Sprengel; ein Grund genügt. -/
theorem jn33_ohne_grund_nicht :
    grenzueberschreitung .nein .nein .nein false = .nein ∧ grenzueberschreitung .ja .nein .nein false = .ja ∧
      grenzueberschreitung .nein .ja .nein false = .ja ∧ grenzueberschreitung .nein .nein .ja false = .ja ∧
      grenzueberschreitung .ja .ja .ja true = .offen ∧ grenzueberschreitung .nein .offen .nein false = .offen := by decide

/-- Verständigt wird nur das Gericht eines fremden Sprengels. -/
theorem jn33_verstaendigung : zuVerstaendigen 3 4 = true ∧ zuVerstaendigen 3 3 = false := by decide

/-- In der Kaserne braucht es Anzeige und beigegebenen Soldaten; regelt das Zustellgesetz anderes, ist es offen. -/
theorem jn32_kaserne :
    militaerischeLiegenschaft true true .nein = .ja ∧ militaerischeLiegenschaft false true .nein = .nein ∧
      militaerischeLiegenschaft true false .nein = .nein ∧ militaerischeLiegenschaft false false .ja = .offen ∧
      militaerischeLiegenschaft true true .offen = .offen := by decide

/-- Das Außenministerium ist bei immunen Personen und in ihren Wohnungen einzuschalten. -/
theorem jn32_immunitaet :
    vermittlungNoetig true false false = true ∧ vermittlungNoetig false true true = true ∧
      vermittlungNoetig false true false = false ∧ vermittlungNoetig false false true = false := by decide

/-- Einzelhandlungen brauchen eine Grundlage; übertragen darf grundsätzlich nur der Senat. -/
theorem jn34_uebertragung_durch_senat :
    einzelhandlungZulaessig .nein .nein = .nein ∧ einzelhandlungZulaessig .ja .nein = .ja ∧
      einzelhandlungZulaessig .nein .ja = .ja ∧ uebertragungsbefugt .senat .nein .nein = .ja ∧
      uebertragungsbefugt .senat .nein .ja = .offen ∧ uebertragungsbefugt .vorsitzender .nein .nein = .nein ∧
      uebertragungsbefugt .vorsitzender .ja .nein = .ja ∧ uebertragungsbefugt .vorsitzender .nein .ja = .offen := by decide

/-- Der beauftragte Richter kommt nur beim Gerichtshof und ohne Rechtshilfebedarf zum Zug. -/
theorem jn35_beauftragter :
    anBeauftragtenRichter true true true false = true ∧ anBeauftragtenRichter false true true false = false ∧
      anBeauftragtenRichter true false true false = false ∧ anBeauftragtenRichter true true false false = false ∧
      anBeauftragtenRichter true true true true = false := by decide

/-- Abgeändert wird nur ohne andere Bestimmung; vor der Entscheidung fehlende Erhebungen hindern. -/
theorem jn35_abaenderung (g : Wertung) :
    abaenderbar g = g.nicht ∧ abaenderbar .nein = .ja ∧ abaenderbar .ja = .nein ∧
      entscheidungsreif true false = false ∧ entscheidungsreif true true = true ∧ entscheidungsreif false false = true := by
  cases g <;> decide

end AustrianLawLean.JN.Sprengel
