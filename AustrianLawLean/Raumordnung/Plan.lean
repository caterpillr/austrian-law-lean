import AustrianLawLean.Grundlagen.Bundesland

/-!
# Raumordnung der Länder: Flächenwidmungsplan, Widmungsarten, Zuständigkeit (Tabelle je Land)

Die Raumordnung ist Landesrecht; jedes der neun Länder hat ein eigenes Gesetz, und der Flächenwidmungsplan ist
überall eine **Verordnung der Gemeinde**. Dieses Modul legt die neun Gesetze nebeneinander (Tabelle, keine neun
Module): Wer erlässt den Plan, und welche Widmungsarten kennt das Land?

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Die Fassung vom 1. Jänner 2027
(`ris.py gesetz ... --datum 2027-01-01`) hat in allen neun Gesetzen dieselben Bestimmungen mit denselben
Dokumentnummern; eine schon kundgemachte spätere Fassung gibt es im RIS nicht (geprüft am 9. 12. 2026).

| Land | Gesetz | Bestimmung | RIS-Dokument |
|---|---|---|---|
| Wien | Bauordnung für Wien | §§ 1, 4 | `LWI40016426`, `LWI40013164` |
| Niederösterreich | NÖ Raumordnungsgesetz 2014 | §§ 14, 15, 17 | `LNO40083247`, `LNO40053678`, `LNO40070656` |
| Oberösterreich | Oö. Raumordnungsgesetz 1994 | § 18 | `LOO40021966` |
| Salzburg | Salzburger Raumordnungsgesetz 2009 | § 27 | `LSB40019977` |
| Steiermark | Steiermärkisches Raumordnungsgesetz 2010 | §§ 25, 26, 33 | `LST40035792`, `LST40029411`, `LST40034452` |
| Tirol | Tiroler Raumordnungsgesetz 2022 | §§ 29, 35, 53 | `LTI40055134`, `LTI40051972`, `LTI40051983` |
| Vorarlberg | Raumplanungsgesetz | § 12 | `LVB40043680` |
| Kärnten | Kärntner Raumordnungsgesetz 2021 | § 13 | `LKT40015821` |
| Burgenland | Burgenländisches Raumplanungsgesetz 2019 | §§ 23, 31, 32 | `LBG40025544`, `LBG40027578`, `LBG40027579` |

Zitate (Wortlaut RIS):
* **Wien, § 1 Abs 1 (`LWI40016426`):** „Die Flächenwidmungspläne und die Bebauungspläne dienen der geordneten und nachhaltigen Gestaltung und Entwicklung des Stadtgebietes. Sie sind Verordnungen.“ „[…] beschließt der Gemeinderat.“
  **§ 4 Abs 1 (`LWI40013164`):** „[…] die Flächenwidmungspläne begründen unmittelbar weder Rechte noch Verpflichtungen.“ Abs 2: „In den Flächenwidmungsplänen können folgende Widmungen der Grundflächen ausgewiesen werden: A. Grünland:“; „B. Verkehrsbänder: Als Verkehrsbänder können Straßenzüge und Verkehrswege von übergeordneter Bedeutung ausgewiesen werden“; „C. Bauland:“; „D. Sondergebiete:“.
* **Niederösterreich, § 15 Abs 1 (`LNO40053678`):** „Im Flächenwidmungsplan sind Bauland, Verkehrsflächen und Grünland festzulegen.“ § 17 Abs 2 (`LNO40070656`) spricht vom „Beschluss des Gemeinderates über die Erlassung der Verordnung“.
* **Oberösterreich, § 18 (`LOO40021966`):** Abs 1: „Jede Gemeinde hat in Durchführung der Aufgaben der örtlichen Raumordnung durch Verordnung den Flächenwidmungsplan zu erlassen, weiterzuführen und regelmäßig zu überprüfen.“ Abs 5: „[…] ist im Flächenwidmungsteil (Abs. 1 zweiter Satz Z 1) für das gesamte Gemeindegebiet auszuweisen, welche Flächen als Bauland (§ 21 bis § 23), als Verkehrsflächen (§ 29) oder als Grünland (§ 30) gewidmet werden.“
* **Salzburg, § 27 (`LSB40019977`):** Abs 1: „Jede Gemeinde hat auf Grundlage des Räumlichen Entwicklungskonzepts einen Flächenwidmungsplan für das gesamte Gemeindegebiet durch Verordnung zu erlassen.“ Abs 3 Z 1: „die Festlegung der Nutzungsarten (Bauland, Grünland, Verkehrsflächen) und Widmungen gemäß den §§ 30 bis 36“.
* **Steiermark, §§ 25, 26, 33 (`LST40035792`, `LST40029411`, `LST40034452`):** „Jede Gemeinde hat in Durchführung der Aufgaben der örtlichen Raumordnung (§ 19) für ihr Gemeindegebiet durch Verordnung einen Flächenwidmungsplan aufzustellen und fortzuführen.“ „Dabei sind folgende Nutzungsarten vorzusehen: 1. Bauland, 2. Verkehrsflächen, 3. Freiland.“ „Alle nicht als Bauland oder Verkehrsflächen festgelegten Grundflächen gehören zum Freiland.“
* **Tirol, §§ 29, 35, 53 (`LTI40055134`, `LTI40051972`, `LTI40051983`):** „Jede Gemeinde hat durch Verordnung ein örtliches Raumordnungskonzept, einen Flächenwidmungsplan sowie nach Maßgabe des § 54 Bebauungspläne zu erlassen.“ § 29 Abs 3: „Digitale Daten, denen ein Beschluss des Gemeinderates zugrunde liegt, dürfen nicht mehr geändert und gelöscht werden.“ § 35 Abs 1: „[…] für alle Grundflächen des Gemeindegebietes der Verwendungszweck durch die Widmung als Bauland, Freiland, Sonderflächen oder Vorbehaltsflächen festzulegen.“ „Weiters ist der Verlauf der Straßen nach § 53 Abs. 1 festzulegen.“
* **Vorarlberg, § 12 (`LVB40043680`):** Abs 1: „Die Gemeindevertretung hat unter Abwägung der Interessen nach § 3 durch Verordnung einen Flächenwidmungsplan zu erlassen, durch den das Gemeindegebiet den erforderlichen Zwecken gewidmet wird.“ Abs 3: „Im Flächenwidmungsplan können folgende Widmungen festgelegt werden: Bauflächen (§ 13), Bauerwartungsflächen (§ 17), Freiflächen (§ 18) und Verkehrsflächen (§ 19).“
* **Kärnten, § 13 Abs 1 (`LKT40015821`):** „Der Gemeinderat hat in Übereinstimmung mit den Zielen und Grundsätzen der Raumordnung, den überörtlichen Entwicklungsprogrammen und dem örtlichen Entwicklungskonzept durch Verordnung einen Flächenwidmungsplan zu beschließen, durch den das Gemeindegebiet in Bauland, in Grünland und in Verkehrsflächen gegliedert wird.“
* **Burgenland, §§ 23, 31, 32 (`LBG40025544`, `LBG40027578`, `LBG40027579`):** „Die örtliche Raumplanung obliegt den Gemeinden im eigenen Wirkungsbereich und erfolgt durch Aufstellung von Örtlichen Entwicklungskonzepten, Flächenwidmungsplänen, Bebauungsplänen (Teilbebauungsplänen) oder Bebauungsrichtlinien.“ § 32 Abs 1: „Im Flächenwidmungsplan sind die Widmungsarten Bauland, Verkehrsflächen und Grünflächen festzulegen.“ § 31 Abs 3: „Der Flächenwidmungsplan besteht aus dem Wortlaut der Verordnung und der grafischen Darstellung.“

## Rechtsprechung

Zu diesen Zuständigkeits- und Gliederungsvorschriften wurde keine Rechtsprechung abgefragt; die Gerichte
entscheiden Einzelfragen der Widmung, nicht die Gliederung. Zur Wirkung des Plans auf die Baubewilligung siehe
`Raumordnung.Zulaessigkeit`.

## Befunde

* **Alle neun Länder kennen Bauland (`bauland_in_allen_laendern`),** und in jedem Land ist der Flächenwidmungsplan eine Verordnung der Gemeinde; die Gemeinde erlässt ihn im eigenen Wirkungsbereich.
* **Tirol widmet Verkehrsflächen nicht als Widmungsart (`verkehr_ausser_tirol`):** Dort legt der Flächenwidmungsplan nur den „Verlauf der Straßen“ fest (§ 53 Abs 1), die Widmungen sind Bauland, Freiland, Sonderflächen und Vorbehaltsflächen (`tirol_vorbehalt_als_widmung`). Wien kennt statt Verkehrsflächen „Verkehrsbänder“ und zusätzlich Sondergebiete; die Gliederung im Wortlaut weicht also ab, das Modell nimmt `Art.verkehr` für die Verkehrsflächen jedes Landes.
* **Nur Vorarlberg hat Bauerwartungsflächen (`bauerwartung_nur_vorarlberg`)** als eigene Widmung (§ 12 Abs 3 Raumplanungsgesetz); sie darf nur als Folgewidmung nach Ablauf einer befristeten Baulandwidmung (§ 12 Abs 5) oder bei Umwidmungen nach § 23 Abs 2 lit. a festgelegt werden (§ 17 Abs 1; siehe `Raumordnung.Befristung`).
* **Das „Grünland“ heißt nicht überall so (`gruenlandName`):** Steiermark und Tirol sagen „Freiland“, Vorarlberg „Freiflächen“, das Burgenland „Grünflächen“; das Modell führt alle als `Art.gruenland` (`freiland_nur_stmk_tirol`).
* **Wien: Der Flächenwidmungsplan begründet „unmittelbar weder Rechte noch Verpflichtungen“ (§ 4 Abs 1).** Anders als in den übrigen Ländern entscheidet dort für das einzelne Bauvorhaben der Bebauungsplan (siehe `Raumordnung.Zulaessigkeit`).

**Annahmen:** (1) `Art` fasst nur die Hauptwidmungen; die Unterarten (Wohngebiet, Dorfgebiet, Betriebsgebiet, Kleingarten und so weiter) stehen in den Landesgesetzen und sind hier keine Eingabe. (2) Der Träger ist der im Wortlaut genannte (Gemeinderat, Gemeindevertretung) oder, wo das Gesetz nur „Gemeinde“ sagt, die Gemeinde; Salzburg, Steiermark und das Burgenland nennen in den gelesenen Bestimmungen kein Organ (Tirol nennt den Gemeinderat nur nebenbei in § 29 Abs 3, die Zuständigkeit folgt daraus; Steiermark nennt den Gemeinderat erst im Verfahren, § 38 Abs 1; nicht Teil der Tabelle). (3) Niederösterreich: Der Flächenwidmungsplan ist Teil des „örtlichen Raumordnungsprogrammes“ (§ 13), das die Gemeinde durch Verordnung erlässt; als Träger gilt der Gemeinderat nach § 17 Abs 2.

## Nicht modelliert

* Genehmigung und Aufsicht durch das Land (Oberösterreich § 34, Vorarlberg § 21 Abs 6 und andere), Auflage und Stellungnahmeverfahren, Kundmachung, Umweltprüfung.
* Unterarten der Widmungen, Kenntlichmachungen und Kennzeichnungen, örtliche Entwicklungskonzepte, Bebauungspläne, Bausperren.
* Die Eignung einer Fläche für das Bauland (Naturgefahren, Aufschließung, Baulandbedarf): unbestimmte Rechtsbegriffe, im Fall Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Raumordnung.Plan

open Grundlagen

/-- Die Widmungsarten (Hauptwidmungen) der Flächenwidmungspläne: Bauland, Grünland (in den Ländern auch Freiland, Freiflächen, Grünflächen), Verkehrsflächen, Sondergebiet und, nur als eigene Widmung, Bauerwartungsfläche (Vorarlberg) und Vorbehaltsfläche (Tirol). -/
inductive Art
  /-- Bauland (alle Länder). -/
  | bauland
  /-- Grünland, Freiland, Freiflächen, Grünflächen. -/
  | gruenland
  /-- Verkehrsflächen (Wien: Verkehrsbänder). -/
  | verkehr
  /-- Sondergebiet (Wien: § 4 Abs 2 D) beziehungsweise Sonderflächen (Tirol: § 35 Abs 1). -/
  | sondergebiet
  /-- Bauerwartungsflächen (Vorarlberg: § 12 Abs 3, § 17). -/
  | bauerwartung
  /-- Vorbehaltsflächen als eigene Widmung (Tirol: § 35 Abs 1). -/
  | vorbehalt
  deriving DecidableEq, Repr

/-- Wer den Flächenwidmungsplan beschließt, soweit das Gesetz ein Organ nennt. -/
inductive Traeger
  /-- Der Gemeinderat (Wien § 1 Abs 1, Niederösterreich § 17 Abs 2, Kärnten § 13 Abs 1; Tirol nur nebenbei in § 29 Abs 3: „Beschluss des Gemeinderates“). -/
  | gemeinderat
  /-- Die Gemeindevertretung (Vorarlberg § 12 Abs 1). -/
  | gemeindevertretung
  /-- Die Gemeinde (Oberösterreich § 18 Abs 1, Salzburg § 27 Abs 1, Steiermark § 25 Abs 1, Burgenland § 23 Abs 1): die gelesenen Bestimmungen nennen kein Organ. -/
  | gemeinde
  deriving DecidableEq, Repr

/-- Zuständigkeit für den Flächenwidmungsplan (Wien § 1 Abs 1 BO, Niederösterreich § 17 Abs 2, Oberösterreich § 18 Abs 1, Salzburg § 27 Abs 1, Steiermark § 25 Abs 1, Tirol § 29 Abs 1 und 3, Vorarlberg § 12 Abs 1, Kärnten § 13 Abs 1, Burgenland § 23 Abs 1). -/
def traeger : Bundesland → Traeger
  | .wien => .gemeinderat
  | .niederoesterreich => .gemeinderat
  | .oberoesterreich => .gemeinde
  | .salzburg => .gemeinde
  | .steiermark => .gemeinde
  | .tirol => .gemeinderat
  | .vorarlberg => .gemeindevertretung
  | .kaernten => .gemeinderat
  | .burgenland => .gemeinde

/-- Die Widmungsarten, die der Wortlaut des Landes für den Flächenwidmungsplan nennt: Wien § 4 Abs 2 (Grünland, Verkehrsbänder, Bauland, Sondergebiete), Niederösterreich § 15 Abs 1, Oberösterreich § 18 Abs 5, Salzburg § 27 Abs 3 Z 1, Steiermark § 26 Abs 1 (Freiland), Tirol § 35 Abs 1 (Bauland, Freiland, Sonderflächen, Vorbehaltsflächen), Vorarlberg § 12 Abs 3, Kärnten § 13 Abs 1, Burgenland § 32 Abs 1 (Grünflächen). -/
def arten : Bundesland → List Art
  | .wien => [.bauland, .gruenland, .verkehr, .sondergebiet]
  | .niederoesterreich => [.bauland, .verkehr, .gruenland]
  | .oberoesterreich => [.bauland, .verkehr, .gruenland]
  | .salzburg => [.bauland, .gruenland, .verkehr]
  | .steiermark => [.bauland, .verkehr, .gruenland]
  | .tirol => [.bauland, .gruenland, .sondergebiet, .vorbehalt]
  | .vorarlberg => [.bauland, .bauerwartung, .gruenland, .verkehr]
  | .kaernten => [.bauland, .gruenland, .verkehr]
  | .burgenland => [.bauland, .verkehr, .gruenland]

/-- Kennt das Land die Widmungsart als Widmung im Flächenwidmungsplan? -/
def kennt (land : Bundesland) (a : Art) : Bool := decide (a ∈ arten land)

/-- Wie das Land das Grünland nennt (Wortlaut der Landesgesetze). -/
inductive Gruenlandname
  /-- „Grünland“ (Wien, Niederösterreich, Oberösterreich, Salzburg, Kärnten). -/
  | gruenland
  /-- „Freiland“ (Steiermark § 26 Abs 1, Tirol § 35 Abs 1). -/
  | freiland
  /-- „Freiflächen“ (Vorarlberg § 12 Abs 3). -/
  | freiflaeche
  /-- „Grünflächen“ (Burgenland § 32 Abs 1). -/
  | gruenflaeche
  deriving DecidableEq, Repr

/-- Die Bezeichnung des Grünlands im Gesetz des Landes. -/
def gruenlandName : Bundesland → Gruenlandname
  | .steiermark | .tirol => .freiland
  | .vorarlberg => .freiflaeche
  | .burgenland => .gruenflaeche
  | .wien | .niederoesterreich | .oberoesterreich | .salzburg | .kaernten => .gruenland

/-- Befund: Jedes der neun Länder kennt Bauland als Widmung. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem bauland_in_allen_laendern (land : Bundesland) : kennt land .bauland = true := by
  cases land <;> decide

/-- Befund: Jedes Land kennt das Grünland (unter seinem Namen) als Widmung. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem gruenland_in_allen_laendern (land : Bundesland) : kennt land .gruenland = true := by
  cases land <;> decide

/-- Befund: Verkehrsflächen sind in allen Ländern außer Tirol eine Widmungsart (Tirol legt nur den Verlauf der Straßen fest, § 53 Abs 1). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem verkehr_ausser_tirol (land : Bundesland) :
    kennt land .verkehr = true ↔ land ≠ .tirol := by
  cases land <;> decide

/-- Befund: Bauerwartungsflächen gibt es als Widmung nur in Vorarlberg. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem bauerwartung_nur_vorarlberg (land : Bundesland) :
    kennt land .bauerwartung = true ↔ land = .vorarlberg := by
  cases land <;> decide

/-- Befund: Vorbehaltsflächen sind als eigene Widmung nur in Tirol genannt (§ 35 Abs 1); in den anderen Ländern legen die Gesetze sie als Überlagerung einer anderen Widmung fest (siehe `Raumordnung.Vorbehalt`). (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem tirol_vorbehalt_als_widmung (land : Bundesland) :
    kennt land .vorbehalt = true ↔ land = .tirol := by
  cases land <;> decide

/-- Befund: Sondergebiet beziehungsweise Sonderflächen als Widmungsart nennen nur Wien und Tirol. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem sondergebiet_nur_wien_tirol (land : Bundesland) :
    kennt land .sondergebiet = true ↔ (land = .wien ∨ land = .tirol) := by
  cases land <;> decide

/-- Befund: „Freiland“ sagen nur die Steiermark und Tirol. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem freiland_nur_stmk_tirol (land : Bundesland) :
    gruenlandName land = .freiland ↔ (land = .steiermark ∨ land = .tirol) := by
  cases land <;> decide

/-- Befund: Die Gemeindevertretung nennt nur Vorarlberg; Wien, Niederösterreich, Kärnten und (nebenbei) Tirol nennen den Gemeinderat. (Definitionssatz, ausgewiesen: wertet die Tabelle aus, die Aussage steckt im Wortlaut und in der Tabelle.) -/
theorem gemeindevertretung_nur_vorarlberg (land : Bundesland) :
    traeger land = .gemeindevertretung ↔ land = .vorarlberg := by
  cases land <;> decide

/-- Beispiele: Die Tabelle erreicht jede Art und jeden Träger (Nicht-Leerheit). -/
example :
    kennt .vorarlberg .bauerwartung = true ∧ kennt .tirol .vorbehalt = true ∧
    kennt .wien .sondergebiet = true ∧ kennt .salzburg .sondergebiet = false ∧
    traeger .vorarlberg = .gemeindevertretung ∧ traeger .wien = .gemeinderat ∧
    traeger .salzburg = .gemeinde := by
  decide

end AustrianLawLean.Raumordnung.Plan
