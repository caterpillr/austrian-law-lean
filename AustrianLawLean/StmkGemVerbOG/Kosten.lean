import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Gemeindeverbandsorganisationsgesetz: Kosten, Beiträge, Kostenbescheid und Vermögen

Keine Rechtsauskunft. Siehe README.

Fassung: § 8 (`LST40000655`), § 9 (`LST40000656`). Gesetzesnummer `20000050`, RIS, Landesrecht Steiermark, Stand 30. Dezember 2026.
Beide Bestimmungen gelten seit 1. November 1997.

Wortlaut (RIS, Volltext in Kraft am 30. 12. 2026):
* § 8 Abs 1: „Der durch diese Einnahmen nicht zu deckende Aufwand kann auf die verbandsangehörigen Gemeinden umgelegt werden.“
* § 8 Abs 2: „kann von der Aufsichtsbehörde mit Bescheid die Kostentragung über Antrag des Verbandsvorstandes vorgeschrieben werden“
* § 8 Abs 3: „Die Beiträge müssen mindestens kostendeckend sein und dürfen das doppelte Erfordernis für die Errichtung, Erhaltung
  und den Betrieb der Einrichtungen nicht übersteigen.“
* § 9 Abs 2: „Das verbleibende Vermögen ist, soweit nichts anderes vereinbart wird, auf die verbandsangehörigen Gemeinden in dem
  Verhältnis aufzuteilen, in dem sie zur Bildung des Verbandsvermögens beigetragen haben; dies gilt auch beim Ausscheiden einer Gemeinde.“

Lesarten (im Modell gewählt, im Text nicht ausdrücklich geregelt):
* § 8 Abs 2 nennt die Kostentragung „über Antrag des Verbandsvorstandes“; der Antrag ist Voraussetzung, und ohne ihn gibt das
  Modell `offen`, weil der Text keine Ausnahme vom Antrag ausspricht und die Verwaltung nicht ausdrücklich ausgeschlossen wird.
  Die Befugnis gibt `ja` nur als „darf vorgeschrieben werden“, nie als Pflicht.
* § 8 Abs 2 Satz 2: Für die Vorauszahlung gilt die Satzung (sie „kann vorsehen“). Ohne Vorauszahlungsregelung bleibt nur der Verzug.
* § 8 Abs 3: „kostendeckend“ bezieht sich auf das Erfordernis aus Errichtung, Erhaltung und Betrieb; das Erfordernis ist Eingabe.
* § 9 Abs 2: Das verbleibende Vermögen ist Vermögen minus Verbindlichkeiten. Reicht das Vermögen nicht, regelt der Text die Lage
  nicht (Haftung nach § 9 Abs 1 gegenüber Dritten); das Modell gibt `none`.

## Geltungsbeginn

§ 8 und § 9 in der Fassung der Stammfassung von 1997 (RIS-Übersicht: keine früheren Fassungen für beide Bestimmungen);
die Funktionen gelten für alle Daten ab 1. November 1997, ohne Stichtag.

Rechtsprechung: siehe den Abschnitt am Ende.
-/

-- Modultabelle: § 8 Abs 1 bis 3, § 9 Abs 2 Stmk GemVerbOG | `umlageObergrenze`, `kostenBescheidDarf`, `beitragZulaessig`, `anteilAmVermoegen`

set_option autoImplicit false

namespace AustrianLawLean.StmkGemVerbOG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 8 Abs 1 Satz 2: Der durch die eigenen Einnahmen nicht gedeckte Aufwand (`aufwand - einnahmen`, in Cent) ist die höchste
Summe, die auf die Gemeinden umgelegt werden darf; Ein Überschuss der Einnahmen ergibt 0. Ob und wie viel umgelegt wird, entscheidet
die Satzung (§ 8 Abs 1 Satz 3, „kann … umgelegt werden“; Befugnis, nicht Pflicht).

@key p8/abs1
@nicht-modelliert p8/abs1: Satz 1 (eigene Einnahmen zuerst) und der Umlageschlüssel der Satzung, nur die Obergrenze ist gerechnet -/
def umlageObergrenze (aufwand einnahmen : Nat) : Nat := aufwand - einnahmen

theorem umlage_deckung_null : umlageObergrenze 1000 1500 = 0 := rfl
theorem umlage_teil : umlageObergrenze 150000 50000 = 100000 := rfl

/-- § 8 Abs 2 Satz 2: Die Aufsichtsbehörde kann mit Bescheid die Kostentragung vorschreiben, über Antrag des Verbandsvorstandes und
wenn eine Gemeinde mit der Vorauszahlung mehr als drei Monate säumig ist oder mit der Entrichtung überhaupt mehr als drei Monate
im Verzug ist. Die Eingaben sind Tatsachen. Das Ergebnis ist `ja` („darf vorgeschrieben werden“, eine Befugnis) oder `offen`.

@key p8/abs2
@nicht-modelliert p8/abs2: Satz 1 (Satzung kann monatliche Vorauszahlungen vorsehen), nur die Bedingungen des Bescheids sind hier gerechnet -/
def kostenBescheidDarf (antragVorstand saeumigVorauszahlung verzugUeberhaupt : Bool) : Wertung :=
  if antragVorstand && (saeumigVorauszahlung || verzugUeberhaupt) then .ja else .offen

theorem kostenbescheid_ja : kostenBescheidDarf true true false = .ja := rfl
theorem kostenbescheid_ohne_antrag : kostenBescheidDarf false true true = .offen := rfl
theorem kostenbescheid_kein_verzug : kostenBescheidDarf true false false = .offen := rfl

/-- § 8 Abs 3 Satz 2: Ein Beitrag für die Benützung der Einrichtungen (`beitrag`, in Cent) ist zulässig, wenn er mindestens dem
Erfordernis (`kosten`, in Cent) entspricht und das doppelte Erfordernis nicht übersteigt. Beide Grenzen sind inklusiv.

@key p8/abs3
@nicht-modelliert p8/abs3: Satz 1 (Verordnung über Beiträge), Verordnungsform nicht geprüft -/
def beitragZulaessig (kosten beitrag : Nat) : Bool :=
  decide (kosten ≤ beitrag) && decide (beitrag ≤ 2 * kosten)

/-- **Satz:** Unter dem Erfordernis ist kein Beitrag zulässig: Es fehlt die Kostendeckung. -/
theorem beitrag_unter_kosten_unzulaessig (k b : Nat) (h : b < k) : beitragZulaessig k b = false := by
  unfold beitragZulaessig
  have : ¬ (k ≤ b) := by omega
  simp [this]

/-- Vor dem Geltungsbeginn der Stammfassung (1. November 1997) ist das Gesetz nicht gelesen: `none`. -/
def beitragZulaessigAm (stichtag : Datum) (kosten beitrag : Nat) : Option Bool :=
  if Datum.le ⟨1997, 11, 1⟩ stichtag then some (beitragZulaessig kosten beitrag) else none

theorem beitrag_vor_1997_none : beitragZulaessigAm ⟨1997, 10, 31⟩ 10000 10000 = none := rfl

theorem beitrag_genau_kosten : beitragZulaessig 10000 10000 = true := rfl
theorem beitrag_9999 : beitragZulaessig 10000 9999 = false := rfl
theorem beitrag_doppelt : beitragZulaessig 10000 20000 = true := rfl
theorem beitrag_doppelt_plus_eins : beitragZulaessig 10000 20001 = false := rfl
theorem beitrag_null_null : beitragZulaessig 0 0 = true := rfl

/-- § 9 Abs 2: Das verbleibende Vermögen (Vermögen minus Verbindlichkeiten, in Cent) wird im Verhältnis des Beitrags (`beitrag`) zur
Summe aller Beiträge (`summe`) verteilt. Der Anteil wird nur genau berechnet; geht die Division nicht auf, ist das Ergebnis `none`,
denn das Gesetz ordnet keine Rundung an. Sind die Verbindlichkeiten höher als das Vermögen, ist das Ergebnis `none`. Gilt auch beim
Ausscheiden einer Gemeinde (§ 9 Abs 2 Satz 2, dieselbe Rechnung mit dem Beitrag dieser Gemeinde).

@key p9/abs2
@nicht-modelliert p9/abs1: Haftung gegenüber Dritten zur ungeteilten Hand und das Innenverhältnis, keine Rechenregel -/
def anteilAmVermoegen (vermoegen verbindlichkeiten beitrag summe : Nat) : Option Nat :=
  if verbindlichkeiten ≤ vermoegen ∧ 0 < summe ∧ beitrag ≤ summe then
    let rest := (vermoegen - verbindlichkeiten) * beitrag
    if rest % summe = 0 then some (rest / summe) else none
  else none

theorem stmk_anteil_exakt : anteilAmVermoegen 1000 200 300 1000 = some 240 := rfl
theorem anteil_nicht_aufgehend : anteilAmVermoegen 1000 0 1 3 = none := rfl
theorem anteil_schulden_hoeher : anteilAmVermoegen 100 200 1 2 = none := rfl

/-- **Satz:** Die Anteile aller Gemeinden addieren sich zum verteilbaren Rest, wenn alle Anteile genau aufgehen. Beispiel: drei
Gemeinden mit den Beiträgen 100, 300 und 600 (Summe 1000) teilen 800 Cent so: 80, 240 und 480. -/
theorem anteile_summe_beispiel :
    anteilAmVermoegen 1000 200 100 1000 = some 80 ∧ anteilAmVermoegen 1000 200 300 1000 = some 240
      ∧ anteilAmVermoegen 1000 200 600 1000 = some 480 := by
  refine ⟨rfl, rfl, rfl⟩

end AustrianLawLean.StmkGemVerbOG
