import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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

Keine. Abfragen am 14. Dezember 2026 (`ris.py judikatur`) mit den Suchbegriffen Tiroler Rettungsdienstgesetz und
Rettungsdienst bei Vfgh, Vwgh und Lvwg: jeweils 0 Treffer.

## Befunde

* **Eine Übertretung setzt ein bejahtes Tatbestandsmerkmal oder einen bejahten Versuch voraus** (`strafbar_nur_bei_ja`;
  ausgewiesen, folgt aus `Tat.ergebnis`): Bei „nein“ für beides liegt keine Übertretung vor; ist das Merkmal offen und der
  Versuch nicht bejaht, bleibt das Ergebnis offen und wird nicht als straflos ausgegeben.
* **Der Versuch ist eine eigene Eingabe** (`versuch_strafbar`, `versuch_ohne_vollendung_strafbar`): Auch wenn das Merkmal des
  Buchstabens verneint oder offen ist, ist die Tat nach § 17 Abs 3 eine Übertretung, sobald ein Versuch bejaht ist
  (feststehend schlägt offen). Ob ein bloßer Versuch vorliegt, ist eine Rechtsfrage und eine Wertung.
* **Ein offenes Ergebnis wird durch Verfeinerung nie umgestoßen** (`ergebnis_monoton_vollendet`).
* **Der Strafrahmen ist eine harte Obergrenze** (`strafe_grenze`): 5 000 Euro sind zulässig, 5 000,01 Euro nicht. Die Untergrenze
  regelt das Gesetz nicht.

## Lesarten und Anwendungen

* **Wertung je Merkmal:** „mutwillig“ (lit a), „missbräuchlich verwendet“ und „beschädigt“ (lit b, zwei Alternativen,
  `litB`) und „ohne dazu berechtigt zu sein“ (lit c, `litC`) sind je eine Wertung; das Modell entscheidet sie nicht.
* **Lesart:** § 17 Abs 3 („Der Versuch ist strafbar.“) gilt für alle Buchstaben des Abs 1. Das Modell führt den Versuch als
  eigene Wertung, nicht als Eigenschaft des Merkmals; wo ein Versuch vorliegt und wo nicht (etwa bei „mutwillig veranlasst“),
  beantwortet es nicht.
* **Lesart:** Die Berechtigung nach § 15 (Rettungseinrichtung im Sinn des § 2 Abs 3) ist die Wertung `berechtigt` in `litC`;
  ob jemand Rettungseinrichtung ist, ist eine Rechtsfrage und wird hier nicht entschieden.
* **Anwendung:** Die Beispiele zeigen den Ablauf an erfundenen Sachverhalten.

## Nicht modelliert

* Die Voraussetzungen vor dem Merkmal: dass eine Alarmierung des öffentlichen Rettungsdienstes überhaupt veranlasst wurde
  (lit a), dass der Gegenstand eine „Einrichtung des öffentlichen Rettungsdienstes“ ist (lit b) und ob eine ähnliche
  Bezeichnung „verwechslungsfähig“ ist (lit c, Rechtsfrage; `litC` kennt nur das Führen der Bezeichnung als Tatfrage, bei
  `false` steht lit c verneint): Die Wertung des Merkmals (`litA`, `litB`, `litC`) setzt sie voraus.
* Verschulden und Rechtfertigung (VStG) und die Bindung der Strafe an die Übertretung (`strafeImRahmen` prüft nur die Höhe).
* Die Verfahrensregeln (Bezirksverwaltungsbehörde, Verwaltungsstrafverfahren, VStG) und die Frage, wer das Verfahren führt.
* Die Verwendung der Geldstrafe und ihre Zweckbindung an das Rettungswesen (§ 17 Abs 4): nicht modelliert.
* § 18 Abs 3 (`LTI40027201`): Die von den Gemeinden nach dem Tiroler Rettungsgesetz beauftragten Rettungsorganisationen „gelten
  als Rettungseinrichtungen nach § 2 Abs. 3“. Das ändert, wer nach § 15 die Bezeichnung führen darf (Wertung `berechtigt` in
  `litC`); das Modul wertet das nicht, die Wertung ist Eingabe.
* Der Absatz 2 des § 17 (im RIS-Text nicht vorhanden, siehe oben).
* Mehrere Verwaltungsübertretungen in einer Tat und das Verhältnis zu anderen Strafvorschriften (etwa des Strafgesetzbuchs).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 17 TRDG (Verwaltungsübertretungen mit Versuch, Bezeichnungsschutz) | `versuch_strafbar`, `ergebnis_monoton_vollendet`, `strafe_grenze`

namespace AustrianLawLean.TRDG.Strafen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- § 17 Abs 1 lit a: Die Alarmierung wurde veranlasst und mutwillig. Die Wertung „mutwillig“ ist die Eingabe. -/
def litA (mutwillig : Wertung) : Wertung := mutwillig

/-- § 17 Abs 1 lit b: Einrichtung missbräuchlich verwendet **oder** beschädigt (zwei Alternativen, je eine Wertung). -/
def litB (missbraeuchlichVerwendet beschaedigt : Wertung) : Wertung := Wertung.oder missbraeuchlichVerwendet beschaedigt

/-- § 17 Abs 1 lit c: Die Bezeichnung „Rettungsdienst Tirol“ (oder eine verwechslungsfähige ähnliche) wird geführt (Tatfrage)
    und die Person ist dazu nicht berechtigt (§ 15, Wertung `berechtigt`). Wird die Bezeichnung nicht geführt, ist lit c
    verneint, auch wenn die Berechtigung offen ist. -/
def litC (fuehrtBezeichnung : Bool) (berechtigt : Wertung) : Wertung :=
  if fuehrtBezeichnung then Wertung.nicht berechtigt else .nein

/-- Ein Sachverhalt. Alle Felder sind Pflichtfelder; es gibt keine Voreinstellung. -/
structure Tat where
  /-- Das Tatbestandsmerkmal des Buchstabens ist verwirklicht (`litA`, `litB` oder `litC`). -/
  vollendet : Wertung
  /-- § 17 Abs 3: Es liegt ein Versuch vor (Wertung). -/
  versuch : Wertung
  deriving Repr, DecidableEq

/-- Das Ergebnis der Prüfung: eine Verwaltungsübertretung, kein Tatbestand oder offen. -/
inductive Ergebnis
  | verwaltungsuebertretung
  | keinTatbestand
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 3: Eine Übertretung liegt vor, wenn das Merkmal verwirklicht ist oder ein Versuch vorliegt (feststehend
    schlägt offen); kein Tatbestand, wenn beides verneint ist; sonst offen. -/
def Tat.ergebnis (t : Tat) : Ergebnis :=
  match t.vollendet, t.versuch with
  | .ja, _ => .verwaltungsuebertretung
  | _, .ja => .verwaltungsuebertretung
  | .nein, .nein => .keinTatbestand
  | _, _ => .offen

/-- Die Ergebnisse bilden einen flachen Typ mit `offen` als Offen-Ausgang. -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- Ausgewiesen (folgt aus `Tat.ergebnis`): Eine Verwaltungsübertretung liegt nur vor, wenn das Merkmal oder der Versuch
    bejaht ist. -/
theorem strafbar_nur_bei_ja (t : Tat) (h : t.ergebnis = .verwaltungsuebertretung) :
    t.vollendet = .ja ∨ t.versuch = .ja := by
  unfold Tat.ergebnis at h
  cases hv : t.vollendet <;> cases hs : t.versuch <;> simp_all

/-- Ausgewiesen (folgt aus `Tat.ergebnis`): Sind Merkmal und Versuch verneint, liegt kein Tatbestand vor. -/
theorem nein_kein_tatbestand (t : Tat) (h1 : t.vollendet = .nein) (h2 : t.versuch = .nein) :
    t.ergebnis = .keinTatbestand := by
  unfold Tat.ergebnis
  rw [h1, h2]

/-- § 17 Abs 3: Ein bejahter Versuch macht die Tat strafbar, ob das Merkmal des Buchstabens verneint, offen oder bejaht ist. -/
theorem versuch_strafbar (t : Tat) (h : t.versuch = .ja) : t.ergebnis = .verwaltungsuebertretung := by
  unfold Tat.ergebnis
  cases hv : t.vollendet <;> simp [h]

/-- § 17 Abs 3: Auch bei verneintem Merkmal (nichts vollendet) ist ein bejahter Versuch eine Übertretung. -/
theorem versuch_ohne_vollendung_strafbar :
    (⟨.nein, .ja⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Ausgewiesen (folgt aus `Tat.ergebnis`): Ist das Merkmal offen und der Versuch nicht bejaht, bleibt das Ergebnis offen:
    weder Strafe noch Freispruch. -/
theorem offen_bleibt_offen (t : Tat) (h : t.vollendet = .offen) (hs : t.versuch ≠ .ja) : t.ergebnis = .offen := by
  unfold Tat.ergebnis
  rw [h]
  cases hs' : t.versuch <;> simp_all

/-- **Monotonie:** Wird die Wertung des Merkmals entschieden (bei festem Versuch), ändert das kein schon entschiedenes
    Ergebnis. -/
theorem ergebnis_monoton_vollendet (s : Wertung) :
    Monoton (fun v : Wertung => Tat.ergebnis ⟨v, s⟩) := by
  intro a a' h
  cases a <;> cases a' <;> cases s <;>
    simp_all [Tat.ergebnis, Verfeinerbar.Verfeinert, Wertung.Verfeinert]

/-- § 17 Abs 1: Geldstrafe bis zu 5 000,– Euro, in Cent: 500 000. -/
def hoechststrafeCent : Nat := 500000

/-- Eine Geldstrafe in Cent liegt im Strafrahmen von Abs 1, wenn sie ihn nicht übersteigt (die Untergrenze regelt das Gesetz
    nicht). Das sagt nichts darüber, ob eine Übertretung vorliegt (`Tat.ergebnis`) oder ob das VStG die Strafe erlaubt; beides
    hängt am Ergebnis nicht an. -/
def strafeImRahmen (cent : Nat) : Bool := decide (cent ≤ hoechststrafeCent)

/-- Ausgewiesen (Entfaltung der Definition): Strafrahmen, beidseitig an der Grenze: 5 000,00 Euro zulässig, einen Cent darüber nicht. -/
theorem strafe_grenze : strafeImRahmen 500000 = true ∧ strafeImRahmen 500001 = false := by
  decide

/-- Beispiel (lit a, mutwillig bejaht): Die Alarmierung ist mutwillig veranlasst; Übertretung. -/
example : (⟨litA .ja, .nein⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Beispiel (lit b, Beschädigung nur versucht): Die Beschädigung blieb im Versuch stecken (Merkmal „beschädigt“ verneint,
    Verwendung nicht missbräuchlich); der bejahte Versuch ist nach Abs 3 strafbar. -/
example : (⟨litB .nein .nein, .ja⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Beispiel (lit b, zwei Alternativen): Ist die Einrichtung beschädigt, genügt das, auch wenn „missbräuchlich verwendet“
    offen ist. -/
example : litB .offen .ja = .ja := by decide

/-- Beispiel (lit c, verneint): Die Person ist berechtigt (Rettungseinrichtung), die Bezeichnung ist nicht unberechtigt; kein
    Tatbestand. -/
example : (⟨litC true .ja, .nein⟩ : Tat).ergebnis = .keinTatbestand := by decide

/-- Beispiel (lit c, ohne Bezeichnung): Wer die Bezeichnung nicht führt, erfüllt lit c nicht, auch wenn die Berechtigung offen
    ist. -/
example : litC false .offen = .nein := by decide

/-- Beispiel (lit c, bejaht): Die Bezeichnung wird ohne Berechtigung geführt. -/
example : (⟨litC true .nein, .nein⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

/-- Beispiel (Versuch offen): Nichts vollendet, ob ein Versuch vorliegt, ist offen: das Ergebnis ist offen. -/
example : (⟨.nein, .offen⟩ : Tat).ergebnis = .offen := by decide

/-- Beispiel (offen): Ob die Alarmierung mutwillig war, ist nicht entschieden; das Ergebnis ist offen. -/
example : (⟨litA .offen, .nein⟩ : Tat).ergebnis = .offen := by decide

/-- Beispiel (feststehend schlägt offen): Ist das Merkmal offen, der Versuch aber bejaht, steht die Übertretung fest. -/
example : (⟨litA .offen, .ja⟩ : Tat).ergebnis = .verwaltungsuebertretung := by decide

end AustrianLawLean.TRDG.Strafen
