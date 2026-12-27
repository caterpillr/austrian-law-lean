import AustrianLawLean.BVG.ParlamentOrganisation
import AustrianLawLean.BVG.EUBeschluesse
import AustrianLawLean.Grundlagen.DatumJahre

/-!
# Staatsverträge, Wiederverlautbarung und Europäischer Stabilitätsmechanismus (Art 49a bis 50d B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 49a (`NOR40045769`), Art. 50 (`NOR40139667`), Art. 50a (`NOR40140920`), Art. 50b (`NOR40140921`), Art. 50c (`NOR40140922`), Art. 50d (`NOR40140923`).

Das Modul erfasst, was an der Wiederverlautbarung, der Genehmigung von Staatsverträgen und der Mitwirkung des Nationalrates am Europäischen Stabilitätsmechanismus eine Rechenregel hat. Art 50 steht nicht in der Paketliste (er ist über `Grundlagen/Stufenbau` zitiert); er wird hier vollständig modelliert, weil Art 50 Abs 4 Satz 2 das Quorum enthält, auf das Art 23i und Art 23j (Modul `EUBeschluesse`) verweisen: Das Quorum ist `EUBeschluesse.beschlussMitQuorum`; `genehmigungEuVertragsaenderung` ist die Abkürzung dafür (`quorum_art50_gleich`).

Zitate:
* **Art. 49a B-VG:**
  * Art 49a Abs 1: „Der Bundeskanzler ist gemeinsam mit den zuständigen Bundesministern ermächtigt, Bundesgesetze, mit Ausnahme dieses Gesetzes, und im Bundesgesetzblatt kundgemachte Staatsverträge in ihrer geltenden Fassung durch Kundmachung im Bundesgesetzblatt wiederzuverlautbaren.“
  * Art 49a Abs 2 Satz 1: „In der Kundmachung über die Wiederverlautbarung können“
  * Art 49a Abs 2 Z 1: „überholte terminologische Wendungen richtiggestellt und veraltete Schreibweisen der neuen Schreibweise angepasst werden;“
  * Art 49a Abs 2 Z 2: „Bezugnahmen auf andere Rechtsvorschriften, die dem Stand der Gesetzgebung nicht mehr entsprechen, sowie sonstige Unstimmigkeiten richtiggestellt werden;“
  * Art 49a Abs 2 Z 3: „Bestimmungen, die durch spätere Rechtsvorschriften aufgehoben oder sonst gegenstandslos geworden sind, als nicht mehr geltend festgestellt werden;“
  * Art 49a Abs 2 Z 4: „Kurztitel und Buchstabenabkürzungen der Titel festgesetzt werden;“
  * Art 49a Abs 2 Z 5: „die Bezeichnungen der Artikel, Paragraphen, Absätze und dergleichen bei Ausfall oder Einbau einzelner Bestimmungen entsprechend geändert und hiebei auch Bezugnahmen darauf innerhalb des Textes der Rechtsvorschrift entsprechend richtiggestellt werden;“
  * Art 49a Abs 2 Z 6: „Übergangsbestimmungen sowie noch anzuwendende frühere Fassungen des Bundesgesetzes (Staatsvertrages) unter Angabe ihres Geltungsbereiches zusammengefasst werden.“
  * Art 49a Abs 3: „Soweit nicht ausdrücklich anderes bestimmt ist, treten das wiederverlautbarte Bundesgesetz (der wiederverlautbarte Staatsvertrag) und die sonstigen in der Kundmachung enthaltenen Anordnungen mit Ablauf des Kundmachungstages in Kraft.“
* **Art. 50 B-VG:**
  * Art 50 Abs 1: „Der Abschluss von 1. politischen Staatsverträgen und Staatsverträgen, die gesetzändernden oder gesetzesergänzenden Inhalt haben und nicht unter Art. 16 Abs. 1 fallen, sowie 2. Staatsverträgen, durch die die vertraglichen Grundlagen der Europäischen Union geändert werden, bedarf der Genehmigung des Nationalrates.“
  * Art 50 Abs 2 Z 1: „Sieht ein Staatsvertrag seine vereinfachte Änderung vor, so bedarf eine solche Änderung nicht der Genehmigung nach Abs. 1, sofern sich diese der Nationalrat nicht vorbehalten hat.“
  * Art 50 Abs 2 Z 2: „Insoweit ein Staatsvertrag Angelegenheiten des selbständigen Wirkungsbereiches der Länder regelt, bedarf er der Zustimmung des Bundesrates.“
  * Art 50 Abs 2 Z 3: „Ist ein Staatsvertrag in mehr als zwei Sprachen authentisch festgelegt worden, reicht es aus, wenn die Genehmigung nach Abs. 1 a) auf der Grundlage von zwei authentischen Sprachfassungen und einer Übersetzung in die deutsche Sprache, b) wenn jedoch die deutsche Sprachfassung authentisch ist, auf der Grundlage dieser und einer weiteren authentischen Sprachfassung erfolgt.“
  * Art 50 Abs 2 Z 4: „Anlässlich der Genehmigung eines Staatsvertrages kann der Nationalrat beschließen, in welchem Umfang dieser Staatsvertrag durch Erlassung von Gesetzen zu erfüllen ist.“
  * Art 50 Abs 3: „Auf Beschlüsse des Nationalrates nach Abs. 1 Z 1 und Abs. 2 Z 4 ist Art. 42 Abs. 1 bis 4 sinngemäß anzuwenden.“
  * Art 50 Abs 4 Satz 1: „Staatsverträge gemäß Abs. 1 Z 2 dürfen unbeschadet des Art. 44 Abs. 3 nur mit Genehmigung des Nationalrates und mit Zustimmung des Bundesrates abgeschlossen werden.“
  * Art 50 Abs 4 Satz 2: „Diese Beschlüsse bedürfen jeweils der Anwesenheit von mindestens der Hälfte der Mitglieder und einer Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
  * Art 50 Abs 5: „Der Nationalrat und der Bundesrat sind von der Aufnahme von Verhandlungen über einen Staatsvertrag gemäß Abs. 1 unverzüglich zu unterrichten.“
* **Art. 50a B-VG:**
  * Art 50a: „Der Nationalrat wirkt in Angelegenheiten des Europäischen Stabilitätsmechanismus mit.“
* **Art. 50b B-VG:**
  * Art 50b Satz 1: „Ein österreichischer Vertreter im Europäischen Stabilitätsmechanismus darf“
  * Art 50b Z 1: „einem Vorschlag für einen Beschluss, einem Mitgliedstaat grundsätzlich Stabilitätshilfe zu gewähren,“
  * Art 50b Z 2: „einer Veränderung des genehmigten Stammkapitals und einer Anpassung des maximalen Darlehensvolumens des Europäischen Stabilitätsmechanismus sowie einem Abruf von genehmigtem nicht eingezahlten Stammkapital und“
  * Art 50b Z 3: „Änderungen der Finanzhilfeinstrumente“
  * Art 50b Schlussteil Satz 1: „nur zustimmen oder sich bei der Beschlussfassung enthalten, wenn ihn der Nationalrat auf Grund eines Vorschlages der Bundesregierung dazu ermächtigt hat.“
  * Art 50b Schlussteil Satz 2: „In Fällen besonderer Dringlichkeit kann der zuständige Bundesminister den Nationalrat befassen.“
  * Art 50b Schlussteil Satz 3: „Ohne Ermächtigung des Nationalrates muss der österreichische Vertreter den Vorschlag für einen solchen Beschluss ablehnen.“
* **Art. 50c B-VG:**
  * Art 50c Abs 1 Satz 1: „Der zuständige Bundesminister hat den Nationalrat unverzüglich in Angelegenheiten des Europäischen Stabilitätsmechanismus gemäß den Bestimmungen des Bundesgesetzes über die Geschäftsordnung des Nationalrates zu unterrichten.“
  * Art 50c Abs 1 Satz 2: „Durch das Bundesgesetz über die Geschäftsordnung des Nationalrates sind Stellungnahmerechte des Nationalrates vorzusehen.“
  * Art 50c Abs 2 Satz 1: „Hat der Nationalrat rechtzeitig eine Stellungnahme in Angelegenheiten des Europäischen Stabilitätsmechanismus erstattet, so hat der österreichische Vertreter im Europäischen Stabilitätsmechanismus diese bei Verhandlungen und Abstimmungen zu berücksichtigen.“
  * Art 50c Abs 2 Satz 2: „Der zuständige Bundesminister hat dem Nationalrat nach der Abstimmung unverzüglich Bericht zu erstatten und ihm gegebenenfalls die Gründe mitzuteilen, aus denen der österreichische Vertreter die Stellungnahme nicht berücksichtigt hat.“
  * Art 50c Abs 3: „Der zuständige Bundesminister berichtet dem Nationalrat regelmäßig über die im Rahmen des Europäischen Stabilitätsmechanismus getroffenen Maßnahmen.“
* **Art. 50d B-VG:**
  * Art 50d Abs 1: „Das Nähere zu den Art. 50b und 50c Abs. 2 und 3 bestimmt das Bundesgesetz über die Geschäftsordnung des Nationalrates.“
  * Art 50d Abs 2: „Durch das Bundesgesetz über die Geschäftsordnung des Nationalrates können weitere Zuständigkeiten des Nationalrates zur Mitwirkung an der Ausübung des Stimmrechtes durch österreichische Vertreter im Europäischen Stabilitätsmechanismus vorgesehen werden.“
  * Art 50d Abs 3 Satz 1: „Zur Mitwirkung in Angelegenheiten des Europäischen Stabilitätsmechanismus wählt der mit der Vorberatung von Bundesfinanzgesetzen betraute Ausschuss des Nationalrates ständige Unterausschüsse.“
  * Art 50d Abs 3 Satz 2: „Jedem dieser ständigen Unterausschüsse muss mindestens ein Mitglied jeder im Hauptausschuss des Nationalrates vertretenen Partei angehören.“
  * Art 50d Abs 3 Satz 3: „Zuständigkeiten des Nationalrates nach Abs. 2, Art. 50b und 50c können durch das Bundesgesetz über die Geschäftsordnung des Nationalrates diesen ständigen Unterausschüssen übertragen werden.“
  * Art 50d Abs 3 Satz 4: „Das Bundesgesetz über die Geschäftsordnung des Nationalrates hat Vorsorge zu treffen, dass die ständigen Unterausschüsse jederzeit einberufen werden und zusammentreten können.“
  * Art 50d Abs 3 Satz 5: „Wird der Nationalrat nach Art. 29 Abs. 1 vom Bundespräsidenten aufgelöst, so obliegt den ständigen Unterausschüssen die Mitwirkung in Angelegenheiten des Europäischen Stabilitätsmechanismus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (OGH, `ris.py judikatur`, je Artikel): Art 49a, 50a, 50b, 50c und 50d ohne Treffer; für Art 50 wurde in diesem Paket nicht abgefragt. VwGH und VfGH nicht abgefragt. Keine Rechtssätze, daher keine Rechtsprechungssätze.

## Spannungen

Keine belegten.

## Befunde

* **Das Quorum von Art 50 Abs 4 Satz 2 hat eine einzige Definition, `EUBeschluesse.beschlussMitQuorum` (`genehmigungEuVertragsaenderung`, `quorum_art50_gleich`):** Art 23i Abs 1 Satz 2 und Abs 3 und 4 und Art 23j Abs 1 verweisen sinngemäß darauf; `genehmigungEuVertragsaenderung` und `ParlamentOrganisation.quorumBeiderKammern` (Art 30a) sind Abkürzungen mit Verweis darauf (bewiesen durch `rfl`). Die Klausel „unbeschadet des Art. 44 Abs. 3“ steht bei `unionsvertragAbschlussMoeglich` (`unionsvertrag_abschluss_faelle`). Jede Kammer ist notwendig (`eu_vertrag_braucht_beide`), die Grenzen sind beidseitig geprüft (`eu_vertrag_grenzen`).
* **Genehmigungspflicht in drei Ausgängen (`genehmigung`):** Unionsverträge (Z 2) brauchen die Genehmigung immer und nach Art 50 Abs 4 die Zustimmung des Bundesrates (`bundesratZustimmungErforderlich`: `ja`, nicht `nein`); politische oder gesetzändernde Verträge (Z 1) nur ohne Art 16 Abs 1 (gesetzändernd) bzw. immer (politisch). Dass ein Vertrag weder unter Z 1 noch unter Z 2 fällt, ist „von Abs 1 nicht erfasst“, nicht „keine Genehmigung nötig“.
* **Z 3 ist eine hinreichende Bedingung (`sprachgrundlageGenuegt`, `sprachgrundlage_nie_nein`):** „reicht es aus“ sagt nicht, dass eine andere Grundlage nicht genügt.
* **Art 49a Abs 2 zählt sechs Änderungen auf, nennt aber keine Schranke für andere (`aenderungMoeglich`):** das Ergebnis für andere Änderungen ist `offen`; das B-VG selbst ist von der Wiederverlautbarung ausgenommen (`wiederverlautbarung_beispiele`).
* **Der Nationalrat kann dem ESM-Vertreter die Zustimmung nur ermächtigen, nicht ersetzen (`vertreterDarf`, `muss_ablehnen_gdw_nicht_zustimmen`):** ohne Ermächtigung muss der Vertreter ablehnen (`vertreterMussAblehnen`; mit Ermächtigung sagt der Satz nichts, `offen`); ob eine Ablehnung sonst zulässig ist, sagt Art 50b nicht (`offen`); ein Dringlichkeitsfall ersetzt die Ermächtigung nicht, er erlaubt dem Minister nur, den Nationalrat zu befassen. Die Stellungnahme des Nationalrates nach Art 50c Abs 2 ist zu berücksichtigen, nicht zu befolgen (`stellungnahmeZuBeruecksichtigen`).
* **Bei Auflösung des Nationalrates durch den Bundespräsidenten tritt der ständige Unterausschuss an die Stelle des Nationalrates (Art 50d Abs 3 Satz 5, `ParlamentOrganisation.mitwirkungNachPeriodenende`);** die Zusammensetzung (Art 50d Abs 3 Satz 2) ist `ParlamentOrganisation.jedeParteiVertreten`.

**Annahmen:** (1) Die Mitgliederzahl des Nationalrates ist 183 (NRWO), die des Bundesrates Parameter; mindestens eine Ja-Stimme ist Modellannahme. (2) Ob ein Staatsvertrag politisch ist oder gesetzändernden Inhalt hat und ob er Länderangelegenheiten regelt, sind Wertungen. (3) Die Ermächtigung nach Art 50b hat zwei Voraussetzungen (Vorschlag der Bundesregierung, Beschluss des Nationalrates); ihr Quorum steht nicht im B-VG (Art 31). (4) Der erste Geltungstag nach Art 49a Abs 3 ist der Tag nach der Kundmachung (wie Art 49 Abs 1).

**Mutationstest** (`tools/mutiere.py`): 70 Mutanten, 67 gültig, alle getötet, keiner überlebt. Sätze ohne brechenden Mutanten: `geltungstag_beispiele` und `geltungstag_wie_art49` (`ersterGeltungstag` ruft nur `Datum.folgetag` auf; von Hand durch den Kundmachungstag ersetzt: getötet), `genehmigung_monoton` (Eigenschaftssatz; die Beispiele `genehmigung_beispiele` binden die Definition) und `genehmigung_einspruch_aufschiebend` (Folgerung aus `Bundesrat.einspruch_ist_nur_aufschiebend`, Mutationen des Bausteins liegen in `BVG/Bundesrat`). Definitionen ohne gültigen Mutanten: `ersterGeltungstag` (siehe oben) und `genehmigungsbeschlussAusgang` (nur der Aufruf `Bundesrat.ausgang`; die Mutante mit anderem Argument ist ungültig).

## Nicht modelliert

* @nicht-modelliert art50/abs2/z4: Ermessen des Nationalrates über den Umfang der Erfüllung durch Gesetze, ohne Zahl, Frist oder Voraussetzung
* @nicht-modelliert art50/abs5: Unterrichtungspflicht „unverzüglich“ über die Aufnahme von Verhandlungen, ohne Zahl oder Frist (unbestimmte Frist, Beginn und Ende nicht bestimmt)
* @nicht-modelliert art50a/t1: Programmsatz („wirkt mit“) ohne Voraussetzung; die Mitwirkung steht in Art 50b bis 50d
* @nicht-modelliert art50b/s1/satz2: Befugnis des zuständigen Bundesministers, den Nationalrat in Fällen besonderer Dringlichkeit zu befassen; unbestimmter Begriff ohne Rechenregel, ersetzt die Ermächtigung nicht (`vertreterDarf`)
* @nicht-modelliert art50c/abs1/satz1: Unterrichtungspflicht „unverzüglich“ nach dem Geschäftsordnungsgesetz; Inhalt und Frist stehen nicht im B-VG
* @nicht-modelliert art50c/abs1/satz2: Auftrag an das Geschäftsordnungsgesetz, Stellungnahmerechte vorzusehen; der Inhalt steht nicht im B-VG
* @nicht-modelliert art50c/abs3: Berichtspflicht „regelmäßig“ ohne Zahl oder Frist
* @nicht-modelliert art50d/abs1: Verweis auf das Geschäftsordnungsgesetz für das Nähere; der Inhalt steht nicht im B-VG
* @nicht-modelliert art50d/abs2: Ermächtigung des Geschäftsordnungsgesetzes zu weiteren Zuständigkeiten, ohne Voraussetzung
* @nicht-modelliert art50d/abs3/satz1: Wahl ständiger Unterausschüsse durch den Budgetausschuss, Organisationsnorm ohne Zahl oder Frist
* @nicht-modelliert art50d/abs3/satz3: Ermächtigung des Geschäftsordnungsgesetzes zur Übertragung von Zuständigkeiten an die Unterausschüsse, ohne Voraussetzung
* @nicht-modelliert art50d/abs3/satz4: Auftrag an das Geschäftsordnungsgesetz zur Vorsorge für die jederzeitige Einberufung; der Inhalt steht nicht im B-VG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 49a bis 50d B-VG: Wiederverlautbarung (B-VG ausgenommen, sechs Änderungen), Genehmigung von Staatsverträgen (drei Ausgänge, Länderzustimmung, Sprachfassungen, Quorum des Art 50 Abs 4 Satz 2 gleich `EUBeschluesse.beschlussMitQuorum`), Europäischer Stabilitätsmechanismus (Ermächtigung des Vertreters, Stellungnahme) | `quorum_art50_gleich`, `genehmigung_monoton`, `sprachgrundlage_nie_nein`, `muss_ablehnen_gdw_nicht_zustimmen`, `geltungstag_wie_art49`

namespace AustrianLawLean.BVG.Staatsvertraege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton Verfeinerbar)

/-! ## Wiederverlautbarung (Art 49a) -/

/-- Was wiederverlautbart werden soll (Art 49a Abs 1). -/
inductive Gegenstand where
  /-- Ein Bundesgesetz außer dem B-VG. -/
  | bundesgesetz
  /-- Das Bundes-Verfassungsgesetz selbst. -/
  | bundesVerfassungsgesetz
  /-- Ein im Bundesgesetzblatt kundgemachter Staatsvertrag. -/
  | staatsvertragImBundesgesetzblatt
  /-- Etwas anderes (etwa ein Landesgesetz). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Art 49a Abs 1: Der Bundeskanzler ist gemeinsam mit den zuständigen Bundesministern ermächtigt, Bundesgesetze
    mit Ausnahme dieses Gesetzes und im Bundesgesetzblatt kundgemachte Staatsverträge in ihrer geltenden Fassung
    wiederzuverlautbaren. Das B-VG ist ausgenommen, ebenso fehlt die Ermächtigung ohne die zuständigen
    Bundesminister (`nein`); bei einem sonstigen Gegenstand sagt Art 49a nichts (`offen`).
    @key art49a/abs1 -/
def wiederverlautbarungErmaechtigt (g : Gegenstand) (gemeinsamMitZustaendigenMinistern : Bool) : Wertung :=
  if gemeinsamMitZustaendigenMinistern then
    match g with
    | .bundesgesetz => .ja
    | .staatsvertragImBundesgesetzblatt => .ja
    | .bundesVerfassungsgesetz => .nein
    | .sonstiges => .offen
  else .nein

/-- Alle Ausgänge sind erreichbar. -/
theorem wiederverlautbarung_beispiele :
    wiederverlautbarungErmaechtigt .bundesgesetz true = .ja ∧
    wiederverlautbarungErmaechtigt .staatsvertragImBundesgesetzblatt true = .ja ∧
    wiederverlautbarungErmaechtigt .bundesVerfassungsgesetz true = .nein ∧
    wiederverlautbarungErmaechtigt .bundesgesetz false = .nein ∧
    wiederverlautbarungErmaechtigt .sonstiges true = .offen := by
  decide

/-- Die sechs Änderungen, die eine Kundmachung über die Wiederverlautbarung enthalten kann (Art 49a Abs 2). -/
inductive Aenderung where
  /-- Z 1: überholte terminologische Wendungen, veraltete Schreibweisen. -/
  | terminologie
  /-- Z 2: überholte Bezugnahmen und sonstige Unstimmigkeiten. -/
  | bezugnahmen
  /-- Z 3: aufgehobene oder gegenstandslose Bestimmungen als nicht mehr geltend feststellen. -/
  | gegenstandsloses
  /-- Z 4: Kurztitel und Buchstabenabkürzungen. -/
  | kurztitel
  /-- Z 5: Bezeichnungen der Artikel, Paragraphen und Absätze. -/
  | bezeichnungen
  /-- Z 6: Übergangsbestimmungen und frühere Fassungen zusammenfassen. -/
  | uebergangsrecht
  /-- Jede andere Änderung, etwa des Inhalts. -/
  | andere
  deriving DecidableEq, Repr

/-- Art 49a Abs 2: In der Kundmachung „können“ die sechs Änderungen vorgenommen werden (`ja`). Ob andere
    Änderungen ausgeschlossen sind, sagt der Wortlaut nicht ausdrücklich (`offen`; die Aufzählung ist
    ausdrücklich, aber nicht als abschließend bezeichnet).
    @key art49a/abs2/satz1
    @key art49a/abs2/z1
    @key art49a/abs2/z2
    @key art49a/abs2/z3
    @key art49a/abs2/z4
    @key art49a/abs2/z5
    @key art49a/abs2/z6 -/
def aenderungMoeglich : Aenderung → Wertung
  | .andere => .offen
  | _ => .ja

/-- Genau die sechs Änderungen sind entschieden zulässig. -/
theorem sechs_aenderungen :
    aenderungMoeglich .terminologie = .ja ∧ aenderungMoeglich .bezugnahmen = .ja ∧
    aenderungMoeglich .gegenstandsloses = .ja ∧ aenderungMoeglich .kurztitel = .ja ∧
    aenderungMoeglich .bezeichnungen = .ja ∧ aenderungMoeglich .uebergangsrecht = .ja ∧
    aenderungMoeglich .andere = .offen := by
  decide

/-- Art 49a Abs 3: Soweit nicht ausdrücklich anderes bestimmt ist, treten das wiederverlautbarte Bundesgesetz
    und die sonstigen Anordnungen mit Ablauf des Kundmachungstages in Kraft; der erste Geltungstag ist
    der folgende Tag (wie bei Art 49 Abs 1, `Gesetzgebung.ersterGeltungstag`).
    @key art49a/abs3 -/
def ersterGeltungstag (kundmachung : Datum) (abweichend : Option Datum) : Datum :=
  match abweichend with
  | some t => t
  | none => kundmachung.folgetag

/-- Ohne ausdrückliche Bestimmung ist der erste Geltungstag der Tag nach der Kundmachung, auch über
    Monats- und Jahreswechsel. -/
theorem geltungstag_beispiele :
    ersterGeltungstag ⟨2026, 12, 31⟩ none = ⟨2027, 1, 1⟩ ∧
    ersterGeltungstag ⟨2026, 3, 10⟩ none = ⟨2026, 3, 11⟩ ∧
    ersterGeltungstag ⟨2026, 3, 10⟩ (some ⟨2026, 7, 1⟩) = ⟨2026, 7, 1⟩ := by
  decide

/-- Dieselbe Regel wie bei Bundesgesetzen (Art 49 Abs 1): Der Tageszähler des ersten Geltungstages ist der
    des Art 49 (`Gesetzgebung.ersterGeltungstag`). -/
theorem geltungstag_wie_art49 (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    (ersterGeltungstag d none).toTag = Gesetzgebung.ersterGeltungstag d.toTag none := by
  simp [ersterGeltungstag, Gesetzgebung.ersterGeltungstag, Datum.toTag_folgetag d hd h1600]

/-! ## Genehmigung von Staatsverträgen (Art 50) -/

/-- Was über einen Staatsvertrag feststeht. Ob er politisch ist oder gesetzändernden oder gesetzesergänzenden
    Inhalt hat, sind unbestimmte Begriffe (Wertungen). -/
structure Staatsvertrag where
  /-- Ist es ein politischer Staatsvertrag (Art 50 Abs 1 Z 1)? -/
  politisch : Wertung
  /-- Hat er gesetzändernden oder gesetzesergänzenden Inhalt (Art 50 Abs 1 Z 1)? -/
  gesetzaendernd : Wertung
  /-- Fällt er unter Art 16 Abs 1 (Verträge der Länder mit Nachbarstaaten)? -/
  fuelltUnterArt16Abs1 : Bool
  /-- Ändert er die vertraglichen Grundlagen der Europäischen Union (Art 50 Abs 1 Z 2)? -/
  aendertUnionsgrundlagen : Bool

/-- Ob Art 50 Abs 1 die Genehmigung des Nationalrates verlangt. -/
inductive Genehmigung where
  /-- Der Abschluss bedarf der Genehmigung des Nationalrates (Art 50 Abs 1). -/
  | erforderlich
  /-- Der Staatsvertrag fällt weder unter Z 1 noch unter Z 2; ob eine andere Bestimmung (etwa Art 16)
      eine Genehmigung verlangt, sagt Art 50 Abs 1 nicht. -/
  | nichtVonAbs1Erfasst
  /-- Wegen offener Wertungen nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Genehmigung := Verfeinerbar.flach Genehmigung.offen

/-- Art 50 Abs 1 Z 1: politisch, oder gesetzändernd bzw. gesetzesergänzend und nicht unter Art 16 Abs 1
    (Kleene-Verknüpfung der Wertungen). -/
def z1Erfasst (v : Staatsvertrag) : Wertung :=
  Wertung.oder v.politisch
    (Wertung.und v.gesetzaendernd (Wertung.ofBool (!v.fuelltUnterArt16Abs1)))

/-- Art 50 Abs 1: Politische Staatsverträge und gesetzändernde oder gesetzesergänzende, die nicht unter
    Art 16 Abs 1 fallen, sowie Staatsverträge, durch die die vertraglichen Grundlagen der Union geändert
    werden, bedürfen der Genehmigung des Nationalrates. Feststehendes Erfassen nach Z 2 schlägt offene Wertungen
    nach Z 1; steht fest, dass keine der beiden Ziffern zutrifft, ist der Vertrag von Abs 1 nicht erfasst.
    @key art50/abs1/satz1
    @key art50/abs1/z1
    @key art50/abs1/z2
    @key art50/abs1/s1 -/
def genehmigung (v : Staatsvertrag) : Genehmigung :=
  if v.aendertUnionsgrundlagen then .erforderlich
  else match z1Erfasst v with
    | .ja => .erforderlich
    | .nein => .nichtVonAbs1Erfasst
    | .offen => .offen

/-- **Satz (Monotonie):** Entscheidet man die beiden Wertungen, ändert sich ein entschiedenes Ergebnis nie. -/
theorem genehmigung_monoton (art16 union : Bool) :
    Monoton (fun p : Wertung × Wertung => genehmigung ⟨p.1, p.2, art16, union⟩) := by
  intro p p' h
  obtain ⟨a, b⟩ := p
  obtain ⟨a', b'⟩ := p'
  obtain ⟨h1, h2⟩ := h
  change Wertung.Verfeinert a a' at h1
  change Wertung.Verfeinert b b' at h2
  cases a <;> cases b <;> cases a' <;> cases b' <;> cases art16 <;> cases union <;>
    simp_all [Wertung.Verfeinert, genehmigung, z1Erfasst, Wertung.oder, Wertung.und, Wertung.ofBool,
      Verfeinerbar.Verfeinert]

/-- Alle Ausgänge sind erreichbar; Grenzfälle: Ein politischer Vertrag braucht die Genehmigung auch bei
    Art 16 Abs 1; ein gesetzändernder nur ohne Art 16 Abs 1; ein Vertrag über die Unionsgrundlagen immer,
    auch wenn die Wertungen offen sind. -/
theorem genehmigung_beispiele :
    genehmigung ⟨.ja, .nein, false, false⟩ = .erforderlich ∧
    genehmigung ⟨.ja, .nein, true, false⟩ = .erforderlich ∧
    genehmigung ⟨.nein, .ja, false, false⟩ = .erforderlich ∧
    genehmigung ⟨.nein, .ja, true, false⟩ = .nichtVonAbs1Erfasst ∧
    genehmigung ⟨.nein, .nein, false, false⟩ = .nichtVonAbs1Erfasst ∧
    genehmigung ⟨.offen, .offen, false, true⟩ = .erforderlich ∧
    genehmigung ⟨.offen, .ja, false, false⟩ = .erforderlich ∧
    genehmigung ⟨.offen, .offen, false, false⟩ = .offen ∧
    genehmigung ⟨.offen, .ja, true, false⟩ = .offen ∧
    genehmigung ⟨.nein, .offen, true, false⟩ = .nichtVonAbs1Erfasst := by
  decide

/-- Art 50 Abs 2 Z 1: Sieht ein Staatsvertrag seine vereinfachte Änderung vor, bedarf eine solche Änderung
    nicht der Genehmigung nach Abs 1, sofern sich diese der Nationalrat nicht vorbehalten hat (`ja`: die
    Genehmigung entfällt; `nein`: diese Ausnahme greift nicht).
    @key art50/abs2/z1 -/
def vereinfachteAenderungOhneGenehmigung (vereinfachteAenderungVorgesehen genehmigungVorbehalten : Bool) : Wertung :=
  Wertung.ofBool (vereinfachteAenderungVorgesehen && !genehmigungVorbehalten)

/-- Grenzfälle beidseitig. -/
theorem vereinfachte_aenderung_grenzen :
    vereinfachteAenderungOhneGenehmigung true false = .ja ∧
    vereinfachteAenderungOhneGenehmigung true true = .nein ∧
    vereinfachteAenderungOhneGenehmigung false false = .nein := by
  decide

/-- Art 50 Abs 2 Z 2: Insoweit ein (politischer oder gesetzändernder) Staatsvertrag nach Abs 1 Z 1
    Angelegenheiten des selbständigen Wirkungsbereiches der Länder regelt, bedarf er der Zustimmung des
    Bundesrates. Abs 2 gilt nur für Staatsverträge nach Abs 1 Z 1; `regeltLaenderangelegenheiten` ist eine
    Wertung (Länderzuständigkeit nach Art 15). Für Staatsverträge über die Unionsgrundlagen verlangt Art 50
    Abs 4 Satz 1 die Zustimmung des Bundesrates in jedem Fall (`ja`). Fällt ein Vertrag nicht (feststehend) unter
    Z 1, sagt Abs 2 dazu nichts: Das Ergebnis ist dann höchstens `offen`, nie `ja`; hart `nein` ist es nur, wenn
    keine Länderangelegenheiten geregelt werden.
    @key art50/abs2/satz1
    @key art50/abs2/z2 -/
def bundesratZustimmungErforderlich (v : Staatsvertrag) (regeltLaenderangelegenheiten : Wertung) : Wertung :=
  if v.aendertUnionsgrundlagen then .ja
  else Wertung.und (Wertung.oder (z1Erfasst v) .offen) regeltLaenderangelegenheiten

/-- **Satz (Monotonie).** -/
theorem bundesratZustimmung_monoton (v : Staatsvertrag) :
    Monoton (fun w : Wertung => bundesratZustimmungErforderlich v w) := by
  intro w w' h
  unfold bundesratZustimmungErforderlich
  split
  · exact Wertung.verfeinert_refl _
  · exact Wertung.und_mono (Wertung.verfeinert_refl _) h

/-- Ein Vertrag über die Unionsgrundlagen braucht nach Art 50 Abs 4 die Zustimmung des Bundesrates, auch ohne
    Z 1 und ohne Länderangelegenheiten; sonst entscheidet bei erfülltem Z 1 die Länderzuständigkeit; ohne
    feststehendes Z 1 bleibt es höchstens offen. -/
theorem bundesratZustimmung_beispiele :
    bundesratZustimmungErforderlich ⟨.ja, .nein, false, false⟩ .ja = .ja ∧
    bundesratZustimmungErforderlich ⟨.ja, .nein, false, false⟩ .nein = .nein ∧
    bundesratZustimmungErforderlich ⟨.ja, .nein, false, false⟩ .offen = .offen ∧
    bundesratZustimmungErforderlich ⟨.nein, .nein, false, true⟩ .ja = .ja ∧
    bundesratZustimmungErforderlich ⟨.nein, .nein, false, true⟩ .nein = .ja ∧
    bundesratZustimmungErforderlich ⟨.nein, .nein, false, false⟩ .ja = .offen ∧
    bundesratZustimmungErforderlich ⟨.nein, .nein, false, false⟩ .nein = .nein := by
  decide

/-- Art 50 Abs 2 Z 3: Ist ein Staatsvertrag in mehr als zwei Sprachen authentisch festgelegt, reicht es aus,
    wenn die Genehmigung auf der Grundlage von zwei authentischen Sprachfassungen und einer Übersetzung in
    die deutsche Sprache erfolgt, ist jedoch die deutsche Sprachfassung authentisch, auf der Grundlage dieser
    und einer weiteren authentischen Sprachfassung. „Reicht aus“ ist eine hinreichende Bedingung: Sind die
    Voraussetzungen erfüllt, ist die Grundlage genügend (`ja`); sonst sagt Z 3 nichts (`offen`), nie, die
    Grundlage genüge nicht. `zugrundeAuthentisch`: Zahl der der Genehmigung zugrunde gelegten authentischen
    Fassungen (die deutsche eingerechnet), `deutschZugrunde`: ob die deutsche Fassung darunter ist.
    @key art50/abs2/z3/satz1
    @key art50/abs2/z3/lita
    @key art50/abs2/z3/litb
    @key art50/abs2/z3/s1 -/
def sprachgrundlageGenuegt (authentischeSprachen : Nat) (deutschAuthentisch : Bool)
    (zugrundeAuthentisch : Nat) (deutschZugrunde uebersetzungDeutsch : Bool) : Wertung :=
  if 2 < authentischeSprachen then
    if deutschAuthentisch then
      (if deutschZugrunde && decide (2 ≤ zugrundeAuthentisch) then .ja else .offen)
    else
      (if decide (2 ≤ zugrundeAuthentisch) && uebersetzungDeutsch then .ja else .offen)
  else .offen

/-- Z 3 ist nie ein Nein: Ob die Grundlage genügt, wird nur bejaht oder bleibt offen. -/
theorem sprachgrundlage_nie_nein (n : Nat) (d : Bool) (z : Nat) (dz u : Bool) :
    sprachgrundlageGenuegt n d z dz u ≠ .nein := by
  unfold sprachgrundlageGenuegt
  repeat' split
  all_goals simp

/-- Grenzfälle: drei Sprachen ohne deutsche Fassung mit zwei Fassungen und Übersetzung genügen, ohne
    Übersetzung nicht (offen); bei deutscher Fassung genügen sie und eine weitere; bei zwei Sprachen gilt
    Z 3 nicht. -/
theorem sprachgrundlage_beispiele :
    sprachgrundlageGenuegt 3 false 2 false true = .ja ∧
    sprachgrundlageGenuegt 3 false 2 false false = .offen ∧
    sprachgrundlageGenuegt 3 false 1 false true = .offen ∧
    sprachgrundlageGenuegt 3 true 2 true false = .ja ∧
    sprachgrundlageGenuegt 3 true 2 false true = .offen ∧
    sprachgrundlageGenuegt 3 true 1 true false = .offen ∧
    sprachgrundlageGenuegt 2 true 2 true true = .offen ∧
    sprachgrundlageGenuegt 2 false 2 false true = .offen := by
  decide

/-- Art 50 Abs 3: Auf Beschlüsse des Nationalrates nach Abs 1 Z 1 und Abs 2 Z 4 ist Art 42 Abs 1 bis 4
    sinngemäß anzuwenden: Der Bundesrat kann Einspruch erheben, der Nationalrat kann bei Anwesenheit der Hälfte
    der Mitglieder beharren (`Bundesrat.ausgang`).
    @key art50/abs3 -/
def genehmigungsbeschlussAusgang (h : Bundesrat.Haltung) (beharrung : Option Nat) : Bundesrat.Ausgang :=
  Bundesrat.ausgang none h beharrung

/-- Der Einspruch des Bundesrates gegen die Genehmigung nach Abs 1 Z 1 ist nur aufschiebend. -/
theorem genehmigung_einspruch_aufschiebend (h : Bundesrat.Haltung) (a : Nat)
    (ha : 2 * a ≥ Verfassungsgesetz.mitglieder) :
    genehmigungsbeschlussAusgang h (some a) = .keinHindernis :=
  Bundesrat.einspruch_ist_nur_aufschiebend none h a ha

/-- Art 50 Abs 4: Staatsverträge nach Abs 1 Z 2 dürfen unbeschadet des Art 44 Abs 3 nur mit Genehmigung
    des Nationalrates und mit Zustimmung des Bundesrates abgeschlossen werden; beide Beschlüsse bedürfen jeweils
    der Anwesenheit von mindestens der Hälfte der Mitglieder und einer Mehrheit von zwei Dritteln der
    abgegebenen Stimmen. Das ist die Quorumsfunktion `EUBeschluesse.beschlussMitQuorum` (aus
    `Verfassungsgesetz.beschlossen` und `Bundesrat.zustimmungErteilt`), hier als Regel des Art 50 Abs 4
    benannt (Abkürzung, kein eigener Rumpf); `nr` und `br` sind (anwesend, ja, nein), `none`: nicht
    abgestimmt; `m` ist die Mitgliederzahl des Bundesrates. Die Volksabstimmung nach Art 44 Abs 3 steht bei
    `unionsvertragAbschlussMoeglich`.
    @key art50/abs4/satz2 -/
abbrev genehmigungEuVertragsaenderung (m : Nat) (nr br : Option (Nat × Nat × Nat)) : Bool :=
  EUBeschluesse.beschlussMitQuorum m nr br

/-- Art 50 Abs 4 Satz 1: Staatsverträge nach Abs 1 Z 2 dürfen unbeschadet des Art 44 Abs 3 nur mit
    Genehmigung des Nationalrates und mit Zustimmung des Bundesrates abgeschlossen werden (Quorum:
    `genehmigungEuVertragsaenderung`). Unbeschadet des Art 44 Abs 3 heißt: Ändert der Vertrag die
    Bundesverfassung als Gesamtänderung oder auf Verlangen eines Drittels als Teiländerung, braucht es
    zusätzlich die Volksabstimmung (`Gesetzgebung.volksabstimmungErforderlich`; nur Art 44 Abs 3 wird
    gelesen, ein Beschluss nach Art 43 zählt nicht) und deren Ergebnis (`Gesetzgebung.angenommen`). Ohne
    Quorum `nein`; ist eine erforderliche Volksabstimmung noch nicht durchgeführt, `offen`.
    @key art50/abs4/satz1 -/
def unionsvertragAbschlussMoeglich (m : Nat) (nr br : Option (Nat × Nat × Nat)) (volk : Gesetzgebung.Volk) : Wertung :=
  if genehmigungEuVertragsaenderung m nr br then
    (if decide (volk.aenderung ≠ .keine) &&
        Gesetzgebung.volksabstimmungErforderlich m { volk with nationalratBeschliesst := false } then
      (match Gesetzgebung.angenommen volk with
       | none => .offen
       | some true => .ja
       | some false => .nein)
    else .ja)
  else .nein

/-- Alle Ausgänge bei 50 Bundesratsmitgliedern und genügendem Quorum: Eine Gesamtänderung braucht die
    Volksabstimmung (noch nicht durchgeführt `offen`, angenommen `ja`, abgelehnt `nein`); eine Teiländerung
    ohne Verlangen und ein Vertrag ohne Verfassungsänderung nicht; ohne Quorum ist es `nein`. -/
theorem unionsvertrag_abschluss_faelle :
    unionsvertragAbschlussMoeglich 50 (some (92, 62, 30)) (some (25, 20, 5)) { aenderung := .gesamt } = .offen ∧
    unionsvertragAbschlussMoeglich 50 (some (92, 62, 30)) (some (25, 20, 5))
      { aenderung := .gesamt, ergebnis := some (10, 5) } = .ja ∧
    unionsvertragAbschlussMoeglich 50 (some (92, 62, 30)) (some (25, 20, 5))
      { aenderung := .gesamt, ergebnis := some (5, 10) } = .nein ∧
    unionsvertragAbschlussMoeglich 50 (some (92, 62, 30)) (some (25, 20, 5)) { aenderung := .teil } = .ja ∧
    unionsvertragAbschlussMoeglich 50 (some (92, 62, 30)) (some (25, 20, 5)) { } = .ja ∧
    unionsvertragAbschlussMoeglich 50 (some (91, 91, 0)) (some (25, 20, 5)) { } = .nein := by
  decide

/-- Das Quorum des Art 50 Abs 4 Satz 2 ist `EUBeschluesse.beschlussMitQuorum` und der allgemeine
    Zweikammerbaustein `ParlamentOrganisation.quorumBeiderKammern` (Art 30a): eine Regel. -/
theorem quorum_art50_gleich (m : Nat) (nr br : Option (Nat × Nat × Nat)) :
    genehmigungEuVertragsaenderung m nr br = EUBeschluesse.beschlussMitQuorum m nr br ∧
    genehmigungEuVertragsaenderung m nr br = ParlamentOrganisation.quorumBeiderKammern m nr br :=
  ⟨rfl, rfl⟩

/-- Jede Kammer ist notwendig. -/
theorem eu_vertrag_braucht_beide (m : Nat) (nr br : Option (Nat × Nat × Nat)) :
    genehmigungEuVertragsaenderung m none br = false ∧ genehmigungEuVertragsaenderung m nr none = false :=
  ⟨ParlamentOrganisation.quorum_braucht_nationalrat m br, ParlamentOrganisation.quorum_braucht_bundesrat m nr⟩

/-- Grenzfälle beidseitig bei 50 Mitgliedern des Bundesrates: Nationalrat 92 Anwesende mit 62 zu 30 und
    Bundesrat 25 Anwesende mit 20 zu 5 genügen; 91 Anwesende im Nationalrat, 24 im Bundesrat oder je 61 zu
    31 bzw. 16 zu 9 nicht. -/
theorem eu_vertrag_grenzen :
    genehmigungEuVertragsaenderung 50 (some (92, 62, 30)) (some (25, 20, 5)) = true ∧
    genehmigungEuVertragsaenderung 50 (some (91, 91, 0)) (some (25, 20, 5)) = false ∧
    genehmigungEuVertragsaenderung 50 (some (92, 61, 31)) (some (25, 20, 5)) = false ∧
    genehmigungEuVertragsaenderung 50 (some (92, 62, 30)) (some (24, 24, 0)) = false ∧
    genehmigungEuVertragsaenderung 50 (some (92, 62, 30)) (some (25, 16, 9)) = false := by
  decide

/-! ## Europäischer Stabilitätsmechanismus (Art 50a bis 50d) -/

/-- Beschlüsse im Europäischen Stabilitätsmechanismus, zu denen Art 50b etwas sagt. -/
inductive EsmBeschluss where
  /-- Art 50b Z 1: grundsätzlich Stabilitätshilfe gewähren. -/
  | stabilitaetshilfe
  /-- Art 50b Z 2: Veränderung des Stammkapitals, Anpassung des Darlehensvolumens, Abruf von Stammkapital. -/
  | stammkapital
  /-- Art 50b Z 3: Änderungen der Finanzhilfeinstrumente. -/
  | finanzhilfeinstrumente
  /-- Ein anderer Beschluss: Art 50b regelt ihn nicht. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Wie der österreichische Vertreter abstimmt. -/
inductive Abstimmung where
  /-- Zustimmung. -/
  | zustimmen
  /-- Enthaltung. -/
  | enthalten
  /-- Ablehnung. -/
  | ablehnen
  deriving DecidableEq, Repr

/-- Art 50b: Ein österreichischer Vertreter im Europäischen Stabilitätsmechanismus darf den drei genannten
    Beschlüssen nur zustimmen oder sich bei der Beschlussfassung enthalten, wenn ihn der Nationalrat auf Grund
    eines Vorschlages der Bundesregierung dazu ermächtigt hat (`ermaechtigt`: beides liegt vor). Ob eine Ablehnung zulässig ist, sagt Art 50b über die Pflicht ohne
    Ermächtigung (`vertreterMussAblehnen`) hinaus nicht (`offen`). Für einen sonstigen Beschluss sagt Art 50b
    nichts (`offen`).
    @key art50b/t1/satz1
    @key art50b/z1
    @key art50b/z2
    @key art50b/z3
    @key art50b/s1/satz1 -/
def vertreterDarf (b : EsmBeschluss) (a : Abstimmung) (ermaechtigt : Bool) : Wertung :=
  match b with
  | .sonstiger => .offen
  | _ => match a with
    | .ablehnen => .offen
    | _ => Wertung.ofBool ermaechtigt

/-- Ermächtigung durch den Nationalrat auf Vorschlag der Bundesregierung: beides ist nötig. -/
def ermaechtigtDurchNationalrat (vorschlagDerBundesregierung beschlussDesNationalrates : Bool) : Bool :=
  vorschlagDerBundesregierung && beschlussDesNationalrates

/-- Art 50b Schlussteil Satz 3: Ohne Ermächtigung des Nationalrates muss der österreichische Vertreter den
    Vorschlag für einen solchen Beschluss ablehnen.
    @key art50b/s1/satz3 -/
def vertreterMussAblehnen (b : EsmBeschluss) (ermaechtigt : Bool) : Wertung :=
  match b with
  | .sonstiger => .offen
  | _ => if ermaechtigt then .offen else .ja

/-- Ohne Ermächtigung ist Zustimmung und Enthaltung verboten; mit ihr sind sie erlaubt; mit ihr ist alles erlaubt; die Pflicht zur Ablehnung gilt
    genau ohne Ermächtigung; für sonstige Beschlüsse ist es offen. -/
theorem vertreter_beispiele :
    vertreterDarf .stabilitaetshilfe .zustimmen false = .nein ∧
    vertreterDarf .stammkapital .enthalten false = .nein ∧
    vertreterDarf .finanzhilfeinstrumente .ablehnen false = .offen ∧
    vertreterDarf .stabilitaetshilfe .zustimmen true = .ja ∧
    vertreterDarf .sonstiger .zustimmen false = .offen ∧
    vertreterMussAblehnen .stabilitaetshilfe false = .ja ∧
    vertreterMussAblehnen .stabilitaetshilfe true = .offen ∧
    vertreterMussAblehnen .sonstiger false = .offen := by
  decide

/-- Die Ermächtigung braucht Vorschlag und Beschluss. -/
theorem ermaechtigung_beide :
    ermaechtigtDurchNationalrat true true = true ∧ ermaechtigtDurchNationalrat true false = false ∧
    ermaechtigtDurchNationalrat false true = false := by
  decide

/-- Muss er ablehnen, darf er nicht zustimmen und nicht enthalten: die beiden Regeln hängen zusammen. -/
theorem muss_ablehnen_gdw_nicht_zustimmen (b : EsmBeschluss) (e : Bool) (h : b ≠ .sonstiger) :
    (vertreterMussAblehnen b e = .ja ↔ vertreterDarf b .zustimmen e = .nein) := by
  cases b <;> cases e <;> simp_all [vertreterMussAblehnen, vertreterDarf, Wertung.ofBool]

/-- Art 50c Abs 2 Satz 1: Hat der Nationalrat rechtzeitig eine Stellungnahme erstattet, hat der Vertreter
    sie bei Verhandlungen und Abstimmungen zu berücksichtigen (`ja`); „berücksichtigen“ heißt nicht „befolgen“.
    Ohne rechtzeitige Stellungnahme sagt der Satz nichts (`offen`).
    @key art50c/abs2/satz1 -/
def stellungnahmeZuBeruecksichtigen (rechtzeitigErstattet : Bool) : Wertung :=
  if rechtzeitigErstattet then .ja else .offen

/-- Art 50c Abs 2 Satz 2: Der zuständige Bundesminister hat dem Nationalrat nach der Abstimmung unverzüglich
    Bericht zu erstatten und ihm gegebenenfalls die Gründe mitzuteilen, aus denen die Stellungnahme nicht
    berücksichtigt wurde: Die Gründe sind mitzuteilen, wenn eine Stellungnahme erstattet und nicht
    berücksichtigt wurde.
    @key art50c/abs2/satz2 -/
def gruendeMitzuteilen (stellungnahmeErstattet beruecksichtigt : Bool) : Bool :=
  stellungnahmeErstattet && !beruecksichtigt

/-- Grenzfälle. -/
theorem stellungnahme_beispiele :
    stellungnahmeZuBeruecksichtigen true = .ja ∧ stellungnahmeZuBeruecksichtigen false = .offen ∧
    gruendeMitzuteilen true false = true ∧ gruendeMitzuteilen true true = false ∧
    gruendeMitzuteilen false false = false := by
  decide

end AustrianLawLean.BVG.Staatsvertraege
