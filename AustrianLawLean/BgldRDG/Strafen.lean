import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verwaltungsübertretungen nach dem Burgenländischen Rettungsgesetz 2024 (§ 20 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Burgenländisches Rettungsgesetz 2024, LGBl. Nr. 18/2024, zuletzt
geändert durch LGBl. Nr. 80/2025 und Nr. 92/2026). Dokumentnummern: § 20 (`LBG40026289`), § 21 (`LBG40029852`).

Zitate:
* **§ 20 Abs 1 Bgld. RettungsG 2024:** „Eine Verwaltungsübertretung begeht, wer 1. den Einsatz des örtlichen oder überörtlichen
  Rettungsdienstes behindert oder vereitelt (§ 16 Abs. 2), 2. die Hilfe des örtlichen oder überörtlichen Rettungsdienstes
  missbräuchlich oder mutwillig in Anspruch nimmt, 3. die im § 15 festgelegte Hilfeleistungs- oder Verständigungspflicht verletzt,
  4. seinen Pflichten gemäß § 16 zuwiderhandelt oder 5. sich unbefugt als Mitarbeiter einer Rettungsorganisation ausgibt mit dem
  Vorsatz, sich dadurch einen Vorteil zu verschaffen.“
* **§ 20 Abs 2 Bgld. RettungsG 2024:** „Personen, die Übertretungen gemäß Abs. 1 Z 1 bis 5 begangen haben, sind, sofern die Tat
  nicht den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet, von der
  Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2 200 Euro zu bestrafen.“
* **§ 20 Abs 3 Bgld. RettungsG 2024:** „Der Versuch ist strafbar.“
* **§ 21 Abs 1 Bgld. RettungsG 2024:** „Dieses Gesetz tritt am 1. Juli 2024 in Kraft.“

## Geltungsbeginn

Die Tat muss am 1. Juli 2024 oder später begangen sein (§ 21 Abs 1; gelesen am 25. Dezember 2026). Für frühere Taten gibt
`Tat.ergebnis` das Ergebnis `nichtGeregelt` aus, nicht „straflos“. Taten nach dem Burgenländischen Rettungsgesetz 1995 (§ 21 Abs 2)
sind nicht modelliert. Dieses Modul kennt nur die Fassung vom 25. Dezember 2026; frühere Fassungen der Geldstrafe wurden nicht geprüft.

Lesart: Die Wertungen ‚behindert oder vereitelt‘, ‚missbräuchlich oder mutwillig‘ und ‚Vorsatz, sich einen Vorteil zu verschaffen‘
sind Wertungen des Sachverhalts und werden nicht vom Modell entschieden. Gerichtliche Strafbarkeit (§ 20 Abs 2) ist eine Wertung,
weil das Modell das Strafgesetzbuch nicht prüft.

## Rechtsprechung

Abfrage am 25. 12. 2026 (`ris_gate.py tools/ris.py judikatur`): Suchworte „Rettungsgesetz“, bei VwGH und LVwG, in den Rechtssätzen
und in den Entscheidungstexten. Keine Entscheidung zu § 20 Bgld. RettungsG 2024. Die Treffer betreffen Vorarlberg 1979
(VwGH 2005/15/0109), Salzburg 1981 (VwGH 85/09/0051) und Oberösterreich 1988 (VwGH 2006/11/0085, 97/03/0295). Die Justiz
(ordentliche Gerichte) wurde nicht abgefragt; § 20 Abs 2 nimmt deren Zuständigkeit ausdrücklich aus.

## Befunde

* **Gerichtlich strafbar geht vor** (`gericht_geht_vor_bgld_rettung`): Ist die Tat nach dem Inkrafttreten gerichtlich strafbar, gibt es keine
  Verwaltungsübertretung dieses Gesetzes; § 20 Abs 2 sagt „sofern …“.
* **Die Strafobergrenze ist für alle fünf Tatbestände dieselbe**: 2 200 Euro, das Gesetz unterscheidet nicht (`hoechststrafe`).

## Nicht modelliert

* **Versuch und Vollendung sind nicht getrennt.** § 20 Abs 3 macht den Versuch strafbar. Das Merkmal `erfuellt` umfasst deshalb
  die Vollendung und den strafbaren Versuch; wer nur den Versuch prüft, gibt das Merkmal als Wertung ein. Eine getrennte Auswertung
  fehlt.
* Verschulden und Vorsatz über die Wertung hinaus (§ 20 Abs 1 Z 5 verlangt einen Vorsatz; er steht als Wertung im Sachverhalt).
* **Die Behörde**: § 20 Abs 2 bestimmt die Bezirksverwaltungsbehörde. § 17 Abs 1 nennt den Bürgermeister als Behörde erster Instanz
  im örtlichen Rettungsdienst, aber nur, soweit ‚nichts anderes bestimmt ist‘. Das Modell bildet die Zuständigkeit nicht ab.
* Die Verwendung des Erlöses (§ 20 Abs 4): Geldstrafen fließen der Gemeinde zu, in deren Gebiet die Tat begangen wurde.
* Die Verjährung (VStG § 31 Abs 1, ein Jahr) und die Konkurrenz mehrerer Übertretungen (VStG § 22 Abs 2).
* Die Verpflichtungen selbst (§§ 15 und 16): sie stehen hier nur als Tatbestandsmerkmal (Inhalt: `BgldRDG.Pflichten`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 Bgld. RettungsG 2024 (Verwaltungsübertretungen, Höchstbetrag 2 200 Euro, Vorrang gerichtlicher Strafbarkeit, Geltungsbeginn 1. 7. 2024) | `gericht_geht_vor_bgld_rettung`, `nichtGeregelt_vor_inkrafttreten`

namespace AustrianLawLean.BgldRDG.Strafen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Das Inkrafttreten des Gesetzes (§ 21 Abs 1): 1. Juli 2024. -/
def inkrafttreten : Datum := ⟨2024, 7, 1⟩

/-- Der Tatbestand des § 20 Abs 1 Z 1 bis 5 Bgld. RettungsG 2024. -/
inductive Tatbestand
  /-- § 20 Abs 1 Z 1: den Einsatz des örtlichen oder überörtlichen Rettungsdienstes behindert oder vereitelt (§ 16 Abs 2). -/
  | einsatzBehindert
  /-- § 20 Abs 1 Z 2: die Hilfe des örtlichen oder überörtlichen Rettungsdienstes missbräuchlich oder mutwillig in Anspruch genommen. -/
  | hilfeMissbraeuchlich
  /-- § 20 Abs 1 Z 3: die Hilfeleistungs- oder Verständigungspflicht des § 15 verletzt. -/
  | hilfeleistungspflicht
  /-- § 20 Abs 1 Z 4: den Pflichten nach § 16 zuwidergehandelt. -/
  | pflichtenNach16
  /-- § 20 Abs 1 Z 5: sich unbefugt als Mitarbeiter einer Rettungsorganisation ausgegeben, um sich einen Vorteil zu verschaffen. -/
  | vorteilsAnmassung
  deriving DecidableEq, Repr

/-- Der Höchstbetrag des § 20 Abs 2 („bis zu 2 200 Euro“), für alle fünf Tatbestände gleich. Ein Höchstbetrag, keine Strafe. -/
def hoechststrafe : Nat := 2200

/-- Ein Sachverhalt. Die Wertungen haben keine Voreinstellung. -/
structure Tat where
  tatbestand : Tatbestand
  /-- Das Merkmal des Buchstabens liegt vor, als Vollendung oder als strafbarer Versuch (§ 20 Abs 3). Eine Wertung. -/
  erfuellt : Wertung
  /-- § 20 Abs 2: die Tat bildet den Tatbestand einer strafbaren Handlung vor den ordentlichen Gerichten. Eine Wertung. -/
  gerichtlichStrafbar : Wertung
  /-- Tag der Tat (Tatsache). Vor dem Inkrafttreten gilt dieses Gesetz nicht (§ 21 Abs 1). -/
  tatdatum : Datum
  deriving Repr

/-- Das Ergebnis der Prüfung. `offen` heißt: die Wertung ist nicht entschieden, nicht „straflos“. -/
inductive Ergebnis
  /-- Verwaltungsübertretung; der Höchstbetrag ist der des § 20 Abs 2. -/
  | verwaltungsuebertretung (hoechst : Nat)
  /-- Die Tat liegt vor dem 1. Juli 2024: das Gesetz ist nicht anwendbar; das Modell sagt dazu nichts („nicht geregelt“,
      nie „straflos“). -/
  | nichtGeregelt
  /-- Das Merkmal fehlt; das gilt nur für diesen Buchstaben. -/
  | keinTatbestand
  /-- § 20 Abs 2 „sofern …“: die Tat fällt vor die ordentlichen Gerichte. -/
  | gerichtlichStrafbar
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 1 bis 3 Bgld. RettungsG 2024, mit dem Stichtag. Feststehend schlägt offen: fehlt das Merkmal, ist es
    `keinTatbestand`; gerichtlich strafbar schlägt die Verwaltungsübertretung. -/
def Tat.ergebnis (t : Tat) : Ergebnis :=
  if Datum.lt t.tatdatum inkrafttreten then
    .nichtGeregelt
  else
    match t.erfuellt, t.gerichtlichStrafbar with
    | .nein, _ => .keinTatbestand
    | _, .ja => .gerichtlichStrafbar
    | .ja, .nein => .verwaltungsuebertretung hoechststrafe
    | _, _ => .offen

/-- (Ausgewiesen: liest die Definition ab.) Gerichtlich strafbar geht vor: Ist die Tat nach dem Inkrafttreten gerichtlich strafbar, gibt es keine Verwaltungsübertretung
    dieses Gesetzes. -/
theorem gericht_geht_vor_bgld_rettung (t : Tat) (h : t.gerichtlichStrafbar = .ja) (hd : Datum.lt t.tatdatum inkrafttreten = false) :
    ∀ h', t.ergebnis ≠ .verwaltungsuebertretung h' := by
  intro h' hEq
  unfold Tat.ergebnis at hEq
  simp only [hd, Bool.false_eq_true, ite_false, h] at hEq
  generalize t.erfuellt = e at hEq
  cases e <;> simp at hEq

/-- (Ausgewiesen: liest die Definition ab.) Vor dem Inkrafttreten: ‚nicht geregelt‘, unabhängig von den Merkmalen (§ 21 Abs 1). -/
theorem nichtGeregelt_vor_inkrafttreten (t : Tat) (hd : Datum.lt t.tatdatum inkrafttreten = true) :
    t.ergebnis = .nichtGeregelt := by
  unfold Tat.ergebnis
  simp [hd]

/-- Ein Sachverhalt aus den Feldern in der Reihenfolge der Definition (für Beispiele). -/
def mkTat (tb : Tatbestand) (e g : Wertung) (d : Datum) : Tat :=
  ⟨tb, e, g, d⟩

/-- Beispiel: missbräuchliche Inanspruchnahme (Z 2), Merkmal erfüllt, nicht gerichtlich strafbar: 2 200 Euro. -/
example : (mkTat .hilfeMissbraeuchlich .ja .nein ⟨2025, 3, 1⟩).ergebnis = .verwaltungsuebertretung 2200 := rfl

/-- Beispiel: Merkmal fehlt (Z 1), also kein Tatbestand, auch wenn die gerichtliche Frage offen ist. -/
example : (mkTat .einsatzBehindert .nein .offen ⟨2025, 3, 1⟩).ergebnis = .keinTatbestand := rfl

/-- Beispiel: Merkmal erfüllt, gerichtlich strafbar (Z 5 als Betrug): keine Verwaltungsübertretung. -/
example : (mkTat .vorteilsAnmassung .ja .ja ⟨2025, 3, 1⟩).ergebnis = .gerichtlichStrafbar := rfl

/-- Beispiel: Merkmal erfüllt, gerichtliche Frage offen: nicht entschieden. -/
example : (mkTat .pflichtenNach16 .ja .offen ⟨2025, 3, 1⟩).ergebnis = .offen := rfl

/-- Grenze: Die Tat am 30. Juni 2024 liegt vor dem Inkrafttreten: „nicht geregelt“, auch wenn alle Merkmale feststehen. -/
example : (mkTat .hilfeMissbraeuchlich .ja .nein ⟨2024, 6, 30⟩).ergebnis = .nichtGeregelt := rfl

/-- Grenze: Die Tat am 1. Juli 2024, dem ersten Tag der Geltung, wird geprüft. -/
example : (mkTat .hilfeMissbraeuchlich .ja .nein ⟨2024, 7, 1⟩).ergebnis = .verwaltungsuebertretung 2200 := rfl

end AustrianLawLean.BgldRDG.Strafen
