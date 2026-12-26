import AustrianLawLean.Grundlagen.Bundesland

/-!
# Schutzgebiete: welche Formen die Länder kennen und was das Naturschutzgesetz selbst verbietet

Die Naturschutzgesetze legen Formen fest; welche Flächen dazugehören und, in den meisten Ländern, was dort verboten ist,
bestimmen Verordnungen oder Bescheide. Dieses Modul gibt je Land die Bestimmung an, die eine Form vorsieht, und ob das
Gesetz im Naturschutzgebiet selbst verbietet.

Fassung: RIS, Landesrecht, Stand 26. Dezember 2026. CC BY 4.0.

Fassung: Burgenland, Gesetzesnummer `10000254` (Bgld. NG): § 21 (`LBG12003954`), § 21a (`LBG40027862`), § 22b (`LBG40017792`),
§ 23 (`LBG40021019`), § 25 (`LBG40023004`), § 27 (`LBG12003957`).

Fassung: Kärnten, Gesetzesnummer `20000118` (K-NSG): § 23 (`LKT40003619`), § 24 (`LKT40003620`), § 24a (`LKT40003621`), § 25
(`LKT40003623`), § 26 (`LKT40003624`), § 28 (`LKT40003626`). Gesetzesnummer `20000339` (K-NBG): § 24 (`LKT40012881`).

Fassung: Niederösterreich, Gesetzesnummer `20000814` (NÖ NSchG): § 8 (`LNO40017313`), § 9 (`LNO40017314`), § 11
(`LNO40007765`), § 12 (`LNO40017317`), § 13 (`LNO40007767`). Gesetzesnummer `20000679` (Biosphärenpark-Wienerwald-Gesetz):
§ 1 (`LNO40006538`).

Fassung: Oberösterreich, Gesetzesnummer `20000147` (Oö. NSchG): § 11 (`LOO40026504`), § 16 (`LOO40026508`), § 24
(`LOO40025052`), § 25 (`LOO40027017`).

Fassung: Salzburg, Gesetzesnummer `20000003` (NSchG 1999): § 6 (`LSB40028853`), § 16 (`LSB40028854`), § 19 (`LSB40028856`),
§ 21 (`LSB40000136`), § 22a (`LSB40028858`), § 23 (`LSB40019212`), § 23a (`LSB40028859`).

Fassung: Steiermark, Gesetzesnummer `20001381` (StNSchG 2017): § 7 (`LST40021195`), § 8 (`LST40021196`), § 9 (`LST40021197`),
§ 10 (`LST40021198`), § 11 (`LST40021199`). Gesetzesnummer `20001707` (StBpG): § 1 (`LST40029746`).

Fassung: Tirol, Gesetzesnummer `20000252` (TNSchG 2005): § 10 (`LTI40021026`), § 11 (`LTI40053217`), § 12 (`LTI40037154`),
§ 14 (`LTI40053218`), § 21 (`LTI40035606`), § 22 (`LTI40053224`), § 27 (`LTI40021043`).

Fassung: Vorarlberg, Gesetzesnummer `20000466` (GNL): § 26 (`LVB40038797`), § 26a (`LVB40038820`), § 27 (`LVB40006408`), § 27a
(`LVB40038821`), § 28 (`LVB40042327`).

Fassung: Wien, Gesetzesnummer `20000454` (Wr. NSchG): § 22 (`LWI40009002`), § 23 (`LWI40009004`), § 24 (`LWI40009005`), § 28
(`LWI40009009`). Gesetzesnummer `20000224` (Wiener Biosphärenparkgesetz): § 1 (`LWI40004201`).

Zitate (Wortlaut im RIS):
* **§ 11 Abs 4 NÖ NSchG:** „In Naturschutzgebieten ist jeder Eingriff in das Pflanzenkleid oder Tierleben und jede Änderung bestehender Boden- oder Felsbildungen verboten. Weiters ist das Betreten außerhalb der gemäß Abs. 5 in der Verordnung bezeichneten Wege und Bereiche verboten.“
* **§ 22 Abs 2 TNSchG:** „In Sonderschutzgebieten ist jeder Eingriff in die Natur verboten.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Nur in Niederösterreich, Oberösterreich, Salzburg und Wien verbietet das Gesetz im Naturschutzgebiet selbst; in
  den übrigen fünf Ländern bestimmt die Verordnung (`gesetz_verbietet_genau`).
* **Befund:** Einen eigenen Schutz als Ruhegebiet kennt von den gelesenen Gesetzen nur Tirol (`ruhegebiet_nur_tirol`).

## Nicht modelliert

* Bewilligungspflichten in Landschaftsschutzgebieten, Verträglichkeitsprüfung in Europaschutzgebieten, geschützte
  Landschaftsteile, Naturhöhlen, Ruhezonen nach Vbg. Verordnungen.
* Ausnahmen für Land- und Forstwirtschaft, Jagd, Fischerei, Berechtigte und Bewilligungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Schutzgebiets-Formen und Naturschutzgebiets-Grundregel aller neun Länder | `gesetz_verbietet_genau`, `ruhegebiet_nur_tirol`

set_option autoImplicit false

namespace AustrianLawLean.Schutzgebiete

open AustrianLawLean.Grundlagen

/-- Die Schutzformen der Übersicht. -/
inductive Schutzform
  | naturschutzgebiet
  | landschaftsschutzgebiet
  | naturdenkmal
  | europaschutzgebiet
  | naturpark
  | biosphaerenpark
  | ruhegebiet
  deriving DecidableEq, Repr

/-- Die Bestimmung des Landes, die die Form vorsieht; `none`: in den gelesenen Gesetzen nicht vorgesehen. -/
def fundstelle : Bundesland → Schutzform → Option String
  | .burgenland, .naturschutzgebiet => some "§ 21 Bgld. NG"
  | .burgenland, .landschaftsschutzgebiet => some "§ 23 Bgld. NG"
  | .burgenland, .naturdenkmal => some "§ 27 Bgld. NG"
  | .burgenland, .europaschutzgebiet => some "§ 22b Bgld. NG"
  | .burgenland, .naturpark => some "§ 25 Bgld. NG"
  | .burgenland, .biosphaerenpark => none
  | .kaernten, .naturschutzgebiet => some "§ 23 K-NSG"
  | .kaernten, .landschaftsschutzgebiet => some "§ 25 K-NSG"
  | .kaernten, .naturdenkmal => some "§ 28 K-NSG"
  | .kaernten, .europaschutzgebiet => some "§ 24a K-NSG"
  | .kaernten, .naturpark => some "§ 26 K-NSG"
  | .kaernten, .biosphaerenpark => some "§ 24 K-NBG"
  | .niederoesterreich, .naturschutzgebiet => some "§ 11 NÖ NSchG"
  | .niederoesterreich, .landschaftsschutzgebiet => some "§ 8 NÖ NSchG"
  | .niederoesterreich, .naturdenkmal => some "§ 12 NÖ NSchG"
  | .niederoesterreich, .europaschutzgebiet => some "§ 9 NÖ NSchG"
  | .niederoesterreich, .naturpark => some "§ 13 NÖ NSchG"
  | .niederoesterreich, .biosphaerenpark => some "§ 1 Biosphärenpark-Wienerwald-Gesetz"
  | .oberoesterreich, .naturschutzgebiet => some "§ 25 Oö. NSchG"
  | .oberoesterreich, .landschaftsschutzgebiet => some "§ 11 Oö. NSchG"
  | .oberoesterreich, .naturdenkmal => some "§ 16 Oö. NSchG"
  | .oberoesterreich, .europaschutzgebiet => some "§ 24 Oö. NSchG"
  | .oberoesterreich, .naturpark => some "§ 11 Abs 3 Oö. NSchG"
  | .oberoesterreich, .biosphaerenpark => none
  | .salzburg, .naturschutzgebiet => some "§ 19 Sbg. NSchG"
  | .salzburg, .landschaftsschutzgebiet => some "§ 16 Sbg. NSchG"
  | .salzburg, .naturdenkmal => some "§ 6 Sbg. NSchG"
  | .salzburg, .europaschutzgebiet => some "§ 22a Sbg. NSchG"
  | .salzburg, .naturpark => some "§ 23 Sbg. NSchG"
  | .salzburg, .biosphaerenpark => some "§ 23a Sbg. NSchG"
  | .steiermark, .naturschutzgebiet => some "§ 7 StNSchG"
  | .steiermark, .landschaftsschutzgebiet => some "§ 8 StNSchG"
  | .steiermark, .naturdenkmal => some "§ 11 StNSchG"
  | .steiermark, .europaschutzgebiet => some "§ 9 StNSchG"
  | .steiermark, .naturpark => some "§ 10 StNSchG"
  | .steiermark, .biosphaerenpark => some "§ 1 StBpG"
  | .tirol, .naturschutzgebiet => some "§ 21 TNSchG"
  | .tirol, .landschaftsschutzgebiet => some "§ 10 TNSchG"
  | .tirol, .naturdenkmal => some "§ 27 TNSchG"
  | .tirol, .europaschutzgebiet => some "§ 14 TNSchG"
  | .tirol, .naturpark => some "§ 12 TNSchG"
  | .tirol, .biosphaerenpark => none
  | .vorarlberg, .naturschutzgebiet => some "§ 26 GNL"
  | .vorarlberg, .landschaftsschutzgebiet => some "§ 26 GNL"
  | .vorarlberg, .naturdenkmal => some "§ 28 GNL"
  | .vorarlberg, .europaschutzgebiet => some "§ 26a GNL"
  | .vorarlberg, .naturpark => some "§ 27a GNL"
  | .vorarlberg, .biosphaerenpark => some "§ 27 GNL"
  | .wien, .naturschutzgebiet => some "§ 23 Wr. NSchG"
  | .wien, .landschaftsschutzgebiet => some "§ 24 Wr. NSchG"
  | .wien, .naturdenkmal => some "§ 28 Wr. NSchG"
  | .wien, .europaschutzgebiet => some "§ 22 Wr. NSchG"
  | .wien, .naturpark => none
  | .wien, .biosphaerenpark => some "§ 1 Wiener Biosphärenparkgesetz"
  | .tirol, .ruhegebiet => some "§ 11 TNSchG"
  | _, .ruhegebiet => none

/-- Verbietet das Naturschutzgesetz selbst im Naturschutzgebiet, oder erst die Verordnung des Gebiets? -/
inductive NsgRegel
  /-- Das Gesetz verbietet Eingriffe selbst; die Verordnung kann Ausnahmen zulassen. -/
  | gesetz
  /-- Was verboten ist, bestimmt die Verordnung. -/
  | verordnung
  deriving DecidableEq, Repr

/-- Die Grundregel je Land (§ 11 Abs 4 NÖ NSchG, § 25 Abs 4a Oö. NSchG, § 21 Sbg. NSchG, § 23 Wr. NSchG). -/
def nsgRegel : Bundesland → NsgRegel
  | .niederoesterreich => .gesetz
  | .oberoesterreich => .gesetz
  | .salzburg => .gesetz
  | .wien => .gesetz
  | .burgenland => .verordnung
  | .kaernten => .verordnung
  | .steiermark => .verordnung
  | .tirol => .verordnung
  | .vorarlberg => .verordnung

/-- § 11 Abs 4 NÖ NSchG: Betreten abseits der in der Verordnung bezeichneten Wege ist verboten; Eigentümer, Nutzungsberechtigte
    und gesetzlich Beauftragte sind ausgenommen. -/
def noeBetretenVerboten (aufBezeichnetemWeg berechtigt : Bool) : Bool := !aufBezeichnetemWeg && !berechtigt

/-- **Satz:** Das Gesetz selbst verbietet genau in Niederösterreich, Oberösterreich, Salzburg und Wien. -/
theorem gesetz_verbietet_genau (l : Bundesland) :
    nsgRegel l = .gesetz ↔ l = .niederoesterreich ∨ l = .oberoesterreich ∨ l = .salzburg ∨ l = .wien := by
  cases l <;> simp [nsgRegel]

/-- **Satz:** Ein Ruhegebiet sieht nur Tirol vor. -/
theorem ruhegebiet_nur_tirol (l : Bundesland) : (fundstelle l .ruhegebiet).isSome = true ↔ l = .tirol := by
  cases l <;> simp [fundstelle]

/-- Jedes Land kennt Naturschutzgebiete, Naturdenkmale, Europaschutzgebiete und Landschaftsschutzgebiete. -/
theorem grundformen_ueberall (l : Bundesland) :
    (fundstelle l .naturschutzgebiet).isSome = true ∧ (fundstelle l .landschaftsschutzgebiet).isSome = true ∧
      (fundstelle l .naturdenkmal).isSome = true ∧ (fundstelle l .europaschutzgebiet).isSome = true := by
  cases l <;> decide

/-- **Satz:** Keinen Biosphärenpark sehen Burgenland, Oberösterreich und Tirol vor, keinen Naturpark Wien. -/
theorem biosphaerenpark_nicht (l : Bundesland) :
    fundstelle l .biosphaerenpark = none ↔ l = .burgenland ∨ l = .oberoesterreich ∨ l = .tirol := by
  cases l <;> simp [fundstelle]

/-- Naturparks sehen alle Länder außer Wien vor. -/
theorem naturpark_nicht (l : Bundesland) : fundstelle l .naturpark = none ↔ l = .wien := by
  cases l <;> simp [fundstelle]

/-- **Satz:** Das Betretungsverbot trifft genau, wer nicht berechtigt ist und abseits der bezeichneten Wege geht. -/
theorem noe_betreten_genau (w b : Bool) : noeBetretenVerboten w b = true ↔ w = false ∧ b = false := by
  cases w <;> cases b <;> simp [noeBetretenVerboten]

end AustrianLawLean.Schutzgebiete
