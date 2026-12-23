import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Feuerwehrgesetz 2018: Hilfe über die Gemeindegrenze, Kostenersatz, Verdienstentgang und Strafrahmen

Fassung: RIS, Salzburger Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20001154, Salzburger Feuerwehrgesetz 2018, zuletzt geändert durch LGBl Nr 32/2021).
Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 34 Abs 2 Satz 1** (`LSB40020795`): „Die Freiwilligen Feuerwehren, die Berufsfeuerwehren und die Pflichtfeuerwehren haben über Anforderung bis zu einer Entfernung von 30 km von der Grenze des eigenen
  Gemeindegebietes unentgeltlich Hilfe zu leisten, wenn dadurch der Schutz der eigenen Gemeinde nicht gefährdet wird.“
* **§ 34 Abs 3 Satz 1 und 2** (`LSB40020795`): „Bei größerer Ausdehnung oder Gefährlichkeit des Ereignisses hat die Feuerwehr unter der Voraussetzung, dass der Schutz der eigenen Gemeinde durch die Entsendung
  von Feuerwehrkräften nicht gefährdet wird, auf Ersuchen der zuständigen Gemeinde auch auf größere Entfernung Hilfe zu leisten. Sämtliche durch eine solche Hilfeleistung entstehenden Kosten sind der hilfeleistenden
  Gemeinde durch die anfordernde Gemeinde zu ersetzen.“
* **§ 37 Abs 5 Satz 1, 3 und 4** (`LSB40020798`): „Von demjenigen, der den Einsatz der Feuerwehr verschuldet hat, kann der Ersatz der Kosten verlangt werden, die nach Abs 3, nach § 39 oder nach § 19 Abs 2 der Salzburger
  Feuerpolizeiordnung 1973 entstanden sind bzw geleistet wurden. […] Für die jeweiligen Kostenersätze ist zumindest der Tarif nach der Tarifordnung gemäß Abs 7 heranzuziehen. Für die Heranziehung eines höheren Tarifes
  bedarf es eines Beschlusses der jeweils zuständigen Gemeindevertretung (in der Stadt Salzburg des Gemeinderates).“
* **§ 39 Abs 1 Satz 1 und 2** (`LSB40020800`): „Den Mitgliedern der Freiwilligen Feuerwehr und der Pflichtfeuerwehr ist im Fall des Einsatzes auf ihren Antrag durch die Gemeinde, in welcher der Einsatz erfolgte, der
  nachgewiesene Verdienstentgang zu ersetzen. Für Mitglieder der Betriebsfeuerwehr gilt dies nur für den Fall, dass die Betriebsfeuerwehr außerhalb des Betriebes eingesetzt wurde.“
* **§ 43 Abs 1** (`LSB40020804`): „Das unbefugte Tragen von Feuerwehruniformen und das unbefugte Führen von Feuerwehrdienstgraden sowie alle übrigen Handlungen und Unterlassungen, durch welche Bestimmungen dieses Gesetzes
  verletzt werden, kann von der Bezirksverwaltungsbehörde als Verwaltungsübertretung mit einer Geldstrafe bis zu 3.700 € geahndet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "FwG 2018 §37" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehr Kostenersatz Einsatz" --gericht Justiz` (0 Treffer). Zu §§ 34, 37, 39 oder 43 wurde kein Rechtssatz gefunden. Dieses Modul trifft keine Rechtsprechungsaussage. Am 22. Dezember 2026 zusätzlich beim OGH (Rechtssätze) mit den Suchworten ‚Feuerwehr Kostenersatz‘ und ‚Feuerwehreinsatz Kosten‘ gesucht: keine Treffer.

## Befunde

* **Dreißig Kilometer unentgeltlich (`pflicht_30_km_grenzen`):** Im Land Salzburg ist die Hilfe über Anforderung bis 30 Kilometer von der Gemeindegrenze unentgeltlich, wenn der Schutz der eigenen Gemeinde nicht gefährdet wird; darüber besteht die Pflicht auf Ersuchen
  bei größerer Ausdehnung oder Gefährlichkeit, gegen Ersatz der Kosten durch die anfordernde Gemeinde (`kostentraeger_beispiele`). Wer die Kosten trägt, wenn ohne Ersuchen oder trotz Gefährdung geholfen wird, sagt § 34 nicht. Im Vergleich: Tirol zieht die Grundgrenze bei 20 Kilometern
  und lässt die Landesregierung bis 30 vergrößern (`TirLFG.Kosten.reichweiteKm`).
* **Mindestens der Tarif (`tarifErsatz_beispiele`, `ohne_verschulden_nein`):** Von dem, der den Einsatz verschuldet hat, kann der Ersatz der Kosten verlangt werden, die nach § 37 Abs 3, nach § 39 oder nach § 19 Abs 2 der Salzburger Feuerpolizeiordnung 1973 entstanden sind; „zumindest der Tarif“ ist heranzuziehen, ein höherer Tarif braucht einen Beschluss der Gemeindevertretung. Ob weniger als der Tarif verlangt werden darf, lässt das Modell offen: Der Ersatz „kann“ verlangt werden, und der Tarifsatz sagt nicht ausdrücklich, ob ein teilweiser Verzicht zulässig ist.
  Eine Forderung über dem Tarifbetrag ohne Beschluss ist als höherer Tarif gelesen (**Lesart**).
* **Verdienstentgang (`verdienstentgang_beispiele`):** Anspruch auf Antrag für Freiwillige und Pflichtfeuerwehr im Fall des Einsatzes, für die Betriebsfeuerwehr „nur“ außerhalb des Betriebes; zur Berufsfeuerwehr schweigt § 39.

## Nicht modelliert

* § 44 (Inkrafttreten am 1. März 2018, Übergang) und § 45 (Novellen): keine Übergangsregel zu §§ 34, 37 Abs 5 und 39. Die Pflicht des § 34 Abs 2 trifft Freiwillige, Berufs- und Pflichtfeuerwehren, nicht Betriebsfeuerwehren.
* § 39 Abs 2; § 34 Abs 1, Abs 2 Satz 2 und Abs 4 (Einsatzgebiet, Auslandseinsätze, Hilfe außerhalb des Landes), § 35 (Einsatzleitung), § 36 (Kosten des Feuerwehrwesens), § 37 Abs 1 bis 4, 6 und 7 (Beiträge, freie Vereinbarung, Tarifordnung),
  § 38, § 43 Abs 2 (Verfall).
* Die Höhe des Tarifs und des Verdienstentgangs; was „verschuldet“, „größere Ausdehnung“ und Gefährdung des Schutzes der eigenen Gemeinde bedeuten (Wertungen); welche Verletzungen im Einzelnen strafbar sind.

**Geltung:** Die modellierten Bestimmungen gelten in dieser Fassung seit 1. März 2018 (§ 44); für frühere Sachverhalte ist keine Aussage gemeint (die Funktionen hier nehmen kein Datum).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 34, 37, 39, 43 Salzburger Feuerwehrgesetz 2018 | `kostentraeger_beispiele`, `tarifErsatz_beispiele`

namespace AustrianLawLean.SbgFwG.Kosten

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 34: Hilfe über die Gemeindegrenze -/

/-- § 34 Abs 2 Satz 1: Besteht die Pflicht zur unentgeltlichen Hilfe über Anforderung? Entfernung höchstens 30 Kilometer und der Schutz der eigenen Gemeinde nicht gefährdet (Wertung). -/
def pflichtUnentgeltlich (entfernungKm : Nat) (schutzGefaehrdet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (entfernungKm ≤ 30))) (Wertung.nicht schutzGefaehrdet)

/-- § 34 Abs 3: Besteht die Pflicht zur Hilfe auf größere Entfernung? Nur auf Ersuchen, bei größerer Ausdehnung oder Gefährlichkeit des Ereignisses (Wertung) und wenn der Schutz der eigenen Gemeinde nicht
    gefährdet wird (Wertung). -/
def pflichtAufErsuchen (ersucht : Bool) (groessereAusdehnung schutzGefaehrdet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool ersucht) (Wertung.und groessereAusdehnung (Wertung.nicht schutzGefaehrdet))

/-- Wer trägt die Kosten der Hilfe? -/
inductive Kostentraeger where
  /-- Die Hilfe ist unentgeltlich (Abs 2). -/
  | unentgeltlich
  /-- Die anfordernde Gemeinde ersetzt der hilfeleistenden Gemeinde alle Kosten (Abs 3 Satz 2). -/
  | anfordernde
  deriving DecidableEq, Repr

/-- § 34 Abs 2 und 3: Wer trägt die Kosten? Bis 30 Kilometer über Anforderung bei ungefährdetem Schutz die Hilfe unentgeltlich (Abs 2); darüber die anfordernde Gemeinde, wenn die Pflicht des Abs 3 besteht. `none`: Das Gesetz sagt es nicht (Hilfe ohne Ersuchen oder trotz möglicher Gefährdung). -/
def kostentraeger (entfernungKm : Nat) (ersucht : Bool) (groessereAusdehnung schutzGefaehrdet : Wertung) : Option Kostentraeger :=
  if entfernungKm ≤ 30 then
    (if ersucht = true ∧ pflichtUnentgeltlich entfernungKm schutzGefaehrdet = .ja then some .unentgeltlich else none)
  else
    (if pflichtAufErsuchen ersucht groessereAusdehnung schutzGefaehrdet = .ja then some .anfordernde else none)

/-- Beispiel (beide Seiten der Grenze): 30 Kilometer sind Pflicht (bei ungefährdetem Schutz), 31 nicht über Abs 2; die Gefährdung schaltet die Pflicht aus, offene Gefährdung lässt sie offen. -/
theorem pflicht_30_km_grenzen :
    pflichtUnentgeltlich 30 .nein = .ja ∧ pflichtUnentgeltlich 31 .nein = .nein ∧
    pflichtUnentgeltlich 30 .ja = .nein ∧ pflichtUnentgeltlich 30 .offen = .offen := by
  decide

/-- Beispiel (Kostenträger beidseitig, alle Ausgänge): Bis 30 Kilometer über Anforderung unentgeltlich, darüber auf Ersuchen bei größerer Ausdehnung die anfordernde Gemeinde; ohne Ersuchen oder bei offener Gefährdung sagt das Modell nichts. -/
theorem kostentraeger_beispiele :
    kostentraeger 30 true .nein .nein = some .unentgeltlich ∧ kostentraeger 30 false .nein .nein = none ∧ kostentraeger 31 true .ja .nein = some .anfordernde ∧
    kostentraeger 31 false .ja .nein = none ∧ kostentraeger 30 true .nein .offen = none := by
  decide

/-- Beispiel: Ein Ersuchen bei größerer Ausdehnung und ungefährdetem Schutz verpflichtet (`ja`); ohne Ersuchen nicht (`nein`); bei offener Ausdehnung `offen`. -/
theorem ersuchen_beispiele :
    pflichtAufErsuchen true .ja .nein = .ja ∧ pflichtAufErsuchen false .ja .nein = .nein ∧ pflichtAufErsuchen true .offen .nein = .offen := by
  decide

/-! ## § 37 Abs 5: Ersatz vom Verschuldenden -/

/-- § 37 Abs 5 Satz 1, 3 und 4: Kann die Gemeinde diesen Betrag verlangen? Satz 1 setzt voraus, dass jemand den Einsatz verschuldet hat (`verschuldet`, Wertung) und dass es um Kosten geht, die nach § 37 Abs 3, nach § 39 oder nach § 19 Abs 2 der
    Salzburger Feuerpolizeiordnung 1973 entstanden sind (`kostenNachSatz1`); für andere Kosten schweigt der Satz (`offen`). Satz 3 und 4: „zumindest der Tarif […] heranzuziehen“, für einen höheren Tarif „bedarf es eines Beschlusses“ der Gemeindevertretung.
    Genau der Tarif: `ja`. Mehr: nur mit Beschluss (**Lesart:** ein höherer Betrag ist ein höherer Tarif). Weniger: `offen` (ob die Gemeinde weniger verlangen darf, sagt der Satz nicht ausdrücklich). Beträge in Cent. -/
def tarifErsatz (verschuldet : Wertung) (kostenNachSatz1 : Bool) (verlangtCent tarifCent : Nat) (beschlussHoehererTarif : Bool) : Wertung :=
  if kostenNachSatz1 = false then .offen else
  Wertung.und verschuldet
    (if verlangtCent < tarifCent then .offen else .ofBool (decide (verlangtCent = tarifCent) || beschlussHoehererTarif))

/-- Unter dem Tarif antwortet das Modell bei bejahtem Verschulden immer `offen`. -/
theorem unter_tarif_offen (v t : Nat) (b : Bool) (h : v < t) : tarifErsatz .ja true v t b = .offen := by
  simp [tarifErsatz, h, Wertung.und]

example := unter_tarif_offen 9999 10000 false (by decide)

/-- Ohne Verschulden trägt § 37 Abs 5 Satz 1 für die genannten Kosten keinen Ersatz, gleich wie der Betrag zum Tarif steht. -/
theorem ohne_verschulden_nein (v t : Nat) (b : Bool) : tarifErsatz .nein true v t b = .nein := by
  unfold tarifErsatz
  simp only [Bool.true_eq_false, ite_false]
  split
  · rfl
  · cases (decide (v = t) || b) <;> rfl

example := ohne_verschulden_nein 10000 10000 false

/-- Beispiel (beide Seiten, Tarif 100 Euro): 99,99 Euro offen; genau 100 Euro ja; 100,01 Euro nur mit Beschluss; ohne Verschulden nein, bei offenem Verschulden offen; für andere Kosten offen. -/
theorem tarifErsatz_beispiele :
    tarifErsatz .ja true 9999 10000 true = .offen ∧ tarifErsatz .ja true 10000 10000 false = .ja ∧
    tarifErsatz .ja true 10001 10000 false = .nein ∧ tarifErsatz .ja true 10001 10000 true = .ja ∧
    tarifErsatz .nein true 10000 10000 false = .nein ∧ tarifErsatz .offen true 10000 10000 false = .offen ∧
    tarifErsatz .ja false 10000 10000 false = .offen := by
  decide

/-! ## § 39: Verdienstentgang -/

/-- Art der Feuerwehr (§ 39). -/
inductive Feuerwehrart where
  /-- Freiwillige Feuerwehr. -/
  | freiwillig
  /-- Pflichtfeuerwehr. -/
  | pflicht
  /-- Betriebsfeuerwehr. -/
  | betrieb
  /-- Berufsfeuerwehr. -/
  | beruf
  deriving DecidableEq, Repr

/-- § 39 Abs 1: Ersatz des Verdienstentgangs nach dieser Bestimmung. `some true`: „im Fall des Einsatzes“, „auf ihren Antrag“, Freiwillige und Pflichtfeuerwehr, Betriebsfeuerwehr außerhalb des Betriebes. `some false`: ohne Antrag oder Betriebsfeuerwehr im Betrieb („nur“). `none`: § 39 schweigt
    (Berufsfeuerwehr, kein Einsatz); daraus folgt nicht, dass es keinen Anspruch gibt. -/
def verdienstentgangAnspruch (art : Feuerwehrart) (einsatz ausserhalbBetrieb antrag : Bool) : Option Bool :=
  match art, einsatz, ausserhalbBetrieb with
  | .beruf, _, _ => none
  | _, false, _ => none
  | .betrieb, true, false => some false
  | _, true, _ => some antrag

/-- Beispiel (alle Ausgänge): Freiwillige mit Antrag im Einsatz haben den Anspruch, ohne Antrag nicht; Betriebsfeuerwehr nur außerhalb; zur Berufsfeuerwehr sagt das Modell nichts. -/
theorem verdienstentgang_beispiele :
    verdienstentgangAnspruch .freiwillig true false true = some true ∧ verdienstentgangAnspruch .freiwillig true false false = some false ∧
    verdienstentgangAnspruch .betrieb true false true = some false ∧ verdienstentgangAnspruch .betrieb true true true = some true ∧
    verdienstentgangAnspruch .beruf true true true = none ∧ verdienstentgangAnspruch .freiwillig false false true = none := by
  decide

/-! ## § 43: Strafrahmen -/

/-- § 43 Abs 1: Höchststrafe in Cent: 3 700 Euro. -/
def hoechststrafeCent : Nat := 370000

/-- Ausgewiesen (nur die Konstante): Der Rahmen ist 3 700 Euro; 3 700 Euro sind noch im Rahmen, 3 700,01 Euro nicht. -/
theorem strafrahmen_grenze : 3700 * 100 ≤ hoechststrafeCent ∧ ¬ (3700 * 100 + 1 ≤ hoechststrafeCent) := by
  decide

end AustrianLawLean.SbgFwG.Kosten
