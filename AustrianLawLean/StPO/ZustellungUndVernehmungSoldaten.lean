import AustrianLawLean.StPO.AusuebungStrafgerichtsbarkeitSoldaten

/-!
# Zustellung an Soldaten und Befragung von Soldaten (§§ 505, 506 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 505 (`NOR40093598`), § 506 (`NOR40093599`).

Das Modul rechnet, **wie Schriftstücke an Soldaten zugestellt werden und was das vorgesetzte Kommando zu tun hat** (§ 505: Zustellung in der Regel durch das unmittelbar vorgesetzte Kommando, das Erscheinen veranlassen und nötigenfalls vorführen muss) und **wonach Soldaten bei der Vernehmung zu befragen sind und was in Schriftstücken anzuführen ist** (§ 506: Standeskörper, Dienstgrad, bei Beschuldigten der Tag des Beginns des Präsenz- oder Ausbildungsdienstes). Brücke: Wer Soldat ist, rechnet über `AusuebungStrafgerichtsbarkeitSoldaten.istSoldat`. Nicht gerechnet: die Art der Zustellung im Einzelnen und die Vorführung nach den allgemeinen Vorschriften.

Zitate:
* **§ 505 StPO:**
  * § 505 Satz 1: „Ladungen und Anordnungen, Entscheidungen und sonstige Schriftstücke sind Soldaten in der Regel durch das unmittelbar vorgesetzte Kommando zuzustellen.“
  * § 505 Satz 2: „Dieses hat das rechtzeitige Erscheinen des Geladenen zu veranlassen und ihn nötigenfalls auch von Amts wegen zum Termin vorzuführen.“
* **§ 506 StPO:**
  * § 506 Abs 1: „Soldaten sind bei ihrer Vernehmung als Beschuldigte, Zeugen oder Sachverständige um ihren Standeskörper und Dienstgrad und, wenn sie als Beschuldigte vernommen werden, auch um den Tag zu befragen, an dem ihr Präsenz- oder Ausbildungsdienst begonnen hat.“
  * § 506 Abs 2: „Der Dienstgrad und der Standeskörper des Beschuldigten sind in allen Schriftstücken, die ihm oder militärischen Stellen (§ 503) zuzustellen sind oder durch die seine Fahndung veranlasst werden soll, anzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 505: 0, § 506: 0. Nicht abgefragt: VwGH und VfGH. Kein Rechtssatz zu diesen Paragraphen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚in der Regel‘ (§ 505 Satz 1):** Der Satz sagt nicht, wann eine Ausnahme von der Zustellung durch das Kommando besteht; das Modell führt die Ausnahme als Wertung (Eingabe, Voreinstellung offen).
* **‚nötigenfalls‘ (§ 505 Satz 2):** Die Vorführung ist nur nötigenfalls zu veranlassen (Wertung); das rechtzeitige Erscheinen ist stets zu veranlassen.
* **‚Dieses‘ (§ 505 Satz 2):** Die Pflichten treffen das Kommando, das zugestellt hat; wurde nicht durch das Kommando zugestellt, sagt der Satz nichts.
* **‚Beschuldigten‘ und ‚Soldaten‘ (§ 506 Abs 2):** Der Absatz nennt den Beschuldigten, nicht ausdrücklich den Soldaten; das Modell rechnet die Angaben für den Beschuldigten, der Soldat ist.
* **‚Zeugen oder Sachverständige‘ (§ 506 Abs 1):** Sie sind um Standeskörper und Dienstgrad zu befragen, nicht um den Tag des Dienstbeginns (der gilt nur für Beschuldigte).

## Befunde

* **Zustellung (`zustellung_beispiele`):** An Soldaten wird in der Regel durch das vorgesetzte Kommando zugestellt; dieses veranlasst das Erscheinen und führt nötigenfalls vor.
* **Befragung (`befragung_beispiele`):** Soldaten werden als Beschuldigte, Zeugen und Sachverständige nach Standeskörper und Dienstgrad befragt, Beschuldigte auch nach dem Beginn des Dienstes; in Zustellungen und Fahndungen sind Dienstgrad und Standeskörper anzuführen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen).

## Mutationstest
Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 2 Mutanten, 2 gültig, 2 getötet, 0 überlebt, 0 ungültig. Satz ohne brechenden Mutanten im Lauf (1 von 2): `befragung_beispiele`; er ist mit Handmutanten gebrochen. Für `zuBefragen` und `dienstgradUndStandeskoerperAnzufuehren` hat das Werkzeug keinen gültigen Mutanten: Handmutanten (8): alle 8 getötet, nachdem Beispiele ergänzt waren. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: die Art der Zustellung, die Vorführung nach den allgemeinen Vorschriften und die Wirkung einer unterlassenen Angabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 505, 506 StPO | `zustellung_beispiele`, `befragung_beispiele`

namespace AustrianLawLean.StPO.ZustellungUndVernehmungSoldaten

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AusuebungStrafgerichtsbarkeitSoldaten (Wehrstand istSoldat)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 505: Zustellung -/

/-- § 505 Satz 1: Ladungen und Anordnungen, Entscheidungen und sonstige Schriftstücke sind Soldaten in der Regel durch das unmittelbar vorgesetzte Kommando zuzustellen (besteht, wenn der Empfänger Soldat ist und keine Ausnahme von der Regel vorliegt; Wertung, Ausnahme: ja heißt, die Regel gilt nicht); sonst sagt der Satz nichts.
    @key p505/t1/satz1 -/
def zustellungDurchKommando (w : Wehrstand) (ausnahmeVonDerRegel : Wertung) : Ausgang :=
  if istSoldat w = .besteht then vonWertungHinreichend (Wertung.nicht ausnahmeVonDerRegel) else .nichtGeregelt

/-- Die Pflichten des Kommandos nach § 505 Satz 2. -/
inductive Pflicht505 where
  /-- Das rechtzeitige Erscheinen des Geladenen veranlassen. -/
  | erscheinenVeranlassen
  /-- Den Geladenen nötigenfalls von Amts wegen zum Termin vorführen. -/
  | vorfuehren
  deriving DecidableEq, Repr

/-- § 505 Satz 2: Das Kommando hat das rechtzeitige Erscheinen des Geladenen zu veranlassen und ihn nötigenfalls auch von Amts wegen zum Termin vorzuführen (besteht, wenn das Kommando zugestellt hat; die Vorführung nur, wenn sie nötig ist: Wertung); sonst sagt der Satz nichts.
    @key p505/t1/satz2 -/
def pflichtDesKommandos (p : Pflicht505) (kommandoHatZugestellt : Bool) (vorfuehrungNoetig : Wertung) : Ausgang :=
  if kommandoHatZugestellt then
    match p with
    | .erscheinenVeranlassen => .besteht
    | .vorfuehren => vonWertungHinreichend vorfuehrungNoetig
  else .nichtGeregelt

/-- Beispiele zu § 505: Zustellung durch das Kommando in der Regel, Pflichten des Kommandos. -/
theorem zustellung_beispiele :
    zustellungDurchKommando .angehoerigerDesPraesenzstandes .nein = .besteht ∧
    zustellungDurchKommando .angehoerigerDesPraesenzstandes .ja = .nichtGeregelt ∧
    zustellungDurchKommando .angehoerigerDesPraesenzstandes .offen = .offen ∧
    zustellungDurchKommando .sonstiger .nein = .nichtGeregelt ∧
    pflichtDesKommandos .erscheinenVeranlassen true .nein = .besteht ∧
    pflichtDesKommandos .vorfuehren true .ja = .besteht ∧ pflichtDesKommandos .vorfuehren true .nein = .nichtGeregelt ∧
    pflichtDesKommandos .vorfuehren true .offen = .offen ∧
    pflichtDesKommandos .erscheinenVeranlassen false .ja = .nichtGeregelt ∧
    pflichtDesKommandos .vorfuehren false .ja = .nichtGeregelt := by
  decide

/-! ## § 506: Befragung und Angaben -/

/-- In welcher Rolle der Soldat vernommen wird (§ 506 Abs 1). -/
inductive Rolle where
  | beschuldigter
  | zeuge
  | sachverstaendiger
  | sonstige
  deriving DecidableEq, Repr

/-- Wonach der Soldat zu befragen ist (§ 506 Abs 1). -/
inductive Frage where
  | standeskoerper
  | dienstgrad
  | beginnDesPraesenzOderAusbildungsdienstes
  deriving DecidableEq, Repr

/-- § 506 Abs 1: Soldaten sind bei ihrer Vernehmung als Beschuldigte, Zeugen oder Sachverständige um ihren Standeskörper und Dienstgrad und, wenn sie als Beschuldigte vernommen werden, auch um den Tag zu befragen, an dem ihr Präsenz- oder Ausbildungsdienst begonnen hat (besteht; die Frage nach dem Beginn nur beim Beschuldigten, sonst nicht geregelt).
    @key p506/abs1 -/
def zuBefragen (f : Frage) (w : Wehrstand) (r : Rolle) : Ausgang :=
  if istSoldat w = .besteht then
    match f, r with
    | .standeskoerper, .beschuldigter | .standeskoerper, .zeuge | .standeskoerper, .sachverstaendiger => .besteht
    | .dienstgrad, .beschuldigter | .dienstgrad, .zeuge | .dienstgrad, .sachverstaendiger => .besteht
    | .beginnDesPraesenzOderAusbildungsdienstes, .beschuldigter => .besteht
    | _, _ => .nichtGeregelt
  else .nichtGeregelt

/-- Die Schriftstücke, in denen Dienstgrad und Standeskörper anzuführen sind (§ 506 Abs 2). -/
inductive Schriftstueck where
  /-- Ein dem Beschuldigten zuzustellendes Schriftstück. -/
  | zustellungAnDenBeschuldigten
  /-- Ein militärischen Stellen (§ 503) zuzustellendes Schriftstück. -/
  | zustellungAnMilitaerischeStelle
  /-- Ein Schriftstück, durch das die Fahndung veranlasst werden soll. -/
  | fahndung
  /-- Ein anderes Schriftstück. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 506 Abs 2: Der Dienstgrad und der Standeskörper des Beschuldigten sind in allen Schriftstücken, die ihm oder militärischen Stellen (§ 503) zuzustellen sind oder durch die seine Fahndung veranlasst werden soll, anzuführen (besteht für diese Schriftstücke, wenn der Beschuldigte Soldat ist; für andere sagt der Absatz nichts).
    @key p506/abs2 -/
def dienstgradUndStandeskoerperAnzufuehren (s : Schriftstueck) (w : Wehrstand) : Ausgang :=
  if istSoldat w = .besteht then
    match s with
    | .zustellungAnDenBeschuldigten | .zustellungAnMilitaerischeStelle | .fahndung => .besteht
    | .sonstiges => .nichtGeregelt
  else .nichtGeregelt

/-- Beispiele zu § 506: Befragung nach Rolle, Angaben in Schriftstücken. -/
theorem befragung_beispiele :
    zuBefragen .standeskoerper .angehoerigerDesPraesenzstandes .beschuldigter = .besteht ∧
    zuBefragen .dienstgrad .angehoerigerDesPraesenzstandes .zeuge = .besteht ∧
    zuBefragen .dienstgrad .angehoerigerDesPraesenzstandes .sachverstaendiger = .besteht ∧
    zuBefragen .standeskoerper .angehoerigerDesPraesenzstandes .zeuge = .besteht ∧
    zuBefragen .standeskoerper .angehoerigerDesPraesenzstandes .sachverstaendiger = .besteht ∧
    zuBefragen .dienstgrad .angehoerigerDesPraesenzstandes .beschuldigter = .besteht ∧
    zuBefragen .standeskoerper .angehoerigerDesPraesenzstandes .sonstige = .nichtGeregelt ∧
    zuBefragen .beginnDesPraesenzOderAusbildungsdienstes .angehoerigerDesPraesenzstandes .beschuldigter = .besteht ∧
    zuBefragen .beginnDesPraesenzOderAusbildungsdienstes .angehoerigerDesPraesenzstandes .zeuge = .nichtGeregelt ∧
    zuBefragen .standeskoerper .sonstiger .beschuldigter = .nichtGeregelt ∧
    dienstgradUndStandeskoerperAnzufuehren .zustellungAnDenBeschuldigten .angehoerigerDesPraesenzstandes = .besteht ∧
    dienstgradUndStandeskoerperAnzufuehren .zustellungAnMilitaerischeStelle .angehoerigerDesPraesenzstandes = .besteht ∧
    dienstgradUndStandeskoerperAnzufuehren .fahndung .angehoerigerDesPraesenzstandes = .besteht ∧
    dienstgradUndStandeskoerperAnzufuehren .sonstiges .angehoerigerDesPraesenzstandes = .nichtGeregelt ∧
    dienstgradUndStandeskoerperAnzufuehren .fahndung .sonstiger = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ZustellungUndVernehmungSoldaten
