import AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-!
# Wiener Landes-Sicherheitsgesetz (WLSG): Strafrahmen der Verwaltungsübertretungen

Fassung: RIS, Landesrecht Wien, konsolidierte Fassung vom 15. Dezember 2026. Gesetzesnummer 20000160
(LGBl. 51/1993). Dokumentnummern der Paragraphen mit Strafbestimmung: § 1 `LWI40003089`, § 2
`LWI40003090`, § 3 `LWI40003091` (jeweils Fassung ab 1. Jänner 2014). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 1 WLSG:** „Wer 1. den öffentlichen Anstand verletzt oder 2. ungebührlicherweise störenden
  Lärm erregt oder 3. eine Person an einem öffentlichen Ort zu einer Handlung oder Duldung auffordert,
  die deren sexuelle Sphäre betrifft und von dieser Person unerwünscht ist, begeht eine
  Verwaltungsübertretung und ist mit Geldstrafe bis zu 700 Euro, im Falle der Uneinbringlichkeit mit
  einer Ersatzfreiheitsstrafe bis zu einer Woche zu bestrafen.“
* **§ 2 Abs 1 WLSG:** „Wer an einem öffentlichen Ort a) in aufdringlicher oder aggressiver oder
  gewerbsmäßiger Weise oder als Beteiligter an einer organisierten Gruppe um Geld oder geldwerte Sachen
  bettelt, oder b) eine unmündige minderjährige Person zum Betteln, in welcher Form auch immer,
  veranlasst oder diese bei der Bettelei mitführt, begeht eine Verwaltungsübertretung und ist mit
  Geldstrafe bis zu 700 Euro, im Fall der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu
  einer Woche zu bestrafen.“
* **§ 2 Abs 3 WLSG:** „Eine Verwaltungsübertretung liegt nicht vor, wenn eine Tat gemäß Abs. 1 den
  Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlungen bildet oder gemäß
  § 8 des Gesetzes betreffend die Regelung öffentlicher Sammlungen, LGBl. für Wien Nr. 16/1946, in der
  jeweils geltenden Fassung zu bestrafen ist.“
* **§ 3 Abs 4 WLSG:** „Wer sich bei einer Wegweisung gemäß Abs. 3 der unmittelbaren Zwangsanwendung
  widersetzt oder innerhalb von zwölf Stunden in den Bereich von 150 Metern im Umkreis des Ortes, von
  dem er weggewiesen wurde, ohne rechtfertigenden Grund (beispielsweise zur kurzfristigen notwendigen
  Inanspruchnahme einer Hilfeleistung) zurückkehrt, begeht, sofern es sich dabei nicht um eine gerichtlich
  strafbare Handlung handelt, eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 700 Euro, im
  Falle der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu einer Woche zu bestrafen.“

Keine Rechtsprechung zu diesen Strafbestimmungen gefunden (VwGH-Suche, siehe `Landespolizeistrafrecht/Rahmen.lean`).

## Befunde

* `wien_einheitlich`: Alle vier Zeilen haben denselben Strafrahmen (700 Euro, eine Woche); ausgewiesen, folgt
  aus der Definition, die für jede Zeile dasselbe liefert.
* `wien_ess_zulaessig`: Kein Strafrahmen übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG); alle vier
  Zeilen nennen die eine Woche ausdrücklich, die Prüfung hängt hier nicht an der Annahme der zwei Wochen nach Satz 1.
* `Tatbestand.alle_vollstaendig`: Die Liste `Tatbestand.alle` enthält jeden Konstruktor; ein neuer, nicht eingetragener
  Tatbestand lässt den Beweis scheitern und fällt nicht still aus dem Vergleich.
* `bettelei_700`, `bettelei_701`: Die Geldstrafe für Bettelei ist bei 700 Euro noch zulässig, bei 701 nicht.
* `betteleiVerwaltungsrechtlich_gerichtlich`: Ist die Tat gerichtlich strafbar oder nach dem
  Sammlungsgesetz zu bestrafen, gibt es keine Verwaltungsübertretung (`none`), nie einen Strafrahmen (ausgewiesen,
  gibt § 2 Abs 3 wieder).
* `wegweisungVerwaltungsrechtlich_gerichtlich`: Dieselbe Subsidiarität für § 3 Abs 4 (gerichtlich strafbare Handlung;
  ausgewiesen).

## Nicht modelliert

* Die Tatbestände selbst (Wortlaut der Ziffern) stehen nur als Namen im Modell; geprüft wird der Rahmen.
* § 2 Abs 2 WLSG (Verfall von durch Bettelei erworbenem Geld und geldwerten Sachen).
* § 1 Abs 2 bis 6 (Sicherstellung von Lärmgeräten, Verfall, Verwertung) und § 3 Abs 1 bis 3 (Anweisung,
  Wegweisung) sind keine Strafbestimmungen oder nicht hier modelliert.
* Die zuständige Behörde und die Strafbemessung innerhalb des Rahmens (§ 19 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1, § 2 Abs 1 und 3, § 3 Abs 4 WLSG (Wien) | `wien_einheitlich`, `bettelei_701`, `betteleiVerwaltungsrechtlich`

namespace AustrianLawLean.WLSG.Strafen

open AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-- Die Verwaltungsübertretungen des WLSG mit Strafbestimmung. -/
inductive Tatbestand where
  /-- § 1 Abs 1 Z 1 und 2: Verletzung des öffentlichen Anstands, ungebührlich störender Lärm. -/
  | anstandOderLaerm
  /-- § 1 Abs 1 Z 3: Aufforderung zu einer unerwünschten, die sexuelle Sphäre betreffenden Handlung. -/
  | sexuelleSphaere
  /-- § 2 Abs 1: aufdringliches oder gewerbsmäßiges Betteln; Veranlassen oder Mitführen einer
  unmündigen Person. -/
  | bettelei
  /-- § 3 Abs 4: Widersetzen gegen die Zwangsanwendung bei Wegweisung, Rückkehr in den Bereich. -/
  | wegweisungMissachtet
  deriving DecidableEq, Repr

/-- Alle Konstruktoren von `Tatbestand` (Vollständigkeit: `Tatbestand.alle_vollstaendig`). -/
def Tatbestand.alle : List Tatbestand :=
  [.anstandOderLaerm, .sexuelleSphaere, .bettelei, .wegweisungMissachtet]

/-- Keine Zeile fehlt in `Tatbestand.alle`; ein neuer Konstruktor, der nicht eingetragen wird, lässt den Beweis scheitern. -/
theorem Tatbestand.alle_vollstaendig : ∀ t : Tatbestand, t ∈ Tatbestand.alle := by
  intro t; cases t <;> decide

/-- § 1 Abs 1, § 2 Abs 1 und § 3 Abs 4: Geldstrafe bis zu 700 Euro, Ersatzfreiheitsstrafe bis zu einer
Woche. Jede Zeile ist ausgeschrieben, damit ein neuer Konstruktor nicht still denselben Rahmen erbt. -/
def strafrahmen : Tatbestand → Strafrahmen
  | .anstandOderLaerm => ⟨700, .wochen 1⟩
  | .sexuelleSphaere => ⟨700, .wochen 1⟩
  | .bettelei => ⟨700, .wochen 1⟩
  | .wegweisungMissachtet => ⟨700, .wochen 1⟩

/-- § 2 Abs 3: Ausnahme. `ausgenommen` ist die Tatsache, dass die Tat gerichtlich strafbar ist oder nach § 8 des
Sammlungsgesetzes zu bestrafen ist (`WrSG.Sammlung`): feststehend, vom Aufrufer eingetragen (Rechtsfrage; eine Wertung mit „offen“
wäre ein eigener Schritt, hier nicht modelliert). Pflichtfeld, keine Voreinstellung. `none` heißt: keine
Verwaltungsübertretung. -/
def betteleiVerwaltungsrechtlich (ausgenommen : Bool) : Option Strafrahmen :=
  if ausgenommen then none else some (strafrahmen .bettelei)

/-- § 3 Abs 4: Ausnahme, wenn die Tat gerichtlich strafbar ist. `gerichtlichStrafbar` ist feststehend, vom Aufrufer
eingetragen (Rechtsfrage; eine Wertung mit „offen“ wäre ein eigener Schritt, hier nicht modelliert). Pflichtfeld,
keine Voreinstellung. -/
def wegweisungVerwaltungsrechtlich (gerichtlichStrafbar : Bool) : Option Strafrahmen :=
  if gerichtlichStrafbar then none else some (strafrahmen .wegweisungMissachtet)

/-- Geldstrafe bis zum Höchstbetrag des Tatbestands. -/
def geldstrafeZulaessig (t : Tatbestand) (betrag : Nat) : Bool :=
  decide (betrag ≤ (strafrahmen t).geldstrafeEuro)

/-- Ausgewiesen (entfaltet die Definition): Alle vier Zeilen haben denselben Rahmen. -/
theorem wien_einheitlich : ∀ t : Tatbestand, strafrahmen t = strafrahmen .bettelei := by
  intro t; cases t <;> rfl

/-- Kein Strafrahmen des WLSG übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG). Alle vier Zeilen
nennen die Ersatzfreiheitsstrafe ausdrücklich (eine Woche), sind also echt geprüft und hängen nicht an der Annahme der
zwei Wochen nach § 16 Abs 2 Satz 1 VStG. -/
theorem wien_ess_zulaessig : ∀ t : Tatbestand, (strafrahmen t).essZulaessig = true := by
  intro t; cases t <;> decide

/-- Grenze der Geldstrafe bei Bettelei, beidseitig: 700 Euro zulässig, 701 nicht. -/
theorem bettelei_700 : geldstrafeZulaessig .bettelei 700 = true := by decide

theorem bettelei_701 : geldstrafeZulaessig .bettelei 701 = false := by decide

/-- Beispiel (nicht leer): die Bettelei hat den Rahmen 700 Euro und eine Woche. -/
example : strafrahmen .bettelei = ⟨700, .wochen 1⟩ := rfl

/-- Beispiel: gerichtlich strafbare Bettelei ist keine Verwaltungsübertretung. -/
example : betteleiVerwaltungsrechtlich true = none := rfl

/-- Ausgewiesen (§ 2 Abs 3): Gerichtlich strafbare Bettelei ist keine Verwaltungsübertretung. -/
theorem betteleiVerwaltungsrechtlich_gerichtlich : betteleiVerwaltungsrechtlich true = none := rfl

/-- Ausgewiesen (§ 3 Abs 4): Gerichtlich strafbares Widersetzen ist keine Verwaltungsübertretung. -/
theorem wegweisungVerwaltungsrechtlich_gerichtlich : wegweisungVerwaltungsrechtlich true = none := rfl

/-- Beispiel: sonstige Bettelei hat den Strafrahmen. -/
example : betteleiVerwaltungsrechtlich false = some ⟨700, .wochen 1⟩ := rfl

/-- Beispiel: ein Widersetzen oder eine Rückkehr, die nicht gerichtlich strafbar ist, hat den Strafrahmen. -/
example : wegweisungVerwaltungsrechtlich false = some ⟨700, .wochen 1⟩ := rfl

end AustrianLawLean.WLSG.Strafen
