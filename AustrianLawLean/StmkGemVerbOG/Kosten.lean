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
* § 8 Abs 2: Die Vorschreibung ist nur „über Antrag des Verbandsvorstandes“ möglich. Fehlt der Antrag, sagt der Text nicht ausdrücklich, dass die Vorschreibung ausgeschlossen ist; das Modell sagt deshalb nicht `nein`, sondern `offen`. `ja` heißt nur „darf vorgeschrieben werden“ (Befugnis), nie Pflicht.
* § 8 Abs 2 Satz 2: Für die Vorauszahlung gilt die Satzung (sie „kann vorsehen“). Ohne Vorauszahlungsregelung bleibt nur der Verzug.
* § 8 Abs 3: Der Vergleich mit dem Erfordernis gilt für die Summe der Beiträge (das Gesamtaufkommen gegen die Gesamtkosten der Einrichtung), nicht für einen einzelnen Beitrag. Das Erfordernis ist Eingabe.
* § 9 Abs 2: Das verbleibende Vermögen ist Vermögen minus Verbindlichkeiten. Reicht das Vermögen nicht, regelt der Text die Lage nicht (Haftung nach § 9 Abs 1 gegenüber Dritten); das Modell gibt `none`.

## Geltungsbeginn

§ 8 und § 9 gelten seit der Stammfassung von 1997 (RIS-Übersicht: keine früheren Fassungen für beide Bestimmungen). Die Funktionen
gelten für alle Daten ab 1. November 1997. Davor gibt `beitragZulaessigAm` `none`.

Rechtsprechung: Titelsuche ohne Treffer; Normabfragen nicht abgeschlossen (siehe Prüfblatt). Keine Entscheidung ist durch Rechtsprechung gestützt.
-/

-- Modultabelle: § 8 Abs 1 bis 3, § 9 Abs 2 Stmk GemVerbOG | `umlageObergrenze`, `kostenBescheidDarf`, `beitragZulaessig`, `anteilAmVermoegen`

set_option autoImplicit false

namespace AustrianLawLean.StmkGemVerbOG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 8 Abs 1 Satz 2: Der durch die eigenen Einnahmen nicht gedeckte Aufwand (`aufwand - einnahmen`, in Cent) ist die höchste Summe, die auf die Gemeinden umgelegt werden darf; ein Überschuss der Einnahmen ergibt 0. Ob und wie viel umgelegt wird, entscheidet die Satzung (§ 8 Abs 1 Satz 3, „kann … umgelegt werden“; Befugnis, nicht Pflicht).

@key p8/abs1/satz2
@nicht-modelliert p8/abs1/satz1: Vorrang der eigenen Einnahmen als Rechtsgrundsatz, ohne eigene Zahl
@nicht-modelliert p8/abs1/satz3: Umlageschlüssel der Satzung (Einwohnerzahl, Finanzkraft u. dgl.), kein Rechenweg im Text -/
def umlageObergrenze (aufwand einnahmen : Nat) : Nat := aufwand - einnahmen

theorem umlage_deckung_null : umlageObergrenze 1000 1500 = 0 := rfl
theorem umlage_teil : umlageObergrenze 150000 50000 = 100000 := rfl

/-- § 8 Abs 2 Satz 2: Die Aufsichtsbehörde kann mit Bescheid die Kostentragung vorschreiben, über Antrag des Verbandsvorstandes und wenn eine Gemeinde mit der Vorauszahlung mehr als drei Monate säumig ist oder mit der Entrichtung überhaupt mehr als drei Monate im Verzug ist. Die Eingaben sind Tatsachen. Das Ergebnis ist `ja` („darf vorgeschrieben werden“, eine Befugnis) oder `offen` (der Text regelt den Fall ohne Antrag nicht ausdrücklich, Lesart im Kopf).

@key p8/abs2/satz2
@nicht-modelliert p8/abs2/satz1: Satzung kann monatliche Vorauszahlungen vorsehen; die Funktion nimmt deren Säumnis als Eingabe -/
def kostenBescheidDarf (antragVorstand saeumigVorauszahlung verzugUeberhaupt : Bool) : Wertung :=
  if antragVorstand && (saeumigVorauszahlung || verzugUeberhaupt) then .ja else .offen

theorem kostenbescheid_ja : kostenBescheidDarf true true false = .ja := rfl
theorem kostenbescheid_ohne_antrag : kostenBescheidDarf false true true = .offen := rfl
theorem kostenbescheid_kein_verzug : kostenBescheidDarf true false false = .offen := rfl

/-- § 8 Abs 3 Satz 2: Ein Beitrag für die Benützung der Einrichtungen (`beitrag`, in Cent) ist zulässig, wenn er mindestens dem Erfordernis (`kosten`, in Cent) entspricht und das doppelte Erfordernis nicht übersteigt. Beide Grenzen sind inklusiv. Lesart im Kopf: gemeint ist das Gesamtaufkommen der Beiträge, nicht ein einzelner Beitrag.

@key p8/abs3/satz2
@nicht-modelliert p8/abs3/satz1: Verordnung über die Beiträge, Verordnungsform nicht geprüft -/
def beitragZulaessig (kosten beitrag : Nat) : Bool :=
  decide (kosten ≤ beitrag) && decide (beitrag ≤ 2 * kosten)

/-- Vor dem Geltungsbeginn der Stammfassung (1. November 1997) ist das Gesetz nicht gelesen: `none`. -/
def beitragZulaessigAm (stichtag : Datum) (kosten beitrag : Nat) : Option Bool :=
  if Datum.le ⟨1997, 11, 1⟩ stichtag then some (beitragZulaessig kosten beitrag) else none

/-- **Satz:** Unter dem Erfordernis ist kein Beitrag zulässig: Es fehlt die Kostendeckung. -/
theorem beitrag_unter_kosten_unzulaessig (k b : Nat) (h : b < k) : beitragZulaessig k b = false := by
  unfold beitragZulaessig
  have : ¬ (k ≤ b) := by omega
  simp [this]

theorem beitrag_vor_1997_none : beitragZulaessigAm ⟨1997, 10, 31⟩ 10000 10000 = none := rfl
theorem beitrag_genau_kosten : beitragZulaessig 10000 10000 = true := rfl
theorem beitrag_9999 : beitragZulaessig 10000 9999 = false := rfl
theorem beitrag_doppelt : beitragZulaessig 10000 20000 = true := rfl
theorem beitrag_doppelt_plus_eins : beitragZulaessig 10000 20001 = false := rfl
theorem beitrag_null_null : beitragZulaessig 0 0 = true := rfl

/-- § 9 Abs 2: Das verbleibende Vermögen (Vermögen minus Verbindlichkeiten, in Cent) wird im Verhältnis des Beitrags (`beitrag`) zur Summe aller Beiträge (`summe`) verteilt. Der Text gilt „soweit nichts anderes vereinbart wird“: Ist eine abweichende Vereinbarung getroffen (`andersVereinbart`), gibt das Modell `none` und rechnet nicht nach Beiträgen. Der Anteil wird nur genau berechnet; geht die Division nicht auf, ist das Ergebnis `none`, denn das Gesetz ordnet keine Rundung an. Sind die Verbindlichkeiten höher als das Vermögen, ist das Ergebnis `none`. Gilt auch beim Ausscheiden einer Gemeinde (§ 9 Abs 2 Satz 2, dieselbe Rechnung mit dem Beitrag dieser Gemeinde).

@key p9/abs2
@nicht-modelliert p9/abs1: Haftung gegenüber Dritten zur ungeteilten Hand und das Innenverhältnis, keine Rechenregel -/
def anteilAmVermoegen (andersVereinbart : Bool) (vermoegen verbindlichkeiten beitrag summe : Nat) : Option Nat :=
  if andersVereinbart then none
  else if verbindlichkeiten ≤ vermoegen ∧ 0 < summe ∧ beitrag ≤ summe then
    let rest := (vermoegen - verbindlichkeiten) * beitrag
    if rest % summe = 0 then some (rest / summe) else none
  else none

theorem stmk_anteil_exakt : anteilAmVermoegen false 1000 200 300 1000 = some 240 := rfl
theorem anteil_nicht_aufgehend : anteilAmVermoegen false 1000 0 1 3 = none := rfl
theorem anteil_schulden_hoeher : anteilAmVermoegen false 100 200 1 2 = none := rfl
theorem anteil_andere_vereinbarung : anteilAmVermoegen true 1000 200 300 1000 = none := rfl

/-- **Beispiel:** Drei Gemeinden mit den Beiträgen 100, 300 und 600 (Summe 1000) teilen einen verbleibenden Rest von 800 Cent so: 80, 240 und 480. Das zeigt die Rechnung an drei Werten; einen allgemeinen Satz über die Summe der Anteile enthält es nicht. -/
theorem anteile_beispiel :
    anteilAmVermoegen false 1000 200 100 1000 = some 80 ∧ anteilAmVermoegen false 1000 200 300 1000 = some 240
      ∧ anteilAmVermoegen false 1000 200 600 1000 = some 480 := by
  refine ⟨rfl, rfl, rfl⟩

end AustrianLawLean.StmkGemVerbOG
