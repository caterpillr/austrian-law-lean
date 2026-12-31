import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Dokumenten-Weiterverwendungsgesetz: Antrag, Bearbeitungsfrist, Verbesserung, Rechtsschutzfrist

Keine Rechtsauskunft. Siehe README.

Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000057; CC BY 4.0, Wortlaut der geltenden Fassung am 30. Dezember 2026):

* § 9 Abs 3 (`LST40028898`): „Dem Antragsteller ist dazu eine Frist zu setzen, die zwei Wochen nicht übersteigen darf. Wenn der Antrag nicht fristgerecht verbessert wird, dann gilt er als nicht eingebracht.“
* § 10 Abs 1 (`LST40028899`): „Die öffentliche Stelle muss über den Antrag ohne unnötigen Aufschub, spätestens aber innerhalb von vier Wochen entscheiden, sofern nicht in den geltenden Zugangsregelungen besondere Fristen festgelegt sind. Die Frist beginnt an dem Tag, an dem der Antrag oder im Falle eines Verbesserungsauftrags (§ 9 Abs. 3) seine fristgerechte Verbesserung bei der öffentlichen Stelle einlangt.“
* § 12 Abs 2 (`LST40011193`): „Der Antrag gemäß Abs. 1 ist – außer im Fall der Säumnis – binnen zwei Wochen nach Zugang der ablehnenden Mitteilung oder des endgültigen Vertragsangebots einzubringen. Auf das Verfahren ist das Allgemeine Verwaltungsverfahrensgesetz 1991 mit der Abweichung anzuwenden, dass der Bescheid spätestens acht Wochen nach Einlangen des Antrags zu erlassen ist.“

Fassung: § 9 (`LST40028898`), § 10 (`LST40028899`), § 12 (`LST40011193`).

## Geltungsbeginn

Vorausgesetzt ist, dass das Dokument unter das Gesetz fällt (§§ 1 und 2); die Ausnahmen prüft das Modell nicht.

Modelliert ist § 10 in der Fassung ab 29. Jänner 2022 (§ 18 Abs 3 Stmk.: LGBl. Nr. 12/2022), ebenso § 9 Abs 3; § 12 Abs 2 in der Fassung seit 1. Jänner 2014 (§ 18 Abs 1: LGBl. Nr. 87/2013; ob Abs 2 seit 2007 gleich lautet, ist nicht geprüft). Gelesen: §§ 16 und 16a (Übergangsbestimmungen), § 17 (Inkrafttreten 14. Juni 2007), § 18 (Inkrafttreten der Novellen). Anträge, die vor dem 29. Jänner 2022 einlangen, beantwortet `bearbeitungsfristAb` mit `none`: Die ältere Fassung (bis 28. Jänner 2022) ist nicht geprüft. Die COVID-19-Hemmung 2020 ist hier nicht angewendet, weil sie nur solche früheren Anträge beträfe.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Volltext beim Vwgh ‚Dokumentenweiterverwendungsgesetz‘, beim Lvwg
‚Weiterverwendung von Dokumenten Steiermark‘): keine Entscheidung zu diesem Gesetz gefunden (ein Treffer betrifft nach seinen Normen das
Abfallwirtschaftsgesetz). Keine Rechtssätze eingebunden.

## Spannungen

Keine.

## Befunde

* Die vier Wochen des § 10 Abs 1 sind eine Frist nach Wochen. § 10 nennt keine Regel für ein Ende auf einem Samstag, Sonntag oder Feiertag. Für eine Verschiebung sprechen als Lesarten § 33 Abs 2 AVG und Art 5 EuFrÜb (Verlängerung von Fristen, vor deren Ablauf zu handeln ist). Fällt der rechnerische Tag auf einen solchen Tag, ist das Ende deshalb `offen` zwischen ihm und dem nächsten Werktag (Kalender 2026/2027).
* Bei der Antragsfrist des § 12 Abs 2 lässt das Modell auch den Postlauf offen: Kommt der Antrag nach dem Ende an, wurde er aber vorher zur Post gegeben, hängt es davon ab, ob § 33 Abs 3 AVG gilt.
* § 12 Abs 2 verweist für das Verfahren ausdrücklich auf das AVG. Ob § 33 Abs 2 AVG auch die Entscheidungsfrist der Behörde (acht Wochen) verschiebt, ist nicht belegt; an einem freien Tag bleibt das Ende `offen`.

## Annahmen

* Der Tag des Einlangens (§ 10 Abs 1) wird nicht mitgerechnet; die Frist endet am gleichen Wochentag, vier Wochen später (Lesart nach § 32 AVG und Art 3 EuFrÜb; das Gesetz sagt es nicht ausdrücklich).
* Postlauf: Ob § 33 Abs 3 AVG für die Verbesserung (§ 9 Abs 3) und den Antrag nach § 12 Abs 2 gilt, sagt das Gesetz nicht ausdrücklich. Rechtzeitig aufgegeben, aber verspätet eingelangt ist deshalb `offen` (`eingabeRechtzeitig`).
* Eine besondere Frist der geltenden Zugangsregelungen (§ 10 Abs 1 Satz 1) ist eine Eingabe (`vorrang`), keine Rechtsfolge dieses Gesetzes.
* Der Kalender ist der Kalender 2026/2027 (`AVG.Fristen.kalender2026`); für andere Jahre muss der Aufrufer einen eigenen Kalender angeben, sonst fehlen die Feiertage (Samstag und Sonntag erkennt das Modell immer).

## Nicht modelliert

* § 10 Abs 2 (Verlängerung um weitere vier Wochen bei umfangreichem oder komplexem Antrag, Anzeige „innerhalb von drei Wochen nach Einlangen“): nicht gerechnet. Der Tag der Anzeige verschiebt sich bei Wochenende oder Feiertag nicht geklärt, und das Gesetz sagt nicht, ob die Verlängerung zwingend ist („kann“). Ein Ergebnis ohne diese Rechnung ist deshalb nur die Frist ohne Verlängerung; „offen“ ist die richtige Antwort, wenn eine Verlängerung in Betracht kommt.
* § 10 Abs 2 Satz 2 (Begründung der Verlängerung): Pflicht ohne Frist.
* § 1 Abs 2 und § 2 (Ausnahmen vom Geltungsbereich).
* § 9 Abs 1 und 2 (Form und Inhalt des Antrags): Pflicht ohne Frist und ohne Rechtsfolge außer dem Verbesserungsauftrag des Abs 3.
* § 12 Abs 1 und 7 (Bescheid auf Antrag, Zuständigkeit nach Abs 3, Partei, Beschwerde, Revision): Zuständigkeit und Verfahrensrecht ohne Zahl.
* Ältere Fassungen vor den genannten Tagen: siehe „Geltungsbeginn“.

Keine Rechtsauskunft. Siehe README.

## Stellen

@nicht-modelliert 20000057/p9/abs1: Antragsrecht und Einbringungsstelle; ohne Frist.
@nicht-modelliert 20000057/p9/abs2: Inhalt des Antrags; Formvorschrift.
@nicht-modelliert 20000057/p9/abs3/satz1: Pflicht der Stelle, die Verbesserung zu verlangen; Frist ist in Satz 2 gerechnet.
@key 20000057/p9/abs3/satz2-3
@nicht-modelliert 20000057/p9/abs3/satz4: Fassungsanmerkung des RIS, kein Normtext.
@key 20000057/p10/abs1
@nicht-modelliert 20000057/p10/abs2: Verlängerung um vier Wochen; nicht gerechnet, siehe „Nicht modelliert“.
@nicht-modelliert 20000057/p12/abs1: Antrag auf Bescheid; Zulässigkeit, ohne Zahl.
@key 20000057/p12/abs2
@nicht-modelliert 20000057/p12/abs3: Zuständigkeit der Behörden.
@nicht-modelliert 20000057/p12/abs4-6: Entfallen.
@nicht-modelliert 20000057/p12/abs7: Parteistellung und Rechtsmittel der öffentlichen Stelle; ohne Zahl.

-/

namespace AustrianLawLean.StmkDWG

open AustrianLawLean.AVG.Fristen (Tag tagNr maxVerschiebung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

-- Modultabelle: §§ 9 Abs 3, 10 Abs 1, 12 Abs 2 Stmk. Dokumenten-Weiterverwendungsgesetz | `bearbeitungsfrist`, `verbesserungsfristZulaessig`, `rechtsschutzantragRechtzeitig`

/-- Das rechnerische Ende einer Frist von `n` Wochen ab dem Tag `beginn` (der Tag selbst zählt nicht mit, § 32 AVG; Lesart): derselbe Wochentag `n` Wochen später. -/
def wochenRechnerisch (beginn : Tag) (n : Nat) : Tag := beginn + 7 * n

/-- Das Ende einer Wochenfrist im Kalender `k`: ist das rechnerische Ende frei, verschiebt es die Regel des § 33 Abs 2 AVG. Das Gesetz sagt für § 10 nicht, ob die Verschiebung gilt; deshalb ist das Ende zwischen beiden Tagen `offen`, wenn sie verschieden sind (`Ende.aus`). -/
def wochenEnde (k : AustrianLawLean.AVG.Fristen.Kalender) (beginn : Tag) (n : Nat) : Ende :=
  Ende.aus (wochenRechnerisch beginn n)
    (AustrianLawLean.AVG.Fristen.verschiebe k maxVerschiebung (wochenRechnerisch beginn n))

/-- § 10 Abs 1 Satz 1 und 2 (ohne die Verlängerung nach § 10 Abs 2): die Bearbeitungsfrist von vier Wochen ab Einlangen; eine besondere Frist der Zugangsregelungen (`vorrang`) geht vor. -/
def bearbeitungsfrist (k : AustrianLawLean.AVG.Fristen.Kalender) (einlangen : Tag) (vorrang : Option Ende) : Ende :=
  match vorrang with
  | some e => e
  | none => wochenEnde k einlangen 4

/-- § 9 Abs 3 Satz 2: Die Frist für die Verbesserung eines mangelhaften Antrags darf zwei Wochen nicht übersteigen. `tage` ist die gesetzte Frist
    in Tagen ab dem Zugang des Verbesserungsauftrags. -/
def verbesserungsfristZulaessig (tage : Nat) : Bool := decide (tage ≤ 14)

/-- Rechtzeitigkeit einer Eingabe: Langt sie bis zum Ende ein, `ja`. War sie auch bei der Aufgabe zur Post schon zu spät, `nein`.
    Dazwischen `offen`: ob der Postlauf nicht zählt (§ 33 Abs 3 AVG), sagt das Gesetz nicht ausdrücklich. -/
def eingabeRechtzeitig (frist : Ende) (postaufgabe einlangen : Tag) : Wertung :=
  match frist.rechtzeitig einlangen with
  | .ja => .ja
  | _ => match frist.rechtzeitig postaufgabe with
    | .nein => .nein
    | _ => .offen

/-- § 9 Abs 3 Satz 3: Wird der Antrag nicht fristgerecht verbessert, gilt er als nicht eingebracht. Der Postlauf bleibt offen
    (`eingabeRechtzeitig`). -/
def verbesserungFristgerecht (frist : Ende) (postaufgabe einlangen : Tag) : Wertung := eingabeRechtzeitig frist postaufgabe einlangen

/-- § 12 Abs 2 Satz 1: Der Antrag auf Bescheid ist (außer im Fall der Säumnis) binnen zwei Wochen nach Zugang der ablehnenden
Mitteilung oder des endgültigen Vertragsangebots einzubringen (`zugang`).

@key 20000057/p12/abs2/satz1 -/
def rechtsschutzantragFrist (k : AustrianLawLean.AVG.Fristen.Kalender) (zugang : Tag) : Ende :=
  wochenEnde k zugang 2

/-- § 12 Abs 2: Rechtzeitigkeit des Antrags auf Bescheid. Langt er bis zum Ende ein, `ja`. War er auch bei der Aufgabe zur Post
    schon zu spät, `nein`. Dazwischen `offen`: Ob der Postlauf nicht zählt (§ 33 Abs 3 AVG), sagt § 12 Abs 2 nicht ausdrücklich. -/
def rechtsschutzantragRechtzeitig (frist : Ende) (postaufgabe einlangen : Tag) : Wertung := eingabeRechtzeitig frist postaufgabe einlangen

/-- § 12 Abs 2 Satz 2 (Abweichung vom AVG): Der Bescheid ist spätestens acht Wochen nach Einlangen des Antrags zu erlassen. Auf das Verfahren
    ist das AVG anzuwenden. Ob § 33 Abs 2 AVG auch diese Entscheidungsfrist der Behörde verschiebt, ist nicht belegt: fällt das rechnerische
    Ende auf einen freien Tag, ist es `offen` zwischen beiden Tagen. -/
def bescheidFrist (k : AustrianLawLean.AVG.Fristen.Kalender) (einlangen : Tag) : Ende :=
  wochenEnde k einlangen 8

/-- Geltungsbeginn (§ 18 Abs 3 Stmk.: 29. Jänner 2022): Antrag vor diesem Tag, dann keine Antwort (`none`), weil die Fassung nicht geprüft ist. -/
def bearbeitungsfristAb (k : AustrianLawLean.AVG.Fristen.Kalender) (einlangen : Tag) (vorrang : Option Ende) : Option Ende :=
  let stichtag := tagNr 2022 1 29
  if stichtag ≤ einlangen then some (bearbeitungsfrist k einlangen vorrang) else none

/-! ## Beispiele und Sätze -/

/-- Beispiel: Ein Antrag, der am 3. Dezember 2026 (Donnerstag) einlangt, endet nach vier Wochen am 31. Dezember 2026 (Donnerstag, kein freier
    Tag): ein festes Ende. -/
example :
    bearbeitungsfrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 3) none = .am (tagNr 2026 12 31) := by
  decide

/-- Beispiel: Ein Antrag am 6. Dezember 2026 (Sonntag) endet rechnerisch am 3. Jänner 2027 (Sonntag); ob die Verschiebung gilt, ist offen. -/
example :
    bearbeitungsfrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 6) none
      = Ende.offen (tagNr 2027 1 3) (tagNr 2027 1 4) := by
  decide

/-- Beispiel: Das Ende einer vorrangigen Zugangsfrist ersetzt die vier Wochen. -/
example :
    bearbeitungsfrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 3) (some (.am (tagNr 2027 1 15)))
      = .am (tagNr 2027 1 15) := by
  decide

/-- Grenze des Geltungsbeginns: am 28. Jänner 2022 keine Antwort, am 29. Jänner 2022 die Frist. -/
example :
    bearbeitungsfristAb AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2022 1 28) none = none ∧
    (bearbeitungsfristAb AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2022 1 29) none).isSome = true := by
  decide

/-- Grenze der Verbesserungsfrist: zwei Wochen zulässig, 15 Tage nicht. -/
example : verbesserungsfristZulaessig 14 = true ∧ verbesserungsfristZulaessig 15 = false := by
  decide

/-- Grenze der Rechtsschutzfrist (Zugang am Dienstag, 1. Dezember 2026, Ende am 15. Dezember): Einlangen am 15. ist rechtzeitig;
    Aufgabe zur Post am 15. und Einlangen am 17. ist offen; Aufgabe erst am 16. ist zu spät. -/
example :
    let frist := rechtsschutzantragFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1)
    frist = .am (tagNr 2026 12 15) ∧
    rechtsschutzantragRechtzeitig frist (tagNr 2026 12 15) (tagNr 2026 12 15) = .ja ∧
    rechtsschutzantragRechtzeitig frist (tagNr 2026 12 15) (tagNr 2026 12 17) = .offen ∧
    rechtsschutzantragRechtzeitig frist (tagNr 2026 12 16) (tagNr 2026 12 17) = .nein := by
  decide

/-- Der Bescheid nach acht Wochen: 1. Dezember 2026 plus acht Wochen ist Dienstag, 26. Jänner 2027. -/
example : bescheidFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 1) = .am (tagNr 2027 1 26) := by
  decide

/-- Fällt das Ende der acht Wochen auf einen Sonntag (Einlangen am Sonntag, 6. Dezember 2026), bleibt es `offen` bis Montag. -/
example : bescheidFrist AustrianLawLean.AVG.Fristen.kalender2026 (tagNr 2026 12 6) = .offen (tagNr 2027 1 31) (tagNr 2027 2 1) := by
  decide

/-- Verbesserung bis 15. Dezember 2026: am 15. eingelangt `ja`, am 15. aufgegeben und am 17. eingelangt `offen`, am 16. aufgegeben `nein`. -/
example :
    verbesserungFristgerecht (.am (tagNr 2026 12 15)) (tagNr 2026 12 14) (tagNr 2026 12 15) = .ja ∧
    verbesserungFristgerecht (.am (tagNr 2026 12 15)) (tagNr 2026 12 15) (tagNr 2026 12 17) = .offen ∧
    verbesserungFristgerecht (.am (tagNr 2026 12 15)) (tagNr 2026 12 16) (tagNr 2026 12 17) = .nein := by
  decide

end AustrianLawLean.StmkDWG
