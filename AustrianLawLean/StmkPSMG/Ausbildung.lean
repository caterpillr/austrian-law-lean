import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Wer darf Pflanzenschutzmittel verwenden (§ 2 Z 15 und 16, § 3 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`).
Dokumentnummern: § 3 in der geltenden Fassung `LST40036114` (LGBl. Nr. 48/2026, in Kraft seit 10. Juni 2026; die Novelle
ändert § 3 Abs 8, nicht Abs 1 und 2); § 2 `LST40000809`. § 3 Abs 1 in der Fassung LGBl. Nr. 154/2014 (in Kraft seit 31. Dezember
2014, § 23a Abs 2); § 3 Abs 2 in Kraft seit 26. November 2015 (§ 23 Abs 3). Vorgängerrecht vor diesen Tagen: nicht modelliert.

Zitate (wörtlich, geltende Fassung):
* **§ 3 Abs 1:** „Pflanzenschutzmittel dürfen nur von beruflichen Verwenderinnen/beruflichen Verwendern verwendet werden. Dies gilt
  nicht für die Verwendung von Pflanzenschutzmitteln, die 1. für nicht berufliche Verwenderinnen/nicht berufliche Verwender im
  Haus- und Kleingartenbereich zugelassen sind; 2. im Rahmen einer beruflichen, schulischen oder universitären Ausbildung unter der
  Anleitung und Aufsicht einer beruflichen Verwenderin/eines beruflichen Verwenders, die/der über eine Ausbildungsbescheinigung
  verfügt, sofern dies nach den Ausbildungsvorschriften notwendig ist, erfolgt; 3. bei nachstehenden einfachen Hilfstätigkeiten
  unter der Anleitung einer beruflichen Verwenderin/eines beruflichen Verwenders, die/der über eine Ausbildungsbescheinigung verfügt,
  erfolgt: a) …“
* **§ 3 Abs 2:** „Berufliche Verwenderinnen/berufliche Verwender von Pflanzenschutzmitteln und Beraterinnen/Berater müssen über eine
  Ausbildungsbescheinigung (§ 6) verfügen.“
* **§ 2 Z 15:** „Verwenderin/Verwender: jede Person, die nur für die Verwendung im Haus- und Kleingartenbereich zugelassene
  Pflanzenschutzmittel außerhalb der beruflichen Tätigkeit verwendet;“

* **§ 2 Z 16 (Satz 2):** „Als berufliche Verwenderin/beruflicher Verwender gilt auch jede Person, die über eine Ausbildungsbescheinigung
  gemäß § 6 verfügt;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Regel des Abs 2 gilt seit 26. November 2015. Für einen Stichtag davor gibt `erlaubtAm` `none` aus: weder die
Bescheinigungspflicht noch die Fassung von Abs 1 vor 2014 sind modelliert.

## Rechtsprechung

Abgefragt im RIS (Titel „Steiermärkisches Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh): keine Entscheidung mit diesem
Gesetz als Fundstelle. Die Begriffe „berufliche Verwenderin“ und „Ausbildungsvorschriften“ sind nicht durch Entscheidungen
ausgefüllt; sie sind Eingaben des Modells.

## Lesarten

* **„sofern dies nach den Ausbildungsvorschriften notwendig ist“ (§ 3 Abs 1 Z 2):** „dies“ kann die Anleitung und Aufsicht meinen
  oder die Verwendung im Rahmen der Ausbildung. Beide Lesarten führen zu einer Wertung (`ausbildungsNotwendig`). Ist sie `offen`,
  ist die Ausnahme `offen`; `ja` nur, wenn die Eingabe ausdrücklich `ja` sagt; `nein` nimmt die Ausnahme Z 2 weg.
* **Gleichgestellte (§ 2 Z 16, Satz 2):** Wer eine Ausbildungsbescheinigung hat, gilt als beruflicher Verwender. Dann greift
  Abs 2 mit der Bescheinigung: sie ist vorhanden, das Ergebnis ist `ja`.
* **Auszubildende ohne Bescheinigung und die Pflicht des Abs 2:** Abs 2 verlangt die Bescheinigung von beruflichen Verwendern; Z 2
  erlaubt die Verwendung im Rahmen einer Ausbildung ohne eigene Bescheinigung. Wie beides zusammen gilt, sagt das Gesetz nicht.
  Ein beruflich Tätiger ohne Bescheinigung, der nur die Ausnahme Z 2 oder Z 3 erfüllt, ergibt daher `offen`, nicht `nein`.
* **Haus- und Kleingarten-Mittel (Z 1) nur für nicht Berufliche:** Z 1 gilt nach § 2 Z 15 für die Verwendung außerhalb der
  beruflichen Tätigkeit. Ein beruflich Tätiger ohne Bescheinigung kann sich darauf nicht berufen.
* **Die Hilfstätigkeiten (§ 3 Abs 1 Z 3):** Die Liste lit a bis d ist abschließend im Wortlaut („nachstehenden“). Das Modell
  kennt genau diese vier.

## Befunde

* **Wer eine Bescheinigung hat, verwendet als beruflicher Verwender (`erlaubt`):** Dann steht Abs 2 nicht entgegen.
* **Die Verwendung ist nicht auf Berufliche beschränkt, wenn das Mittel für den Haus- und Kleingarten zugelassen ist
  (`hk_ja`):** Dann steht Abs 1 nicht entgegen, sofern die Person nicht beruflich verwendet und keine Bescheinigung hat.
* **Ohne Bescheinigung und mit beruflicher Verwendung ist kein „ja“ (`berufliche_ohne_bescheinigung_kein_ja`):** Abs 2 nennt die
  Bescheinigung als notwendige Bedingung. Fehlt sie, und trifft keine Ausnahme zu, ist das Ergebnis `nein`.
* **Nicht beruflich und ohne Ausnahme: nein.** Wer nicht beruflich verwendet, nicht nur Haus- und Kleingartenmittel verwendet,
  keine Ausbildungsbescheinigung und keine Ausnahme nach Z 2 oder Z 3 hat, verstößt gegen Abs 1 (§ 20 Abs 1 Z 1).

## Nicht modelliert

* **§ 1 Abs 4** (Ausnahme für jagdbare Tiere): der Geltungsbereich ist nicht modelliert; ein Fall, der dort liegt, fällt aus dem Modell.
* **§ 3 Abs 3 bis 17** (Register, Kennzeichnung, Aufbrauchsfrist, Aufzeichnungen, Luftfahrzeuge): eigene Pflichten, hier nicht gerechnet; eigene
  Strafpunkte gibt es nur bis Abs 13. Die Aufzeichnungspflicht des Abs 8 wurde mit Wirkung vom 10. 6. 2026
  geändert (§ 22b: Aufzeichnungen 2026 brauchen kein elektronisches Format).
* **Die Ausbildungsbescheinigung selbst** (§ 6: Ausstellung, Gültigkeit, Verlängerung, Verlässlichkeit): nicht modelliert; das
  Modell nimmt den Besitz als Tatsache (`bescheinigung`).
* **Die Begriffe selbst** (§ 2 Z 11 Beraterin, Z 15 und Z 16): Das Modell nimmt die Eigenschaften als Tatsachen des Aufrufers
  (`beruflich`, `bescheinigung`) und übernimmt die Definitionen nur mit Z 16 Satz 2.
* **Die Strafe** für jeden Verstoß: siehe `StmkPSMG.Strafen`.

Zuordnung der übrigen Stellen:

* @nicht-modelliert p3@LST40036114/abs3: In diesem Paket nicht aufgenommen: Zulassung, Kennzeichnung und Aufbrauchsfristen der Mittel.
* @nicht-modelliert p3@LST40036114/abs4: In diesem Paket nicht aufgenommen: Zulassung, Kennzeichnung und Aufbrauchsfristen der Mittel.
* @nicht-modelliert p3@LST40036114/abs5: In diesem Paket nicht aufgenommen: Zulassung, Kennzeichnung und Aufbrauchsfristen der Mittel.
* @nicht-modelliert p3@LST40036114/abs6: In diesem Paket nicht aufgenommen: Zulassung, Kennzeichnung und Aufbrauchsfristen der Mittel.
* @nicht-modelliert p3@LST40036114/abs7: In diesem Paket nicht aufgenommen: sachgemäße Verwendung (Verweis auf die Verordnung (EG) Nr. 1107/2009).
* @nicht-modelliert p3@LST40036114/abs8: In diesem Paket nicht aufgenommen: Aufzeichnungspflicht mit Fristen (zwei Tage, drei Jahre).
* @nicht-modelliert p3@LST40036114/abs9: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs10: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs11: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs12: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs13: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs14: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs15: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs16: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.
* @nicht-modelliert p3@LST40036114/abs17: In diesem Paket nicht aufgenommen: Verhaltenspflichten bei Verwendung, Lagerung, Geräten und Luftfahrzeugen.

-/

-- Modultabelle: § 3 Abs 1 und 2 Stmk. PflSchMG 2012 (Ausnahmen, Ausbildungsbescheinigung) | `hk_ja`, `berufliche_ohne_bescheinigung_kein_ja`

namespace AustrianLawLean.StmkPSMG.Ausbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die einfachen Hilfstätigkeiten des § 3 Abs 1 Z 3 lit a bis d. -/
inductive Hilfstaetigkeit where
  | einzelpflanzenGruenland
  | pheromone
  | nuetzlinge
  | rodentizide
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Falls. Jedes Feld ist Pflicht; die Rechtsfrage „notwendig“ ist eine Wertung ohne Voreinstellung. -/
structure Verwendung where
  /-- Tatsache: das Mittel ist für nicht berufliche Verwendung im Haus- und Kleingartenbereich zugelassen (§ 3 Abs 1 Z 1). -/
  hausUndKleingarten : Bool
  /-- Tatsache: Verwendung im Rahmen einer beruflichen, schulischen oder universitären Ausbildung (§ 3 Abs 1 Z 2). -/
  imAusbildungsrahmen : Bool
  /-- Tatsache: eine einfache Hilfstätigkeit nach § 3 Abs 1 Z 3 lit a bis d, sonst `none`. -/
  hilfstaetigkeit : Option Hilfstaetigkeit
  /-- Tatsache: die anleitende Person ist berufliche Verwenderin mit Ausbildungsbescheinigung (§ 3 Abs 1 Z 2 und Z 3). -/
  anleiterMitBescheinigung : Bool
  /-- Tatsache: die Anleitung erfolgt unter Aufsicht (§ 3 Abs 1 Z 2: „Anleitung und Aufsicht“). -/
  aufsicht : Bool
  /-- Wertung: „sofern dies nach den Ausbildungsvorschriften notwendig ist“ (§ 3 Abs 1 Z 2, Lesart). -/
  ausbildungsNotwendig : Wertung
  /-- Tatsache: berufliche Verwenderin oder beruflicher Verwender bzw. Beraterin oder Berater (§ 3 Abs 2). -/
  beruflich : Bool
  /-- Tatsache: gültige Ausbildungsbescheinigung der Person selbst (§ 3 Abs 2, § 6). -/
  bescheinigung : Bool

/-- Ausnahme Z 2: Ausbildungsrahmen, Anleitung und Aufsicht durch Bescheinigte, und die Ausbildungsvorschriften verlangen sie. -/
def ausnahmeZ2 (v : Verwendung) : Wertung :=
  Wertung.und (Wertung.ofBool v.imAusbildungsrahmen)
    (Wertung.und (Wertung.ofBool v.anleiterMitBescheinigung)
      (Wertung.und (Wertung.ofBool v.aufsicht) v.ausbildungsNotwendig))

/-- Ausnahme Z 3: eine einfache Hilfstätigkeit unter Anleitung durch Bescheinigte. -/
def ausnahmeZ3 (v : Verwendung) : Wertung :=
  Wertung.und (Wertung.ofBool v.hilfstaetigkeit.isSome) (Wertung.ofBool v.anleiterMitBescheinigung)

/-- Ergebnis für Personen ohne Bescheinigung, die nicht nur Haus- und Kleingartenmittel verwenden: nur eine der
    Ausnahmen Z 2 oder Z 3 macht die Verwendung zulässig. -/
def nichtBeruflich (v : Verwendung) : Wertung :=
  Wertung.oder (ausnahmeZ2 v) (ausnahmeZ3 v)

/-- Beruflich ohne Bescheinigung: Abs 2 verlangt sie. Trifft eine Ausnahme zu, bleibt es offen (Lesart, siehe Kopf);
    sonst ist es `nein`. -/
def beruflichOhneBescheinigung : Wertung → Wertung
  | .ja => .offen
  | .offen => .offen
  | .nein => .nein

/-- Ob § 3 Abs 1 und 2 der Verwendung nicht entgegenstehen (Wertung: `ja` steht nicht entgegen, `nein` verboten,
    `offen` Lesart). Wer eine Bescheinigung hat, gilt als beruflich (§ 2 Z 16 Satz 2).

@key p3@LST40036114/abs1
@key p3@LST40036114/abs2 -/
def erlaubt (v : Verwendung) : Wertung :=
  if v.bescheinigung = true then .ja
  else if v.beruflich = true then beruflichOhneBescheinigung (nichtBeruflich v)
  else if v.hausUndKleingarten = true then .ja
  else nichtBeruflich v

/-- Geltungsbeginn der Bescheinigungspflicht des Abs 2 (§ 23 Abs 3: 26. November 2015). -/
def geltungsbeginn : Datum := ⟨2015, 11, 26⟩

/-- Die Regel am Tag `stichtag`. Vor dem Geltungsbeginn ist nichts modelliert (`none`). -/
def erlaubtAm (stichtag : Datum) (v : Verwendung) : Option Wertung :=
  if Datum.le geltungsbeginn stichtag then some (erlaubt v) else none

/-- Haus- und Kleingarten-Mittel: für eine nicht berufliche Person ohne Bescheinigung steht Abs 1 nicht entgegen. -/
theorem hk_ja (v : Verwendung) (hb : v.beruflich = false) (hs : v.bescheinigung = false)
    (hk : v.hausUndKleingarten = true) :
    erlaubt v = .ja := by
  simp [erlaubt, hb, hs, hk]

/-- Beruflich ohne Bescheinigung ist nie `ja`. -/
theorem berufliche_ohne_bescheinigung_kein_ja (v : Verwendung) (hb : v.beruflich = true) (hs : v.bescheinigung = false) :
    erlaubt v ≠ .ja := by
  have h : erlaubt v = beruflichOhneBescheinigung (nichtBeruflich v) := by simp [erlaubt, hb, hs]
  rw [h]
  generalize nichtBeruflich v = w
  cases w <;> decide

/-- Am 25. 11. 2015 (Tag vor dem Geltungsbeginn) gibt das Modell keine Antwort. -/
theorem vor_geltungsbeginn_keine_antwort (v : Verwendung) :
    erlaubtAm ⟨2015, 11, 25⟩ v = none := by
  have h : Datum.le geltungsbeginn ⟨2015, 11, 25⟩ = false := by decide
  simp [erlaubtAm, h]

/-- Beispiel: Haus- und Kleingarten-Mittel, nicht beruflich, ohne Bescheinigung: ja. -/
example : erlaubt ⟨true, false, none, false, false, .offen, false, false⟩ = .ja := rfl

/-- Beispiel: Gewerblich Spritzender mit Bescheinigung: ja. -/
example : erlaubt ⟨false, false, none, false, false, .offen, true, true⟩ = .ja := rfl

/-- Beispiel: Gewerblich Spritzender ohne Bescheinigung und ohne Ausnahme: nein. -/
example : erlaubt ⟨false, false, none, false, false, .offen, true, false⟩ = .nein := rfl

/-- Beispiel: Auszubildende unter Anleitung und Aufsicht, Notwendigkeit noch nicht entschieden: offen. -/
example : erlaubt ⟨false, true, none, true, true, .offen, false, false⟩ = .offen := rfl

/-- Beispiel: Angeleitete ohne Aufsicht, Notwendigkeit gegeben: nein (die Ausnahme Z 2 verlangt die Aufsicht). -/
example : erlaubt ⟨false, true, none, true, false, .ja, false, false⟩ = .nein := rfl

/-- Beispiel: Hilfstätigkeit Pheromonfallen unter Anleitung: ja. -/
example : erlaubt ⟨false, false, some .pheromone, true, false, .offen, false, false⟩ = .ja := rfl

/-- Beispiel: Person mit Bescheinigung gilt als beruflich, auch ohne berufliche Tätigkeit: ja (§ 2 Z 16 Satz 2). -/
example : erlaubt ⟨false, false, none, false, false, .offen, false, true⟩ = .ja := rfl

/-- Beispiel: private Person ohne Haus- und Kleingarten-Zulassung und ohne Ausnahme: nein. -/
example : erlaubt ⟨false, false, none, false, false, .offen, false, false⟩ = .nein := rfl

/-- Beispiel: am 30. 12. 2026 gilt die Regel. -/
example : erlaubtAm ⟨2026, 12, 30⟩ ⟨false, false, none, false, false, .offen, false, false⟩ = some .nein := by decide

/-- Beispiel: am ersten Geltungstag, dem 26. 11. 2015, gibt das Modell eine Antwort. -/
example : erlaubtAm ⟨2015, 11, 26⟩ ⟨false, false, none, false, false, .offen, false, false⟩ = some .nein := by decide

end AustrianLawLean.StmkPSMG.Ausbildung
