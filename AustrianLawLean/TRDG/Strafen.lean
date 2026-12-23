import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungsübertretungen nach dem Tiroler Rettungsdienstgesetz (§§ 15, 17 TRDG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026 (Tiroler Rettungsdienstgesetz 2009, LGBl. Nr. 69/2009, zuletzt
geändert durch LGBl. Nr. 35/2025). Dokumentnummern: § 17 (`LTI40039762`, frühere Fassung `LTI40027200`), § 15 (`LTI40027198`), § 22 VStG (`NOR40147707`).

Zitate:
* **§ 17 Abs 1 TRDG:** „Wer a) die Alarmierung des öffentlichen Rettungsdienstes mutwillig veranlasst oder b) Einrichtungen des
  öffentlichen Rettungsdienstes missbräuchlich verwendet oder beschädigt, c) ohne dazu berechtigt zu sein, die Bezeichnung
  „Rettungsdienst Tirol“ oder eine verwechslungsfähige ähnliche Bezeichnung führt, begeht eine Verwaltungsübertretung und ist
  von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 5.000,– Euro zu bestrafen.“
* **§ 17 Abs 3 TRDG:** „Der Versuch ist strafbar.“
* **§ 22 Abs 1 VStG:** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur
  dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“
* **§ 17 Abs 4 TRDG:** „Die Geldstrafen fließen dem Land Tirol für Zwecke des Rettungswesens zu.“
* **§ 15 TRDG (Bezeichnungsschutz):** „Die Bezeichnung „Rettungsdienst Tirol“ oder eine verwechslungsfähige ähnliche
  Bezeichnung darf nur von Rettungseinrichtungen im Sinn des § 2 Abs. 3 geführt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Absatz 2:** Die geltende Fassung nennt die Absätze 1, 3 und 4. In der Fassung vom 1. Jänner 2014 (`LTI40027200`) lautete
der Absatz 2: „Eine Verwaltungsübertretung nach Abs. 1 liegt nicht vor, wenn die Tat den Tatbestand einer in die Zuständigkeit
der Gerichte fallenden strafbaren Handlung bildet.“ In der Fassung vom 1. Jänner 2019 fehlt er. Heute folgt der Vorrang der
gerichtlichen Strafbarkeit aus § 22 Abs 1 VStG, weil § 17 TRDG nichts anderes bestimmt.

## Rechtsprechung

Abfragen am 22. 12. 2026 (`ris.py judikatur`, nur Rechtssätze) mit den Normen `RettungsdienstG Tir 2009`, `RettungsG Tir`
und `TRDG` bei Vwgh, Vfgh, Lvwg und Justiz. Zu den hier modellierten Bestimmungen wurde keine Aussage gefunden. Gefunden
wurden: VwGH 2. 7. 2024, Ro 2021/08/0011 (`ECLI:AT:VWGH:2024:RO2021080011.J05` und `.J07`, zu § 3 TRDG und der Ausnahme
vom Entgeltbegriff für Notärzte nach § 49 Abs 3 Z 26a ASVG) und VfGH 20. 6. 2018, G117/2017
(`ECLI:AT:VFGH:2018:G117.2017`, Antrag zu Bestimmungen des TRDG mangels Präjudizialität zurückgewiesen). Beide
entscheiden nichts, was das Modell rechnet. Zwei ältere Entscheidungen betreffen das Vorgängergesetz und sind nicht
ausgewertet.

## Befunde

* **Eine Übertretung setzt zwei Antworten voraus** (`strafbar_nur_bei_ja`): Das Tatbestandsmerkmal (mutwillig, missbräuchlich
  oder beschädigt, verwechslungsfähig ohne Berechtigung) ist bejaht, und die Tat ist nicht gerichtlich strafbar. Ist eine der
  beiden Fragen offen, bleibt das Ergebnis offen und wird nicht als straflos ausgegeben (`offen_bleibt_offen_trdg`).
* **Die gerichtliche Strafbarkeit geht vor** (`gericht_geht_vor_trdg`, ausgewiesen): Wer eine Einrichtung vorsätzlich beschädigt, kann
  damit eine Sachbeschädigung (§ 125 StGB) begehen; dann ist die Tat nach § 22 Abs 1 VStG nicht als Verwaltungsübertretung
  strafbar.
* **Der Strafrahmen ist eine harte Obergrenze** (`strafe_grenze_trdg`): 5 000 Euro sind zulässig, 5 000,01 Euro nicht. Die
  Untergrenze regelt das Gesetz nicht.

## Lesarten und Anwendungen

* **Lesart:** Die Tatbestandsmerkmale „mutwillig“, „missbräuchlich“, „beschädigt“ und verwechslungsfähig ähnlich sind
  Wertungen und stehen im Feld `wertung`. Ob die Tat den Tatbestand einer gerichtlich strafbaren Handlung bildet, ist
  ebenfalls eine Wertung (Feld `gerichtlichStrafbar`). Das Modell entscheidet beides nicht.
* **Lesart:** § 17 Abs 3 stellt den Versuch unter dieselbe Strafdrohung; ob das Merkmal auf eine vollendete oder eine versuchte
  Tat bezogen wird, ändert das Ergebnis nicht. Deshalb führt das Modell dafür kein eigenes Feld.
* **Lesart:** Die Berechtigung nach § 15 (Rettungseinrichtung im Sinn des § 2 Abs 3) ist in die Wertung des Merkmals c
  eingerechnet.
* **Anwendung:** Die Beispiele zeigen den Ablauf an erfundenen Sachverhalten.

## Nicht modelliert

* Verschulden und Vorsatz, insbesondere der Vorsatz, den ein strafbarer Versuch voraussetzt.
* Die Verfahrensregeln (Bezirksverwaltungsbehörde, Verwaltungsstrafverfahren) und die Frage, wer das Verfahren führt.
* Die Verwendung der Geldstrafe und ihre Zweckbindung an das Rettungswesen (§ 17 Abs 4).
* Mehrere Verwaltungsübertretungen in einer Tat (§ 22 Abs 2 VStG) und die Tatbestände des Strafgesetzbuchs selbst.
* Die Rechtslage vor dem Wegfall des § 17 Abs 2 (dort mit demselben Ergebnis im eigenen Gesetz geregelt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 17 TRDG (Verwaltungsübertretungen, Vorrang gerichtlicher Strafbarkeit, Bezeichnungsschutz) | `strafbar_nur_bei_ja`, `gericht_geht_vor_trdg`, `strafe_grenze_trdg`

namespace AustrianLawLean.TRDG.Strafen

open AustrianLawLean.Grundlagen.Wertung

/-- Der Buchstabe des § 17 Abs 1 TRDG, der in Frage steht. -/
inductive Merkmal
  /-- § 17 Abs 1 lit a: Alarmierung mutwillig veranlasst. -/
  | alarmierung
  /-- § 17 Abs 1 lit b: Einrichtung missbräuchlich verwendet oder beschädigt. -/
  | einrichtung
  /-- § 17 Abs 1 lit c: Bezeichnung „Rettungsdienst Tirol“ ohne Berechtigung geführt (§ 15). -/
  | bezeichnung
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. Alle Felder sind Pflichtfelder; es gibt keine Voreinstellung. -/
structure Tat where
  merkmal : Merkmal
  /-- Das Tatbestandsmerkmal des gewählten Buchstabens (mutwillig, missbräuchlich oder beschädigt, verwechslungsfähig ohne
      Berechtigung), auch bezogen auf den Versuch (§ 17 Abs 3). Eine Wertung; das Modell entscheidet sie nicht. -/
  wertung : Wertung
  /-- § 22 Abs 1 VStG: Die Tat bildet den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung.
      Eine Wertung; das Modell prüft das Strafgesetzbuch nicht. -/
  gerichtlichStrafbar : Wertung
  deriving Repr

/-- Das Ergebnis der Prüfung. -/
inductive Ergebnis
  | verwaltungsuebertretung
  | keinTatbestand
  /-- § 22 Abs 1 VStG: nicht als Verwaltungsübertretung strafbar, weil gerichtlich strafbar. -/
  | gerichtlichStrafbar
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 3 TRDG mit § 22 Abs 1 VStG: Verwaltungsübertretung nur, wenn das Merkmal bejaht und die gerichtliche
    Strafbarkeit verneint ist. -/
def Tat.ergebnis (t : Tat) : Ergebnis :=
  match t.wertung, t.gerichtlichStrafbar with
  | .nein, _ => .keinTatbestand
  | _, .ja => .gerichtlichStrafbar
  | .ja, .nein => .verwaltungsuebertretung
  | _, _ => .offen

/-- Eine Verwaltungsübertretung liegt nur vor, wenn das Merkmal bejaht und die gerichtliche Strafbarkeit verneint ist. -/
theorem strafbar_nur_bei_ja (t : Tat) (h : t.ergebnis = .verwaltungsuebertretung) :
    t.wertung = .ja ∧ t.gerichtlichStrafbar = .nein := by
  unfold Tat.ergebnis at h
  cases hw : t.wertung <;> cases hg : t.gerichtlichStrafbar <;> simp_all

/-- Ausgewiesen (Entfaltung der Definition): Ist das Merkmal verneint, liegt kein Tatbestand vor. -/
theorem nein_kein_tatbestand (t : Tat) (h : t.wertung = .nein) : t.ergebnis = .keinTatbestand := by
  unfold Tat.ergebnis
  rw [h]

/-- § 22 Abs 1 VStG, ausgewiesen (Entfaltung der Definition): Ist die Tat gerichtlich strafbar, ist sie keine
    Verwaltungsübertretung. -/
theorem gericht_geht_vor_trdg (t : Tat) (hw : t.wertung = .ja) (hg : t.gerichtlichStrafbar = .ja) :
    t.ergebnis = .gerichtlichStrafbar := by
  unfold Tat.ergebnis
  rw [hw, hg]

/-- Offen bleibt offen: Ist das Merkmal offen und die gerichtliche Strafbarkeit nicht bejaht, gibt es weder Übertretung noch
    Freispruch. -/
theorem offen_bleibt_offen_trdg (t : Tat) (h : t.wertung = .offen) (hg : t.gerichtlichStrafbar ≠ .ja) :
    t.ergebnis = .offen := by
  unfold Tat.ergebnis
  cases hc : t.gerichtlichStrafbar <;> simp_all

/-- § 17 Abs 1: Geldstrafe bis zu 5 000,– Euro, in Cent: 500 000. -/
def hoechststrafeCent : Nat := 500000

/-- Eine Geldstrafe in Cent ist zulässig, wenn sie den Strafrahmen nicht übersteigt (die Untergrenze regelt das Gesetz nicht). -/
def strafeZulaessig (cent : Nat) : Bool := decide (cent ≤ hoechststrafeCent)

/-- Strafrahmen, beidseitig an der Grenze: 5 000,00 Euro zulässig, einen Cent darüber nicht. -/
theorem strafe_grenze_trdg : strafeZulaessig 500000 = true ∧ strafeZulaessig 500001 = false := by
  decide

/-- Beispiel (lit a, mutwillig bejaht, nicht gerichtlich strafbar): Übertretung. -/
example : (⟨.alarmierung, .ja, .nein⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Beispiel (lit b, Sachbeschädigung bejaht): keine Verwaltungsübertretung, die Gerichte sind zuständig. -/
example : (⟨.einrichtung, .ja, .ja⟩ : Tat).ergebnis = .gerichtlichStrafbar := by decide

/-- Beispiel (lit b, gerichtliche Strafbarkeit ungeklärt): offen. -/
example : (⟨.einrichtung, .ja, .offen⟩ : Tat).ergebnis = .offen := by decide

/-- Beispiel (lit c, verneint): kein Tatbestand. -/
example : (⟨.bezeichnung, .nein, .nein⟩ : Tat).ergebnis = .keinTatbestand := by decide

/-- Beispiel (offen): Ob die Alarmierung mutwillig war, ist nicht entschieden. -/
example : (⟨.alarmierung, .offen, .nein⟩ : Tat).ergebnis = .offen := by decide

end AustrianLawLean.TRDG.Strafen
