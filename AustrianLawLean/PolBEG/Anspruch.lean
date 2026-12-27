import AustrianLawLean.Grundlagen.Wertung

/-!
# Polizeibefugnis-Entschädigung: Ersatzpflicht, Schadloshaltung, Mitverschulden (§§ 1, 2 PolBEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Polizeibefugnis-Entschädigungsgesetz (PolBEG), Gesetzesnummer 10000978:
§ 1 (`NOR12012592`, seit 1. 1. 1989), § 2 (`NOR12015837`, Abs 2 in der Fassung BGBl. Nr. 201/1996, seit 1. 7. 1996), § 15
(`NOR12012606`). Zitate:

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
* **Reihenfolge der Abzüge (Eingabe `lesart`).** Der Text sagt nicht, ob zuerst die Deckung vom Schaden abgezogen wird und dann
  die Quote gilt (`deckungZuerst`), ob die Quote auf den Schaden angewandt und danach die Deckung abgezogen wird (`quoteZuerst`)
  oder ob die Quote nur die Obergrenze des ungedeckten Schadens ist, `min (Schaden − Deckung) (Quote · Schaden)` (`obergrenze`,
  nach Art eines Quotenvorrechts). Beispiel: Schaden 1 000 Euro, gedeckt 600 Euro, Anteil 50 %: 200, 0 oder 400 Euro
  (`reihenfolge_beispiel`). Keine Rechtsprechung zu § 2 Abs 2 gefunden. Ohne gewählte Lesart gibt das Modell nur dann einen Betrag,
  wenn alle drei dasselbe ergeben, sonst `offen` (`ohne_lesart_offen`).
* **‚Schaden‘ ohne Schmerzengeld.** Der Betrag ist der ersatzfähige Schaden ohne Schmerzengeld; das Schmerzengeld schließt § 2 Abs 1
  Satz 2 aus, und es ist nicht in die Zahl eingerechnet.
* **Verschulden:** Ein bestimmbares Verhältnis ist eine Prozentzahl; ist es nicht bestimmbar, gilt die Hälfte. Eine Prozentzahl über
  100 ist eine unmögliche Eingabe und ergibt `eingabeUnmoeglich`, kein Ergebnis.
* **Wertungen:** die im Waffengebrauchsgesetz 1969 genannten Maßnahmen, ‚überwiegendes Interesse‘, ‚unmittelbar‘, ‚durch
  rechtswidriges Verhalten ausgelöst‘ und die Ausschlussregel für fremde Staaten (§ 2 Abs 3, nach Verordnung) sind
  `Wertung`-Eingaben ohne Voreinstellung. Ob der Handelnde Organ des öffentlichen Sicherheitsdienstes war, ist eine Tatsache.
* **Nur der I. Abschnitt (§ 1).** Die Fälle des § 15 (Strafvollzugsbedienstete, Zollwache) haben eigene Organe und Maßnahmen und
  sind nicht eingegeben.
* **Schadensart:** § 2 Abs 1 nennt Körperverletzung und Beschädigung einer körperlichen Sache. Zu einem anderen Schaden sagt der
  Abs 1 nichts; das Modell gibt `nichtGeregelt` (`sonstig`), nicht ‚kein Anspruch‘.
* **Feststehend schlägt offen.** Steht fest, dass nichts zu ersetzen ist (Schaden ganz gedeckt; der Geschädigte trägt ihn ganz
  und es ist eine Sache oder das überwiegende Interesse steht nicht fest entgegen, weil es verneint ist; oder überwiegendes
  Interesse bei einer Sache), wartet das Ergebnis nicht auf offene Wertungen. Es sagt dann
  nicht, ob die übrigen Voraussetzungen erfüllt wären.

## Befunde

* **Der Ersatz ist nie größer als der ungedeckte Schaden (`ersatz_hoechstens_ungedeckt`):** Gilt für die Hilfsfunktion `ersatzNach`
  in jeder der drei Lesarten, in Hundertstel-Cent; die Deckung kann den Schaden ganz tragen, dann bleibt null.
* **Ein höherer Anteil des Geschädigten erhöht den Ersatz nie (`ersatz_fallend`):** Ebenfalls für `ersatzNach` in jeder Lesart.
* **Die Hälfte für nicht bestimmbares Verschulden ist die Prozentzahl 50 (`nichtBestimmbar_ist_halb`, ausgewiesen):** Der Text sagt
  „zur Hälfte“; das Modell setzt diesen Wert ein, der Satz zeigt nur die Definition.
* **Überwiegendes Interesse trennt Sach- und Personenschaden (`sachschaden_ueberwiegend_ausgeschlossen`):** Bei Sachschaden entfällt der
  Anspruch; bei Körperverletzung wird nach Billigkeit entschieden, das Modell gibt dafür keinen Betrag, sondern `nachBilligkeit`.
  Bei Körperverletzung zeigt das `koerper_ueberwiegend_billigkeit`.
* **Offen bleibt offen (`offen_bleibt`):** Stehen die Voraussetzungen fest, geht es um Körper oder Sache und bleibt ein
  Rest, so ist das Ergebnis bei offenem überwiegendem Interesse offen.
* **Der Ausschluss bei Sachschäden wartet nicht auf § 1 (`sache_interesse_schlaegt_offen`):** Steht das überwiegende Interesse fest,
  gibt es für die Sache nichts, auch wenn eine Voraussetzung des § 1 offen ist.

## Rechtsprechung

Abgefragt am 22. 12. 2026 (RIS-Web, Justiz): Die Normsuche ‚PolBEG §1‘, ‚§2‘ und ‚§9‘ ergab keine Treffer, die Wortsuche ‚PolBEG‘ sechs
Entscheidungen. Keine davon ist ein Rechtssatz oder betrifft § 2 Abs 2.

* OLG Wien 14 R 12/25z vom 14. 2. 2025 (ECLI:AT:OLG0009:2025:01400R00012.25Z.0214.000), zweite Instanz: Für die Haftung nach dem PolBEG
  ist der Vollzugsbereich entscheidend, in dem das Organ bei der Zwangsausübung tätig war, nicht, ob es organisatorisch dem Bund
  zuzurechnen ist. Das stimmt mit den getrennten Eingaben `organSicherheitsdienst` und `zwangImBundesVollzug` überein. Außerdem: »Das
  gewaltsame Öffnen von Türen ist damit mitumfasst« (das Gericht beruft sich auf die Gesetzesmaterialien, wonach § 1 die Ausübung
  unmittelbaren physischen Zwangs erfasst und nicht nur den Waffengebrauch im engeren Sinn; die Materialien selbst sind hier nicht
  gelesen). Bei einer aufgebrochenen Tür spricht das für `massnahmeWaffGG` = `ja`; die Wertung bleibt beim Aufrufer.
* OGH 1 Ob 129/02f vom 25. 6. 2002 (ECLI:AT:OGH0002:2002:0010OB00129.02F.0625.000): nennt § 2 in Verbindung mit §§ 7, 9, 10 PolBEG
  unter den Tatbeständen einer Gefährdungshaftung, die neben der Amtshaftung stehen. Zu den Voraussetzungen des § 1 sagt er nichts
  Eigenes; die Konkurrenz (§ 10) ist nicht modelliert.

## Nicht modelliert

* Aus dem übrigen Gesetz auch: § 6 (Information des Geschädigten), §§ 11 bis 14 (Rückersatzbescheid und Klage dagegen,
  Sachverhaltsfeststellung, Gebührenfreiheit), § 16 (Strafbestimmung), § 18 (Vollziehung).
* Die Billigkeit bei Personenschäden (§ 2 Abs 2 Satz 2 zweiter Halbsatz): Wie hoch der Betrag nach Billigkeit ist, bleibt offen.
* Der Schmerzengeldausschluss als Betrag: Das Modell führt Schmerzengeld nicht.
* Die Herkunft der Deckung (Versicherung oder Hilfeleistung nach dem VOG) wird nicht getrennt; es gibt nur die Summe `gedecktCent`.
* § 2 Abs 3: Die Verordnung nach § 7 AHG ist nicht eingelesen; ihr Ausgang ist die Wertung `fremderStaatAusgeschlossen`.
* Welche Maßnahmen das Waffengebrauchsgesetz 1969 nennt (§ 1): nur als Wertung eingegeben; das Gesetz selbst steht in `WaffGG.Waffengebrauch`.
* Die Ersatzpflicht bei Zwang im Strafvollzug und im Zollbereich (§ 15), samt ihrem Ausschluss in § 15 Abs 2.
* § 3 (Anspruchsübergang auf den Bund, Rückersatz der Organe), § 4 (Mitteilung von Versicherungsansprüchen, Rückersatz) und
  § 17 Abs 1 (nur für Zwangsausübung ab dem 1. 1. 1989).
* § 5 (Verjährung). `ersatz` heißt nur, dass die modellierten Voraussetzungen erfüllt sind, nicht, dass der Anspruch noch
  durchsetzbar ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 PolBEG | `ersatz_hoechstens_ungedeckt`, `ersatz_fallend`, `reihenfolge_beispiel`, `ohne_lesart_offen`, `sachschaden_ueberwiegend_ausgeschlossen`, `sache_interesse_schlaegt_offen`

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
  /-- Weder Körper noch körperliche Sache: dazu sagt § 2 Abs 1 nichts. -/
  | sonstig
  deriving DecidableEq, Repr

/-- Lesart zur Reihenfolge von Deckungsabzug und Quote; § 2 Abs 1 und 2 sagen sie nicht. -/
inductive Reihenfolge where
  /-- Erst die Deckung vom Schaden, dann die Quote auf den Rest. -/
  | deckungZuerst
  /-- Erst die Quote auf den Schaden, dann die Deckung ab. -/
  | quoteZuerst
  /-- Die Quote nur als Obergrenze des ungedeckten Schadens (nach Art eines Quotenvorrechts). -/
  | obergrenze
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen eines Schadensfalls. Beträge in Cent. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Schaden where
  /-- § 1: Der Schaden stammt von einem Organ des öffentlichen Sicherheitsdienstes (Tatsache). -/
  organSicherheitsdienst : Bool
  /-- § 1: Ausübung von Zwangsbefugnissen durch eine im Waffengebrauchsgesetz 1969 genannte Maßnahme (Wertung). -/
  massnahmeWaffGG : Wertung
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
  /-- Gewählte Lesart zur Reihenfolge der Abzüge; `none`: keine gewählt. -/
  lesart : Option Reihenfolge

/-- Eine Prozentzahl über 100 ist keine mögliche Eingabe. -/
def gueltig (s : Schaden) : Bool :=
  match s.verschulden with
  | .anteil p => decide (p ≤ 100)
  | _ => true

/-- Ersatz in Hundertstel-Cent (Nenner 100, keine Rundung) nach einer Lesart, bei Schaden `betrag`, gedecktem Teil `gedeckt` und
Anteil `anteil` des Geschädigten. -/
def ersatzNach : Reihenfolge → (betrag gedeckt anteil : Nat) → Nat
  | .deckungZuerst, b, g, a => (b - g) * (100 - a)
  | .quoteZuerst, b, g, a => b * (100 - a) - g * 100
  | .obergrenze, b, g, a => min ((b - g) * 100) (b * (100 - a))

/-- Ersatz in Hundertstel-Cent für einen Schaden: nach der gewählten Lesart; ohne Lesart nur, wenn alle drei dasselbe ergeben
(sonst `none`). -/
def ersatzHundertstel (s : Schaden) : Option Nat :=
  let a := tragAnteil s.verschulden
  match s.lesart with
  | some r => some (ersatzNach r s.betragCent s.gedecktCent a)
  | none =>
    let x := ersatzNach .deckungZuerst s.betragCent s.gedecktCent a
    if x = ersatzNach .quoteZuerst s.betragCent s.gedecktCent a ∧ x = ersatzNach .obergrenze s.betragCent s.gedecktCent a then
      some x
    else none

/-- Die Schadloshaltung nach § 2 PolBEG, geprüft in der Reihenfolge des Gesetzes. -/
inductive Ergebnis where
  /-- Ersatz in Hundertstel-Cent (siehe `ersatzHundertstel`). -/
  | ersatz (hundertstel : Nat)
  /-- Eine Voraussetzung nach § 1 oder ein Ausschluss nach § 2 Abs 3 steht gegen den Anspruch. -/
  | keinAnspruch
  /-- Weder Körper noch körperliche Sache: dazu sagt § 2 Abs 1 nichts. -/
  | nichtGeregelt
  /-- Es bleibt feststehend nichts zu ersetzen (Schaden gedeckt, oder Sache, deren Schaden der Geschädigte ganz trägt); die
  übrigen Voraussetzungen sind damit nicht beurteilt. -/
  | keinRest
  /-- Sachschaden, Maßnahme im überwiegenden Interesse: der Ersatzanspruch steht nicht zu (§ 2 Abs 2 Satz 2). -/
  | sachschadenAusgeschlossen
  /-- Körperverletzung, Maßnahme im überwiegenden Interesse: Ersatz nach Billigkeit (nicht modelliert). -/
  | nachBilligkeit
  /-- Eine Wertung ist offen. -/
  | offen
  /-- Die Eingabe ist unmöglich (Prozentzahl über 100). -/
  | eingabeUnmoeglich
  deriving DecidableEq, Repr

/-- Anspruchsvoraussetzungen nach § 1 und § 2 Abs 3: ‚ja‘ wenn alle erfüllt sind, ‚nein‘ wenn eine feststeht. -/
def anspruchW (s : Schaden) : Wertung :=
  und (und (und (ofBool s.organSicherheitsdienst) s.massnahmeWaffGG)
      (und (ofBool s.zwangImBundesVollzug) (und s.unmittelbar (nicht s.rechtswidrigAusgeloest))))
    (nicht s.fremderStaatAusgeschlossen)

/-- Feststehend nichts zu ersetzen (§ 2 Abs 1: nur der ungedeckte Schaden; § 2 Abs 2 Satz 1: auch, wenn der Geschädigte den
ganzen Schaden trägt, außer bei Körperverletzung, solange eine Billigkeitsentscheidung nach Satz 2 in Betracht kommt). -/
def keinRest (s : Schaden) : Bool :=
  decide (s.betragCent ≤ s.gedecktCent) ||
    (ersatzHundertstel s == some 0 && (s.schadensart == .sache || s.ueberwiegendesInteresse == nein))

/-- Die Prüfung: erst die Eingabe, dann ein feststehender Mangel nach § 1 oder § 2 Abs 3, dann die Schadensart, dann was
feststeht (nichts Ungedecktes; Sache im überwiegenden Interesse), dann die offenen Voraussetzungen, dann Interesse und Höhe. -/
def ergebnis (s : Schaden) : Ergebnis :=
  if gueltig s = false then .eingabeUnmoeglich
  else if anspruchW s = nein then .keinAnspruch
  else if s.schadensart = .sonstig then .nichtGeregelt
  else if keinRest s = true then .keinRest
  else if s.schadensart = .sache ∧ s.ueberwiegendesInteresse = ja then .sachschadenAusgeschlossen
  else if anspruchW s = offen then .offen
  else match s.ueberwiegendesInteresse with
    | ja => .nachBilligkeit
    | offen => .offen
    | nein => match ersatzHundertstel s with
      | some x => .ersatz x
      | none => .offen

/-- **Satz (Obergrenze):** In jeder Lesart ist der Ersatz nie größer als der ungedeckte Schaden, in Hundertstel-Cent. -/
theorem ersatz_hoechstens_ungedeckt (r : Reihenfolge) (b g a : Nat) :
    ersatzNach r b g a ≤ (b - g) * 100 := by
  cases r
  · exact Nat.mul_le_mul_left _ (by omega)
  · simp only [ersatzNach]
    have : b * (100 - a) ≤ b * 100 := Nat.mul_le_mul_left _ (by omega)
    omega
  · exact Nat.min_le_left _ _

/-- **Satz (Anteil des Geschädigten erhöht den Ersatz nie):** In jeder Lesart gilt: Trägt er mehr, bekommt er nicht mehr. -/
theorem ersatz_fallend (r : Reihenfolge) (b g : Nat) {p q : Nat} (hpq : p ≤ q) :
    ersatzNach r b g q ≤ ersatzNach r b g p := by
  have h : b * (100 - q) ≤ b * (100 - p) := Nat.mul_le_mul_left _ (by omega)
  cases r
  · exact Nat.mul_le_mul_left _ (by omega)
  · simp only [ersatzNach]; omega
  · simp only [ersatzNach]; omega

/-- Die Hälfte für nicht bestimmbares Verschulden (ausgewiesen: die Definition selbst). -/
theorem nichtBestimmbar_ist_halb : tragAnteil .nichtBestimmbar = 50 := rfl

/-- **Satz (Sachschaden im überwiegenden Interesse):** Sachschaden mit ungedecktem Rest, Interesse bejaht, § 1 nicht
ausgeschlossen: kein Ersatz. -/
theorem sachschaden_ueberwiegend_ausgeschlossen (s : Schaden) (hg : gueltig s = true)
    (hA : anspruchW s ≠ nein) (hs : s.schadensart = .sache) (hr : keinRest s = false)
    (hi : s.ueberwiegendesInteresse = ja) : ergebnis s = .sachschadenAusgeschlossen := by
  simp [ergebnis, hg, hA, hs, hr, hi]

/-- **Satz (feststehender Ausschluss schlägt offene Voraussetzung):** Auch wenn § 1 noch offen ist, gibt es für die Sache im
überwiegenden Interesse nichts. -/
theorem sache_interesse_schlaegt_offen (s : Schaden) (hg : gueltig s = true)
    (hA : anspruchW s = offen) (hs : s.schadensart = .sache) (hr : keinRest s = false)
    (hi : s.ueberwiegendesInteresse = ja) : ergebnis s = .sachschadenAusgeschlossen :=
  sachschaden_ueberwiegend_ausgeschlossen s hg (by simp [hA]) hs hr hi

/-- **Satz (Körperverletzung im überwiegenden Interesse):** Steht der Anspruch fest, entscheidet die Billigkeit. -/
theorem koerper_ueberwiegend_billigkeit (s : Schaden) (hg : gueltig s = true)
    (hA : anspruchW s = ja) (hs : s.schadensart = .koerper) (hr : keinRest s = false)
    (hi : s.ueberwiegendesInteresse = ja) : ergebnis s = .nachBilligkeit := by
  simp [ergebnis, hg, hA, hs, hr, hi]

/-- **Satz (Offen bleibt offen):** Stehen die Voraussetzungen fest, geht es um Körper oder Sache und bleibt ein Rest, so ist das
Ergebnis bei offenem überwiegendem Interesse offen. -/
theorem offen_bleibt (s : Schaden) (hg : gueltig s = true) (hA : anspruchW s = ja)
    (hs : s.schadensart ≠ .sonstig) (hr : keinRest s = false)
    (hi : s.ueberwiegendesInteresse = offen) : ergebnis s = .offen := by
  simp [ergebnis, hg, hA, hs, hr, hi]

/-- **Satz (feststehender Mangel schlägt offen):** Ohne Zwang im Vollziehungsbereich des Bundes bleibt es bei ‚kein Anspruch‘,
gleich was offen ist. -/
theorem kein_bundeszwang_schlaegt_offen (s : Schaden) (hg : gueltig s = true)
    (hz : s.zwangImBundesVollzug = false) : ergebnis s = .keinAnspruch := by
  have hA : anspruchW s = nein := by
    unfold anspruchW
    rw [hz]
    cases s.organSicherheitsdienst <;> cases s.massnahmeWaffGG <;> cases s.unmittelbar <;>
      cases s.rechtswidrigAusgeloest <;> cases s.fremderStaatAusgeschlossen <;> rfl
  simp [ergebnis, hg, hA]

/-- Beispielschaden: 1 000 Euro, ohne Deckung, ohne Verschulden, Sachschaden, Zwang des Bundes, keine Wertung gegen den Anspruch. -/
def beispielSachschaden : Schaden :=
  { organSicherheitsdienst := true, massnahmeWaffGG := ja, zwangImBundesVollzug := true, unmittelbar := ja, rechtswidrigAusgeloest := nein, fremderStaatAusgeschlossen := nein,
    schadensart := .sache, betragCent := 100000, gedecktCent := 0, verschulden := .keines, ueberwiegendesInteresse := nein,
    lesart := none }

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

/-- **Beispiel (Versicherung deckt alles, Körperverletzung):** Keine Restforderung, auch wenn § 1 noch offen ist. -/
example : ergebnis { beispielSachschaden with schadensart := .koerper, gedecktCent := 100000, unmittelbar := offen } =
    .keinRest := by
  decide

/-- **Beispiel (Sache, Geschädigter trägt alles):** Kein Rest, obwohl das Interesse offen ist. -/
example : ergebnis { beispielSachschaden with verschulden := .anteil 100, ueberwiegendesInteresse := offen } = .keinRest := by
  decide

/-- **Beispiel (Körperverletzung, Geschädigter trägt alles, kein überwiegendes Interesse):** Kein Rest, auch wenn § 1 offen ist. -/
example : ergebnis { beispielSachschaden with schadensart := .koerper, verschulden := .anteil 100, massnahmeWaffGG := offen } =
    .keinRest := by
  decide

/-- **Beispiel (anderer Schaden):** Dazu sagt § 2 Abs 1 nichts. -/
example : ergebnis { beispielSachschaden with schadensart := .sonstig } = .nichtGeregelt := by
  decide

/-- **Beispiel (kein Organ des öffentlichen Sicherheitsdienstes):** Kein Anspruch. -/
example : ergebnis { beispielSachschaden with organSicherheitsdienst := false } = .keinAnspruch := by
  decide

/-- **Beispiel (Maßnahme offen):** Ob eine Maßnahme des Waffengebrauchsgesetzes vorlag, ist offen. -/
example : ergebnis { beispielSachschaden with massnahmeWaffGG := offen } = .offen := by
  decide

/-- **Beispiel (Sachschaden im Interesse, § 1 offen):** Der Ausschluss steht trotzdem fest. -/
example : ergebnis { beispielSachschaden with massnahmeWaffGG := offen, ueberwiegendesInteresse := ja } =
    .sachschadenAusgeschlossen := by
  decide

/-- **Beispiel (offenes Interesse):** Sachschaden mit Rest, Interesse offen. -/
example : ergebnis { beispielSachschaden with ueberwiegendesInteresse := offen } = .offen := by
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

/-- **Beispiel (Reihenfolge, drei Lesarten):** Schaden 1 000 Euro, gedeckt 600 Euro, Anteil 50 %: 200 Euro (= 2 000 000
Hundertstel-Cent), 0 Euro oder 400 Euro. -/
theorem reihenfolge_beispiel :
    ersatzNach .deckungZuerst 100000 60000 50 = 2000000 ∧ ersatzNach .quoteZuerst 100000 60000 50 = 0 ∧
    ersatzNach .obergrenze 100000 60000 50 = 4000000 := by
  decide

/-- **Satz (ohne Lesart offen):** Weichen die Lesarten ab, gibt das Modell keinen Betrag: dort das Beispiel mit 1 000, 600 und
50 %. -/
theorem ohne_lesart_offen :
    ergebnis { beispielSachschaden with gedecktCent := 60000, verschulden := .anteil 50 } = .offen := by
  decide

/-- **Beispiel (gewählte Lesarten):** Jede Lesart rechnet ihren Betrag; die Lesart mit null Euro ergibt ‚kein Rest‘. -/
example : ergebnis { beispielSachschaden with gedecktCent := 60000, verschulden := .anteil 50, lesart := some .deckungZuerst } =
      .ersatz 2000000 ∧
    ergebnis { beispielSachschaden with gedecktCent := 60000, verschulden := .anteil 50, lesart := some .quoteZuerst } = .keinRest ∧
    ergebnis { beispielSachschaden with gedecktCent := 60000, verschulden := .anteil 50, lesart := some .obergrenze } =
      .ersatz 4000000 := by
  decide +kernel

/-- **Beispiel (ohne Lesart, alle gleich):** Ohne Verschulden ergeben alle Lesarten den ungedeckten Schaden. -/
example : ergebnis { beispielSachschaden with gedecktCent := 60000 } = .ersatz 4000000 := by
  decide

/-- **Beispiel (101 Prozent):** Schon ein Prozentpunkt über 100 ist keine mögliche Eingabe. -/
example : ergebnis { beispielSachschaden with verschulden := .anteil 101 } = .eingabeUnmoeglich := by
  decide

/-- **Beispiel (rechtswidrig ausgelöst):** Hat der Geschädigte den Zwang durch rechtswidriges Verhalten ausgelöst, besteht kein
Anspruch (§ 1). -/
example : ergebnis { beispielSachschaden with rechtswidrigAusgeloest := ja } = .keinAnspruch := by
  decide

/-- **Beispiel (genau gedeckt, Körperverletzung im überwiegenden Interesse):** Deckung gleich Schaden: nichts zu ersetzen, auch
nicht nach Billigkeit. -/
example : ergebnis { beispielSachschaden with schadensart := .koerper, gedecktCent := 100000, ueberwiegendesInteresse := ja } =
    .keinRest := by
  decide

/-! ## Die allgemeinen Sätze an Zahlen -/

example : ersatzNach .quoteZuerst 100000 60000 30 ≤ (100000 - 60000) * 100 := ersatz_hoechstens_ungedeckt _ _ _ _
example : ersatzNach .obergrenze 100000 0 50 ≤ ersatzNach .obergrenze 100000 0 30 := ersatz_fallend _ _ _ (by decide)
example : ergebnis { beispielSachschaden with ueberwiegendesInteresse := ja } = .sachschadenAusgeschlossen :=
  sachschaden_ueberwiegend_ausgeschlossen _ (by decide) (by decide) rfl (by decide) rfl
example : ergebnis { beispielSachschaden with massnahmeWaffGG := offen, ueberwiegendesInteresse := ja } = .sachschadenAusgeschlossen :=
  sache_interesse_schlaegt_offen _ (by decide) (by decide) rfl (by decide) rfl
example : ergebnis { beispielSachschaden with schadensart := .koerper, ueberwiegendesInteresse := ja } = .nachBilligkeit :=
  koerper_ueberwiegend_billigkeit _ (by decide) (by decide) rfl (by decide) rfl
example : ergebnis { beispielSachschaden with ueberwiegendesInteresse := offen } = .offen :=
  offen_bleibt _ (by decide) (by decide) (by decide) (by decide) rfl
example : ergebnis { beispielSachschaden with zwangImBundesVollzug := false, massnahmeWaffGG := offen } = .keinAnspruch :=
  kein_bundeszwang_schlaegt_offen _ (by decide) rfl

end AustrianLawLean.PolBEG.Anspruch
