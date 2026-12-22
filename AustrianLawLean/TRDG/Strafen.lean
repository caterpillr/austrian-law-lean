import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungsübertretungen nach dem Tiroler Rettungsdienstgesetz (§§ 15, 17 TRDG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026 (Tiroler Rettungsdienstgesetz 2009, LGBl. Nr. 69/2009, zuletzt
geändert durch LGBl. Nr. 35/2025). Dokumentnummern: § 17 (`LTI40039762`), § 15 (`LTI40027198`).

Zitate:
* **§ 17 Abs 1 TRDG:** „Wer a) die Alarmierung des öffentlichen Rettungsdienstes mutwillig veranlasst oder b) Einrichtungen des
  öffentlichen Rettungsdienstes missbräuchlich verwendet oder beschädigt, c) ohne dazu berechtigt zu sein, die Bezeichnung
  „Rettungsdienst Tirol“ oder eine verwechslungsfähige ähnliche Bezeichnung führt, begeht eine Verwaltungsübertretung und ist
  von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 5.000,– Euro zu bestrafen.“
* **§ 17 Abs 3 TRDG:** „Der Versuch ist strafbar.“
* **§ 17 Abs 4 TRDG:** „Die Geldstrafen fließen dem Land Tirol für Zwecke des Rettungswesens zu.“
* **§ 15 TRDG (Bezeichnungsschutz):** „Die Bezeichnung „Rettungsdienst Tirol“ oder eine verwechslungsfähige ähnliche
  Bezeichnung darf nur von Rettungseinrichtungen im Sinn des § 2 Abs. 3 geführt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Auffälligkeit im RIS-Text:** Die Fassung vom 14. Dezember 2026 nennt in § 17 die Absätze 1, 3 und 4; ein Absatz 2 fehlt im
Text (die Nummerierung springt). Ob er aufgehoben wurde oder der Abruf ihn nicht enthält, ist nicht geklärt. Das Modell hat
dazu keine Regel.

## Rechtsprechung

Abfragen am 22. 12. 2026 (`ris.py judikatur`, nur Rechtssätze) mit den Normen `RettungsdienstG Tir 2009`, `RettungsG Tir`
und `TRDG` bei Vwgh, Vfgh, Lvwg und Justiz. Zu den hier modellierten Bestimmungen wurde keine Aussage gefunden. Gefunden
wurden: VwGH 2. 7. 2024, Ro 2021/08/0011 (`ECLI:AT:VWGH:2024:RO2021080011.J05` und `.J07`, zu § 3 TRDG und der Ausnahme
vom Entgeltbegriff für Notärzte nach § 49 Abs 3 Z 26a ASVG) und VfGH 20. 6. 2018, G117/2017
(`ECLI:AT:VFGH:2018:G117.2017`, Antrag zu Bestimmungen des TRDG mangels Präjudizialität zurückgewiesen). Beide
entscheiden nichts, was das Modell rechnet. Zwei ältere Entscheidungen betreffen das Vorgängergesetz und sind nicht
ausgewertet.

## Befunde

* **Eine Übertretung setzt ein bejahtes Tatbestandsmerkmal voraus** (`strafbar_nur_bei_ja``, ausgewiesen): Eine Verwaltungsübertretung liegt nur
  vor, wenn das Merkmal (mutwillig, missbräuchlich oder beschädigt, verwechslungsfähig ohne Berechtigung) bejaht ist. Bei
  „nein“ liegt keine Übertretung vor; bei „offen“ bleibt das Ergebnis offen und wird nicht als straflos ausgegeben.
* **Ein verneintes Merkmal ist kein Tatbestand, ein offenes bleibt offen** (`nein_kein_tatbestand`, `offen_bleibt_offen`).
* **Der Versuch steht der Vollendung gleich** (`versuch_wie_vollendung``, ausgewiesen): Die Strafbarkeit des Versuchs (§ 17 Abs 3) ändert das
  Ergebnis nicht.
* **Der Strafrahmen ist eine harte Obergrenze** (`strafe_grenze`): 5 000 Euro sind zulässig, 5 000,01 Euro nicht. Die Untergrenze
  regelt das Gesetz nicht.

## Lesarten und Anwendungen

* **Lesart:** Die Tatbestandsmerkmale „mutwillig“, „missbräuchlich“, „beschädigt“ und verwechslungsfähig ähnlich sind
  Wertungen und stehen als Parameter im Feld `wertung`. Das Modell entscheidet sie nicht.
* **Lesart:** Die Berechtigung nach § 15 (Rettungseinrichtung im Sinn des § 2 Abs 3) ist in die Wertung des Merkmals c
  eingerechnet. Eine feststehende Tatsache „ist Rettungseinrichtung“ wäre ein eigenes Feld; das Modell führt es nicht.
* **Anwendung:** Die Beispiele zeigen den Ablauf an erfundenen Sachverhalten.

## Nicht modelliert

* Die Verfahrensregeln (Bezirksverwaltungsbehörde, Verwaltungsstrafverfahren, VStG) und die Frage, wer das Verfahren führt.
* Die Verwendung der Geldstrafe und ihre Zweckbindung an das Rettungswesen (§ 17 Abs 4): nicht modelliert.
* Der Absatz 2 des § 17 (im RIS-Text nicht vorhanden, siehe oben).
* Mehrere Verwaltungsübertretungen in einer Tat und das Verhältnis zu anderen Strafvorschriften (etwa des Strafgesetzbuchs).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 17 TRDG (Verwaltungsübertretungen mit Versuch, Bezeichnungsschutz) | `strafbar_nur_bei_ja`, `versuch_wie_vollendung`, `strafe_grenze`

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
      Berechtigung). Eine Wertung: `ja`, `nein` oder `offen`; das Modell entscheidet sie nicht. -/
  wertung : Wertung
  /-- § 17 Abs 3: nur der Versuch. -/
  versuch : Bool
  deriving Repr

/-- Das Ergebnis der Prüfung: eine Verwaltungsübertretung, kein Tatbestand oder offen. -/
inductive Ergebnis
  | verwaltungsuebertretung
  | keinTatbestand
  | offen
  deriving DecidableEq, Repr

/-- Die Wertung im Ergebnis: `ja` heißt Übertretung, `nein` heißt kein Tatbestand, `offen` bleibt offen. -/
def ergebnisAusWertung : Wertung → Ergebnis
  | .ja => .verwaltungsuebertretung
  | .nein => .keinTatbestand
  | .offen => .offen

/-- § 17 Abs 1 und 3: Strafbar ist die Tat, wenn das Merkmal bejaht ist; der Versuch ist der Vollendung gleichgestellt. -/
def Tat.ergebnis (t : Tat) : Ergebnis := ergebnisAusWertung t.wertung

/-- Eine Verwaltungsübertretung liegt nur vor, wenn die Wertung „ja“ ist (Kleene-Logik: nicht entschieden heißt nicht
    übertreten, sondern offen). -/
theorem strafbar_nur_bei_ja (t : Tat) (h : t.ergebnis = .verwaltungsuebertretung) : t.wertung = .ja := by
  unfold Tat.ergebnis ergebnisAusWertung at h
  cases hw : t.wertung <;> simp_all

/-- Ausgewiesen (Entfaltung der Definition): Ist das Merkmal verneint, liegt kein Tatbestand vor (und keine Übertretung). -/
theorem nein_kein_tatbestand (t : Tat) (h : t.wertung = .nein) : t.ergebnis = .keinTatbestand := by
  unfold Tat.ergebnis
  rw [h]
  rfl

/-- § 17 Abs 3, ausgewiesen (Entfaltung der Definition): Der Versuch ändert das Ergebnis nicht; er ist wie die Vollendung strafbar. -/
theorem versuch_wie_vollendung (t : Tat) : ({ t with versuch := true } : Tat).ergebnis = t.ergebnis := rfl

/-- Ausgewiesen (Entfaltung der Definition). Offen bleibt offen: Ist die Wertung offen, gibt es keine Strafe und auch keinen Freispruch. -/
theorem offen_bleibt_offen (t : Tat) (h : t.wertung = .offen) : t.ergebnis = .offen := by
  unfold Tat.ergebnis
  rw [h]
  rfl

/-- § 17 Abs 1: Geldstrafe bis zu 5 000,– Euro, in Cent: 500 000. -/
def hoechststrafeCent : Nat := 500000

/-- Eine Geldstrafe in Cent ist zulässig, wenn sie den Strafrahmen nicht übersteigt (die Untergrenze regelt das Gesetz nicht). -/
def strafeZulaessig (cent : Nat) : Bool := decide (cent ≤ hoechststrafeCent)

/-- Strafrahmen, beidseitig an der Grenze: 5 000,00 Euro zulässig, einen Cent darüber nicht. -/
theorem strafe_grenze : strafeZulaessig 500000 = true ∧ strafeZulaessig 500001 = false := by
  decide

/-- Beispiel (lit a, mutwillig bejaht): Die Alarmierung ist mutwillig veranlasst; Übertretung. -/
example : (⟨.alarmierung, .ja, false⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Beispiel (lit b, Versuch, bejaht): Die Beschädigung wurde nur versucht und ist trotzdem strafbar. -/
example : (⟨.einrichtung, .ja, true⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Beispiel (lit c, verneint): Die Person ist eine Rettungseinrichtung, die Bezeichnung ist also nicht unberechtigt; kein
    Tatbestand. -/
example : (⟨.bezeichnung, .nein, false⟩ : Tat).ergebnis = .keinTatbestand := by decide

/-- Beispiel (offen): Ob die Alarmierung mutwillig war, ist nicht entschieden; das Ergebnis ist offen. -/
example : (⟨.alarmierung, .offen, false⟩ : Tat).ergebnis = .offen := by decide

end AustrianLawLean.TRDG.Strafen
