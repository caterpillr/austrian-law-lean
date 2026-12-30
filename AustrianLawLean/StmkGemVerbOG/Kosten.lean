import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Gemeindeverbandsorganisationsgesetz: Kosten, Beiträge, Kostenbescheid und Vermögen

Keine Rechtsauskunft. Siehe README.

Fassung: § 8 (`LST40000655`), § 9 (`LST40000656`). Gesetzesnummer `20000050`, RIS, Landesrecht Steiermark, Stand 30. Dezember 2026.
Beide Bestimmungen gelten seit 1. November 1997. § 8 gilt für Verbände durch Vereinbarung und, über § 14, für Verbände durch Gesetz,
soweit die Materiengesetze keine Regelung über Kostenersätze und Beiträge treffen.
Beträge in Cent (Eingaben als Zahl ganzer Cent). Kein Betrag wird gerundet, denn das Gesetz ordnet keine Rundung an.

Wortlaut (RIS, Volltext in Kraft am 30. 12. 2026):
* § 8 Abs 1: „Der durch diese Einnahmen nicht zu deckende Aufwand kann auf die verbandsangehörigen Gemeinden umgelegt werden.“
* § 8 Abs 2: „kann von der Aufsichtsbehörde mit Bescheid die Kostentragung über Antrag des Verbandsvorstandes vorgeschrieben werden“
* § 8 Abs 3: „Die Beiträge müssen mindestens kostendeckend sein und dürfen das doppelte Erfordernis für die Errichtung, Erhaltung und den Betrieb der Einrichtungen nicht übersteigen.“
* § 9 Abs 2: „Das verbleibende Vermögen ist, soweit nichts anderes vereinbart wird, auf die verbandsangehörigen Gemeinden in dem Verhältnis aufzuteilen, in dem sie zur Bildung des Verbandsvermögens beigetragen haben; dies gilt auch beim Ausscheiden einer Gemeinde.“

Lesarten (im Modell gewählt, im Text nicht ausdrücklich geregelt):
* § 8 Abs 2: `nein` heißt nur, dass § 8 Abs 2 keinen Bescheid trägt (kein Antrag, kein Rückstand oder Rückstand bis zu drei Monaten). Über
  Streitigkeiten aus dem Verbandsverhältnis kann nach § 23 gesondert zu entscheiden sein. `ja` heißt nur ‚darf vorgeschrieben werden‘
  (Befugnis), nie Pflicht. Die drei Monate laufen ab der Fälligkeit des ältesten offenen Betrages (Monate mit Klemmregel); am
  rechnerischen letzten Tag sind es noch nicht mehr als drei Monate.
* § 8 Abs 2 Satz 2: Für die Vorauszahlung gilt die Satzung (sie „kann vorsehen“). Ohne Vorauszahlungsregelung bleibt nur der Verzug.
* § 8 Abs 3: Der Vergleich mit dem Erfordernis gilt für die Summe der Beiträge (das Gesamtaufkommen gegen die Gesamtkosten der Einrichtung), nicht für einen einzelnen Beitrag. Das Erfordernis ist Eingabe.
* § 9 Abs 2: Das verbleibende Vermögen ist Vermögen minus Verbindlichkeiten. Reicht das Vermögen nicht, regelt der Text die Lage nicht (Haftung nach § 9 Abs 1 gegenüber Dritten); das Modell gibt `none`.

## Geltungsbeginn

§ 8 und § 9 gelten seit der Stammfassung von 1997 (RIS-Übersicht: keine früheren Fassungen für beide Bestimmungen). Die Funktionen
gelten für alle Daten ab 1. November 1997. Davor gibt `beitragImRahmenAm` `none`.

## Rechtsprechung

* VwGH 23. 2. 2012, 2009/07/0089, RS 1 (ECLI:AT:VWGH:2012:2009070089.X01), gleichlautend 2009/07/0206, RS 4
  (ECLI:AT:VWGH:2012:2009070206.X04): Ein durch § 14 Abs 1 Stmk AWG 2004 eingerichteter Abfallwirtschaftsverband ist ein Verband durch
  Gesetz; § 14 ordnet die ‚sinngemäße‘ Anwendung des § 8 an, ein Zwang zur Regelung der Kostenersätze in einer Satzung besteht nicht.

Abgefragt wurden die Normen beim VwGH, bei § 8 Abs 3 auch beim LVwG; OGH, VfGH und BVwG wurden nicht nach der Norm durchsucht.

## Nicht modelliert

* § 14: nur die Voraussetzung der sinngemäßen Anwendung des § 8 (`par8Gilt`); was ‚sinngemäß‘ im Einzelnen anpasst, ist nicht modelliert.
* § 15 Abs 2 bis 4: eigene Kostenregeln der Standesamts- und Staatsbürgerschaftsverbände (Aufteilung nach Einwohnern oder Eintragungen).
* § 23: Entscheidung der Landesregierung über Streitigkeiten aus dem Verbandsverhältnis.
* Ohne Verbandsvorstand kann niemand den Antrag nach § 8 Abs 2 stellen; der Text regelt das nicht (Wortlautfrage).

-/

-- Modultabelle: § 8 Abs 1 bis 3, § 9 Abs 2 Stmk GemVerbOG | `umlageObergrenze`, `kostenBescheidDarf`, `beitragImRahmen`, `anteilAmVermoegen`

set_option autoImplicit false

namespace AustrianLawLean.StmkGemVerbOG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art des Verbandes: durch Vereinbarung oder durch Gesetz. Bei einem Verband durch Gesetz kommt es darauf an, ob das Materiengesetz
selbst Kostenersätze und Beiträge regelt (§ 14). `materiengesetzRegelt` bezieht sich auf die jeweils gestellte Frage (Kostentragung oder
Beiträge); ein Materiengesetz kann nur eines von beiden regeln. -/
inductive Verband where
  | vereinbarung
  | gesetz (materiengesetzRegelt : Bool)
  deriving DecidableEq, Repr

/-- § 14: § 8 gilt für Verbände durch Vereinbarung und, sinngemäß, für Verbände durch Gesetz ohne eigene Regelung. -/
def par8Gilt : Verband → Bool
  | .vereinbarung => true
  | .gesetz regelt => !regelt

/-- § 8 Abs 1 Satz 2: Der durch die eigenen Einnahmen nicht gedeckte Aufwand (`aufwand - einnahmen`, in Cent) ist die höchste Summe, die auf die Gemeinden umgelegt werden darf; ein Überschuss der Einnahmen ergibt 0. Ob und wie viel umgelegt wird, entscheidet die Satzung (§ 8 Abs 1 Satz 3, „kann … umgelegt werden“; Befugnis, nicht Pflicht).

@key p8/abs1/satz2
@nicht-modelliert p8/abs1/satz1: Vorrang der eigenen Einnahmen als Rechtsgrundsatz, ohne eigene Zahl
@nicht-modelliert p8/abs1/satz3-4: Umlageschlüssel der Satzung (Einwohnerzahl, Finanzkraft u. dgl.), kein Rechenweg im Text -/
def umlageObergrenze (v : Verband) (aufwand einnahmen : Nat) : Option Nat :=
  if par8Gilt v then some (aufwand - einnahmen) else none

theorem umlage_deckung_null : umlageObergrenze .vereinbarung 1000 1500 = some 0 := rfl
theorem umlage_teil : umlageObergrenze (.gesetz false) 150000 50000 = some 100000 := rfl
theorem umlage_materiengesetz : umlageObergrenze (.gesetz true) 150000 50000 = none := rfl

/-- § 8 Abs 2 Satz 2: Die Aufsichtsbehörde kann mit Bescheid die Kostentragung vorschreiben, über Antrag des Verbandsvorstandes und wenn
eine Gemeinde mit der Vorauszahlung oder überhaupt mit der Entrichtung der Kosten mehr als drei Monate im Rückstand ist. `rueckstandSeit`
ist die Fälligkeit des ältesten offenen Betrages (`none`: kein Rückstand). `ja` ist eine Befugnis, `nein` heißt: § 8 Abs 2 trägt keinen
Bescheid (Lesart im Kopf). `none`: § 8 gilt für den Verband nicht oder `stichtag` liegt vor dem 1. November 1997.

@key p8/abs2/satz2
@nicht-modelliert p8/abs2/satz1: Satzung kann monatliche Vorauszahlungen vorsehen; die Funktion nimmt deren Fälligkeit als Eingabe -/
def kostenBescheidDarf (v : Verband) (antragVorstand : Bool) (rueckstandSeit : Option Datum) (stichtag : Datum) : Option Wertung :=
  if !par8Gilt v || !Datum.le ⟨1997, 11, 1⟩ stichtag then none
  else match rueckstandSeit with
    | none => some .nein
    | some f => some (if antragVorstand && !Datum.le stichtag (f.plusMonate 3) then .ja else .nein)

theorem kostenbescheid_drei_monate_genau :
    kostenBescheidDarf .vereinbarung true (some ⟨2026, 1, 15⟩) ⟨2026, 4, 15⟩ = some .nein := rfl
theorem kostenbescheid_einen_tag_mehr :
    kostenBescheidDarf .vereinbarung true (some ⟨2026, 1, 15⟩) ⟨2026, 4, 16⟩ = some .ja := rfl
theorem kostenbescheid_ohne_antrag :
    kostenBescheidDarf .vereinbarung false (some ⟨2026, 1, 15⟩) ⟨2026, 6, 1⟩ = some .nein := rfl
theorem kostenbescheid_kein_rueckstand : kostenBescheidDarf .vereinbarung true none ⟨2026, 6, 1⟩ = some .nein := rfl
theorem kostenbescheid_materiengesetz :
    kostenBescheidDarf (.gesetz true) true (some ⟨2026, 1, 15⟩) ⟨2026, 6, 1⟩ = none := rfl

/-- § 8 Abs 3 Satz 2: Die Beiträge (`beitrag`, in Cent) liegen im Rahmen, wenn sie mindestens dem Erfordernis (`kosten`, in Cent)
entsprechen und das doppelte Erfordernis nicht übersteigen; beide Grenzen sind inklusiv. Das sagt nur etwas über die Höhe, nicht über die
Zulässigkeit der Verordnung im Übrigen. Lesart im Kopf: gemeint ist das Gesamtaufkommen der Beiträge. `none`: § 8 gilt nicht.

@key p8/abs3/satz2
@nicht-modelliert p8/abs3/satz1: Verordnung über die Beiträge, Verordnungsform nicht geprüft -/
def beitragImRahmen (v : Verband) (kosten beitrag : Nat) : Option Bool :=
  if par8Gilt v then some (decide (kosten ≤ beitrag) && decide (beitrag ≤ 2 * kosten)) else none

/-- Vor dem Geltungsbeginn der Stammfassung (1. November 1997) ist das Gesetz nicht gelesen: `none`. -/
def beitragImRahmenAm (stichtag : Datum) (v : Verband) (kosten beitrag : Nat) : Option Bool :=
  if Datum.le ⟨1997, 11, 1⟩ stichtag then beitragImRahmen v kosten beitrag else none

/-- **Satz:** Unter dem Erfordernis liegt kein Beitrag im Rahmen: Es fehlt die Kostendeckung. -/
theorem beitrag_unter_kosten_nicht_im_rahmen (k b : Nat) (h : b < k) : beitragImRahmen .vereinbarung k b = some false := by
  have : ¬ (k ≤ b) := by omega
  simp [beitragImRahmen, par8Gilt, this]

example : beitragImRahmen .vereinbarung 8000 7000 = some false := beitrag_unter_kosten_nicht_im_rahmen 8000 7000 (by decide)

theorem beitrag_vor_1997_none : beitragImRahmenAm ⟨1997, 10, 31⟩ .vereinbarung 10000 10000 = none := rfl
theorem beitrag_genau_kosten : beitragImRahmen .vereinbarung 10000 10000 = some true := rfl
theorem beitrag_9999 : beitragImRahmen .vereinbarung 10000 9999 = some false := rfl
theorem beitrag_doppelt : beitragImRahmen .vereinbarung 10000 20000 = some true := rfl
theorem beitrag_doppelt_plus_eins : beitragImRahmen .vereinbarung 10000 20001 = some false := rfl
theorem beitrag_null_null : beitragImRahmen .vereinbarung 0 0 = some true := rfl

/-- § 9 Abs 2: Das verbleibende Vermögen (Vermögen minus Verbindlichkeiten, in Cent) wird im Verhältnis des Beitrags (`beitrag`) zur Summe aller Beiträge (`summe`) verteilt. Der Text gilt „soweit nichts anderes vereinbart wird“: Ist eine abweichende Vereinbarung getroffen (`andersVereinbart`), gibt das Modell `none` und rechnet nicht nach Beiträgen. Der Anteil wird nur genau berechnet; geht die Division nicht auf, ist das Ergebnis `none`, denn das Gesetz ordnet keine Rundung an. Sind die Verbindlichkeiten höher als das Vermögen, ist das Ergebnis `none`. Gilt auch beim Ausscheiden einer Gemeinde (§ 9 Abs 2 Satz 2, dieselbe Rechnung mit dem Beitrag dieser Gemeinde).

§ 9 steht im 2. Abschnitt: für Verbände durch Gesetz `none`.

@key p9/abs2
@nicht-modelliert p9/abs1: Haftung gegenüber Dritten zur ungeteilten Hand und das Innenverhältnis, keine Rechenregel -/
def anteilAmVermoegen (v : Verband) (andersVereinbart : Bool) (vermoegen verbindlichkeiten beitrag summe : Nat) : Option Nat :=
  if v ≠ .vereinbarung ∨ andersVereinbart = true then none
  else if verbindlichkeiten ≤ vermoegen ∧ 0 < summe ∧ beitrag ≤ summe then
    let rest := (vermoegen - verbindlichkeiten) * beitrag
    if rest % summe = 0 then some (rest / summe) else none
  else none

theorem stmk_anteil_exakt : anteilAmVermoegen .vereinbarung false 1000 200 300 1000 = some 240 := rfl
theorem anteil_nicht_aufgehend : anteilAmVermoegen .vereinbarung false 1000 0 1 3 = none := rfl
theorem anteil_schulden_hoeher : anteilAmVermoegen .vereinbarung false 100 200 1 2 = none := rfl
theorem anteil_durch_gesetz : anteilAmVermoegen (.gesetz false) false 1000 200 300 1000 = none := rfl
theorem anteil_andere_vereinbarung : anteilAmVermoegen .vereinbarung true 1000 200 300 1000 = none := rfl

/-- **Beispiel:** Drei Gemeinden mit den Beiträgen 100, 300 und 600 (Summe 1000) teilen einen verbleibenden Rest von 800 Cent so: 80, 240 und 480. Das zeigt die Rechnung an drei Werten; einen allgemeinen Satz über die Summe der Anteile enthält es nicht. -/
theorem anteile_beispiel :
    anteilAmVermoegen .vereinbarung false 1000 200 100 1000 = some 80 ∧ anteilAmVermoegen .vereinbarung false 1000 200 300 1000 = some 240
      ∧ anteilAmVermoegen .vereinbarung false 1000 200 600 1000 = some 480 := by
  refine ⟨rfl, rfl, rfl⟩

end AustrianLawLean.StmkGemVerbOG
