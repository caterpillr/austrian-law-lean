import AustrianLawLean.Grundlagen.Wertung

/-!
# Polizeibefugnis-Entschädigung: Ersatzpflicht, Schadloshaltung, Mitverschulden (§§ 1, 2 PolBEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Polizeibefugnis-Entschädigungsgesetz (PolBEG), Gesetzesnummer 10000978:
§ 1 (`NOR12012592`, seit 1. 1. 1989), § 2 (`NOR12015837`, Abs 2 in der Fassung BGBl. Nr. 201/1996, seit 1. 7. 1996). Zitate:

* **§ 1:** „Der Bund hat nach Maßgabe der folgenden Bestimmungen Ersatz für Schäden zu leisten, die von einem Organ des öffentlichen
  Sicherheitsdienstes bei der Ausübung von Zwangsbefugnissen durch die im Waffengebrauchsgesetz 1969 genannten Maßnahmen unmittelbar
  verursacht worden sind, sofern der Zwang im Vollziehungsbereich des Bundes ausgeübt und nicht vom Geschädigten durch rechtswidriges
  Verhalten ausgelöst wurde.“
* **§ 2 Abs 1:** „Wer einen Schaden im Sinne des § 1 durch Verletzung am Körper oder durch Beschädigung einer körperlichen Sache erleidet,
  hat Anspruch auf Schadloshaltung in Geld in dem Umfang, als dieser Schaden nicht durch Versicherung oder durch Hilfeleistung nach dem
  Bundesgesetz über die Gewährung von Hilfeleistungen an Opfer von Verbrechen, BGBl. Nr. 288/1972, gedeckt ist. Ein Anspruch auf
  Schmerzengeld besteht nicht.“
* **§ 2 Abs 2:** „Trifft den Geschädigten an der Entstehung des Schadens ein Verschulden, so hat er diesen verhältnismäßig zu tragen;
  läßt sich das Verhältnis nicht bestimmen, so hat er ihn zur Hälfte zu tragen. Lag die Maßnahme (§ 1) im überwiegenden Interesse des
  Geschädigten, steht bei Sachschäden ein Ersatzanspruch nicht, bei Personenschäden nach Billigkeit zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Beträge in Cent, Anteile in Prozent, Ersatz in Hundertstel-Cent.** Der Text nennt weder Rundung noch eine Einheit für
  „verhältnismäßig“. Das Modell rechnet exakt: Ersatz = (Schaden − gedeckter Teil) · (100 − Anteil des Geschädigten), in
  Hundertstel-Cent (Nenner 100). Gerundet wird nicht.
* **Reihenfolge der Abzüge (Lesart).** Der Text sagt nicht, ob zuerst die Deckung vom Schaden abgezogen wird und dann die Quote gilt
  (Modell, `ersatzAnteil`), oder ob die Quote auf den Schaden angewandt und danach die Deckung abgezogen wird (`ersatzQuoteZuerst`).
  Beispiel: Schaden 1 000 Euro, gedeckt 600 Euro, Anteil 50 %: das Modell gibt 200 Euro, die andere Lesart 0 Euro
  (`reihenfolge_beispiel`).
* **„Schaden“ ohne Schmerzengeld.** Der Betrag ist der ersatzfähige Schaden ohne Schmerzengeld; das Schmerzengeld schließt § 2 Abs 1
  Satz 2 aus, und es ist nicht in die Zahl eingerechnet.
* **Verschulden:** Ein bestimmbares Verhältnis ist eine Prozentzahl; ist es nicht bestimmbar, gilt die Hälfte. Eine Prozentzahl über
  100 ist eine unmögliche Eingabe und ergibt `eingabeUnmoeglich`, kein Ergebnis.
* **Wertungen:** „überwiegendes Interesse“, „unmittelbar“, „durch rechtswidriges Verhalten ausgelöst“ und die Ausschlussregel für
  fremde Staaten (§ 2 Abs 3, nach Verordnung) sind `Wertung`-Eingaben ohne Voreinstellung.
* **Schadensart:** § 2 Abs 1 nennt Körperverletzung und Beschädigung einer körperlichen Sache. Ein anderer Schaden fällt nicht unter
  § 2 Abs 1 (`sonstig`, kein Anspruch nach diesem Gesetz).

## Befunde

* **Der Ersatz ist nie größer als der ungedeckte Schaden (`ersatz_hoechstens_ungedeckt`):** Gilt für die Hilfsfunktion `ersatzAnteil`
  in Hundertstel-Cent; die Deckung kann den Schaden ganz tragen, dann bleibt null.
* **Ein höherer Anteil des Geschädigten senkt den Ersatz nie (`ersatz_fallend`):** Ebenfalls für `ersatzAnteil`.
* **Die Hälfte für nicht bestimmbares Verschulden ist die Prozentzahl 50 (`nichtBestimmbar_ist_halb`, ausgewiesen):** Der Text sagt
  „zur Hälfte“; das Modell setzt diesen Wert ein, der Satz zeigt nur die Definition.
* **Überwiegendes Interesse trennt Sach- und Personenschaden (`sachschaden_ueberwiegend_ausgeschlossen`):** Bei Sachschaden entfällt der
  Anspruch; bei Körperverletzung wird nach Billigkeit entschieden, das Modell gibt dafür keinen Betrag, sondern `nachBilligkeit`.
* **Offen bleibt offen (`offen_bleibt`):** Ist das überwiegende Interesse offen, bleibt das Ergebnis offen.

## Nicht modelliert

* Die Billigkeit bei Personenschäden (§ 2 Abs 2 Satz 2 zweiter Halbsatz): Wie hoch der Betrag nach Billigkeit ist, bleibt offen.
* Der Schmerzengeldausschluss als Betrag: Das Modell führt Schmerzengeld nicht.
* Die Herkunft der Deckung (Versicherung oder Hilfeleistung nach dem VOG) wird nicht getrennt; es gibt nur die Summe `gedecktCent`.
* § 2 Abs 3: Die Verordnung nach § 7 AHG ist nicht eingelesen; ihr Ausgang ist die Wertung `fremderStaatAusgeschlossen`.
* § 1 im Einzelnen (Waffengebrauchsgesetz 1969, Maßnahmen): nur als Wertungen und Tatsache eingegeben.
* Die Ersatzpflicht bei Zwang im Strafvollzug und im Zollbereich (§ 15).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 PolBEG | `ersatz_hoechstens_ungedeckt`, `ersatz_fallend`, `reihenfolge_beispiel`, `sachschaden_ueberwiegend_ausgeschlossen`

namespace AustrianLawLean.PolBEG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Das Verschulden des Geschädigten an der Entstehung des Schadens (§ 2 Abs 2 Satz 1). -/
inductive Verschulden where
  /-- Kein Verschulden des Geschädigten. -/
  | keines
  /-- Der Geschädigte trägt verhältnismäßig den Anteil von `p` von Hundert. -/
  | anteil (p : Nat)
  /-- Das Verhältnis lässt sich nicht bestimmen: der Geschädigte trägt die Hälfte (§ 2 Abs 2 Satz 1 zweiter Halbsatz). -/
  | nichtBestimmbar
  deriving DecidableEq, Repr

/-- Prozentanteil, den der Geschädigte trägt. -/
def tragAnteil : Verschulden → Nat
  | .keines => 0
  | .anteil p => p
  | .nichtBestimmbar => 50

/-- Art des Schadens nach § 2 Abs 1. -/
inductive Schadensart where
  /-- Verletzung am Körper. -/
  | koerper
  /-- Beschädigung einer körperlichen Sache. -/
  | sache
  /-- Weder Körper noch körperliche Sache: kein Anspruch nach § 2 Abs 1. -/
  | sonstig
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen eines Schadensfalls. Beträge in Cent. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Schaden where
  /-- § 1: Zwang im Vollziehungsbereich des Bundes ausgeübt (Tatsache). -/
  zwangImBundesVollzug : Bool
  /-- § 1: Der Schaden ist unmittelbar durch die Maßnahme verursacht worden (Wertung). -/
  unmittelbar : Wertung
  /-- § 1: Der Zwang wurde durch rechtswidriges Verhalten des Geschädigten ausgelöst (Wertung; `ja` schließt den Anspruch aus). -/
  rechtswidrigAusgeloest : Wertung
  /-- § 2 Abs 3: Angehörige eines fremden Staates nach Verordnung ausgeschlossen (Wertung; `ja` schließt den Anspruch aus). -/
  fremderStaatAusgeschlossen : Wertung
  /-- Art des Schadens (§ 2 Abs 1). -/
  schadensart : Schadensart
  /-- Ersatzfähiger Schaden in Cent, ohne Schmerzengeld. -/
  betragCent : Nat
  /-- Gedeckter Teil in Cent: Versicherung oder Hilfeleistung nach dem VOG (§ 2 Abs 1 Satz 1). -/
  gedecktCent : Nat
  /-- Verschulden des Geschädigten (§ 2 Abs 2 Satz 1). -/
  verschulden : Verschulden
  /-- § 2 Abs 2 Satz 2: Die Maßnahme lag im überwiegenden Interesse des Geschädigten (Wertung). -/
  ueberwiegendesInteresse : Wertung

/-- Eine Prozentzahl über 100 ist keine mögliche Eingabe. -/
def gueltig (s : Schaden) : Bool :=
  match s.verschulden with
  | .anteil p => decide (p ≤ 100)
  | _ => true

/-- Ersatz in Hundertstel-Cent (Nenner 100, keine Rundung): (Schaden − gedeckter Teil) · (100 − Anteil des Geschädigten). -/
def ersatzAnteil (betrag gedeckt anteil : Nat) : Nat :=
  (betrag - gedeckt) * (100 - anteil)

/-- Andere Lesart der Reihenfolge (nur zum Vergleich): erst die Quote auf den Schaden, dann die Deckung abziehen, in Hundertstel-Cent. -/
def ersatzQuoteZuerst (betrag gedeckt anteil : Nat) : Nat :=
  betrag * (100 - anteil) - gedeckt * 100

/-- Ersatz in Hundertstel-Cent für einen Schaden (Modell-Lesart: erst Deckung, dann Quote). -/
def ersatzHundertstel (s : Schaden) : Nat :=
  ersatzAnteil s.betragCent s.gedecktCent (tragAnteil s.verschulden)

/-- Die Schadloshaltung nach § 2 PolBEG, geprüft in der Reihenfolge des Gesetzes. -/
inductive Ergebnis where
  /-- Ersatz in Hundertstel-Cent (siehe `ersatzHundertstel`). -/
  | ersatz (hundertstel : Nat)
  /-- Kein Anspruch nach § 1 oder § 2 Abs 1 und 3 (feststehend oder durch eine Wertung „ja“). -/
  | keinAnspruch
  /-- Sachschaden, Maßnahme im überwiegenden Interesse: der Ersatzanspruch steht nicht zu (§ 2 Abs 2 Satz 2). -/
  | sachschadenAusgeschlossen
  /-- Körperverletzung, Maßnahme im überwiegenden Interesse: Ersatz nach Billigkeit (nicht modelliert). -/
  | nachBilligkeit
  /-- Eine Wertung ist offen. -/
  | offen
  /-- Die Eingabe ist unmöglich (Prozentzahl über 100). -/
  | eingabeUnmoeglich
  deriving DecidableEq, Repr

/-- Anspruchsvoraussetzungen nach § 1 und § 2 Abs 1 und 3: „ja“ wenn alle erfüllt sind, „nein“ wenn eine feststeht. -/
def anspruchW (s : Schaden) : Wertung :=
  und (ofBool (s.schadensart != .sonstig))
    (und (und (ofBool s.zwangImBundesVollzug) (und s.unmittelbar (nicht s.rechtswidrigAusgeloest)))
      (nicht s.fremderStaatAusgeschlossen))

/-- Die Prüfung: erst die Eingabe, dann die Anspruchsvoraussetzungen (ein feststehender Mangel schlägt offen), dann das
überwiegende Interesse, dann die Höhe. -/
def ergebnis (s : Schaden) : Ergebnis :=
  if gueltig s = false then .eingabeUnmoeglich
  else match anspruchW s with
    | nein => .keinAnspruch
    | offen => .offen
    | ja => match s.ueberwiegendesInteresse with
      | ja => if s.schadensart = .koerper then .nachBilligkeit else .sachschadenAusgeschlossen
      | offen => .offen
      | nein => .ersatz (ersatzHundertstel s)

/-- **Satz (Obergrenze):** Der Ersatz ist nie größer als der ungedeckte Schaden, in Hundertstel-Cent. -/
theorem ersatz_hoechstens_ungedeckt (b g a : Nat) :
    ersatzAnteil b g a ≤ (b - g) * 100 :=
  Nat.mul_le_mul_left _ (by omega)

/-- **Satz (Anteil des Geschädigten senkt den Ersatz nie):** Trägt er mehr, bekommt er nicht mehr. -/
theorem ersatz_fallend (b g : Nat) {p q : Nat} (hpq : p ≤ q) :
    ersatzAnteil b g q ≤ ersatzAnteil b g p :=
  Nat.mul_le_mul_left _ (by omega)

/-- Die Hälfte für nicht bestimmbares Verschulden (ausgewiesen: die Definition selbst). -/
theorem nichtBestimmbar_ist_halb : tragAnteil .nichtBestimmbar = 50 := rfl

/-- **Satz (Sachschaden im überwiegenden Interesse):** Sachschaden, Interesse bejaht, Anspruch steht fest: kein Ersatz. -/
theorem sachschaden_ueberwiegend_ausgeschlossen (s : Schaden) (hg : gueltig s = true)
    (hA : anspruchW s = ja) (hs : s.schadensart = .sache) (hi : s.ueberwiegendesInteresse = ja) :
    ergebnis s = .sachschadenAusgeschlossen := by
  unfold ergebnis
  simp [hg, hA, hi, hs]

/-- **Satz (Offen bleibt offen):** Ist das überwiegende Interesse offen, bleibt das Ergebnis offen. -/
theorem offen_bleibt (s : Schaden) (hg : gueltig s = true) (hA : anspruchW s = ja)
    (hi : s.ueberwiegendesInteresse = offen) : ergebnis s = .offen := by
  unfold ergebnis
  simp [hg, hA, hi]

/-- **Satz (feststehender Mangel schlägt offen):** Fehlt der Anspruch nach § 1 (Bundesvollzug) und ist das Interesse offen, bleibt es
bei „kein Anspruch“. -/
theorem kein_bundeszwang_schlaegt_offen (s : Schaden) (hg : gueltig s = true)
    (hz : s.zwangImBundesVollzug = false) : ergebnis s = .keinAnspruch := by
  have hA : anspruchW s = nein := by
    unfold anspruchW
    rw [hz]
    cases s.schadensart != .sonstig <;> cases s.unmittelbar <;> cases s.rechtswidrigAusgeloest <;>
      cases s.fremderStaatAusgeschlossen <;> rfl
  unfold ergebnis
  simp [hg, hA]

/-- Beispielschaden: 1 000 Euro, ohne Deckung, ohne Verschulden, Sachschaden, Zwang des Bundes, keine Wertung gegen den Anspruch. -/
def beispielSachschaden : Schaden :=
  { zwangImBundesVollzug := true, unmittelbar := ja, rechtswidrigAusgeloest := nein, fremderStaatAusgeschlossen := nein,
    schadensart := .sache, betragCent := 100000, gedecktCent := 0, verschulden := .keines, ueberwiegendesInteresse := nein }

/-- **Beispiel (Sachschaden, 1 000 Euro, kein Verschulden):** 10 000 000 Hundertstel-Cent. -/
example : ergebnis beispielSachschaden = .ersatz 10000000 := by
  decide

/-- **Beispiel (Mitverschulden 30 %):** Der Geschädigte trägt 30 %: 70 % Ersatz, 7 000 000 Hundertstel-Cent. -/
example : ergebnis { beispielSachschaden with verschulden := .anteil 30 } = .ersatz 7000000 := by
  decide

/-- **Beispiel (Verschulden nicht bestimmbar):** Die Hälfte: 5 000 000 Hundertstel-Cent. -/
example : ergebnis { beispielSachschaden with verschulden := .nichtBestimmbar } = .ersatz 5000000 := by
  decide

/-- **Beispiel (Prozentzahl über 100):** Keine mögliche Eingabe, kein Ergebnis in Euro. -/
example : ergebnis { beispielSachschaden with verschulden := .anteil 150 } = .eingabeUnmoeglich := by
  decide

/-- **Beispiel (Versicherung deckt alles, Körperverletzung):** Keine Restforderung, Ersatz null. -/
example : ergebnis { beispielSachschaden with schadensart := .koerper, gedecktCent := 100000 } = .ersatz 0 := by
  decide

/-- **Beispiel (Körperverletzung im überwiegenden Interesse):** Nach Billigkeit, nicht modelliert. -/
example : ergebnis { beispielSachschaden with schadensart := .koerper, ueberwiegendesInteresse := ja } = .nachBilligkeit := by
  decide

/-- **Beispiel (Sachschaden im überwiegenden Interesse):** Der Anspruch steht nicht zu. -/
example : ergebnis { beispielSachschaden with ueberwiegendesInteresse := ja } = .sachschadenAusgeschlossen := by
  decide

/-- **Beispiel (kein Bundeszwang):** Ohne Zwang im Bundesvollzug kein Anspruch. -/
example : ergebnis { beispielSachschaden with zwangImBundesVollzug := false } = .keinAnspruch := by
  decide

/-- **Beispiel (Reihenfolge, Lesart):** Schaden 1 000 Euro, gedeckt 600 Euro, Anteil 50 %. Das Modell gibt 200 Euro = 2 000 000
Hundertstel-Cent; die andere Lesart (Quote zuerst) gibt 0. -/
theorem reihenfolge_beispiel :
    ersatzAnteil 100000 60000 50 = 2000000 ∧ ersatzQuoteZuerst 100000 60000 50 = 0 := by
  decide

end AustrianLawLean.PolBEG.Anspruch
