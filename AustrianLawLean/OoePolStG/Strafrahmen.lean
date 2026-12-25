import AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-!
# Oö. Polizeistrafgesetz: Strafrahmen der Verwaltungsübertretungen (§ 10)

Fassung: RIS, Landesrecht Oberösterreich, konsolidierte Fassung vom 15. Dezember 2026, Gesetzesnummer
10000161. Dokumentnummern: § 10 `LOO40017866` (Fassung 28. Juli 2017), § 1a `LOO40015452` (27. September
2014), § 1 `LOO40017867` (28. Juli 2017). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 10 Abs 1 Oö. PolStG (sinngemäß, nicht wörtlich):** Verwaltungsübertretungen nach den §§ 1, 1a, 2 Abs 2 und 3 sind
  von der Bezirksverwaltungsbehörde zu bestrafen; nach lit a (§§ 1 und 3) mit Geldstrafe bis 360 Euro. Wörtlich sind
  nur die beiden Strafsätze: lit b „§ 1a Abs. 1, 3 und 4 und § 2 Abs. 2 mit Geldstrafe bis 720 Euro, im Fall der Uneinbringlichkeit mit Freiheitsstrafe bis zu einer Woche“;
  lit c „§ 1a Abs. 2 mit Geldstrafe bis 14.500 Euro, im Fall der Uneinbringlichkeit mit Freiheitsstrafe bis zu sechs Wochen“.
  Das Gesetz sagt hier „im Fall der Uneinbringlichkeit mit Freiheitsstrafe“; das Modell liest das als
  Ersatzfreiheitsstrafe nach § 16 VStG (Haft, wenn die Geldstrafe nicht eingebracht werden kann).
* **§ 10 Abs 2 Oö. PolStG (sinngemäß, nicht wörtlich):** Verstöße gegen die Verordnungen nach § 4 und Übertretungen der
  §§ 5 und 6 sind von der Bezirkshauptmannschaft, in den Städten mit eigenem Statut vom Bürgermeister, zu bestrafen,
  mit Geldstrafen bis 360 Euro (§ 4), 1.450 Euro (§ 5) und 3.600 Euro (§ 6).
* **§ 10 Abs 3 Oö. PolStG:** „Wer als Bewilligungsinhaber Auflagen gemäß § 6 Abs. 4 zuwiderhandelt oder den
  im § 7 Abs. 3 genannten Organen den Zutritt zu Liegenschaften und Räumen verweigert, ist von den im Abs. 2
  genannten Behörden mit einer Geldstrafe bis zu 360 Euro zu bestrafen.“
* **§ 1a Abs 2 Oö. PolStG:** „Wer eine andere Person zum Betteln, in welcher Form auch immer, veranlasst
  oder ein solches Betteln organisiert, begeht eine Verwaltungsübertretung.“

Im Strafrahmen sind Ersatzfreiheitsstrafen nur in § 10 Abs 1 lit b und c genannt. Für die übrigen Zeilen
schweigt das Landesgesetz; dort gilt § 16 Abs 2 VStG (zwei Wochen, siehe `Landespolizeistrafrecht/Rahmen.lean`).

Keine Rechtsprechung zu diesen Strafbestimmungen gefunden. Der einzige Oö-Treffer der Suche nach
„Polizeistrafgesetz“ (Rechtssätze, 24 Treffer insgesamt) ist VwGH 2002/09/0156, 19. Oktober 2005; er betrifft
§ 2 Abs 1 und die Begründung nach §§ 58, 60 AVG, nicht die Strafbestimmung, und ist deshalb nicht zitiert.

## Befunde

* `veranlassen_einzige_sechs_wochen`: Nur das Veranlassen zum Betteln (§ 1a Abs 2) hat eine
  Ersatzfreiheitsstrafe von sechs Wochen.
* `veranlassen_hoeher`: Die Geldstrafe für das Veranlassen (14.500 Euro) liegt weit über der für die
  Bettelei selbst und das Widersetzen nach § 2 Abs 2 (lit b, 720 Euro); ausgewiesen, Vergleich zweier Zahlen des § 10.
* `oo_ess_zulaessig`: Kein Strafrahmen übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG);
  lit c erreicht sie genau. Echt geprüft sind nur lit b und c; die übrigen Zeilen erfüllen es nur unter der Annahme
  der zwei Wochen nach § 16 Abs 2 Satz 1 VStG.
* `Tatbestand.alle_vollstaendig`: Die Liste `Tatbestand.alle` enthält jeden Konstruktor; ein neuer, nicht eingetragener
  Tatbestand lässt den Beweis scheitern und fällt nicht still aus dem Vergleich.

## Nicht modelliert

* Die Tatbestände der §§ 1 bis 3 stehen in `OoePolStG.Tatbestaende`, die der §§ 5, 6 und 8 in `OoePolStG.Tierhaltung`.
* Hier ist nur die Zuordnung in § 10 modelliert; § 4 (Verordnungen der Gemeinden) und § 7 sind nicht modelliert.
* § 10 Abs 4 und 5 (Verfall von Tieren und Geld: `OoePolStG.Tierhaltung`, `Landespolizeistrafrecht.Tatbestaende`) und die Zuständigkeit (Bezirksverwaltungsbehörde,
  Landespolizeidirektion, Bürgermeister).
* Die Strafbemessung innerhalb des Rahmens (§ 19 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 1 bis 3 Oö. PolStG (Oberösterreich) | `veranlassen_einzige_sechs_wochen`, `veranlassen_hoeher`, `veranlassen_14501`

namespace AustrianLawLean.OoePolStG.Strafen

open AustrianLawLean.Landespolizeistrafrecht.Rahmen

/-- Die Zeilen des § 10 Oö. Polizeistrafgesetz. -/
inductive Tatbestand where
  /-- § 10 Abs 1 lit a: §§ 1 und 3. -/
  | paragraph1und3
  /-- § 10 Abs 1 lit b: § 1a Abs 1, 3 und 4 (Bettelei) sowie § 2 Abs 2 (Widersetzen gegen die Wegweisung durch
Zwangsanwendung; das ist kein Betteln). Der Name `bettelei` bezeichnet die ganze Gruppe der lit b. -/
  | bettelei
  /-- § 10 Abs 1 lit c: § 1a Abs 2 (Veranlassen oder Organisieren des Bettelns). -/
  | betteleiVeranlassen
  /-- § 10 Abs 2 lit a: Verstöße gegen Verordnungen nach § 4. -/
  | verordnungNach4
  /-- § 10 Abs 2 lit b: § 5 (Halten von Tieren). -/
  | tiereNach5
  /-- § 10 Abs 2 lit c: § 6 (Halten gefährlicher Tiere). -/
  | tiereNach6
  /-- § 10 Abs 3: Auflagen des Bewilligungsinhabers nach § 6 Abs 4, Zutrittsverweigerung nach § 7 Abs 3. -/
  | bewilligungsinhaber
  deriving DecidableEq, Repr

/-- Alle Konstruktoren von `Tatbestand` (Vollständigkeit: `Tatbestand.alle_vollstaendig`). -/
def Tatbestand.alle : List Tatbestand :=
  [.paragraph1und3, .bettelei, .betteleiVeranlassen, .verordnungNach4, .tiereNach5, .tiereNach6, .bewilligungsinhaber]

/-- Keine Zeile fehlt in `Tatbestand.alle`; ein neuer Konstruktor, der nicht eingetragen wird, lässt den Beweis scheitern. -/
theorem Tatbestand.alle_vollstaendig : ∀ t : Tatbestand, t ∈ Tatbestand.alle := by
  intro t; cases t <;> decide

/-- Die Strafrahmen des § 10. Ersatzfreiheitsstrafen nur dort, wo das Gesetz sie nennt
(lit b: eine Woche, lit c: sechs Wochen); sonst gilt § 16 Abs 2 VStG.

@key 10000161/p10/abs1
@key 10000161/p10/abs2
@key 10000161/p10/abs3 -/
def strafrahmen : Tatbestand → Strafrahmen
  | .paragraph1und3 => ⟨360, .nichtBestimmt⟩
  | .bettelei => ⟨720, .wochen 1⟩
  | .betteleiVeranlassen => ⟨14500, .wochen 6⟩
  | .verordnungNach4 => ⟨360, .nichtBestimmt⟩
  | .tiereNach5 => ⟨1450, .nichtBestimmt⟩
  | .tiereNach6 => ⟨3600, .nichtBestimmt⟩
  | .bewilligungsinhaber => ⟨360, .nichtBestimmt⟩

/-- Geldstrafe bis zum Höchstbetrag des Tatbestands. -/
def geldstrafeZulaessig (t : Tatbestand) (betrag : Nat) : Bool :=
  decide (betrag ≤ (strafrahmen t).geldstrafeEuro)

/-- Befund: Genau das Veranlassen zum Betteln hat sechs Wochen Ersatzfreiheitsstrafe. -/
theorem veranlassen_einzige_sechs_wochen : ∀ t : Tatbestand,
    (strafrahmen t).ersatz = .wochen 6 ↔ t = .betteleiVeranlassen := by
  intro t; cases t <;> decide

/-- Ausgewiesen (Vergleich zweier Zahlen des § 10 Abs 1): Das Veranlassen zum Betteln ist mit 14 500 Euro weit
höher bewehrt als lit b (720 Euro). -/
theorem veranlassen_hoeher :
    (strafrahmen .bettelei).geldstrafeEuro < (strafrahmen .betteleiVeranlassen).geldstrafeEuro := by
  decide

/-- Kein Strafrahmen des Oö. PolStG übersteigt die Obergrenze von sechs Wochen (§ 16 Abs 2 Satz 2 VStG). Echt geprüft
sind nur die Zeilen mit ausdrücklicher Ersatzfreiheitsstrafe (lit b und c); die übrigen Zeilen (`.nichtBestimmt`)
erfüllen es nur unter der Annahme der zwei Wochen nach § 16 Abs 2 Satz 1 VStG. -/
theorem oo_ess_zulaessig : ∀ t : Tatbestand, (strafrahmen t).essZulaessig = true := by
  intro t; cases t <;> decide

/-- Grenzen bei 360 Euro (lit a, § 4 und Abs 3), 1 450 Euro (§ 5) und 3 600 Euro (§ 6), beidseitig. -/
theorem paragraph1und3_360 : geldstrafeZulaessig .paragraph1und3 360 = true := by decide

theorem paragraph1und3_361 : geldstrafeZulaessig .paragraph1und3 361 = false := by decide

theorem verordnungNach4_360 : geldstrafeZulaessig .verordnungNach4 360 = true := by decide

theorem verordnungNach4_361 : geldstrafeZulaessig .verordnungNach4 361 = false := by decide

theorem tiereNach5_1450 : geldstrafeZulaessig .tiereNach5 1450 = true := by decide

theorem tiereNach5_1451 : geldstrafeZulaessig .tiereNach5 1451 = false := by decide

theorem tiereNach6_3600 : geldstrafeZulaessig .tiereNach6 3600 = true := by decide

theorem tiereNach6_3601 : geldstrafeZulaessig .tiereNach6 3601 = false := by decide

theorem bewilligungsinhaber_360 : geldstrafeZulaessig .bewilligungsinhaber 360 = true := by decide

theorem bewilligungsinhaber_361 : geldstrafeZulaessig .bewilligungsinhaber 361 = false := by decide

/-- Grenze bei der Bettelei (lit b): 720 Euro zulässig, 721 nicht. -/
theorem bettelei_720 : geldstrafeZulaessig .bettelei 720 = true := by decide

theorem bettelei_721 : geldstrafeZulaessig .bettelei 721 = false := by decide

/-- Grenze beim Veranlassen (lit c): 14 500 Euro zulässig, 14 501 nicht. -/
theorem veranlassen_14500 : geldstrafeZulaessig .betteleiVeranlassen 14500 = true := by decide

theorem veranlassen_14501 : geldstrafeZulaessig .betteleiVeranlassen 14501 = false := by decide

/-- Ausgewiesen (entfaltet die Definition): lit b (§ 1a Abs 1, 3, 4 und § 2 Abs 2) mit 720 Euro und einer Woche. -/
theorem bettelei_rahmen : strafrahmen .bettelei = ⟨720, .wochen 1⟩ := rfl

/-- Beispiel (nicht leer): das Veranlassen zum Betteln hat sechs Wochen Ersatzfreiheitsstrafe. -/
example : strafrahmen .betteleiVeranlassen = ⟨14500, .wochen 6⟩ := rfl

/-- Beispiel (nicht leer): die Tierhaltung nach § 5 hat keine Ersatzfreiheitsstrafe im Gesetz. -/
example : strafrahmen .tiereNach5 = ⟨1450, .nichtBestimmt⟩ := rfl

end AustrianLawLean.OoePolStG.Strafen
