import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Sozialbetreuungsberufegesetz (WSBBG): Übergangsbestimmungen (§§ 18, 18a)

Keine Rechtsauskunft. Siehe README.

Fassung: WSBBG, Gesetzesnummer 20000248, am 1. Jänner 2027 geltend (RIS-Abruf 31. 12. 2026). Dokumentnummern:
§ 18 LWI40004622 (seit 1. 1. 2014, im Index ohne frühere Fassung), § 18a LWI40017817 (seit 19. November 2025).

§ 18 Abs 2 (Wortlaut, Auszug): „… dürfen über den 26. Juli 2009 hinaus die Berufsbezeichnung „Heimhelferin“ und „Heimhelfer“ nur dann führen, wenn …“
§ 18a (Wortlaut): „Ausbildungen, die vor dem Zeitpunkt des Inkrafttretens des Gesetzes LGBl. für Wien Nr. 55/2025 begonnen wurden, können nach den Bestimmungen des Wiener Sozialbetreuungsberufegesetzes – WSBBG, LGBl. für Wien Nr. 4/2008, in der Fassung LGBl. für Wien Nr. 49/2018, fortgeführt und abgeschlossen werden.“

§ 18 Abs 3 bis 7 regeln, welche frühere Ausbildung als Qualifikationsnachweis gilt; Abs 1 umgrenzt den Anwendungsbereich,
Abs 2 die Berufsbezeichnung nach dem WHHG.

## Geltungsbeginn

§ 18 Abs 2 und die Abs 3 bis 6 gelten in der Fassung seit 1. Jänner 2014 (Index: keine frühere Fassung); dass der
26. Juli 2009 des Abs 2 schon nach dieser Fassung zu lesen ist, ist angenommen. Von den Funktionen nimmt nur
`whhgHeimhelferin` einen Stichtag; `altesRechtFortfuehrbar` nimmt den Beginn der Ausbildung.
§ 18a gilt seit 19. November 2025; das Datum der Kundmachung von LGBl. für Wien Nr. 55/2025 ist nicht gelesen. Das Datum
`novelle2025` ist daher das RIS-Datum der Fassung und eine Lesart.

## Befunde

* **Heimhelferinnen nach dem WHHG nur mit Gleichwertigkeit:** Wer nach dem Wiener Heimhilfegesetz zur Berufsbezeichnung
  berechtigt war, darf sie über den 26. Juli 2009 hinaus „nur dann“ führen, wenn die Ausbildung gleichwertig ist oder die
  Unterschiede ausgeglichen sind. Das ist eine notwendige Bedingung: Fehlt beides, ist es `nein`; sind die Bedingungen
  erfüllt, bleibt es `offen`, weil die übrigen Voraussetzungen des § 3 noch zu prüfen sind (`whhg_nie_ja`).
* **Altausbildungen sind Wertungen über die Schule:** Abs 3 bis 6 verlangen Ausbildung in Österreich, Abschluss und eine
  Genehmigung des Organisationsstatuts der Schule durch Bescheid oder Erlass (je nach Absatz). Welche Schule und welcher
  Bescheid oder Erlass gemeint ist, prüft das Modell nicht; das ist Eingabe. Abs 3 und 6 nennen die Schulart (Fachschule für
  Altendienste und Pflegehilfe bzw. für Familienhilfe), die Abs 4 und 6 die Dauer „dreijährig“ (`jahre`).
* **Behindertenbetreuerin: Aufschulung in Zahlen:** Abs 5 verlangt mindestens zwei Semester, 470 Unterrichtseinheiten
  Theorie in einzelnen Modulen, 360 Stunden Praktikum in einer Behinderteneinrichtung (oder dessen Ersatz durch
  Berufsausübung) und das Modul „Unterstützung bei der Basisversorgung“. Das Modell prüft die Summen, nicht die
  Modulzuordnung und nicht den Ort des Praktikums.
* **§ 18a schützt nur Begonnenes:** Ausbildungen, die vor dem Inkrafttreten der Novelle 2025 begonnen wurden, dürfen nach dem
  alten Gesetz (LGBl. für Wien Nr. 4/2008 in der Fassung Nr. 49/2018) fortgeführt werden. Für später Begonnene sagt der Text nichts. Das Modell gibt deshalb
  `ja` nur für „vor dem Stichtag begonnen“ und sonst `offen`, nie `nein` (Schweigen des Textes).

## Rechtsprechung

* Suche (Stand 31. 12. 2026) nach dem Titel des Gesetzes in VwGH, LVwG, VfGH: keine Rechtssätze im RIS. Keine
  Rechtssätze werden hier zitiert.

## Nicht modelliert

* § 18 Abs 1 (Ausbildungen, die nicht auf diesem Gesetz beruhen): Umgrenzung des Anwendungsbereichs, nur als Text.
* § 18 Abs 7 (Verordnung der Landesregierung für weitere Ausbildungen): Die WSBBG-VO (LGBl. für Wien Nr. 17/2008 idF
  Nr. 48/2025) stützt sich auf §§ 10 bis 12 und enthält dazu nichts; ob es eine weitere Verordnung gibt, ist nicht geklärt.
* § 17 (Geldstrafe bis 3 600 Euro): nicht modelliert.
* Die Berufsbezeichnungen der Altausbildungen (Abs 3 bis 6) sind als Liste in `Altausbildung` vorhanden, nicht als Stufe
  nach `WrSBBG.Stufe`; die Zuordnung zu Schwerpunkten ist Text.
* Der Praktikumsort in Abs 5 (Behinderteneinrichtung) und die Module der Aufschulung im Einzelnen.
-/

namespace AustrianLawLean.WrSBBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Stichtag des § 18 Abs 2: „über den 26. Juli 2009 hinaus“. -/
def whhgStichtag : Datum := { jahr := 2009, monat := 7, tag := 26 }

/-- Berechtigung zur Berufsbezeichnung „Heimhelferin“ über den 26. Juli 2009 hinaus (§ 18 Abs 2): nach dem Wortlaut „nur
    dann“, wenn die Ausbildung gleichwertig ist oder die Unterschiede ausgeglichen sind. Ist beides `nein`, ist es `nein`;
    sonst bleibt es `offen`, auch wenn eine der beiden Bedingungen `ja` ist. Am oder vor dem 26. Juli 2009 schweigt der Text:
    `offen`. Angenommen ist, dass die Person nach dem Wiener Heimhilfegesetz zur Berufsbezeichnung berechtigt war. -/
def whhgHeimhelferin (st : Datum) (gleichwertig ausgeglichen : Wertung) : Wertung :=
  if Datum.le st whhgStichtag then offen
  else
    match oder gleichwertig ausgeglichen with
    | nein => nein
    | _ => offen

/-- Die Ausbildungen nach § 18 Abs 3 bis 6 (Altausbildungen, die als Qualifikationsnachweis gelten). -/
inductive Altausbildung where
  /-- Abs 3: Altenfachbetreuerin, an einer Fachschule für Altendienste und Pflegehilfe: Fach-Sozialbetreuerin A. -/
  | altenfachbetreuerin
  /-- Abs 4: Diplom-Behindertenpädagogin (dreijährig): Diplom-Sozialbetreuerin BB, mit Basisversorgung. -/
  | diplomBehindertenpaedagogin
  /-- Abs 5: Behindertenbetreuerin, zwei Semester (mit Aufschulung): Fach-Sozialbetreuerin BB. Eigene Funktion
      `behindertenbetreuerinAnerkannt`. -/
  | behindertenbetreuerin
  /-- Abs 6: Familienhelferin (dreijährig): Diplom-Sozialbetreuerin F. -/
  | familienhelferin
  deriving DecidableEq, Repr

/-- Tatsachen einer Altausbildung für § 18 Abs 3 bis 6. Jede Angabe ist Pflicht. -/
structure Altnachweis where
  /-- In Österreich erworben. -/
  inOesterreich : Wertung
  /-- Erfolgreich abgeschlossen. -/
  abgeschlossen : Wertung
  /-- Das Organisationsstatut der Schule ist durch Bescheid genehmigt oder durch Erlass erlassen (je nach Absatz; welche Schule, ist Eingabe). -/
  schuleGenehmigt : Wertung
  /-- Das Ausbildungsmodul „Unterstützung bei der Basisversorgung“ ist absolviert (Abs 4, Abs 5). -/
  basisversorgung : Wertung
  /-- Dauer der Ausbildung in Jahren (§ 18 Abs 4 und 6: „dreijährige Ausbildung“). Nur dort geprüft. -/
  jahre : Nat

/-- Anerkennung einer Altausbildung als Qualifikationsnachweis nach § 18 Abs 3, 4 und 6. Die Voraussetzungen sind Ausbildung in
    Österreich, Abschluss und die genehmigte Schule (Eingabe); Abs 4 verlangt die Basisversorgung und drei Jahre, Abs 6 drei
    Jahre. Für `behindertenbetreuerin` steht `offen`: dort gilt `behindertenbetreuerinAnerkannt`. -/
def altausbildungAnerkannt (a : Altausbildung) (n : Altnachweis) : Wertung :=
  let voraus := und n.inOesterreich (und n.abgeschlossen n.schuleGenehmigt)
  match a with
  | .altenfachbetreuerin => voraus
  | .familienhelferin => und voraus (ofBool (decide (3 ≤ n.jahre)))
  | .diplomBehindertenpaedagogin =>
      und voraus (und n.basisversorgung (ofBool (decide (3 ≤ n.jahre))))
  | .behindertenbetreuerin => offen

/-- Behindertenbetreuerin nach § 18 Abs 5: mindestens zwei Semester, eine Aufschulung von 470 Unterrichtseinheiten Theorie,
    360 Stunden Praktikum (oder dessen Ersatz durch Ausübung des Berufs) und die Basisversorgung. -/
def behindertenbetreuerinAnerkannt (n : Altnachweis) (semester aufschulungUE praktikum : Nat)
    (praktikumErsetzt : Wertung) : Wertung :=
  und (und n.inOesterreich (und n.abgeschlossen n.schuleGenehmigt))
    (und n.basisversorgung
      (und (ofBool (decide (2 ≤ semester)))
        (und (ofBool (decide (470 ≤ aufschulungUE)))
          (oder (ofBool (decide (360 ≤ praktikum))) praktikumErsetzt))))

/-- Beginn der Fassung nach der Novelle LGBl. für Wien Nr. 55/2025 (RIS: 19. November 2025). Lesart, siehe „Geltungsbeginn“. -/
def novelle2025 : Datum := { jahr := 2025, monat := 11, tag := 19 }

/-- § 18a: Ausbildungen, die vor dem Inkrafttreten der Novelle begonnen wurden, dürfen nach altem Recht fortgeführt werden.
    `ja`, wenn der Beginn vor diesem Tag liegt (das heißt nur: das alte Recht darf angewendet werden, nicht, dass die
    Ausbildung als Qualifikationsnachweis gilt); sonst `offen`. -/
def altesRechtFortfuehrbar (beginn : Datum) : Wertung :=
  if Datum.lt beginn novelle2025 then ja else offen

/-- Nicht-Leerheit: eine Heimhelferin nach dem WHHG, deren Ausbildung gleichwertig ist, ist 2026 `offen`, nicht `ja`. -/
theorem whhg_nicht_ja :
    whhgHeimhelferin { jahr := 2026, monat := 1, tag := 1 } ja nein = offen := by
  decide

/-- § 18 Abs 2 gibt nie ein `ja`: erfüllte Bedingungen genügen nicht allein. -/
theorem whhg_nie_ja (st : Datum) (g a : Wertung) : whhgHeimhelferin st g a ≠ ja := by
  unfold whhgHeimhelferin
  split
  · decide
  · split <;> decide

/-- Nur dann, wenn: fehlen Gleichwertigkeit und Ausgleich, ist es `nein`. -/
theorem whhg_nein_ohne_bedingung :
    whhgHeimhelferin { jahr := 2026, monat := 1, tag := 1 } nein nein = nein := by
  decide

/-- Grenze des Stichtags: am 26. Juli 2009 schweigt der Text (`offen`), am 27. Juli 2009 gilt er (`nein`). -/
theorem whhg_grenze_stichtag :
    whhgHeimhelferin { jahr := 2009, monat := 7, tag := 26 } nein nein = offen ∧
    whhgHeimhelferin { jahr := 2009, monat := 7, tag := 27 } nein nein = nein := by
  decide

/-- Abs 4 und 6: die Ausbildung muss drei Jahre dauern; zwei Jahre reichen nicht (`nein`). -/
theorem familienhelferin_drei_jahre :
    altausbildungAnerkannt .familienhelferin ⟨ja, ja, ja, ja, 3⟩ = ja ∧
    altausbildungAnerkannt .familienhelferin ⟨ja, ja, ja, ja, 2⟩ = nein := by
  decide

/-- Nicht-Leerheit für Abs 3: genehmigte Schule, in Österreich abgeschlossen, `ja`; ist die Genehmigung `nein`, `nein`. -/
theorem altenfach_beispiel :
    altausbildungAnerkannt .altenfachbetreuerin ⟨ja, ja, ja, offen, 0⟩ = ja ∧
    altausbildungAnerkannt .altenfachbetreuerin ⟨ja, ja, nein, offen, 0⟩ = nein := by
  decide

/-- Abs 5, Grenze: 470 Unterrichtseinheiten reichen, 469 nicht (das Praktikum ist ersetzt). -/
theorem behindertenbetreuerin_grenze_ue :
    behindertenbetreuerinAnerkannt ⟨ja, ja, ja, ja, 0⟩ 2 470 0 ja = ja ∧
    behindertenbetreuerinAnerkannt ⟨ja, ja, ja, ja, 0⟩ 2 469 0 ja = nein := by
  decide

/-- Abs 5, Grenze: ein Semester ist zu wenig, auch mit allen anderen Angaben (`nein`). -/
theorem behindertenbetreuerin_ein_semester :
    behindertenbetreuerinAnerkannt ⟨ja, ja, ja, ja, 0⟩ 1 470 360 nein = nein := by
  decide

/-- Abs 5: das Praktikum von 360 Stunden fehlt, aber die Berufsausübung ersetzt es (`ja`). -/
theorem behindertenbetreuerin_praktikum_ersetzt :
    behindertenbetreuerinAnerkannt ⟨ja, ja, ja, ja, 0⟩ 2 470 100 ja = ja := by
  decide

/-- § 18a: vor dem Stichtag begonnen `ja`, am Stichtag selbst schweigt der Text (`offen`). Stichtag ist der Beginn der Ausbildung. -/
theorem altes_recht_grenze :
    altesRechtFortfuehrbar { jahr := 2025, monat := 11, tag := 18 } = ja ∧
    altesRechtFortfuehrbar { jahr := 2025, monat := 11, tag := 19 } = offen := by
  decide

-- Abs 4 (drei Jahre und Basisversorgung), Abs 5 (359 Stunden ohne Ersatz, ohne Basisversorgung), Abs 2 mit Ausgleich.
example : altausbildungAnerkannt .diplomBehindertenpaedagogin ⟨ja, ja, ja, ja, 3⟩ = ja ∧
    altausbildungAnerkannt .diplomBehindertenpaedagogin ⟨ja, ja, ja, ja, 2⟩ = nein ∧
    altausbildungAnerkannt .diplomBehindertenpaedagogin ⟨ja, ja, ja, nein, 3⟩ = nein := by decide
example : behindertenbetreuerinAnerkannt ⟨ja, ja, ja, ja, 0⟩ 2 470 360 nein = ja ∧
    behindertenbetreuerinAnerkannt ⟨ja, ja, ja, ja, 0⟩ 2 470 359 nein = nein ∧
    behindertenbetreuerinAnerkannt ⟨ja, ja, ja, nein, 0⟩ 2 470 360 nein = nein := by decide
example : whhgHeimhelferin ⟨2026, 1, 1⟩ nein ja = offen := by decide

end AustrianLawLean.WrSBBG
