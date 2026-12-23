import AustrianLawLean.JGG.Vollzug

/-!
# Jugendstrafverfahren: Abwesenheit, Information und Verständigungen (§§ 30, 31, 31a, 32, 32a, 33 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 30 (`NOR40221715`), § 31 (`NOR12040890`), § 31a (`NOR40221682`), § 32 (`NOR40254236`), § 32a (`NOR40221683`), § 33 (`NOR40281176`).

Frühere Fassungen zum Vergleich: § 33 (`NOR40250212`, bis 24. Juli 2025; `NOR40093028`, bis 31. Dezember 2015).

Zitate:
* **§ 30 JGG 1988** (`NOR40221715`):
  * § 30 Satz 1: „Die mit Jugendstrafsachen zu betrauenden Richter und Staatsanwälte in allen Instanzen sowie Bezirksanwälte haben über das erforderliche pädagogische Verständnis zu verfügen und entsprechende Kenntnisse auf den Gebieten der Sozialarbeit, Psychologie, Psychiatrie und Kriminologie aufzuweisen.“
  * § 30 Satz 2: „Die Bundesministerin für Justiz hat sicherzustellen, dass eine diesen Kriterien entsprechende Fortbildung angeboten wird.“
* **§ 31 JGG 1988** (`NOR12040890`):
  * § 31: „Soweit sich aus den Bestimmungen dieses Bundesgesetzes nichts anderes ergibt, gelten für Jugendstrafsachen die allgemeinen Vorschriften für das Strafverfahren.“
* **§ 31a JGG 1988** (`NOR40221682`):
  * § 31a: „Jugendstrafsachen sind mit besonderer Beschleunigung zu führen.“
* **§ 32 JGG 1988** (`NOR40254236`):
  * § 32 Abs 1 Satz 1: „Die Bestimmungen über das Abwesenheitsverfahren sind bei jugendlichen Angeklagten bei sonstiger Nichtigkeit nicht anzuwenden.“
  * § 32 Abs 1 Satz 2: „Ist der Angeklagte zur Hauptverhandlung nicht erschienen, so ist diese zu vertagen und gegebenenfalls die Vorführung des Angeklagten anzuordnen.“
  * § 32 Abs 1 Satz 3: „Ist der Angeklagte jedoch flüchtig oder unbekannten Aufenthalts, so ist gemäß § 197 Abs. 1 StPO vorzugehen.“
  * § 32 Abs 2: „Ein Protokollsvermerk (§§ 271 Abs. 1a, 271a Abs. 3 StPO) ist im Falle eines Schuldspruchs unter Vorbehalt der Strafe nicht zulässig.“
  * § 32 Abs 3: „Die Kriminalpolizei hat der Staatsanwaltschaft auch zu berichten (§ 100 StPO), wenn ein Unmündiger im Verdacht steht, eine strafbare Handlung begangen zu haben.“
  * § 32 Abs 4: „Die Bestimmungen über das Mandatsverfahren (§ 491 StPO) sind bei jugendlichen Angeklagten nicht anzuwenden.“
  * § 32 Abs 5 Satz 1: „Die §§ 429 bis 434g StPO gelten mit der Maßgabe, dass“
  * § 32 Abs 5 Z 1: „an Stelle eines psychiatrischen Gutachtens ein Gutachten eines kinder- und jugendpsychiatrischen Sachverständigen, vorzugsweise eines solchen, der auch für das Fachgebiet psychiatrische Kriminalprognostik eingetragen ist, einzuholen ist (§ 430 Abs. 1 Z 2 StPO);“
  * § 32 Abs 5 Z 2: „der Hauptverhandlung an Stelle eines Sachverständigen für Psychiatrie ein Sachverständiger für Kinder- und Jugendpsychiatrie, vorzugsweise ein solcher, der auch für das Fachgebiet psychiatrische Kriminalprognostik eingetragen ist, beizuziehen ist (§ 434d Abs. 2 StPO).“
  * § 32 Abs 5 Schlussteil: „Steht ein Sachverständiger der Kinder- und Jugendpsychiatrie nicht oder nicht rechtzeitig zur Verfügung, so kann ein Sachverständiger der klinischen Psychologie des Kindes- und Jugendalters bestellt werden.“
* **§ 32a JGG 1988** (`NOR40221683`):
  * § 32a Abs 1 Satz 1: „Jeder jugendliche Beschuldigte ist durch die Kriminalpolizei oder die Staatsanwaltschaft nach § 49 StPO und darüber hinaus über folgende Rechte zu informieren:“
  * § 32a Abs 1 Z 1: „das Recht auf Benachrichtigung des gesetzlichen Vertreters und auf Begleitung durch den gesetzlichen Vertreter zu gerichtlichen Verhandlungen (§ 38),“
  * § 32a Abs 1 Z 2: „das Recht auf notwendige Verteidigung und auf Verfahrenshilfe (§ 39),“
  * § 32a Abs 1 Z 3: „das Recht auf möglichen Ausschluss der Öffentlichkeit in der Hauptverhandlung (§ 42) sowie auf Beschränkungen der Verbreitung von Ton- und Bildaufnahmen;“
  * § 32a Abs 1 Z 4: „das Recht auf obligatorische Durchführung von Jugenderhebungen (§§ 43, 48 Z 1),“
  * § 32a Abs 1 Z 5: „das Recht auf medizinische Untersuchung (§ 37a Abs. 2),“
  * § 32a Abs 1 Z 6: „das Recht auf Begrenzung des Freiheitsentzugs und auf Anwendung gelinderer Mittel (§§ 35, 35a, § 173 Abs. 5 StPO),“
  * § 32a Abs 1 Z 7: „das Recht auf Anwesenheit in der Hauptverhandlung (§ 32 Abs. 1),“
  * § 32a Abs 1 Z 8: „das Recht auf besondere Behandlung in Haft (§§ 36, 58).“
  * § 32a Abs 2: „Die Informationen nach Abs. 1 Z 1 bis 3 sind zu erteilen, sobald der Jugendliche in Kenntnis gesetzt wird, dass gegen ihn ein Strafverfahren geführt wird (§ 50 Abs. 1 StPO), jene nach Abs. 1 Z 4 bis 8, soweit und sobald deren Ausübung in Betracht kommt (§ 171 Abs. 4 StPO).“
  * § 32a Abs 3: „Gerichte haben ab der ersten Amtshandlung zu prüfen, ob die Informationen nach Abs. 1 tatsächlich erteilt wurden und gegebenenfalls Ergänzungen vorzunehmen.“
* **§ 33 JGG 1988** (`NOR40281176`):
  * § 33 Abs 1: „Die Staatsanwaltschaft hat den Kinder- und Jugendhilfeträger und das Pflegschaftsgericht von der Einleitung eines Strafverfahrens gegen einen Jugendlichen zu verständigen.“
  * § 33 Abs 2 Satz 1: „Von der Beendigung des Strafverfahrens gegen einen Jugendlichen oder einen Unmündigen hat den Kinder- und Jugendhilfeträger und das Pflegschaftsgericht im Fall der Einstellung oder des Rücktritts von der Verfolgung (§§ 194 und 208 Abs. 4 StPO) die Staatsanwaltschaft, in den übrigen Fällen das Gericht zu verständigen.“
  * § 33 Abs 2 Satz 2: „In allen Fällen sind dem Pflegschaftsgericht jene Daten, die zur Prüfung, ob Verfügungen der Pflegschaftsgerichte oder der Kinder- und Jugendhilfeträger erforderlich sind, nach Maßgabe des § 76 Abs. 4 StPO zu übermitteln oder es ist dem Pflegschaftsgericht in diese Daten Einsicht zu gewähren.“
  * § 33 Abs 3: „Erfahren der Kinder- und Jugendhilfeträger oder das Pflegschaftsgericht, dass gegen den Beschuldigten bei verschiedenen Staatsanwaltschaften oder Gerichten Strafverfahren anhängig sind, so haben sie die beteiligten Behörden davon zu verständigen.“
  * § 33 Abs 4: „Wird ein Schüler einer öffentlichen oder mit Öffentlichkeitsrecht ausgestatteten Schule zu einer mehr als sechsmonatigen Freiheitsstrafe verurteilt oder wird seine Unterbringung in einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme angeordnet, so ist davon die zuständige Schulbehörde erster Instanz zu verständigen.“
  * § 33 Abs 5 Satz 1: „Weitere in der Strafprozeßordnung 1975 oder in anderen Bundesgesetzen vorgesehene Verständigungen sind nur unter folgenden Voraussetzungen vorzunehmen:“
  * § 33 Abs 5 Z 1: „soweit sie Zwecken der Strafrechtspflege dienen,“
  * § 33 Abs 5 Z 2: „daß das Verfahren eingestellt oder der Beschuldigte freigesprochen worden ist, gegenüber einer Stelle, die vom Strafverfahren Kenntnis erlangt hat, oder“
  * § 33 Abs 5 Z 3 Satz 1: „daß der Beschuldigte verurteilt worden ist und entweder“
  * § 33 Abs 5 Z 3 lit a: „die Verurteilung nicht der beschränkten Auskunft aus dem Strafregister unterliegt oder“
  * § 33 Abs 5 Z 3 lit b: „der Verurteilte Angehöriger eines Wachkörpers des Bundes oder Vertragsbediensteter des Bundes ist, der zur Aufnahme in einen solchen Wachkörper ausgebildet wird.“
  * § 33 Abs 6: „Die §§ 407, 503 Abs. 1 und 4 StPO, die §§ 3 bis 5 des Strafregistergesetzes 1968, Art. III Abs. 4 des Einführungsgesetzes zu den Verwaltungsverfahrensgesetzen 2008 (EGVG), BGBl. I Nr. 87/2008, § 56b Abs. 1 des Waffengesetzes 1996, BGBl. I 1997/12, und Art. IV des Verkehrsrecht-Anpassungsgesetzes 1971 bleiben unberührt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0086923**: § 32 Abs 4 stellt darauf ab, ob die Person im Zeitpunkt der Verfahrenshandlung jugendlich ist. § 46a Abs 2 erstreckt § 32 Abs 1 bis 4 heute auch auf junge Erwachsene.
* **OGH RS0087031**, **RS0087032**: betreffen frühere Fassungen des § 32 (nicht modelliert).
* **OGH RS0086964**: Zur Anfechtung eines unterbliebenen Tatausgleichs nach alter Rechtslage (nicht modelliert).

## Spannungen

* § 33 Abs 5: Die drei Ziffern sind durch »oder« nur am Ende der Z 2 verbunden. Das Modell liest sie als Alternativen.
* § 32 Abs 1 bis 4 gelten nach § 46a Abs 2 für Taten vor 21, »beziehungsweise« wenn die Person bei der Verfahrenshandlung noch nicht 21 ist: Für Ältere mit früherer Tat ist das Ergebnis offen.

## Annahmen

* Alter in vollendeten Jahren (`alterBeiTat`, `alterBeiHandlung`).

## Nicht modelliert

* §§ 429 bis 434g StPO selbst; die Verständigungswege; die Fassungen vor dem 1. Jänner 2008 (§ 33), 1. Juni 2020 (§ 32a) und 1. September 2023 (§ 32 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31, 31a, 32, 32a, 33 JGG 1988, § 46a JGG, OGH RS0086923 | `jggAbwesenheit_jugendlich`, `jggSchulbehoerde_grenze`

namespace AustrianLawLean.JGG.Verfahren

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Vollzug

/- @nicht-modelliert p30/t1/satz1: Anforderung an Richterinnen, Richter und Staatsanwaltschaft ohne Rechtsfolge im Einzelfall. -/
/- @nicht-modelliert p30/t1/satz2: Organisationspflicht zur Fortbildung. -/
/- @nicht-modelliert p31: Verweis auf die allgemeinen Strafprozessvorschriften, die soweit nichts anderes bestimmt ist gelten. -/
/- @nicht-modelliert p31a: Beschleunigungsgebot ohne Frist. -/

/-! ## § 32: Besonderheiten des Verfahrens -/

/-- Die Fassungen des § 32 Abs 1 bis 4 gelten für Jugendliche und, nach § 46a Abs 2, für Taten vor dem 21. Geburtstag (bei Älteren zur Verfahrenszeit offen). -/
def gilt32 (alterBeiTat alterBeiHandlung : Nat) : Wertung := verfahrensbestimmungFuerJunge alterBeiTat alterBeiHandlung

/-- Was zu geschehen hat, wenn die angeklagte Person zur Hauptverhandlung nicht erscheint. -/
inductive Abwesenheit32 where
  /-- § 32 Abs 1 Satz 2: vertagen, gegebenenfalls vorführen; Verhandeln in Abwesenheit wäre nichtig. -/
  | vertagen
  /-- § 32 Abs 1 Satz 3: flüchtig oder unbekannt: Vorgehen nach § 197 Abs 1 StPO. -/
  | vorgehenNach197
  /-- § 32 ist nicht (sicher) anwendbar: allgemeine Regeln. -/
  | allgemein
  | offen
  deriving DecidableEq, Repr

/-- § 32 Abs 1: Nichterscheinen der angeklagten Person.
    @key p32/abs1/satz1, p32/abs1/satz2, p32/abs1/satz3 -/
def nichterscheinen32 (alterBeiTat alterBeiHandlung : Nat) (fluechtigOderUnbekannt : Bool) : Abwesenheit32 :=
  match gilt32 alterBeiTat alterBeiHandlung with
  | .nein => .allgemein
  | .offen => .offen
  | .ja => if fluechtigOderUnbekannt then .vorgehenNach197 else .vertagen

/-- **Satz (§ 32 Abs 1):** Jugendliche werden nie in Abwesenheit abgeurteilt; ein 30-Jähriger mit Tat mit 17 ist nicht sicher erfasst. -/
theorem jggAbwesenheit_jugendlich :
    nichterscheinen32 17 17 false = .vertagen ∧ nichterscheinen32 17 17 true = .vorgehenNach197 ∧
    nichterscheinen32 20 20 false = .vertagen ∧ nichterscheinen32 17 30 false = .offen ∧ nichterscheinen32 25 25 false = .allgemein := by
  decide

/-- § 32 Abs 2: Protokollsvermerk ist bei Schuldspruch unter Vorbehalt der Strafe unzulässig (`ausgeschlossen`), soweit § 32 gilt.
    @key p32/abs2 -/
def protokollsvermerkZulaessig32 (alterBeiTat alterBeiHandlung : Nat) (schuldspruchUnterVorbehalt : Bool) : Wertung :=
  if schuldspruchUnterVorbehalt then Wertung.nicht (gilt32 alterBeiTat alterBeiHandlung) else .ja

/-- § 32 Abs 3: Die Kriminalpolizei berichtet auch bei Verdacht gegen Unmündige.
    @key p32/abs3 -/
def berichtspflichtUnmuendige32 (alterBeiTat : Nat) (verdacht : Bool) : Bool := verdacht && decide (alterBeiTat < 14)

/-- § 32 Abs 4: Darf im Mandatsverfahren (§ 491 StPO) vorgegangen werden? Nein, wenn § 32 gilt.
    @key p32/abs4 -/
def mandatsverfahrenZulaessig32 (alterBeiTat alterBeiHandlung : Nat) : Wertung :=
  Wertung.nicht (gilt32 alterBeiTat alterBeiHandlung)

/-- § 32 Abs 5: Welches Gutachten genügt im Verfahren nach §§ 429 bis 434g StPO? Kinder- und Jugendpsychiatrie, klinische Psychologie des Kindes- und Jugendalters nur ersatzweise (wie § 17b). `none`: vor dem 1. September 2023.
    @key p32/abs5/satz1, p32/abs5/z1, p32/abs5/z2, p32/abs5/s1 -/
def sachverstaendigerGenuegt32 (tag : Datum) (s : Sachverstaendiger) (psychiaterNichtRechtzeitigVerfuegbar : Wertung) : Option Wertung :=
  gutachtenGenuegt17b tag s psychiaterNichtRechtzeitigVerfuegbar

/-! ## § 32a: Information jugendlicher Beschuldigter -/

/-- Die Rechte des § 32a Abs 1 Z 1 bis 8. -/
inductive Recht32a where
  | gesetzlicherVertreter | verteidigung | oeffentlichkeitAusschluss | jugenderhebungen
  | medizinischeUntersuchung | begrenzungFreiheitsentzug | anwesenheit | behandlungInHaft
  deriving DecidableEq, Repr

/-- Wann informiert werden muss. -/
inductive Zeitpunkt32a where
  /-- Sobald der Jugendliche von dem gegen ihn geführten Verfahren Kenntnis erhält (§ 50 Abs 1 StPO). -/
  | beiKenntnisVomVerfahren
  /-- Soweit und sobald die Ausübung in Betracht kommt. -/
  | sobaldInBetracht
  deriving DecidableEq, Repr

/-- § 32a Abs 1 und 2: Ist über das Recht zu informieren und wann? Nur Jugendliche. `none`: vor dem 1. Juni 2020 oder nicht jugendlich.
    @key p32a/abs1/satz1, p32a/abs1/z1, p32a/abs1/z2, p32a/abs1/z3, p32a/abs1/z4, p32a/abs1/z5, p32a/abs1/z6, p32a/abs1/z7, p32a/abs1/z8, p32a/abs2 -/
def information32a (alterBeiHandlung : Option Nat) (tag : Datum) (r : Recht32a) : Option Zeitpunkt32a :=
  if !gilt .bgbl20_2020 tag || !jugendlicherBeschuldigter alterBeiHandlung then none
  else some (match r with
    | .gesetzlicherVertreter | .verteidigung | .oeffentlichkeitAusschluss => .beiKenntnisVomVerfahren
    | _ => .sobaldInBetracht)

/-- § 32a Abs 3: Das Gericht prüft ab der ersten Amtshandlung, ob informiert wurde, und ergänzt.
    @key p32a/abs3 -/
def gerichtPruefPflicht32a (alterBeiHandlung : Option Nat) (tag : Datum) (informiertIst : Bool) : Bool :=
  gilt .bgbl20_2020 tag && jugendlicherBeschuldigter alterBeiHandlung && !informiertIst

/-! ## § 33: Verständigungen -/

/-- Wer verständigt. -/
inductive Verstaendigt where
  | staatsanwaltschaft | gericht
  deriving DecidableEq, Repr

/-- § 33 Abs 1: Von der Einleitung eines Verfahrens gegen einen Jugendlichen verständigt die Staatsanwaltschaft Kinder- und Jugendhilfeträger und Pflegschaftsgericht. `none`: kein Jugendlicher.
    @key p33/abs1 -/
def verstaendigungEinleitung33 (alterBeiHandlung : Option Nat) : Option Verstaendigt :=
  if jugendlicherBeschuldigter alterBeiHandlung then some .staatsanwaltschaft else none

/-- § 33 Abs 2 Satz 1: Von der Beendigung gegen Jugendliche oder Unmündige verständigt bei Einstellung oder Rücktritt die Staatsanwaltschaft, sonst das Gericht. `none`: weder noch (ab 18).
    @key p33/abs2/satz1 -/
def verstaendigungBeendigung33 (alterBeiHandlung : Nat) (einstellungOderRuecktritt : Bool) : Option Verstaendigt :=
  if 18 ≤ alterBeiHandlung then none
  else some (if einstellungOderRuecktritt then .staatsanwaltschaft else .gericht)

/- @nicht-modelliert p33/abs2/satz2: Datenübermittlung oder Einsicht für das Pflegschaftsgericht; datenschutzrechtliche Ermächtigung. -/
/- @nicht-modelliert p33/abs3: Verständigungspflicht des Trägers und des Pflegschaftsgerichts bei mehreren anhängigen Verfahren; reine Mitteilung. -/

/-- § 33 Abs 4: Ist die Schulbehörde zu verständigen? Schülerinnen und Schüler öffentlicher oder mit Öffentlichkeitsrecht ausgestatteter Schulen bei mehr als sechs Monaten Freiheitsstrafe oder einer freiheitsentziehenden Maßnahme.
    @key p33/abs4 -/
def schulbehoerdeVerstaendigen33 (schuelerEinerSolchenSchule : Bool) (freiheitsstrafeMonate : Nat) (massnahmeAngeordnet : Bool) : Bool :=
  schuelerEinerSolchenSchule && (decide (6 < freiheitsstrafeMonate) || massnahmeAngeordnet)

/-- **Satz (§ 33 Abs 4):** Genau sechs Monate genügen nicht. -/
theorem jggSchulbehoerde_grenze :
    schulbehoerdeVerstaendigen33 true 6 false = false ∧ schulbehoerdeVerstaendigen33 true 7 false = true ∧
    schulbehoerdeVerstaendigen33 true 0 true = true ∧ schulbehoerdeVerstaendigen33 false 24 true = false := by
  decide

/-- § 33 Abs 5: Sind weitere Verständigungen zulässig? Nur wenn sie der Strafrechtspflege dienen (Z 1), oder Einstellung oder Freispruch gegenüber einer Stelle, die vom Verfahren weiß (Z 2), oder Verurteilung und entweder nicht beschränkte Strafregisterauskunft (lit a) oder Wachkörperangehörigkeit (lit b).
    @key p33/abs5/satz1, p33/abs5/z1, p33/abs5/z2, p33/abs5/z3/satz1, p33/abs5/z3/lita, p33/abs5/z3/litb -/
def weitereVerstaendigungZulaessig33 (dientStrafrechtspflege eingestelltOderFreigesprochenUndStelleKennt verurteilt nichtBeschraenkteAuskunft wachkoerper : Bool) : Bool :=
  dientStrafrechtspflege || eingestelltOderFreigesprochenUndStelleKennt || (verurteilt && (nichtBeschraenkteAuskunft || wachkoerper))

/- @nicht-modelliert p33/abs6: Unberührt bleibende Verständigungs- und Registervorschriften anderer Gesetze. -/

/-- **Beispiele (§ 33):** -/
theorem jggVerstaendigung_beispiele :
    verstaendigungEinleitung33 (some 17) = some .staatsanwaltschaft ∧ verstaendigungEinleitung33 (some 18) = none ∧
    verstaendigungBeendigung33 13 true = some .staatsanwaltschaft ∧ verstaendigungBeendigung33 17 false = some .gericht ∧
    verstaendigungBeendigung33 18 false = none ∧
    weitereVerstaendigungZulaessig33 false false true false false = false ∧
    weitereVerstaendigungZulaessig33 false false true false true = true := by
  decide

/-! ## Weitere Randfälle -/

/-- **Sätze (§ 32):** -/
theorem jggVerfahren32_tabelle :
    protokollsvermerkZulaessig32 17 17 true = .nein ∧ protokollsvermerkZulaessig32 17 17 false = .ja ∧
    protokollsvermerkZulaessig32 25 25 true = .ja ∧
    berichtspflichtUnmuendige32 13 true = true ∧ berichtspflichtUnmuendige32 14 true = false ∧ berichtspflichtUnmuendige32 13 false = false ∧
    mandatsverfahrenZulaessig32 17 17 = .nein ∧ mandatsverfahrenZulaessig32 25 25 = .ja ∧ mandatsverfahrenZulaessig32 17 30 = .offen ∧
    mandatsverfahrenZulaessig32 30 17 = .ja := by
  decide

/-- **Sätze (§ 32a):** Informationszeitpunkte, Personenkreis und Datum. -/
theorem jggInformation32a_tabelle :
    information32a (some 16) ⟨2024, 1, 1⟩ .gesetzlicherVertreter = some .beiKenntnisVomVerfahren ∧
    information32a (some 16) ⟨2024, 1, 1⟩ .verteidigung = some .beiKenntnisVomVerfahren ∧
    information32a (some 16) ⟨2024, 1, 1⟩ .anwesenheit = some .sobaldInBetracht ∧
    information32a none ⟨2024, 1, 1⟩ .verteidigung = some .beiKenntnisVomVerfahren ∧
    information32a (some 19) ⟨2024, 1, 1⟩ .verteidigung = none ∧ information32a (some 16) ⟨2020, 5, 31⟩ .verteidigung = none ∧
    gerichtPruefPflicht32a (some 16) ⟨2024, 1, 1⟩ false = true ∧ gerichtPruefPflicht32a (some 16) ⟨2024, 1, 1⟩ true = false ∧
    gerichtPruefPflicht32a (some 19) ⟨2024, 1, 1⟩ false = false ∧ gerichtPruefPflicht32a (some 16) ⟨2020, 5, 31⟩ false = false := by
  decide

/-- **Sätze (§ 33 Abs 5):** Jede Alternative genügt für sich. -/
theorem jggVerstaendigung33_tabelle :
    weitereVerstaendigungZulaessig33 true false false false false = true ∧ weitereVerstaendigungZulaessig33 false true false false false = true ∧
    weitereVerstaendigungZulaessig33 false false true true false = true := by
  decide

end AustrianLawLean.JGG.Verfahren
