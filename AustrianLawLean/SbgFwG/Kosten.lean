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

Abgefragt am 13. Dezember 2026: `ris.py judikatur "FwG 2018 §37" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehr Kostenersatz Einsatz" --gericht Justiz` (0 Treffer). Zu §§ 34, 37, 39 oder 43 wurde kein Rechtssatz gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Dreißig Kilometer unentgeltlich (`pflicht_30_km_grenzen`):** Im Land Salzburg ist die Hilfe über Anforderung bis 30 Kilometer von der Gemeindegrenze unentgeltlich; darüber nur auf Ersuchen bei größerer Ausdehnung oder
  Gefährlichkeit, gegen Ersatz der Kosten durch die anfordernde Gemeinde (`kostentraeger_grenze`). Im Vergleich: Tirol zieht die Grundgrenze bei 20 Kilometern und lässt die Landesregierung bis 30 vergrößern
  (`TirLFG.Kosten.reichweiteKm`); Burgenland, Wien: siehe die Fälle der Familie.
* **Der Tarif ist die Untergrenze des Ersatzes (`ersatz_zulaessig_grenzen`, `unter_tarif_nie`):** Von dem, der den Einsatz verschuldet hat, kann der Ersatz der Kosten zumindest nach dem Tarif verlangt werden (die Gemeinde oder Feuerwehr fordert); ein höherer Satz setzt einen
  Beschluss der Gemeindevertretung voraus. Das ist eine **Lesart** von „zumindest“ als Untergrenze des zulässigen Ersatzes.
* **Verdienstentgang (`verdienstentgang_beispiele`):** Anspruch auf Antrag für Freiwillige und Pflichtfeuerwehr im Fall des Einsatzes, für die Betriebsfeuerwehr nur außerhalb des Betriebes. Anders als in Tirol (Brand und
  Katastrophe) nennt Salzburg nur „den Fall des Einsatzes“.

## Nicht modelliert

* § 34 Abs 1, Abs 2 Satz 2 und Abs 4 (Einsatzgebiet, Auslandseinsätze, Hilfe außerhalb des Landes), § 35 (Einsatzleitung), § 36 (Kosten des Feuerwehrwesens), § 37 Abs 1 bis 4, 6 und 7 (Beiträge, freie Vereinbarung, Tarifordnung),
  § 38, § 39 Abs 2, § 43 Abs 2 (Verfall).
* Die Höhe des Tarifs und des Verdienstentgangs; was „verschuldet“, „größere Ausdehnung“ und Gefährdung des Schutzes der eigenen Gemeinde bedeuten (Wertungen); welche Verletzungen im Einzelnen strafbar sind.

Keine Rechtsauskunft. Siehe README.
-/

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

/-- § 34 Abs 2 und 3: Kostenträger nach der Entfernung. -/
def kostentraeger (entfernungKm : Nat) : Kostentraeger := if entfernungKm ≤ 30 then .unentgeltlich else .anfordernde

/-- Beispiel (beide Seiten der Grenze): 30 Kilometer sind Pflicht (bei ungefährdetem Schutz), 31 nicht über Abs 2; die Gefährdung schaltet die Pflicht aus, offene Gefährdung lässt sie offen. -/
theorem pflicht_30_km_grenzen :
    pflichtUnentgeltlich 30 .nein = .ja ∧ pflichtUnentgeltlich 31 .nein = .nein ∧
    pflichtUnentgeltlich 30 .ja = .nein ∧ pflichtUnentgeltlich 30 .offen = .offen := by
  decide

/-- Beispiel (Kostenträger beidseitig): Bis 30 Kilometer unentgeltlich, ab 31 trägt die anfordernde Gemeinde. -/
theorem kostentraeger_grenze : kostentraeger 30 = .unentgeltlich ∧ kostentraeger 31 = .anfordernde := by decide

/-- Befund: Für jede Entfernung über 30 Kilometer ist die Hilfe nicht unentgeltlich im Sinn des Abs 2, sondern gegen Kostenersatz. -/
theorem ueber_30_gegen_ersatz (km : Nat) (h : 30 < km) : kostentraeger km = .anfordernde := by
  unfold kostentraeger
  simp [Nat.not_le.mpr h]

/-- Beispiel: Ein Ersuchen bei größerer Ausdehnung und ungefährdetem Schutz verpflichtet (`ja`); ohne Ersuchen nicht (`nein`); bei offener Ausdehnung `offen`. -/
theorem ersuchen_beispiele :
    pflichtAufErsuchen true .ja .nein = .ja ∧ pflichtAufErsuchen false .ja .nein = .nein ∧ pflichtAufErsuchen true .offen .nein = .offen := by
  decide

/-! ## § 37 Abs 5: Ersatz vom Verschuldenden -/

/-- § 37 Abs 5 Satz 3 und 4: Ist die Forderung des Kostenersatzes zulässig? „zumindest der Tarif“ (Untergrenze) und für einen höheren Tarif „bedarf es eines Beschlusses“ der Gemeindevertretung. **Lesart:**
    Eine Forderung unter dem Tarif ist nicht vorgesehen; eine Forderung über dem Tarif braucht den Beschluss. Beträge in Cent. -/
def ersatzZulaessig (verlangtCent tarifCent : Nat) (beschlussHoehererTarif : Bool) : Bool :=
  decide (tarifCent ≤ verlangtCent) && (decide (verlangtCent = tarifCent) || beschlussHoehererTarif)

/-- Befund: Unter dem Tarif ist die Forderung nie zulässig (für jeden Beschluss). -/
theorem unter_tarif_nie (v t : Nat) (b : Bool) (h : v < t) : ersatzZulaessig v t b = false := by
  unfold ersatzZulaessig
  simp [Nat.not_le.mpr h]

/-- Beispiel (beide Seiten, Tarif 100 Euro): 99,99 Euro nie; genau 100 Euro immer; 100,01 Euro nur mit Beschluss. -/
theorem ersatz_zulaessig_grenzen :
    ersatzZulaessig 9999 10000 true = false ∧ ersatzZulaessig 10000 10000 false = true ∧
    ersatzZulaessig 10001 10000 false = false ∧ ersatzZulaessig 10001 10000 true = true := by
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

/-- § 39 Abs 1: Gewährt die Bestimmung dem Mitglied den Anspruch auf Ersatz des Verdienstentgangs? „Im Fall des Einsatzes“, „auf ihren Antrag“; Betriebsfeuerwehr nur außerhalb des Betriebes; die Berufsfeuerwehr nennt § 39 nicht. -/
def verdienstentgangAnspruch (art : Feuerwehrart) (einsatz ausserhalbBetrieb antrag : Bool) : Bool :=
  einsatz && antrag &&
    (match art with
     | .freiwillig => true
     | .pflicht => true
     | .betrieb => ausserhalbBetrieb
     | .beruf => false)

/-- Beispiel (alle Ausgänge): Freiwillige mit Antrag im Einsatz haben den Anspruch, ohne Antrag nicht; Betriebsfeuerwehr nur außerhalb; Berufsfeuerwehr nie. -/
theorem verdienstentgang_beispiele :
    verdienstentgangAnspruch .freiwillig true false true = true ∧ verdienstentgangAnspruch .freiwillig true false false = false ∧
    verdienstentgangAnspruch .betrieb true false true = false ∧ verdienstentgangAnspruch .betrieb true true true = true ∧
    verdienstentgangAnspruch .beruf true true true = false := by
  decide

/-! ## § 43: Strafrahmen -/

/-- § 43 Abs 1: Höchststrafe in Cent: 3 700 Euro. -/
def hoechststrafeCent : Nat := 370000

/-- Beispiel: Der Rahmen ist 3 700 Euro; 3 700 Euro sind noch im Rahmen, 3 700,01 Euro nicht. -/
theorem strafrahmen_grenze : (3700 * 100 ≤ hoechststrafeCent) = True ∧ (3700 * 100 + 1 ≤ hoechststrafeCent) = False := by
  simp [hoechststrafeCent]

end AustrianLawLean.SbgFwG.Kosten
