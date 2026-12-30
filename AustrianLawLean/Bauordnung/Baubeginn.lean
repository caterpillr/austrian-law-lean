import AustrianLawLean.Bauordnung

/-!
# Wann darf man beginnen? Baubeginn nach Verfahren in den neun Ländern

Stand 30. Dezember 2026, RIS, geltende Fassung, CC BY 4.0. Fundstellen: Wien § 72 Abs 1 BO (`LWI40016451`); Niederösterreich §§ 5 Abs 3, 23, 26 NÖ BO 2014 (`LNO40085488`, `LNO40085461`, `LNO40085464`);
Oberösterreich §§ 25a Abs 1, 2 und 39 Abs 1 Oö. BauO 1994 (`LOO40025039`, `LOO40007188`); Salzburg § 12 BauPolG 1997 (`LSB40006147`); Steiermark §§ 21 Abs 3, 29 Abs 10, 33 Abs 8 BauG
(`LST40035841`, `LST40029440`, `LST40035779`); Tirol §§ 30 Abs 3, 4, 34, 37 Abs 1 und 65 Abs 2 TBO 2022 (`LTI40055073`, `LTI40055075`, `LTI40047514`, `LTI40047543`); Vorarlberg §§ 28, 34 Abs 1 und 2, 50b BauG (`LVB40042506`, `LVB40042508`, `LVB40045024`) mit § 13 Abs 1 VwGVG (`NOR40235307`);
Kärnten §§ 7 Abs 4, 20 Abs 1 und 31 K-BO 1996 (`LKT40020954`, `LKT40015783`, `LKT12003805`); Burgenland §§ 16 Abs 1, 17 Abs 5 und 18 Abs 8 Bgld. BauG (`LBG40020734`, `LBG40029791`, `LBG40020736`).

§ 25a Abs 2 Oö. BauO 1994: „Wird innerhalb der im Abs. 1 genannten Frist die Ausführung des Bauvorhabens nicht untersagt oder teilt die Baubehörde dem Anzeigenden schon vorher schriftlich mit,
daß eine Untersagung der Bauausführung nicht beabsichtigt ist, darf mit der Bauausführung begonnen werden.“

§ 30 Abs 4 TBO 2022: „Wird innerhalb der im Abs. 3 genannten Frist weder das angezeigte Bauvorhaben als bewilligungspflichtig festgestellt noch dessen Ausführung untersagt oder stimmt die
Behörde der Ausführung des angezeigten Bauvorhabens ausdrücklich zu, so darf es ausgeführt werden.“

§ 34 Abs 2 Vbg. BauG: „Im Übrigen darf mit der Ausführung des Bauvorhabens sechs Wochen, mit der Ausführung eines Bauvorhabens nach § 19 lit. d drei Monate nach Einlangen der vollständigen
Bauanzeige begonnen werden, wenn die Behörde innerhalb dieser Frist weder einen Bescheid nach § 33 Abs. 1 bis 3 noch eine Mitteilung nach § 33 Abs. 3 abgefertigt hat.“

## Befunde

* **Mitteilung heißt nicht warten (`mitteilung_ohne_wartefrist`):** In der Steiermark und in Kärnten genügt die Mitteilung vor der Ausführung; im Burgenland muss sie mindestens 14 Tage vorher kommen.
* **Anzeige heißt warten (`anzeige_wartet`):** Oberösterreich acht Wochen, Tirol zwei Monate, Vorarlberg sechs Wochen (oder früher mit Mitteilung, Zustimmung oder rechtskräftiger Freigabe).

## Zweifel

* Vorarlberg: Das Baugesetz knüpft den Beginn nicht ausdrücklich an die Rechtskraft. `nachRechtskraft` ist eine Folgerung: Eine Beschwerde hat aufschiebende Wirkung (§ 13 Abs 1 VwGVG; § 50b BauG
  nimmt die Baubewilligung nicht aus). Die Behörde kann die aufschiebende Wirkung ausschließen (§ 13 Abs 2 VwGVG). Entscheidungen dazu sind nicht gesucht worden.
* Niederösterreich: Eine Beschwerde hat keine aufschiebende Wirkung (§ 5 Abs 3 NÖ BO), außer die Behörde erkennt sie auf Antrag zu; `mitBewilligung`.
* Tirol: `mitBewilligung` ist der Normalfall; erkennt die Behörde aufschiebende Wirkung zu (§ 65 Abs 2), darf erst ab Rechtskraft begonnen werden (§ 37 Abs 1 TBO). Dieser Fall ist nicht modelliert.

## Nicht modelliert

Ausnahmen für vorzeitige Arbeiten (Salzburg § 12 Abs 2), Beginn nach Rechtsmitteln nur des Antragstellers (Steiermark § 29 Abs 10), Bauführer und Beginnsanzeigen im Einzelnen, Verfahrensvarianten
(Wien §§ 70a, 70b), Verlängerungen und das Erlöschen der Berechtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Baubeginn nach Verfahren in den neun Bauordnungen (Wartefristen, Rechtskraft) | `anzeige_wartet`, `mitteilung_ohne_wartefrist`, `frei_sofort`

set_option autoImplicit false

namespace AustrianLawLean.Bauordnung

open Grundlagen Grundlagen.Bauen

/-- Ab wann man beginnen darf. -/
inductive Start
  /-- Ohne Antrag, Anzeige oder Mitteilung. -/
  | sofort
  /-- Erst wenn die Baubewilligung rechtskräftig ist. -/
  | nachRechtskraft
  /-- Erst mit der Baubewilligung. -/
  | mitBewilligung
  /-- Sobald die Mitteilung eingebracht ist. -/
  | nachMitteilung
  /-- Frühestens so viele Tage nach der Mitteilung. -/
  | tageNachMitteilung (tage : Nat)
  /-- Acht Wochen (oder früher, wenn die Behörde mitteilt, nicht zu untersagen). -/
  | wochenNachAnzeige (wochen : Nat)
  /-- So viele Monate (oder früher mit ausdrücklicher Zustimmung). -/
  | monateNachAnzeige (monate : Nat)
  /-- Mit rechtskräftiger Freigabe, sonst so viele Wochen nach der Anzeige ohne Bescheid oder Mitteilung. -/
  | freigabeOderWochen (wochen : Nat)
  deriving DecidableEq, Repr

/-- Ab wann darf man beginnen? `none`: Das Modell sagt es nicht (auch für Verfahren, die es im Land für die fünf Vorhaben nicht gibt). -/
def start (land : Bundesland) (v : Verfahren) : Option Start :=
  match v, land with
  | .frei, _ => some .sofort
  | .bewilligung, .wien | .bewilligung, .oberoesterreich | .bewilligung, .salzburg | .bewilligung, .steiermark | .bewilligung, .burgenland
  | .bewilligung, .kaernten | .bewilligung, .vorarlberg => some .nachRechtskraft
  | .bewilligung, .niederoesterreich | .bewilligung, .tirol => some .mitBewilligung
  | .bewilligungVereinfacht, .niederoesterreich => some .mitBewilligung
  | .bewilligungVereinfacht, .steiermark => some .nachRechtskraft
  | .anzeige, .oberoesterreich => some (.wochenNachAnzeige 8)
  | .anzeige, .tirol => some (.monateNachAnzeige 2)
  | .anzeige, .vorarlberg => some (.freigabeOderWochen 6)
  | .mitteilung, .steiermark | .mitteilung, .kaernten => some .nachMitteilung
  | .mitteilung, .burgenland => some (.tageNachMitteilung BgldBauG.mitteilungsfristTage)
  | _, _ => none

/-- Frei heißt in jedem Land: ohne Warten. -/
theorem frei_sofort (l : Bundesland) : start l .frei = some .sofort := by cases l <;> rfl

/-- Eine Anzeige verlangt immer eine Wartezeit (Oberösterreich, Tirol, Vorarlberg). -/
theorem anzeige_wartet :
    start .oberoesterreich .anzeige = some (.wochenNachAnzeige 8) ∧ start .tirol .anzeige = some (.monateNachAnzeige 2) ∧ start .vorarlberg .anzeige = some (.freigabeOderWochen 6) := by
  decide

/-- Eine Mitteilung: Steiermark und Kärnten ohne Wartefrist, Burgenland 14 Tage. -/
theorem mitteilung_ohne_wartefrist :
    start .steiermark .mitteilung = some .nachMitteilung ∧ start .kaernten .mitteilung = some .nachMitteilung ∧ start .burgenland .mitteilung = some (.tageNachMitteilung 14) := by
  decide

/-- Bewilligung: In Niederösterreich und Tirol mit der Bewilligung, in den übrigen sieben Ländern erst nach Rechtskraft (Vorarlberg als Folgerung, siehe Kopf); vereinfachtes Verfahren
    in Niederösterreich und der Steiermark. -/
theorem bewilligung_beginn :
    [Bundesland.wien, .oberoesterreich, .salzburg, .steiermark, .burgenland, .kaernten, .vorarlberg].map (start · .bewilligung) = List.replicate 7 (some .nachRechtskraft) ∧
    [Bundesland.niederoesterreich, .tirol].map (start · .bewilligung) = List.replicate 2 (some .mitBewilligung) ∧
    start .niederoesterreich .bewilligungVereinfacht = some .mitBewilligung ∧ start .steiermark .bewilligungVereinfacht = some .nachRechtskraft := by
  decide

/-- Nie beginnt man mit einer Bewilligungspflicht sofort. -/
theorem bewilligung_nie_sofort (l : Bundesland) (v : Verfahren) (h : v.istBewilligung = true) : start l v ≠ some .sofort := by
  cases v <;> simp [Verfahren.istBewilligung] at h <;> cases l <;> decide

end AustrianLawLean.Bauordnung
