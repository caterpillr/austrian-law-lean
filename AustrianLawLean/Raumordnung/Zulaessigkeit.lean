import AustrianLawLean.Raumordnung.Plan
import AustrianLawLean.Bauordnung

/-!
# Darf ich auf meinem Grundstück bauen? Die Widmung als Voraussetzung der Baubewilligung (neun Länder)

Ein Bauvorhaben braucht zuerst die passende Widmung im Flächenwidmungsplan; dann verlangt die Bauordnung ein
Verfahren (Baubewilligung, Anzeige, Mitteilung oder nichts, siehe `Bauordnung`). Dieses Modul prüft den ersten
Schritt nach den Bauordnungen und Raumordnungsgesetzen der neun Länder und hängt den zweiten daran. Die
Rechtsfolge ist ein Typ (`Pruefung`, `Antwort`), nicht ein Bool: „Das Modell weiß es nicht“ ist kein „erlaubt“.

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Die Fassung vom 1. Jänner 2027
ist in den gelesenen Gesetzen gleich (`ris.py gesetz ... --datum 2027-01-01`: dieselben Dokumentnummern); einzige Ausnahme ist § 5 der NÖ Bauordnung 2014 (anderes Dokument ab 1. Jänner 2027), der hier nicht zitiert wird.

| Land | Bestimmung | RIS-Dokument |
|---|---|---|
| Wien | Bauordnung für Wien §§ 4 Abs 1, 10 Abs 2 | `LWI40013164`, `LWI40000089` |
| Niederösterreich | NÖ Bauordnung 2014 § 20 Abs 1 | `LNO40085458` |
| Oberösterreich | Oö. Bauordnung 1994 § 30 Abs 6; Oö. Raumordnungsgesetz 1994 § 37 Abs 2 | `LOO40022394`, `LOO40021978` |
| Salzburg | Baupolizeigesetz 1997 § 9 Abs 1; Salzburger Raumordnungsgesetz 2009 §§ 37 Abs 5, 45 | `LSB40029653`, `LSB40019987`, `LSB40025134` |
| Steiermark | Steiermärkisches Baugesetz § 5 Abs 1 | `LST40001048` |
| Tirol | Tiroler Bauordnung 2022 § 34 Abs 3; Tiroler Raumordnungsgesetz 2022 §§ 35 Abs 4, 52 Abs 2 | `LTI40055075`, `LTI40051972`, `LTI40051981` |
| Vorarlberg | Baugesetz § 23 Abs 1, 2; Raumplanungsgesetz § 22 Abs 1, 3 | `LVB40042504`, `LVB40044472` |
| Kärnten | Kärntner Bauordnung 1996 §§ 13 Abs 2, 17 Abs 2 | `LKT40019707`, `LKT40019708` |
| Burgenland | Burgenländisches Baugesetz 1997 § 17 Abs 3c | `LBG40029791` |

Zitate (Wortlaut RIS):
* **Wien, § 4 Abs 1 (`LWI40013164`):** „[…] die Flächenwidmungspläne begründen unmittelbar weder Rechte noch Verpflichtungen.“ **§ 10 Abs 2 (`LWI40000089`):** „In allen übrigen Fällen sind die im Zeitpunkt der Antragstellung geltenden Bestimmungen des Bebauungsplanes einzuhalten, sofern dieses Gesetz keine Ausnahmen vorsieht.“
* **Niederösterreich, § 20 Abs 1 (`LNO40085458`):** „Die Baubehörde hat bei Anträgen auf Baubewilligung vorerst zu prüfen , ob dem Bauvorhaben entgegensteht: 1. die im Flächenwidmungsplan festgelegte Widmungsart des Baugrundstücks, seine Erklärung zur Vorbehaltsfläche oder Aufschließungszone, sofern das Vorhaben nicht der Erfüllung einer Freigabebedingung dient, 2. der Bebauungsplan, 3. der Zweck einer Bausperre,“
* **Oberösterreich, § 30 Abs 6 (`LOO40022394`):** „Der Baubewilligungsantrag ist von der Baubehörde ohne Durchführung einer Bauverhandlung abzuweisen, wenn sich auf Grund der Prüfung durch die Baubehörde schon aus dem Antrag oder dem Bauplan ergibt, daß das Bauvorhaben 1. zwingenden Bestimmungen eines Flächenwidmungsplans, eines Bebauungsplans, einer Erklärung zum Neuplanungsgebiet oder einer rechtskräftigen Bauplatzbewilligung widerspricht, oder“. **Raumordnungsgesetz § 37 Abs 2 (`LOO40021978`):** „Generelle und individuelle Verwaltungsakte der Gemeinde im Rahmen des durch Landesgesetze umschriebenen eigenen Wirkungsbereiches dürfen einem Flächenwidmungsplan oder Bebauungsplan nicht widersprechen.“
* **Salzburg, Baupolizeigesetz § 9 Abs 1 (`LSB40029653`):** „Die Bewilligung ist zu versagen, wenn die bauliche Maßnahme vom Standpunkt des öffentlichen Interesses unzulässig erscheint. Dies ist der Fall, wenn 1. die bauliche Maßnahme der durch den Flächenwidmungsplan gegebenen Widmung oder der jeweiligen Kennzeichnung widerspricht, sofern es sich nicht um eine im Einzelfall zulässige Verwendung (§§ 40 Abs. 4, 46 und 47 ROG 2009) handelt;“ **Raumordnungsgesetz § 45 Abs 1, 2 (`LSB40025134`):** „Ab Inkrafttreten des Flächenwidmungsplans dürfen Bauplatzerklärungen und nach baurechtlichen Vorschriften des Landes erforderliche Bewilligungen nur in Übereinstimmung mit den Festlegungen im Flächenwidmungsplan (Widmungen und Kennzeichnungen) erteilt werden.“ „Der Nachweis, dass ein Vorhaben der festgelegten Widmung entspricht, ist vom Bewilligungswerber zu erbringen.“ **§ 37 Abs 5 (`LSB40019987`):** „Die Erteilung einer Bauplatzerklärung oder Baubewilligung ist in Aufschließungsgebieten und -zonen erst nach deren Freigabe zulässig.“
* **Steiermark, Baugesetz § 5 Abs 1 (`LST40001048`):** „Eine Grundstücksfläche ist als Bauplatz für die vorgesehene Bebauung geeignet, wenn 1. eine Bebauung nach dem Steiermärkischen Raumordnungsgesetz zulässig ist,“
* **Tirol, Bauordnung § 34 Abs 3 (`LTI40055075`):** „Das Bauansuchen ist ohne weiteres Verfahren abzuweisen, wenn bereits aufgrund des Ansuchens offenkundig ist, dass a) das Bauvorhaben, 1. außer im Fall von Gebäuden im Sinn des § 1 Abs. 3 lit. d dem Flächenwidmungsplan,“ **Raumordnungsgesetz § 35 Abs 4 (`LTI40051972`):** „Die Vereinbarkeit eines Bauvorhabens mit der im Flächenwidmungsplan festgelegten Widmung ist nach der Art, dem Verwendungszweck und den Verkehrsauswirkungen der jeweiligen baulichen Anlage sowie nach jenen Maßnahmen zum Schutz der Bevölkerung, deren Durchführung technisch möglich und rechtlich sichergestellt ist, zu beurteilen.“ **§ 52 Abs 2 (`LTI40051981`):** „Auf Vorbehaltsflächen für den Gemeinbedarf dürfen nur Gebäude und sonstige bauliche Anlagen, die dem jeweiligen vorbehaltenen Verwendungszweck entsprechen, samt den dazugehörenden Nebengebäuden und Nebenanlagen errichtet werden.“
* **Vorarlberg, Baugesetz § 23 (`LVB40042504`):** Abs 1: „Auf schriftlichen Antrag hat die Behörde bei Bauvorhaben nach § 18 eine Vorprüfung durchzuführen.“ Abs 2: „Bei der Vorprüfung hat die Behörde zu prüfen, ob dem Bauvorhaben a) eine Verordnung nach dem Raumplanungsgesetz oder b) offensichtlich unbehebbare Hindernisse“. **Raumplanungsgesetz § 22 (`LVB40044472`):** „Im eigenen Wirkungsbereich der Gemeinde ergehende Bescheide aufgrund von Landesgesetzen dürfen dem Flächenwidmungsplan nicht widersprechen.“ „Entgegen den Bestimmungen der Abs. 1 und 2 erlassene Bescheide sind mit Nichtigkeit bedroht.“
* **Kärnten, Bauordnung § 13 Abs 2 (`LKT40019707`):** „Bei der Vorprüfung hat die Behörde festzustellen, ob dem Vorhaben a) der Flächenwidmungsplan, b) der Bebauungsplan,“. **§ 17 Abs 2 (`LKT40019708`):** „Bei Vorhaben nach § 6 lit. a bis c darf die Baubewilligung darüber hinaus nur erteilt werden, wenn kein Grund nach § 13 Abs. 2 entgegensteht“.
* **Burgenland, Baugesetz § 17 Abs 3c (`LBG40029791`):** „Auf Grund der vollständig vorgelegten Unterlagen im Sinne des Abs. 3a hat die Behörde insbesondere zu prüfen: 1. die Übereinstimmung des Bauvorhabens mit dem Flächenwidmungsplan, dem Bebauungsplan/Teilbebauungsplan und den Bebauungsrichtlinien,“

## Rechtsprechung

* **VwGH Ra 2022/05/0140 (16. 9. 2022), Rechtssatz 3 (`ECLI:AT:VWGH:2022:RA2022050140.L03`), zu § 30 Abs 6 Z 1 Oö. BauO 1994:** »Nach seinem eindeutigen Wortlaut verlangt § 30 Abs. 6 Z 1 OÖ BauO 1994, dass ein Bauvorhaben (unter anderem) auf seine Konformität mit den zwingenden Bestimmungen des Flächenwidmungsplanes hin zu prüfen ist.« Das bestätigt den Wortlaut (Quelle, kein Rechtsprechungssatz des Modells). Abfrage: `ris.py judikatur "Oö. BauO 1994 §30" --gericht Vwgh --text` (71 Treffer, die ersten zehn gelesen). Zu den übrigen acht Ländern wurde keine Rechtsprechung abgefragt (Lücke).
* **Abgefragt (Issue #134, Stand 9. 12. 2026), ohne einschlägigen Fund:** VwGH „Vorbehaltsfläche“ (6 Rechtssätze, keiner zu § 20 NÖ BO 2014 oder § 22 NÖ ROG 2014: Tirol, Vorarlberg, Oö. Abgabenrecht), „Vorbehaltsfläche Kindergarten“ und „Vorbehaltswidmung“ (0 Treffer); VwGH zu `BauO NÖ 2014 §20` (Ra 2024/05/0076, Ra 2021/05/0174, Ra 2021/05/0073, Ra 2019/05/0232: Natur- und Grundwasserprüfung, Parteistellung in der Vorprüfung, Werbeanlage, nicht zur Vorbehaltsfläche), `ROG NÖ 1976 §20` (Enteignung, Entschädigung, Verkehrsfläche) und `BauO NÖ 1996 §20` (50 Treffer, kein „Vorbehalt“); VfGH „Vorbehaltsfläche“ (11 Treffer, keiner zu Niederösterreich); LVwG Niederösterreich „Vorbehaltsfläche Baubewilligung“ (die 34 durchgesehenen Entscheidungen 2024 bis 2026 zitieren nur den Wortlaut des § 20 Abs 1 Z 1, keine bewilligt oder versagt ein Vorhaben auf einer Vorbehaltsfläche). Frühere Fassungen (NÖ BO 1996 § 20, NÖ ROG 1976 §§ 19, 20) sind in der OGD-Landesrecht-Schnittstelle nicht abrufbar; die Materialien liegen auf noe-landtag.gv.at (nicht erreichbar). Die Frage, ob in Niederösterreich jedes Vorhaben auf einer Vorbehaltsfläche oder nur eines gegen den Vorbehaltszweck der Bewilligung entgegensteht, bleibt offen; das Modell folgt weiter der Lesart über § 22 Abs 3 NÖ ROG 2014 (Wortlaut: soweit sie nicht dem Vorbehaltszweck widerspricht). Das Modell kennt nur `Sachverhalt.dientVorbehaltszweck`; ein Vorhaben, das dem Zweck weder dient noch widerspricht (Gartenhaus auf der Kindergartenfläche), müsste der Anwender selbst einordnen.

## Befunde

* **Außer in Wien steht die Widmung der Baubewilligung unmittelbar entgegen (`widerspruch_gruenland_wohnhaus`, `widerspruch_nie_verfahren`):** Passt das Vorhaben nicht zur Widmung (ein Wohnhaus auf Grünland), ist der Antrag in Niederösterreich, Oberösterreich, Salzburg, Steiermark, Tirol, Kärnten und im Burgenland nach dem Wortlaut zu prüfen und abzuweisen beziehungsweise zu versagen; Vorarlberg verbietet in § 22 Abs 1 Raumplanungsgesetz einen widersprechenden Bescheid. Das Modell gibt dann kein Verfahren der Bauordnung mehr aus.
* **Wien: Der Flächenwidmungsplan wirkt nicht unmittelbar (`wien_nie_verfahren`).** Die Bauordnung für Wien sagt, die Flächenwidmungspläne begründeten „unmittelbar weder Rechte noch Verpflichtungen“; für das Bauvorhaben maßgebend ist der Bebauungsplan (§ 10 Abs 2). Das Modell antwortet für Wien `Pruefung.nichtUnmittelbar` und gibt keine Zulässigkeit aus.
* **Aufschließungsgebiet, Vorbehaltsfläche, Bausperre: Nur wenige Länder sind gelesen (`aufschliessung_noe_sbg`, `bausperre_nur_noe`):** Eine nicht freigegebene Aufschließungszone steht der Baubewilligung in Niederösterreich (§ 20 Abs 1 Z 1 NÖ BO) und Salzburg (§ 37 Abs 5 ROG) entgegen, ein Vorhaben gegen den Vorbehaltszweck in Tirol (§ 52 Abs 2) und, nach einer Lesart des Wortlauts „Erklärung zur Vorbehaltsfläche“, in Niederösterreich (§ 20 Abs 1 Z 1), die Bausperre in Niederösterreich (§ 20 Abs 1 Z 3). In den übrigen Ländern ist die Wirkung für das Modell nicht gelesen: Das Modell antwortet `Pruefung.nichtModelliert`, nicht „zulässig“ (`kennzeichnung_ohne_wirkung_nie_zulaessig`). In Vorarlberg bedürfen Vorhaben, die der Vorbehaltsfläche widersprechen, der Genehmigung des Gemeindevorstands (§ 20 Abs 3 Raumplanungsgesetz, im Modell nicht abgebildet, daher `nichtModelliert`); in Salzburg bedürfen Veränderungen von Vorbehaltsflächen der Bewilligung der Gemeinde (§ 41 Abs 3 ROG 2009).
* **Auch bei bestandener Widmungsprüfung ist noch nichts bewilligt (`antwort_verfahren_nur_ohne_widerspruch`):** Die Antwort `Antwort.verfahren` heißt nur: Die Widmung steht nach diesem Modell nicht entgegen; ob die Bauordnung eine Bewilligung, Anzeige oder Mitteilung verlangt, sagt `Bauordnung.verfahren`, und die übrigen Voraussetzungen (Bebauungsplan, Abstände, Bauplatz, Nachbarn) prüft das Modell nicht.

* **Ist die Widmungsart im Land nicht genannt, antwortet das Modell offen, nicht mit einem Verbot (`widmung_unbekannt_offen`):** `Plan.arten` listet nur die Hauptwidmungen des Wortlauts; Unterarten wie die Salzburger Sonderfläche (Kategorie des Baulandes, § 30 ROG 2009) kennt das Modell nicht als eigene Art.

**Annahmen:** (1) Ob das Vorhaben zur Widmungsart passt (`Sachverhalt.vorhabenPasst`), ist ein unbestimmter Rechtsbegriff und Eingabe (Tirol § 35 Abs 4: nach Art, Verwendungszweck und Verkehrsauswirkungen), ebenso ob ein Aufschließungsgebiet freigegeben, ob die Fläche Vorbehaltsfläche und ob eine Bausperre verordnet ist. Ein Wohnhaus „passt“ nicht zum Grünland, außer es dient einem land- oder forstwirtschaftlichen Betrieb (Oberösterreich § 30 Abs 5 Oö. ROG 1994, `LOO40021975`: „Im Grünland dürfen nur Bauwerke und Anlagen errichtet werden, die nötig sind, um dieses bestimmungsgemäß zu nutzen.“). (2) Die Widmungsart des Grundstücks wird für `Bauordnung.verfahren` in `Lage.widmung` übernommen (`zuWidmung`: Bauland, Grünland; sonst `Widmung.sonstige`). (3) Der „Weg“ (`weg`) beschreibt nur, wo der Wortlaut den Widerspruch zum Plan behandelt; er ändert das Ergebnis nicht. Die Ausnahmen (Salzburg §§ 40 Abs 4, 46, 47 ROG, Tirol § 1 Abs 3 lit. d TBO, Wien Abweichungen) sind nicht modelliert.

## Novellen

Tirol, LGBl. Nr. 107/2026 (Art 1, in Kraft ab 1. Jänner 2027) ändert beim Tiroler Raumordnungsgesetz 2022 die §§ 104, 106, 108,
110 und 112 bis 114 (Bodenfonds). Diese Bestimmungen sind hier nicht modelliert.

## Nicht modelliert

* Ausnahmen und Einzelbewilligungen (Salzburg §§ 46, 47 ROG, Vorarlberg § 22 Abs 2 Ausnahmebewilligung), widmungswidrige Bestandsbauten, Entschädigung.
* Der Bebauungsplan (in Wien maßgebend), Bauplatzerklärung, Aufschließung, Bauverbot, Nachbarrechte, Naturschutz, die übrigen Bewilligungsvoraussetzungen der Bauordnungen.
* Das Verfahren im Einzelnen: Vorprüfung auf Antrag in Vorarlberg, Fristen der Behörde, Rechtsmittel; Nichtigkeit eines widmungswidrigen Bescheids (Salzburg § 45 Abs 3 ROG, Vorarlberg § 22 Abs 3 Raumplanungsgesetz) nur im Dateikopf genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Widmung als Voraussetzung der Baubewilligung in neun Ländern, verbunden mit `Bauordnung.verfahren` (Oö. BauO § 30 Abs 6, Salzburger BauPolG § 9, NÖ BO § 20, Tiroler BO § 34, Wiener BO § 4, VwGH Ra 2022/05/0140) | `wien_nie_verfahren`, `widerspruch_nie_verfahren`, `verboten_nie_keinWiderspruch`, `aufschliessung_noe_sbg`, `bausperre_nur_noe`

namespace AustrianLawLean.Raumordnung.Zulaessigkeit

open Grundlagen Grundlagen.Bauen Plan

/-- Die Umstände des Grundstücks nach dem Flächenwidmungsplan. -/
structure Sachverhalt where
  /-- Die Widmungsart des Baugrundstücks im Flächenwidmungsplan. -/
  art : Art
  /-- Das Vorhaben passt zur Widmungsart (unbestimmter Rechtsbegriff, Eingabe). -/
  vorhabenPasst : Bool
  /-- Das Grundstück liegt in einem Aufschließungsgebiet oder einer Aufschließungszone, die nicht freigegeben ist. In Niederösterreich steht die Zone nur entgegen, „sofern das Vorhaben nicht der Erfüllung einer Freigabebedingung dient“ (§ 20 Abs 1 Z 1 NÖ BO): Dient das Vorhaben der Freigabebedingung, ist hier `false` einzusetzen (Eingabe). -/
  aufschliessungNichtFreigegeben : Bool
  /-- Das Grundstück ist als Vorbehaltsfläche gewidmet beziehungsweise gekennzeichnet. -/
  vorbehaltsflaeche : Bool
  /-- Das Vorhaben dient dem Vorbehaltszweck (Eingabe). In Niederösterreich sagt § 20 Abs 1 Z 1 NÖ BO nur „seine Erklärung zur Vorbehaltsfläche“; dass ein Vorhaben im Sinn des Vorbehaltszwecks nicht entgegensteht, ist Lesart (nach § 22 Abs 1, 3 NÖ ROG 2014). -/
  dientVorbehaltszweck : Bool
  /-- Für das Gebiet gilt eine Bausperre. -/
  bausperre : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung der Widmung für das Vorhaben. `keinWiderspruch` heißt nur: Die Widmung steht nach dem Modell nicht entgegen. -/
inductive Pruefung
  /-- Die Widmung steht dem Vorhaben nicht entgegen. -/
  | keinWiderspruch
  /-- Das Vorhaben widerspricht der Widmungsart (Antrag abzuweisen beziehungsweise Bewilligung zu versagen). -/
  | widerspruch
  /-- Das Land nennt die Widmungsart im gelesenen Wortlaut nicht (zum Beispiel Bauerwartungsfläche außerhalb Vorarlbergs, Sondergebiet in Salzburg, wo die Sonderfläche eine Kategorie des Baulandes ist): das Modell weiß es nicht (`Antwort.offen`), es verbietet nichts. -/
  | widmungUnbekannt
  /-- Das Grundstück liegt in einem nicht freigegebenen Aufschließungsgebiet. -/
  | aufschliessungsgebiet
  /-- Das Vorhaben widerspricht dem Vorbehaltszweck der Vorbehaltsfläche. -/
  | vorbehaltsflaeche
  /-- Eine Bausperre steht dem Vorhaben entgegen. -/
  | bausperre
  /-- Der Flächenwidmungsplan wirkt nicht unmittelbar (Wien § 4 Abs 1 BO). -/
  | nichtUnmittelbar
  /-- Die Wirkung der Kennzeichnung ist im Land nicht gelesen: das Modell weiß es nicht. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Wo der Wortlaut des Landes den Widerspruch zum Flächenwidmungsplan behandelt. -/
inductive Weg
  /-- Abweisung, wenn der Widerspruch schon aus dem Antrag ersichtlich ist: Oberösterreich § 30 Abs 6 „ohne Durchführung einer Bauverhandlung“, Tirol § 34 Abs 3 „ohne weiteres Verfahren“. -/
  | abweisungOhneVerfahren
  /-- Bewilligung zu versagen (Salzburg § 9 Abs 1 Baupolizeigesetz, § 45 Abs 1 ROG). -/
  | versagung
  /-- Vorprüfung (Niederösterreich § 20 Abs 1, Kärnten § 13 Abs 2, Vorarlberg § 23 auf Antrag). -/
  | vorpruefung
  /-- Bauplatzeignung (Steiermark § 5 Abs 1 Z 1). -/
  | bauplatzeignung
  /-- Prüfpunkt im Bewilligungsverfahren (Burgenland § 17 Abs 3c Z 1). -/
  | pruefpunkt
  /-- Nur über den Bebauungsplan (Wien § 4 Abs 1, § 10 Abs 2). -/
  | nurBebauungsplan
  deriving DecidableEq, Repr

/-- Wie das Land den Widerspruch behandelt. -/
def weg : Bundesland → Weg
  | .wien => .nurBebauungsplan
  | .niederoesterreich => .vorpruefung
  | .oberoesterreich => .abweisungOhneVerfahren
  | .salzburg => .versagung
  | .steiermark => .bauplatzeignung
  | .tirol => .abweisungOhneVerfahren
  | .vorarlberg => .vorpruefung
  | .kaernten => .vorpruefung
  | .burgenland => .pruefpunkt

/-- Länder, in denen eine nicht freigegebene Aufschließungszone der Baubewilligung entgegensteht (Niederösterreich § 20 Abs 1 Z 1 NÖ BO, Salzburg § 37 Abs 5 ROG). -/
def aufschliessungSperrtIn : List Bundesland := [.niederoesterreich, .salzburg]

/-- Länder, in denen ein Vorhaben gegen den Vorbehaltszweck der Baubewilligung entgegensteht (Tirol § 52 Abs 2 TROG nach dem Wortlaut; Niederösterreich § 20 Abs 1 Z 1 NÖ BO: Wortlaut „Erklärung zur Vorbehaltsfläche“, die Beschränkung auf Vorhaben gegen den Vorbehaltszweck ist Lesart). -/
def vorbehaltSperrtIn : List Bundesland := [.niederoesterreich, .tirol]

/-- Länder, in denen eine Bausperre der Baubewilligung entgegensteht (Niederösterreich § 20 Abs 1 Z 3 NÖ BO). -/
def bausperreSperrtIn : List Bundesland := [.niederoesterreich]

/-- Die Prüfung der Widmung für ein Vorhaben: Wien nicht unmittelbar; sonst Widmungsart bekannt, Vorhaben passt, dann die Kennzeichnungen (Aufschließung, Vorbehalt, Bausperre), soweit das Land sie im gelesenen Wortlaut regelt. -/
def pruefe (land : Bundesland) (s : Sachverhalt) : Pruefung :=
  if land = .wien then .nichtUnmittelbar
  else if kennt land s.art = false then .widmungUnbekannt
  else if s.vorhabenPasst = false then .widerspruch
  else if s.aufschliessungNichtFreigegeben = true then
    (if land ∈ aufschliessungSperrtIn then .aufschliessungsgebiet else .nichtModelliert)
  else if s.vorbehaltsflaeche = true ∧ s.dientVorbehaltszweck = false then
    (if land ∈ vorbehaltSperrtIn then .vorbehaltsflaeche else .nichtModelliert)
  else if s.bausperre = true then
    (if land ∈ bausperreSperrtIn then .bausperre else .nichtModelliert)
  else .keinWiderspruch

/-- Die Widmungsart des Grundstücks als `Widmung` der gemeinsamen Typen (Bauland, Grünland, sonst `sonstige`). -/
def zuWidmung : Art → Widmung
  | .bauland => .bauland
  | .gruenland => .gruenland
  | _ => .sonstige

/-- Die Antwort auf „Darf ich bauen?“ -/
inductive Antwort
  /-- Die Widmung (oder ihre Kennzeichnung) verbietet das Vorhaben. -/
  | verboten (grund : Pruefung)
  /-- Das Modell weiß es nicht (Wien: nur Bebauungsplan; Kennzeichnung nicht gelesen; Widmungsart im Wortlaut des Landes nicht genannt). -/
  | offen (grund : Pruefung)
  /-- Die Widmung steht nicht entgegen; die Bauordnung verlangt dieses Verfahren. -/
  | verfahren (v : Verfahren)
  /-- Die Widmung steht nicht entgegen; das Verfahren kennt `Bauordnung.verfahren` nicht (Abgrenzung nicht modelliert). -/
  | verfahrenUnbekannt
  deriving DecidableEq, Repr

/-- Darf ich bauen? Zuerst die Widmung (`pruefe`), dann das Verfahren der Bauordnung (`Bauordnung.verfahren`) für Vorhaben und Lage. -/
def antwort (land : Bundesland) (s : Sachverhalt) (v : Vorhaben) (l : Lage) : Antwort :=
  match pruefe land s with
  | .keinWiderspruch =>
    (match Bauordnung.verfahren land v { l with widmung := zuWidmung s.art } with
     | some x => .verfahren x
     | none => .verfahrenUnbekannt)
  | .nichtUnmittelbar => .offen .nichtUnmittelbar
  | .nichtModelliert => .offen .nichtModelliert
  | .widmungUnbekannt => .offen .widmungUnbekannt
  | p => .verboten p

/-- Befund: Ein Verfahren der Bauordnung wird nur ausgegeben, wenn die Widmung nach dem Modell nicht entgegensteht. -/
theorem antwort_verfahren_nur_ohne_widerspruch (land : Bundesland) (s : Sachverhalt) (v : Vorhaben)
    (l : Lage) (x : Verfahren) (h : antwort land s v l = .verfahren x) :
    pruefe land s = .keinWiderspruch := by
  unfold antwort at h
  cases hp : pruefe land s <;> first | exact rfl | (simp [hp] at h)

/-- Befund: Für Wien gibt das Modell nie ein Verfahren aus: Der Flächenwidmungsplan wirkt nicht unmittelbar. -/
theorem wien_nie_verfahren (s : Sachverhalt) (v : Vorhaben) (l : Lage) :
    antwort .wien s v l = .offen .nichtUnmittelbar := by
  simp [antwort, pruefe]

/-- Befund: Passt das Vorhaben nicht zur Widmungsart, ist die Antwort außer in Wien ein Verbot, nie ein Verfahren. -/
theorem widerspruch_nie_verfahren (land : Bundesland) (s : Sachverhalt) (v : Vorhaben) (l : Lage)
    (hw : land ≠ .wien) (hk : kennt land s.art = true) (hp : s.vorhabenPasst = false) :
    antwort land s v l = .verboten .widerspruch := by
  simp [antwort, pruefe, hw, hk, hp]

/-- Befund: Die Antwort `verboten` kommt nur zustande, wenn die Prüfung den Widerspruch zur Widmung, die Aufschließung, den Vorbehalt oder die Bausperre als Grund nennt (nie `keinWiderspruch`, nie eine nicht gelesene Wirkung). -/
theorem verboten_nie_keinWiderspruch (land : Bundesland) (s : Sachverhalt) (v : Vorhaben) (l : Lage)
    (g : Pruefung) (h : antwort land s v l = .verboten g) : g ≠ .keinWiderspruch := by
  unfold antwort at h
  cases hp : pruefe land s <;> simp only [hp] at h <;>
    first
    | (split at h <;> cases h)
    | (injection h with h1; subst h1; decide)
    | (cases h)

/-- Befund: Nennt der Wortlaut des Landes die Widmungsart nicht (`kennt land s.art = false`), ist die Antwort außer in Wien `offen`, nie ein Verbot und nie ein Verfahren. -/
theorem widmung_unbekannt_offen (land : Bundesland) (s : Sachverhalt) (v : Vorhaben) (l : Lage)
    (hw : land ≠ .wien) (hk : kennt land s.art = false) :
    antwort land s v l = .offen .widmungUnbekannt := by
  simp [antwort, pruefe, hw, hk]

/-- Befund: Eine Kennzeichnung, deren Wirkung das Modell nicht gelesen hat, führt nie zu „zulässig“: Ein nicht freigegebenes Aufschließungsgebiet ergibt in den Ländern außerhalb von Niederösterreich und Salzburg (und ohne Widerspruch zur Widmungsart) `Pruefung.nichtModelliert`. -/
theorem kennzeichnung_ohne_wirkung_nie_zulaessig (land : Bundesland) (s : Sachverhalt)
    (hw : land ≠ .wien) (hk : kennt land s.art = true) (hp : s.vorhabenPasst = true)
    (ha : s.aufschliessungNichtFreigegeben = true) (hl : land ∉ aufschliessungSperrtIn) :
    pruefe land s = .nichtModelliert := by
  simp [pruefe, hw, hk, hp, ha, hl]

/-- Befund: Die Aufschließungszone sperrt nur in Niederösterreich und Salzburg. -/
theorem aufschliessung_noe_sbg (land : Bundesland) (s : Sachverhalt)
    (hw : land ≠ .wien) (hk : kennt land s.art = true) (hp : s.vorhabenPasst = true)
    (ha : s.aufschliessungNichtFreigegeben = true) :
    pruefe land s = .aufschliessungsgebiet ↔ (land = .niederoesterreich ∨ land = .salzburg) := by
  cases land <;> simp [pruefe, hk, hp, ha, aufschliessungSperrtIn] at hw ⊢

/-- Befund: Eine Bausperre als Grund (`Pruefung.bausperre`) ergibt das Modell nur in Niederösterreich. -/
theorem bausperre_nur_noe (land : Bundesland) (s : Sachverhalt)
    (hw : land ≠ .wien) (hk : kennt land s.art = true) (hp : s.vorhabenPasst = true)
    (ha : s.aufschliessungNichtFreigegeben = false)
    (hv : ¬ (s.vorbehaltsflaeche = true ∧ s.dientVorbehaltszweck = false))
    (hb : s.bausperre = true) :
    pruefe land s = .bausperre ↔ land = .niederoesterreich := by
  cases land <;> simp [pruefe, hk, hp, ha, hv, hb, bausperreSperrtIn] at hw ⊢

/-- Ein Wohnhaus auf Grünland (Widmung passt nicht), ohne weitere Kennzeichnung. -/
def wohnhausAufGruenland : Sachverhalt := ⟨.gruenland, false, false, false, false, false⟩

/-- Ein Wohnhaus im Bauland (Widmung passt), ohne weitere Kennzeichnung. -/
def wohnhausImBauland : Sachverhalt := ⟨.bauland, true, false, false, false, false⟩

/-- Befund: Ein Wohnhaus, das zur Grünlandwidmung nicht passt (Annahme `vorhabenPasst = false`: kein Wohnhaus eines land- oder forstwirtschaftlichen Betriebs), ist in jedem Land außer Wien verboten; in Wien antwortet das Modell nicht. -/
theorem widerspruch_gruenland_wohnhaus (land : Bundesland) (v : Vorhaben) (l : Lage) :
    antwort land wohnhausAufGruenland v l =
      (if land = .wien then .offen .nichtUnmittelbar else .verboten .widerspruch) := by
  cases land <;> simp [antwort, pruefe, wohnhausAufGruenland, kennt, Plan.arten]

/-- Beispiele (Nicht-Leerheit): Jeder Ausgang von `Antwort` wird erreicht. Das Gartenhaus mit 10 m² im Bauland ist in Salzburg frei (`Verfahren.frei`), in Vorarlberg anzeigepflichtig; das Wohnhaus auf Grünland ist in Salzburg verboten, in Wien offen; im nicht freigegebenen Aufschließungsgebiet in Niederösterreich verboten, in Kärnten offen; eine Bauerwartungsfläche nennt Salzburg nicht: offen. -/
example :
    antwort .salzburg wohnhausImBauland (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .verfahren .frei ∧
    antwort .vorarlberg wohnhausImBauland (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .verfahren .anzeige ∧
    antwort .salzburg wohnhausAufGruenland (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .verboten .widerspruch ∧
    antwort .wien wohnhausAufGruenland (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten =
      .offen .nichtUnmittelbar ∧
    antwort .niederoesterreich ⟨.bauland, true, true, false, false, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .verboten .aufschliessungsgebiet ∧
    antwort .kaernten ⟨.bauland, true, true, false, false, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .offen .nichtModelliert ∧
    antwort .salzburg ⟨.bauerwartung, true, false, false, false, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .offen .widmungUnbekannt ∧
    antwort .tirol ⟨.bauland, true, false, true, false, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .verboten .vorbehaltsflaeche ∧
    antwort .niederoesterreich ⟨.bauland, true, false, false, false, true⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .verboten .bausperre ∧
    antwort .oberoesterreich wohnhausImBauland (.carport (qm 20) 250) Lage.hausgarten =
      .verfahren .anzeige ∧
    antwort .salzburg wohnhausImBauland (.carport (qm 20) 250) Lage.hausgarten =
      .verfahrenUnbekannt := by
  decide

/-- Issue #134 (Niederösterreich, Vorbehaltsfläche): Beide Lesarten am selben Grundstück (Bauland, Vorbehaltsfläche, Gartenhaus mit 10 m²). Gilt das Gartenhaus als dem Vorbehaltszweck widersprechend (`dientVorbehaltszweck = false`, Lesart: jedes Vorhaben, das nicht dient), steht § 20 Abs 1 Z 1 NÖ BO entgegen; gilt es als nicht widersprechend (`true`, Lesart über § 22 Abs 3 NÖ ROG 2014), bleibt nur das Verfahren der Bauordnung. Zum Vergleich: in Kärnten (Wirkung nicht gelesen) antwortet das Modell offen. -/
example :
    antwort .niederoesterreich ⟨.bauland, true, false, true, false, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .verboten .vorbehaltsflaeche ∧
    antwort .niederoesterreich ⟨.bauland, true, false, true, true, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten ≠ .verboten .vorbehaltsflaeche ∧
    antwort .kaernten ⟨.bauland, true, false, true, false, false⟩
      (.gartenhaus (qm 10) 250 300 true) Lage.hausgarten = .offen .nichtModelliert := by
  decide

end AustrianLawLean.Raumordnung.Zulaessigkeit
