import AustrianLawLean.SbgGSG.Bringungsrecht

/-!
# Salzburger Güter- und Seilwegegesetz 1970 (S.GSG): Bringungsanlagen, Betrieb, Duldungen, Beseitigung (§§ 3, 4, 6, 7, 9, 11, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Güter- und Seilwegegesetz 1970, Gesetzesnummer 10000188 (Stand der Texte: 30. Dezember 2026): § 3
(`LSB40016595`), § 4 (`LSB40016596`), § 6 (`LSB40016598`), § 7 (`LSB40016599`), § 11 (`LSB40016601`), § 12 (`LSB40016602`), alle ab
1. Dezember 2014; § 9 (`LSB12002209`), ab 2. April 1970.

## Geltungsbeginn

Für die Fassungen ab 1. Dezember 2014 gibt das Modell vor diesem Tag `offen` (`Bringungsrecht.abFassung`). § 9 steht seit dem
2. April 1970 unverändert im RIS; davor ist er `offen`.

## Zitate (wörtlich, RIS)

* **§ 3 Abs 3:** „Zur Erhaltung einer Bringungsanlage ist, soweit durch Parteienübereinkommen nichts anderes bestimmt ist, der Bringungsberechtigte (Bringungsgemeinschaft) verpflichtet.“
* **§ 3 Abs 5 Z 2:** „Personen, welche die in Z 1 angeführten Personen zu sich kommen lassen, soweit es sich hiebei nicht um Gäste von Gast- und Schankgewerbebetrieben handelt;“
* **§ 4 Abs 1:** „so hat der Eigentümer des zu belastenden Grundstückes Anspruch auf die Einlösung der für die Bringungsanlage erforderlichen Grundfläche“
* **§ 6 Abs 2:** „ohne Anspruch auf Entschädigung zu dulden, soweit auf Grund augenscheinlicher Geländeverhältnisse eine Gefährdung durch Rutschung, Begünstigung von Muren udgl nicht zu erwarten ist“
* **§ 7 Abs 1 Satz 1:** „dürfen erst in Betrieb genommen werden, wenn hiefür eine Bewilligung der Agrarbehörde vorliegt“
* **§ 7 Abs 2 Satz 1:** „Die Fertigstellung anderer Bringungsanlagen ist der Agrarbehörde vor ihrem Betrieb und ihrer Benützung schriftlich anzuzeigen.“
* **§ 9:** „verpflichtet, diese Anlage zu entfernen, es sei denn, die Anlage kann“
* **§ 12 Abs 4 (Einleitung):** „Eine Beseitigung der Bringungsanlage darf dann nicht angeordnet werden, wenn“

## Rechtsprechung

Zu den §§ 3 bis 12 wurde nicht gezielt gesucht; die allgemeinen Abfragen stehen in `AustrianLawLean.SbgGSG.Bringungsrecht`.

## Lesarten

* „soweit“ in § 6 Abs 2 begrenzt die Duldungspflicht: Ist eine Gefährdung zu erwarten, verpflichtet dieser Satz nicht.
* § 12 Abs 4 nennt drei Hindernisse mit „oder“; jedes genügt. Ist keines gegeben, sagt der Absatz nichts über die Anordnung (Abs 3: „kann“).
* Fallen § 12 Abs 4 lit b und lit c zusammen, sagt Abs 5 nicht, wer den Aufwand trägt: `offen`.

## Nicht modelliert

* § 3 Abs 1, 2, 2a und 4 (Begriff, Bau- und Betriebsvorschriften, Vorschreibungen der Behörde, allgemeiner Verkehr): Wertungen und Verordnung.
* § 4 Abs 2 bis 4 (Enteignung auf Antrag, Restflächen, Verfahren), § 5 (Entschädigung nach dem EisbEG): Ermessen und Bemessung.
* § 6 Abs 1 (Duldung der Verwendung anfallender Baustoffe und der Ableitung von Oberflächenwässern durch die Eigentümer der in Anspruch
  genommenen Grundstücke) und Abs 3 (vorübergehende Inanspruchnahme gegen Entschädigung).
* § 8 (Recht des Eigentümers des belasteten Grundstückes, die Bringungsanlage gegen Leistung eines Beitrages mitzubenützen, und Anspruch
  des Eigentümers einer benützten Anlage auf einen Beitrag): eigene Rechte mit Wertungen, nicht modelliert.
* § 12 Abs 1 Satz 1 (Pflicht zur Abänderung bei geänderten Verhältnissen auf Antrag).
* § 10 (Felddienstbarkeiten): „können“, Ermessen.
* § 11 Abs 1 und 2 (Aufsicht, Zutritt, Auskunft), Abs 3 Satz 1 (angemessene Frist zur Behebung).
* § 12 Abs 2 (Übereinkommen mit Genehmigung, wie § 2 Abs 8), Abs 3 („kann“), Abs 6 (Zuständigkeit).

-/

-- Modultabelle: § 3 Abs 3 und 5, § 4 Abs 1, § 6 Abs 2, § 7, § 9, § 11 Abs 3, § 12 S.GSG (Betrieb, Duldung, Beseitigung) | `befoerderungUnentgeltlich`, `betriebHindertNicht`, `beseitigungVerboten`, `erhaltungstraeger`

namespace AustrianLawLean.SbgGSG.Anlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.SbgGSG.Bringungsrecht (abFassung)

/-! ## § 3: Erhaltung und unentgeltliche Beförderung -/

/-- Wer eine Bringungsanlage zu erhalten hat. -/
inductive Erhalter where
  /-- Der Bringungsberechtigte oder die Bringungsgemeinschaft (§ 3 Abs 3). -/
  | bringungsberechtigter
  /-- Wer nach dem Parteienübereinkommen verpflichtet ist. -/
  | nachUebereinkommen
  /-- Offen (Fassung oder Inhalt des Übereinkommens). -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Erhaltungspflicht; ein Parteienübereinkommen geht vor. `uebereinkommenAnders`: Das Übereinkommen bestimmt etwas anderes. -/
def erhalter (stichtag : Datum) (uebereinkommenAnders : Wertung) : Erhalter :=
  match abFassung stichtag uebereinkommenAnders with
  | .ja => .nachUebereinkommen
  | .nein => .bringungsberechtigter
  | .offen => .offen

theorem beispiel_erhalter :
    erhalter ⟨2026, 6, 1⟩ .nein = .bringungsberechtigter ∧ erhalter ⟨2026, 6, 1⟩ .ja = .nachUebereinkommen ∧
    erhalter ⟨2026, 6, 1⟩ .offen = .offen := by
  decide

/-- § 3 Abs 5 (vorausgesetzt ist ein Seilweg mit Personenbeförderung): die Gruppen, deren unentgeltliche Beförderung auf Seilwegen mit Personenbeförderung zulässig ist. Z 1: Eigentümer, Pächter,
    Fruchtnießer der begünstigten Grundstücke, sonstige Nutzungsberechtigte und deren Hausangehörige und Arbeitskräfte (`berechtigt`);
    Z 2: wer von einer Person der Z 1 eingeladen ist, außer als Gast eines Gast- oder Schankgewerbebetriebs; Z 3: wessen Beförderung im
    öffentlichen Interesse geboten erscheint. `ja` heißt: die unentgeltliche Beförderung ist nach diesem Absatz zulässig. `nein` heißt nur,
    dass keine der drei Gruppen erfasst ist (ob eine entgeltliche Beförderung zulässig ist, sagt der Absatz nicht). -/
def befoerderungUnentgeltlich (stichtag : Datum) (berechtigt eingeladen gastBetrieb oeffentlichesInteresse : Wertung) : Wertung :=
  abFassung stichtag (oder berechtigt (oder (und eingeladen (nicht gastBetrieb)) oeffentlichesInteresse))

/-- Ein Wirtshausgast, den der Grundeigentümer zu sich kommen lässt, fällt nicht unter Z 2; ein privater Besuch schon. -/
theorem beispiel_befoerderung :
    befoerderungUnentgeltlich ⟨2026, 6, 1⟩ .nein .ja .nein .nein = .ja ∧
    befoerderungUnentgeltlich ⟨2026, 6, 1⟩ .nein .ja .ja .nein = .nein ∧
    befoerderungUnentgeltlich ⟨2026, 6, 1⟩ .ja .nein .ja .nein = .ja ∧
    befoerderungUnentgeltlich ⟨2026, 6, 1⟩ .nein .nein .nein .ja = .ja := by
  decide

/-! ## § 4 Abs 1: Anspruch auf Einlösung -/

/-- § 4 Abs 1: Der Eigentümer des zu belastenden Grundstücks hat Anspruch auf Einlösung der erforderlichen Grundfläche, wenn das Recht die
    Errichtung einer Bringungsanlage umfasst (§ 1 Abs 2 Z 1); Satz 2 dehnt das auf Grundflächen für dauerhafte Sicherungsmaßnahmen aus.
    **Lesart:** Der Anspruch nach Satz 2 hängt nicht davon ab, dass das Recht auch die Errichtung umfasst. -/
def einloesungsanspruch (stichtag : Datum) (umfasstErrichtung dauerhafteSicherung : Wertung) : Wertung :=
  abFassung stichtag (oder umfasstErrichtung dauerhafteSicherung)

theorem beispiel_einloesung :
    einloesungsanspruch ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ einloesungsanspruch ⟨2026, 6, 1⟩ .nein .ja = .ja ∧
    einloesungsanspruch ⟨2026, 6, 1⟩ .nein .nein = .nein ∧ einloesungsanspruch ⟨2014, 1, 1⟩ .ja .ja = .offen := by
  decide

/-! ## § 6 Abs 2: Wasser und Schnee vom Weg -/

/-- § 6 Abs 2, erster Gegenstand: Eigentümer, Besitzer und Nutzungsberechtigte der an eine Bringungsanlage angrenzenden Grundstücke
    (`angrenzend`) haben den Abfluss des Wassers vom Weg ohne Entschädigung zu dulden, soweit keine Gefährdung durch Rutschung, Muren und
    dergleichen zu erwarten ist. `nein` heißt nur: Dieser Satz verpflichtet nicht. -/
def duldungWasser (stichtag : Datum) (angrenzend gefahrZuErwarten : Wertung) : Wertung :=
  abFassung stichtag (und angrenzend (nicht gefahrZuErwarten))

/-- § 6 Abs 2, zweiter Gegenstand: ebenso die notwendige (`notwendig`) Ablagerung des Räumschnees samt Streusplitt. -/
def duldungSchnee (stichtag : Datum) (angrenzend notwendig gefahrZuErwarten : Wertung) : Wertung :=
  abFassung stichtag (und angrenzend (und notwendig (nicht gefahrZuErwarten)))

theorem beispiel_duldung :
    duldungWasser ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ duldungWasser ⟨2026, 6, 1⟩ .ja .ja = .nein ∧
    duldungSchnee ⟨2026, 6, 1⟩ .ja .ja .nein = .ja ∧ duldungSchnee ⟨2026, 6, 1⟩ .ja .ja .ja = .nein ∧
    duldungSchnee ⟨2026, 6, 1⟩ .nein .ja .nein = .nein ∧ duldungSchnee ⟨2026, 6, 1⟩ .ja .nein .nein = .nein ∧
    duldungSchnee ⟨2026, 6, 1⟩ .ja .ja .offen = .offen := by
  decide

/-! ## § 7: Inbetriebnahme und Anzeige -/

/-- § 7 Abs 1 und 2: Ein Seilweg mit Personenbeförderung darf erst mit Bewilligung in Betrieb genommen werden; jede andere Bringungsanlage
    ist vor Betrieb und Benützung schriftlich anzuzeigen. `ja` heißt nur: Diese Sätze stehen nicht entgegen (eine Untersagung nach Abs 2
    Satz 3 oder § 11 Abs 3 ist eigens zu prüfen). `seilwegMitPersonen`: Seilweg mit Personenbeförderung. -/
def betriebHindertNicht (stichtag : Datum) (seilwegMitPersonen bewilligt angezeigt untersagt : Wertung) : Wertung :=
  abFassung stichtag (und (nicht untersagt) (oder (und seilwegMitPersonen bewilligt) (und (nicht seilwegMitPersonen) angezeigt)))

/-- Die Anzeige ersetzt bei einem Seilweg mit Personenbeförderung die Bewilligung nicht, und bei anderen Anlagen ist eine Bewilligung der
    Agrarbehörde nach § 7 nicht nötig, wohl aber die Anzeige. -/
theorem sbggsg_beispiel_betrieb :
    betriebHindertNicht ⟨2026, 6, 1⟩ .ja .nein .ja .nein = .nein ∧
    betriebHindertNicht ⟨2026, 6, 1⟩ .ja .ja .nein .nein = .ja ∧
    betriebHindertNicht ⟨2026, 6, 1⟩ .nein .nein .ja .nein = .ja ∧
    betriebHindertNicht ⟨2026, 6, 1⟩ .nein .nein .nein .nein = .nein ∧
    betriebHindertNicht ⟨2026, 6, 1⟩ .nein .nein .ja .ja = .nein := by
  decide

/-! ## § 9 und § 11 Abs 3: rechtswidrige Errichtung und Gefahr -/

/-- § 9: Wurde eine Bringungsanlage entgegen dem Gesetz errichtet, hat der Verantwortliche sie zu entfernen, es sei denn, sie kann (allenfalls
    nach Behebung von Mängeln in einer angemessenen Frist) nach dem Gesetz benützt werden. `stichtag`: Tag der Beurteilung. -/
def entfernungspflicht (stichtag : Datum) (gesetzwidrigErrichtet benuetzbarNachBehebung : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨1970, 4, 2⟩ then .offen
  else und gesetzwidrigErrichtet (nicht benuetzbarNachBehebung)

theorem beispiel_entfernung :
    entfernungspflicht ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ entfernungspflicht ⟨2026, 6, 1⟩ .ja .ja = .nein ∧
    entfernungspflicht ⟨2026, 6, 1⟩ .nein .offen = .nein ∧ entfernungspflicht ⟨1970, 4, 1⟩ .ja .nein = .offen := by
  decide

/-- § 11 Abs 3 Satz 2: Sind die Mängel so, dass eine Gefährdung von Personen oder Sachwerten unmittelbar zu erwarten ist, hat die
    Agrarbehörde die nötigen Sicherungsmaßnahmen bis zur Sperre zu verfügen. -/
def sicherungsPflicht (stichtag : Datum) (maengel unmittelbareGefahr : Wertung) : Wertung :=
  abFassung stichtag (und maengel unmittelbareGefahr)

theorem beispiel_sicherung :
    sicherungsPflicht ⟨2026, 6, 1⟩ .ja .ja = .ja ∧ sicherungsPflicht ⟨2026, 6, 1⟩ .ja .nein = .nein := by
  decide

/-! ## § 12: Abänderung, Aufhebung, Beseitigung -/

/-- § 12 Abs 1 Satz 2 und 3: Ist der Bedarf dauernd weggefallen, hat die Agrarbehörde das Recht auf Antrag aufzuheben. Antragsberechtigt sind
    der Bringungsberechtigte (bei einer Bringungsgemeinschaft diese) und der Eigentümer des belasteten Grundstücks. -/
def aufhebungPflicht (stichtag : Datum) (bedarfDauerndWeg antrag : Wertung) : Wertung :=
  abFassung stichtag (und bedarfDauerndWeg antrag)

/-- § 12 Abs 4: Die Beseitigung der Anlage darf nicht angeordnet werden, wenn lit a (unwirtschaftliche Kosten), lit b (zur Abwehr von
    Gefahren nötig) oder lit c (öffentliche Interessen am Fortbestand) zutrifft. `ja` = Anordnung verboten; `nein` = keines der drei
    Hindernisse (die Anordnung bleibt nach Abs 3 im Ermessen der Behörde). -/
def beseitigungVerboten (stichtag : Datum) (unwirtschaftlich gefahrenabwehr interesseAmFortbestand : Wertung) : Wertung :=
  abFassung stichtag (oder unwirtschaftlich (oder gefahrenabwehr interesseAmFortbestand))

/-- Jedes der drei Hindernisse allein genügt. -/
theorem jedes_hindernis_genuegt (stichtag : Datum) (h : Bringungsrecht.inFassung stichtag = .ja) (a b c : Wertung)
    (hj : a = .ja ∨ b = .ja ∨ c = .ja) : beseitigungVerboten stichtag a b c = .ja := by
  unfold beseitigungVerboten abFassung
  rw [h]
  rcases hj with rfl | rfl | rfl
  · cases b <;> cases c <;> rfl
  · cases a <;> cases c <;> rfl
  · cases a <;> cases b <;> rfl

theorem beispiel_beseitigung :
    beseitigungVerboten ⟨2026, 6, 1⟩ .nein .nein .nein = .nein ∧ beseitigungVerboten ⟨2026, 6, 1⟩ .nein .ja .nein = .ja ∧
    beseitigungVerboten ⟨2026, 6, 1⟩ .offen .nein .nein = .offen := by
  decide

/-- Wer nach § 12 Abs 5 den Erhaltungsaufwand einer Anlage trägt, die wegen Abs 4 bestehen bleibt. -/
inductive Traeger where
  /-- lit b: der bisher Berechtigte, soweit zumutbar; darüber hinaus die Gemeinde. -/
  | bisherBerechtigterUndGemeinde
  /-- lit c: der Rechtsträger, der das öffentliche Interesse geltend gemacht hat. -/
  | interessentraeger
  /-- Abs 5 regelt den Fall nicht (etwa nur lit a). -/
  | nichtGeregelt
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 5: Erhaltungsaufwand in den Fällen des Abs 4 lit b und lit c. -/
def erhaltungstraeger (stichtag : Datum) (litB litC : Wertung) : Traeger :=
  match Bringungsrecht.inFassung stichtag, litB, litC with
  | .ja, .ja, .nein => .bisherBerechtigterUndGemeinde
  | .ja, .nein, .ja => .interessentraeger
  | .ja, .nein, .nein => .nichtGeregelt
  | _, _, _ => .offen

theorem beispiel_erhaltungstraeger :
    erhaltungstraeger ⟨2026, 6, 1⟩ .ja .nein = .bisherBerechtigterUndGemeinde ∧
    erhaltungstraeger ⟨2026, 6, 1⟩ .nein .ja = .interessentraeger ∧
    erhaltungstraeger ⟨2026, 6, 1⟩ .nein .nein = .nichtGeregelt ∧
    erhaltungstraeger ⟨2026, 6, 1⟩ .ja .ja = .offen ∧
    erhaltungstraeger ⟨2014, 11, 30⟩ .ja .nein = .offen := by
  decide

/-- § 12 Abs 7: Wird bei der Abänderung oder Aufhebung eines Bringungsrechts (`abgeaendertOderAufgehoben`) kein Antrag nach Abs 3 gestellt,
    hat der Eigentümer des Grundstücks mit der Anlage alle Vorkehrungen gegen Gefährdungen zu treffen. `nein` heißt nur: Aus Abs 7 folgt
    keine Pflicht. -/
def sicherungspflichtEigentuemer (stichtag : Datum) (abgeaendertOderAufgehoben antragNachAbs3 : Wertung) : Wertung :=
  abFassung stichtag (und abgeaendertOderAufgehoben (nicht antragNachAbs3))

/-- § 12 Abs 8: Eingelöste oder enteignete Grundstücke sind auf Antrag des Eigentümers zur Zeit der Begründung oder seines Rechtsnachfolgers
    gegen Entschädigung zurückzuübertragen, soweit keine öffentlichen Interessen entgegenstehen. Ob das eine Abänderung oder Aufhebung des
    Rechts voraussetzt, sagt der Absatz nicht (er steht in § 12 „Abänderung und Aufhebung“): Ohne sie ist das Ergebnis `offen`. -/
def rueckuebertragungPflicht (stichtag : Datum) (eingeloestOderEnteignet antragBerechtigter interessenEntgegen rechtBeendet : Wertung) : Wertung :=
  abFassung stichtag
    (match und eingeloestOderEnteignet (und antragBerechtigter (nicht interessenEntgegen)), rechtBeendet with
     | .ja, .ja => .ja
     | .ja, _ => .offen
     | x, _ => x)

theorem beispiel_aufhebung_und_rueckgabe :
    aufhebungPflicht ⟨2026, 6, 1⟩ .ja .ja = .ja ∧ aufhebungPflicht ⟨2026, 6, 1⟩ .ja .nein = .nein ∧
    sicherungspflichtEigentuemer ⟨2026, 6, 1⟩ .ja .nein = .ja ∧ sicherungspflichtEigentuemer ⟨2026, 6, 1⟩ .ja .ja = .nein ∧
    sicherungspflichtEigentuemer ⟨2026, 6, 1⟩ .nein .nein = .nein ∧
    rueckuebertragungPflicht ⟨2026, 6, 1⟩ .ja .ja .nein .ja = .ja ∧ rueckuebertragungPflicht ⟨2026, 6, 1⟩ .ja .ja .ja .ja = .nein ∧
    rueckuebertragungPflicht ⟨2026, 6, 1⟩ .nein .ja .nein .ja = .nein ∧ rueckuebertragungPflicht ⟨2026, 6, 1⟩ .ja .ja .nein .nein = .offen := by
  decide

end AustrianLawLean.SbgGSG.Anlagen
