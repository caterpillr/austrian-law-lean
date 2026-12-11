import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Volksgruppengesetz: Volksgruppen, Beiräte und Förderung (§§ 1, 2, 4, 9, 9a; alte und neue Fassung ab 30. 7. 2026)

**Karte „Grundrechte“:** Grundrecht: Schutz, Bestand und Bekenntnisfreiheit der autochthonen Volksgruppen (§ 1), Volksgruppenbeiräte (§§ 2, 4) und Förderung (§§ 9, 9a). Schablone: kein Gleichheitsprüfschema; **Anspruch oder Zuordnung mit Wertungen**
(wie `StVStGermain.Volksschule`); die Gleichheit nach Rasse, Sprache und Religion liegt in `StVStGermain.Gleichheit` (Schablone `StGG.Grundrechte.gleichheit_pruefe`). Der Rechtsrang des Staatsvertrags von St. Germain steht in
`StVStGermain.Grundsaetze`, der von Art 7 StV Wien in `StVWien.Minderheitenrechte`.

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (neue Fassung, BGBl. I Nr. 71/2026 vom 29. 7. 2026) und Fassung vom 29. 7. 2026 (alte Fassung), CC BY 4.0. Volksgruppengesetz, BGBl. Nr. 396/1976 (Gesetzesnummer 10000602, RIS-Abkürzung `VoGrG`):
§ 1 neu `NOR40279990` (alt `NOR12008764`), § 2 neu `NOR40279991` (alt `NOR40129752`), § 4 neu `NOR40279992` (alt `NOR40150416`), § 9 neu `NOR40279993` (alt `NOR12008772`), § 9a (neu) `NOR40279996`, § 24 `NOR40279994` (Inkrafttreten).
**Stichtag:** Nach § 24 Abs 10 und 11 treten § 1 Abs 1 (Verfassungsbestimmung), § 1 Abs 2 und 2a, § 2, § 4 Abs 4 und § 9a „in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2026 […] mit Ablauf des Tages der Kundmachung in Kraft“; § 9 Abs 7 tritt gleichzeitig außer Kraft.
Die Kundmachung geschah am 29. 7. 2026 (RIS-Änderungsliste: „BGBl. I Nr. 71/2026, 29. 7. 2026, Änderung des Volksgruppengesetzes und des Gerichtsorganisationsgesetzes“); die neue Fassung gilt also **ab 30. 7. 2026** (`fassung`).

* **§ 1 alt:** „(1) Die Volksgruppen in Österreich und ihre Angehörigen genießen den Schutz der Gesetze; die Erhaltung der Volksgruppen und die Sicherung ihres Bestandes sind gewährleistet. Ihre Sprache und ihr Volkstum sind zu achten. (2) Volksgruppen im Sinne dieses Bundesgesetzes sind die in Teilen des Bundesgebietes wohnhaften und beheimateten Gruppen österreichischer Staatsbürger mit nichtdeutscher Muttersprache und eigenem Volkstum. (3) Das Bekenntnis zu einer Volksgruppe ist frei. Keinem Volksgruppenangehörigen darf durch die Ausübung oder Nichtausübung der ihm als solchem zustehenden Rechte ein Nachteil erwachsen. Keine Person ist verpflichtet, ihre Zugehörigkeit zu einer Volksgruppe nachzuweisen.“
* **§ 1 neu:** „(1) (Verfassungsbestimmung) Autochthone Volksgruppen im Sinne dieses Bundesgesetzes sind die kroatische Volksgruppe, die slowenische Volksgruppe, die ungarische Volksgruppe, die tschechische Volksgruppe, die slowakische Volksgruppe und die Volksgruppe der Roma. (2) Die österreichischen Volksgruppen gemäß Abs. 1 sind die in Teilen des Bundesgebietes wohnhaften und beheimateten Gruppen österreichischer Staatsbürger mit nichtdeutscher Muttersprache und eigener Kultur. Diese sowie ihre Angehörigen genießen den Schutz der Gesetze und die Erhaltung und die Sicherung ihres Bestandes sind gewährleistet. (2a) Die Republik bekennt sich zu ihrer gewachsenen sprachlichen und kulturellen Vielfalt, die in den autochthonen Volksgruppen gemäß Abs. 1 zum Ausdruck kommt. Sprache und Kultur, Bestand und Erhaltung dieser Volksgruppen sind zu achten, zu sichern und zu fördern. (3) Das Bekenntnis zu einer Volksgruppe ist frei. Keinem Volksgruppenangehörigen darf durch die Ausübung oder Nichtausübung der ihm als solchem zustehenden Rechte ein Nachteil erwachsen. Keine Person ist verpflichtet, ihre Zugehörigkeit zu einer Volksgruppe nachzuweisen.“
* **§ 2 alt:** „Die Volksgruppen, für die ein Volksgruppenbeirat eingerichtet wird, sowie die Zahl der ihm angehörenden Mitglieder sind durch Verordnung der Bundesregierung im Einvernehmen mit dem Hauptausschuss des Nationalrates nach Anhörung der in Betracht kommenden Landesregierung festzulegen.“
  **§ 2 neu:** „Die Bundesregierung hat im Einvernehmen mit dem Hauptausschuss des Nationalrates nach Anhörung der in Betracht kommenden Landesregierung durch Verordnung die Zahl der Mitglieder der Volksgruppenbeiräte für die Volksgruppen gemäß § 1 Abs. 1 festzusetzen.“
* **§ 4 (Auszug, gleichlautend außer Abs 4):** „(1) Die Mitglieder der Volksgruppenbeiräte werden von der Bundesregierung nach vorheriger Anhörung der in Betracht kommenden Landesregierungen für die Dauer von vier Jahren bestellt. […] (3) Der Volksgruppenbeirat ist so zusammenzusetzen, daß die Hälfte der Mitglieder dem Personenkreis nach Abs. 2 Z 2 angehört. […] (5) Jede im Hauptausschuß des Nationalrates vertretene Partei hat das Recht, einen Vertreter in die Volksgruppenbeiräte zu entsenden. Dieser nimmt an den Beratungen, nicht jedoch an den Abstimmungen teil.“
  Abs 4 alt: „[…] die Mitglieder haben Anspruch auf Ersatz der Reisekosten, der Bundesbeamten der Reisegebührenstufe 5 gebührt, und auf ein angemessenes Sitzungsgeld […]“; Abs 4 neu: „[…] Anspruch auf Ersatz der Reisekosten gemäß Reisegebührenvorschrift 1955, BGBl. Nr. 133/1955, in der jeweils geltenden Fassung, und auf ein angemessenes Sitzungsgeld […]“.
* **§ 9 (Auszug, alt und neu gleichlautend in Abs 1 bis 6):** „(2) Leistungen gemäß Abs. 1 Z 1 sind Vereinen, Stiftungen und Fonds, die ihrem Zweck nach der Erhaltung und Sicherung einer Volksgruppe, ihres besonderen Volkstums sowie ihrer Eigenschaften und Rechte dienen (Volksgruppenorganisationen), für bestimmte Vorhaben zu gewähren, die geeignet sind, zur Verwirklichung dieser Zwecke beizutragen. (3) Den Volksgruppenorganisationen sind hinsichtlich der Anwendung des Abs. 2 Kirchen und Religionsgemeinschaften sowie deren Einrichtungen gleichzuhalten. (4) Leistungen gemäß Abs. 1 können Volksgruppenorganisationen auch zur Erfüllung ihrer Aufgaben gewährt werden. (5) Leistungen gemäß Abs. 1 können auch Gebietskörperschaften für Maßnahmen gewährt werden, die zur Durchführung der Abschnitte IV und V notwendig sind und die Leistungskraft der betreffenden Gebietskörperschaft übersteigen.“
  Abs 7 alt: „Die Bundesregierung hat dem Nationalrat jährlich über die auf Grund dieses Abschnittes getroffenen Maßnahmen zu berichten.“ Neu: Abs 7 aufgehoben; **§ 9a neu** (`NOR40279996`): „(1) Die Bundesregierung hat dem Nationalrat jährlich einen Bericht über die Lage der Volksgruppen in Österreich und die auf Grund dieses Abschnittes getroffenen Maßnahmen (Volksgruppenbericht) zu erstatten. […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Volksgruppengesetz im Allgemeinen: `ris.py judikatur "VolksgruppenG §13" --gericht Vfgh` (3 Treffer) und `"VolksgruppenG §12"` (6 Treffer), siehe `VoGrG.Amtssprache` und `VoGrG.Topographie`. Zu den hier modellierten Normen (§§ 1, 2, 4, 9, 9a) ist **keine** Entscheidung gelesen:
Insbesondere zur neuen Fassung ab 30. 7. 2026 gibt es keine gelesene Rechtsprechung. **VfGH B1085/07** (12. 6. 2008) nennt in anderem Zusammenhang „heute Minderheiten und deren Rechte“ (zu Art 19 StGG, siehe `StGG.Volksstaemme`); für den Volksgruppenbegriff des § 1 trägt das nichts.

## Modell

* **`fassung`:** vor dem 30. 7. 2026 alte, ab dem 30. 7. 2026 neue Fassung. Grenze beidseitig (`fassung_grenze`).
* **`istVolksgruppe`:** Nach der **neuen** Fassung nennt § 1 Abs 1 sechs autochthone Volksgruppen (`ja`). Eine siebte Gruppe ist `nein`, wenn sie die Merkmale des Abs 2 verfehlt, sonst `offen`: ob der Katalog abschließend ist („sind die …“), ist nicht gelesen. Nach der **alten** Fassung gibt es keinen Katalog: Es entscheidet allein das Merkmal des Abs 2 (Wertung `merkmale`).
* **`nachweispflicht`:** „Keine Person ist verpflichtet, ihre Zugehörigkeit zu einer Volksgruppe nachzuweisen“ (§ 1 Abs 3, beide Fassungen gleichlautend): `nein`.
* **`beiratZahlFestzusetzen`:** Nach der neuen Fassung ist die Zahl der Mitglieder „für die Volksgruppen gemäß § 1 Abs 1“ festzusetzen (`ja` für die sechs); nach der alten Fassung bestimmt die Verordnung, für welche Volksgruppen ein Beirat eingerichtet wird (`offen`, die Verordnung ist nicht gelesen).
* **`amtsdauerJahre`, `haelfteErfuellt`, `reisekostenMassstab`, `parteivertreter`:** § 4 (vier Jahre; Hälfte der Mitglieder aus Abs 2 Z 2; Reisekosten alt nach Reisegebührenstufe 5, neu nach RGV 1955; Vertreter der Parteien nur beratend).
* **`pruefeFoerderung`:** § 9 Abs 2 bis 5. Der Wortlaut „**sind … zu gewähren**“ (Abs 2, 3) gegenüber „**können … gewährt werden**“ (Abs 4, 5) bleibt im Ergebnis sichtbar (`zuGewaehren`, `gewaehrungMoeglich`). Ob daraus ein einklagbarer Anspruch im Einzelfall folgt, ist **nicht** gelesen und wird nicht behauptet.
* **`berichtsnorm`:** Alt: § 9 Abs 7; neu: § 9a (Volksgruppenbericht, Stellungnahmen der Beiräte unverändert zu veröffentlichen).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Ob die Merkmale des § 1 Abs 2 vorliegen, ob eine Hälfte bei ungerader Mitgliederzahl erreicht ist, ob ein Vorhaben „geeignet“ ist und ob Maßnahmen „notwendig“ sind und die Leistungskraft übersteigen, sind Wertungen (`Wertung`, Voreinstellung höchstens `offen`).
`offen` heißt nie „Volksgruppe“, nie „Förderung zu gewähren“ und nie „Hälfte erfüllt“.

## Befunde

* **Katalog erst ab 30. 7. 2026 (`roma_nach_fassung`):** Die Roma sind nach der neuen Fassung ausdrücklich genannt; nach der alten Fassung hing die Eigenschaft allein an Abs 2 (gelesen ist § 1 alt; eine frühere Anerkennung durch Verordnung nach § 2 alt ist nicht gelesen).
* **Hälfte bei ungerader Zahl (`haelfte_ungerade_offen`):** „Die Hälfte der Mitglieder“ ist bei ungerader Mitgliederzahl nicht ganzzahlig; wie der Gesetzeswortlaut dann zu lesen ist (aufrunden, abrunden, nur gerade Zahlen), ist nicht gelesen: `offen`, nie `ja`.
* **Wortlaut „zu gewähren“ ist kein Anspruch (`zuGewaehren_nicht_anspruch`):** Das Modell hat keinen Ausgang „Anspruch besteht“.

## Spannungen

Keine. Die Neufassung 2026 ersetzt die alte; eine Rechtsprechung dazu gibt es (gelesen) nicht (AGENTS.md 4.8).

## Nicht modelliert

* Die Volksgruppenverordnungen nach § 2 alt (welche Beiräte bestehen) und die Anerkennung der Roma, tschechischen und slowakischen Volksgruppe vor 2026 (nicht gelesen).
* §§ 3, 5 bis 8, 10, 11 (Beiratsverfahren, Förderungsziele, Fonds), §§ 18 bis 23 (Strafbestimmungen, Schlussbestimmungen): nicht modelliert. § 8 (Zielsetzungen) und § 9 Abs 1 Z 2 und 3 nur als Verweis.
* Die Rechtsfolgen von § 1 Abs 2 und 2a (Staatszielbestimmung, „Bekenntnis zur Vielfalt“) und ihre Justiziabilität: nicht gelesen.
* EGMR, Unionsrecht und Materialien (nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VoGrG.Volksgruppen

open Grundlagen
open Grundlagen.Wertung

/-- Die zwei Fassungen: vor und ab 30. 7. 2026 (BGBl. I Nr. 71/2026). -/
inductive Fassung where
  | alt
  | neu
  deriving DecidableEq, Repr

/-- Die Fassung am Stichtag: Die Kundmachung von BGBl. I Nr. 71/2026 war am 29. 7. 2026, die neuen Bestimmungen gelten „mit Ablauf des Tages der Kundmachung“, also ab 30. 7. 2026. -/
def fassung (d : Datum) : Fassung :=
  if Datum.lt d ⟨2026, 7, 30⟩ = true then .alt else .neu

/-- Grenze beidseitig: 29. 7. 2026 alt, 30. 7. 2026 neu; 11. 12. 2026 neu; 1. 1. 2020 alt. -/
theorem fassung_grenze :
    fassung ⟨2026, 7, 29⟩ = .alt ∧ fassung ⟨2026, 7, 30⟩ = .neu ∧ fassung ⟨2026, 12, 11⟩ = .neu ∧ fassung ⟨2020, 1, 1⟩ = .alt := by
  decide

/-- Die Volksgruppen nach § 1 Abs 1 neu; `andere` ist jede sonstige Gruppe. -/
inductive Volksgruppe where
  | kroatisch
  | slowenisch
  | ungarisch
  | tschechisch
  | slowakisch
  | roma
  | andere
  deriving DecidableEq, Repr

/-- Ist die Gruppe im Katalog des § 1 Abs 1 neu genannt? -/
def Volksgruppe.imKatalog : Volksgruppe → Bool
  | .andere => false
  | _ => true

/-- **§ 1:** Ist die Gruppe eine Volksgruppe im Sinn des Gesetzes? Neu: Katalog (sechs Gruppen: `ja`); eine andere Gruppe: `nein`, wenn die Merkmale des Abs 2 fehlen, sonst `offen` (ob der Katalog abschließend ist, ist nicht gelesen).
    Alt: kein Katalog; es entscheidet `merkmale` (Abs 2: in Teilen des Bundesgebietes wohnhaft und beheimatet, österreichische Staatsbürger, nichtdeutsche Muttersprache, eigenes Volkstum). -/
def istVolksgruppe (f : Fassung) (v : Volksgruppe) (merkmale : Wertung) : Wertung :=
  match f with
  | .alt => merkmale
  | .neu => if v.imKatalog = true then .ja else (match merkmale with | .nein => .nein | _ => .offen)

/-- **Katalog erst ab 30. 7. 2026:** Die Roma sind nach der neuen Fassung `ja`; nach der alten Fassung hängt es am Merkmal (hier offen: `offen`). -/
theorem roma_nach_fassung :
    istVolksgruppe .neu .roma .offen = .ja ∧ istVolksgruppe .alt .roma .offen = .offen ∧ istVolksgruppe .alt .roma .ja = .ja := by
  decide

theorem volksgruppe_alle_ausgaenge :
    istVolksgruppe .neu .kroatisch .nein = .ja ∧ istVolksgruppe .neu .andere .nein = .nein ∧
    istVolksgruppe .neu .andere .offen = .offen ∧ istVolksgruppe .alt .andere .nein = .nein := by
  decide

/-- **Eine siebte Gruppe ist nach der neuen Fassung nie `ja`:** Außerhalb des Katalogs ist das Ergebnis höchstens `offen`. -/
theorem andere_neu_nie_ja (m : Wertung) : istVolksgruppe .neu .andere m ≠ .ja := by
  cases m <;> decide

/-- **§ 1 Abs 3 (beide Fassungen gleichlautend):** Besteht eine Pflicht, die Zugehörigkeit zu einer Volksgruppe nachzuweisen? `nein`. -/
def nachweispflicht (_ : Fassung) : Wertung := .nein

theorem nachweispflicht_nein (f : Fassung) : nachweispflicht f = .nein := rfl

/-- **§ 2:** Ist die Zahl der Beiratsmitglieder für die Volksgruppe durch Verordnung festzusetzen? Neu: für die Volksgruppen nach § 1 Abs 1 `ja`; für eine andere Gruppe `offen` (nicht gelesen). Alt: bestimmt die Verordnung, für welche Volksgruppen ein Beirat besteht (Verordnung nicht gelesen): `offen`. -/
def beiratZahlFestzusetzen (f : Fassung) (v : Volksgruppe) : Wertung :=
  match f with
  | .alt => .offen
  | .neu => if v.imKatalog = true then .ja else .offen

theorem beirat_zahl_beispiele :
    beiratZahlFestzusetzen .neu .roma = .ja ∧ beiratZahlFestzusetzen .alt .roma = .offen ∧ beiratZahlFestzusetzen .neu .andere = .offen := by
  decide

/-- § 4 Abs 1: Die Mitglieder werden für die Dauer von vier Jahren bestellt (Wortlaut; hier ohne Rücksicht auf die Fassung, § 4 Abs 1 lautet in beiden gleich). -/
def amtsdauerJahre : Nat := 4

/-- **§ 4 Abs 3:** „Die Hälfte der Mitglieder“ gehört dem Personenkreis nach Abs 2 Z 2 an. `ja`, wenn genau die Hälfte; bei ungerader Gesamtzahl ist die Hälfte nicht ganzzahlig und das Ergebnis `offen`. Sonst `nein`. -/
def haelfteErfuellt (gesamt ausVereinigungen : Nat) : Wertung :=
  if 2 * ausVereinigungen = gesamt then .ja
  else if gesamt % 2 = 1 then .offen
  else .nein

theorem haelfte_beispiele :
    haelfteErfuellt 10 5 = .ja ∧ haelfteErfuellt 10 4 = .nein ∧ haelfteErfuellt 10 6 = .nein ∧ haelfteErfuellt 0 0 = .ja := by
  decide

/-- **Bei ungerader Mitgliederzahl ist die Hälfte nie `ja`:** Es bleibt `offen` (Auslegung nicht gelesen). -/
theorem haelfte_ungerade_offen (gesamt z : Nat) (h : gesamt % 2 = 1) : haelfteErfuellt gesamt z ≠ .ja := by
  unfold haelfteErfuellt
  by_cases h2 : 2 * z = gesamt
  · omega
  · simp [h2, h]

/-- Der Maßstab für den Reisekostenersatz der Beiratsmitglieder (§ 4 Abs 4). -/
inductive Reisekostenmassstab where
  /-- Alt: „Reisekosten, der Bundesbeamten der Reisegebührenstufe 5 gebührt“. -/
  | reisegebuehrenstufe5
  /-- Neu: „Reisegebührenvorschrift 1955, BGBl. Nr. 133/1955, in der jeweils geltenden Fassung“. -/
  | rgv1955
  deriving DecidableEq, Repr

def reisekostenMassstab : Fassung → Reisekostenmassstab
  | .alt => .reisegebuehrenstufe5
  | .neu => .rgv1955

theorem reisekosten_nach_fassung :
    reisekostenMassstab (fassung ⟨2026, 7, 29⟩) = .reisegebuehrenstufe5 ∧ reisekostenMassstab (fassung ⟨2026, 7, 30⟩) = .rgv1955 := by
  decide

/-- Teilnahme eines Parteienvertreters am Beirat (§ 4 Abs 5): nur an den Beratungen, nicht an den Abstimmungen. -/
inductive Teilnahme where
  | beratungUndAbstimmung
  | nurBeratung
  deriving DecidableEq, Repr

def parteivertreter : Teilnahme := .nurBeratung

theorem parteivertreter_ohne_stimme : parteivertreter ≠ .beratungUndAbstimmung := by decide

/-- Wer eine Leistung nach § 9 erhalten kann. -/
inductive Empfaenger where
  /-- Verein, Stiftung oder Fonds, dessen Zweck die Erhaltung und Sicherung einer Volksgruppe ist (Volksgruppenorganisation, § 9 Abs 2). -/
  | volksgruppenorganisation
  /-- Kirche oder Religionsgemeinschaft samt Einrichtungen (gleichgehalten, § 9 Abs 3). -/
  | kircheOderReligionsgemeinschaft
  | gebietskoerperschaft
  | andere
  deriving DecidableEq, Repr

/-- Wofür die Leistung gewährt wird. -/
inductive Foerderzweck where
  /-- Ein bestimmtes Vorhaben, das geeignet ist, zur Verwirklichung der Zwecke beizutragen (Abs 2). -/
  | bestimmtesVorhaben
  /-- Zur Erfüllung der Aufgaben der Organisation (Abs 4). -/
  | aufgabenErfuellung
  /-- Maßnahmen, die zur Durchführung der Abschnitte IV und V notwendig sind und die Leistungskraft übersteigen (Abs 5). -/
  | massnahmeAbschnittIVundV
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Förderung nach § 9. -/
inductive Foerderergebnis where
  /-- Der Empfänger oder Zweck passt zu keiner der Regeln des § 9 Abs 2 bis 5. Kein Verbot. -/
  | nichtErfasst
  /-- Nach dem Wortlaut „zu gewähren“ (Abs 2, 3). Kein Anspruch im Einzelfall behauptet. -/
  | zuGewaehren
  /-- Nach dem Wortlaut „können … gewährt werden“ (Abs 4, 5): Ermessen. -/
  | gewaehrungMoeglich
  | offen
  deriving DecidableEq, Repr

/-- **§ 9 Abs 2 bis 5:** `voraussetzung` ist die Wertung der Voraussetzung des Zwecks (Vorhaben geeignet; Maßnahme notwendig und über der Leistungskraft; bei Aufgabenerfüllung ohne Bedeutung). -/
def pruefeFoerderung (e : Empfaenger) (z : Foerderzweck) (voraussetzung : Wertung) : Foerderergebnis :=
  match e, z with
  | .volksgruppenorganisation, .bestimmtesVorhaben => match voraussetzung with
    | .ja => .zuGewaehren
    | .nein => .nichtErfasst
    | .offen => .offen
  | .kircheOderReligionsgemeinschaft, .bestimmtesVorhaben => match voraussetzung with
    | .ja => .zuGewaehren
    | .nein => .nichtErfasst
    | .offen => .offen
  | .volksgruppenorganisation, .aufgabenErfuellung => .gewaehrungMoeglich
  | .gebietskoerperschaft, .massnahmeAbschnittIVundV => match voraussetzung with
    | .ja => .gewaehrungMoeglich
    | .nein => .nichtErfasst
    | .offen => .offen
  | _, _ => .nichtErfasst

theorem foerderung_alle_ausgaenge :
    pruefeFoerderung .volksgruppenorganisation .bestimmtesVorhaben .ja = .zuGewaehren ∧
    pruefeFoerderung .kircheOderReligionsgemeinschaft .bestimmtesVorhaben .ja = .zuGewaehren ∧
    pruefeFoerderung .volksgruppenorganisation .aufgabenErfuellung .offen = .gewaehrungMoeglich ∧
    pruefeFoerderung .gebietskoerperschaft .massnahmeAbschnittIVundV .ja = .gewaehrungMoeglich ∧
    pruefeFoerderung .andere .bestimmtesVorhaben .ja = .nichtErfasst ∧
    pruefeFoerderung .volksgruppenorganisation .bestimmtesVorhaben .offen = .offen := by
  decide

/-- **Wortlaut „zu gewähren“ ist kein Anspruch:** Das Ergebnis `zuGewaehren` heißt nur, dass der Wortlaut so lautet; es gibt keinen Ausgang „Anspruch besteht“. Eine offene Voraussetzung ergibt nie `zuGewaehren`. -/
theorem zuGewaehren_nicht_anspruch (e : Empfaenger) (z : Foerderzweck) : pruefeFoerderung e z .offen ≠ .zuGewaehren := by
  cases e <;> cases z <;> decide

/-- Die Bestimmung über den jährlichen Bericht an den Nationalrat. -/
inductive Berichtsnorm where
  /-- Alt: § 9 Abs 7. -/
  | paragraph9Abs7
  /-- Neu: § 9a (Volksgruppenbericht). -/
  | paragraph9a
  deriving DecidableEq, Repr

def berichtsnorm : Fassung → Berichtsnorm
  | .alt => .paragraph9Abs7
  | .neu => .paragraph9a

theorem berichtsnorm_nach_stichtag :
    berichtsnorm (fassung ⟨2026, 7, 29⟩) = .paragraph9Abs7 ∧ berichtsnorm (fassung ⟨2026, 7, 30⟩) = .paragraph9a := by
  decide

end AustrianLawLean.VoGrG.Volksgruppen
