import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Gemeindesanitätsgesetz 2013: Gemeindeärztin, Vertrag, Übergang

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Burgenland, Burgenländisches Gemeindesanitätsgesetz 2013, Gesetzesnummer 20000950, in Kraft am Stichtag
2. Januar 2027. Dokumentnummern: § 1 `LBG40014750`, § 2 `LBG40028494` (seit 1. September 2025; davor eine Fassung vom 1. Januar 2014 bis
31. August 2025), § 3 `LBG40014752`, § 4 `LBG40014753`, § 5 `LBG40014754`, § 6 `LBG40028495` (seit 1. September 2025).

Fassung: Burgenländisches Gemeindesanitätsgesetz 2013, Gesetzesnummer `20000950`, in Kraft am Stichtag 2. Januar 2027: § 1 (`LBG40014750`), § 2 (`LBG40028494`), § 3 (`LBG40014752`), § 4 (`LBG40014753`), § 5 (`LBG40014754`), § 6 (`LBG40028495`).

Zitate (wörtlich; Quelle: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 2 Abs 3 Satz 1** (`LBG40028494`): „Die Verträge gemäß Abs. 2 sind schriftlich abzufassen, der Ärztekammer für Burgenland bekannt zu geben und haben jedenfalls zu enthalten:“ (Z 1 bis 4: Aufgaben; Hinweise auf Geheimhaltung und Befangenheit; Regelungen über Art und Grundlage des Entgelts; Gründe für die Auflösung.)
* **§ 2 Abs 1 Satz 1** (`LBG40028494`): „Die Gemeinde hat dafür zu sorgen, dass ihr zur Besorgung ihrer im § 1 angeführten Aufgaben … eine Ärztin oder ein Arzt für Allgemeinmedizin zur Verfügung steht“
* **§ 2 Abs 6** (`LBG40028494`): „Die Abs. 3 bis 5 sind auf die Vertreterinnen und Vertreter von Gemeindeärztinnen und Gemeindeärzten sinngemäß anzuwenden.“
* **§ 4 Abs 1** (`LBG40014753`): „Die §§ 1 bis 3 gelten für Gemeinden nur insoweit, als …“ (nicht eine Gemeinde- oder Kreisärztin oder ein Gemeinde- oder Kreisarzt nach dem Gemeindesanitätsgesetz 1971 im Zeitpunkt des Inkrafttretens bestellt und im Aktivstand tätig ist).
* **§ 6 Abs 2** (`LBG40028495`): „§ 2 Abs. 1, 3 und 4 in der Fassung des Gesetzes LGBl. Nr. 58/2025 tritt mit 1. September 2025 in Kraft.“

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2014 (§ 6 Abs 1). Es hebt das Gemeindesanitätsgesetz 1971, LGBl. Nr. 14/1972, auf, vorbehaltlich § 4. Die Fassung von
§ 2 Abs 1, 3 und 4 vom 1. September 2025 (LGBl. Nr. 58/2025) gibt es erst seit diesem Tag; nur `fassung2025Gilt` trägt das Datum; die übrigen Funktionen zu § 2 rechnen mit dieser Fassung (`fassung2025Gilt` gibt davor `none`). Die frühere Fassung von § 2 (2014 bis 31. August 2025) ist nicht modelliert.

## Rechtsprechung

Suche nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): kein Rechtssatz und keine Entscheidung. Das Modell stützt sich auf keine Entscheidung.

## Annahmen

* **Geltung der Fassung (Lesart):** Die Funktionen zu § 2 Abs 1, 3 und 4 rechnen mit dem Wortlaut seit 1. September 2025. Für frühere Tage sagt das Modell nichts.
* **Verweisnorm § 2 Abs 6 (Analogie nur durch Verweis):** Die Voraussetzungen des Abs 3 gelten für Vertreterinnen und Vertreter sinngemäß. Das Modell
  übernimmt sie (`vertreterVertragErfuellt`); ob ein Vertreter überhaupt bestellt ist, ist eine Eingabe.
* **Pflichten ohne Rechtsfolge:** § 2 Abs 3 sagt „sind … abzufassen“ und „haben … zu enthalten“, nennt aber keine Rechtsfolge einer Verletzung.
  Das Modell sagt deshalb nur, ob die Pflicht erfüllt ist (`pflichtenAbs3Erfuellt`); es leitet daraus keine Unwirksamkeit des Vertrags ab.
* **Eignung (§ 2 Abs 1) als Eingabe:** Ob „angenommen werden kann, dass sie oder er diese Aufgaben auch erfüllen kann“, ist eine Wertung und kommt als Eingabe.

## Befunde

* **Vertragspflichten sind vier Punkte und die Schriftform (`pflichtenAbs3Erfuellt`):** Der Vertrag muss schriftlich sein, der Ärztekammer bekannt
  gegeben werden und alle vier Inhalte haben. Fehlt einer, ist die Pflicht nicht erfüllt (`pflichtenAbs3Erfuellt_nur_wenn`).
* **Der Vertreter gilt wie die Gemeindeärztin (`vertreterVertragErfuellt`):** Über die Verweisnorm des § 2 Abs 6 gelten dieselben Anforderungen.
* **Eine Geeignete ist Allgemeinmedizinerin oder Allgemeinmediziner mit Eintrag und Berechtigung (`geeigneterGemeindearzt`):** Fehlt auch nur eine
  der vier Voraussetzungen, scheidet die Person als Gemeindeärztin aus dem Gesetz aus.
* **Übergang nur für Gemeinden ohne altes Amt (`paragraphen1bis3GeltenFuerGemeinde`):** Solange die am 1. Jänner 2014 bestellte Gemeinde- oder Kreisärztin
  oder der damals bestellte Gemeinde- oder Kreisarzt des Gesetzes von 1971 im Aktivstand tätig ist, gelten §§ 1 bis 3 für diese Gemeinde nicht.

## Nicht modelliert

* **§ 1 (Organisation), § 3 (eigener Wirkungsbereich):** Ziel und Zuordnung ohne Rechnung.
* **§ 2 Abs 2 (Gemeindeverbände, eigene Bedienstete):** Wahlrecht der Gemeinde, keine Frist.
* **§ 2 Abs 4 (Angelobung, schriftliche Festhaltung, Verschwiegenheit über den Vertrag hinaus):** Pflicht ohne Frist; die Verschwiegenheit verweist auf Art 22a B-VG.
* **§ 2 Abs 5 (öffentlicher Sanitätsdienst):** Stellung, keine Rechtsfolge in diesem Gesetz.
* **§ 2 Abs 4 und 5 für Vertreterinnen und Vertreter (§ 2 Abs 6):** Auch Angelobung und Stellung gelten sinngemäß; nicht gerechnet.
* **§ 4 Abs 2 bis 4 (Dienst-, Besoldungs- und Pensionsrecht, Vertretung, Sanitätskreise, Beitragspflicht):** Verweise auf das Gesetz von 1971, das nicht modelliert ist.
* **§ 5 (Verweisung auf andere Landesgesetze):** Regel der Auslegung, keine Zahl.

-- Modultabelle: §§ 1 bis 6 Burgenländisches Gemeindesanitätsgesetz 2013 | `pflichtenAbs3Erfuellt`, `geeigneterGemeindearzt`, `paragraphen1bis3GeltenFuerGemeinde`

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldGSG.Gesetz

open AustrianLawLean.Grundlagen

/-- Geltungsbeginn nach § 6 Abs 1: 1. Jänner 2014.
    @nicht-modelliert 20000950/p4/abs2: Dienst-, Besoldungs- und Pensionsrecht, Verweis auf das Gesetz von 1971
    @nicht-modelliert 20000950/p4/abs3: Sanitätskreise, Bestand bis zum Ausscheiden, Verweis auf das Gesetz von 1971
    @nicht-modelliert 20000950/p4/abs4: Beitragspflicht der Gemeinde, Verweis auf das Gesetz von 1971
    @nicht-modelliert 20000950/p1: Organisation des Gemeindesanitätsdienstes, Ziel ohne Rechnung
    @nicht-modelliert 20000950/p2/abs2: Gemeindeverbände und eigene Bedienstete, Wahlrecht der Gemeinde
    @nicht-modelliert 20000950/p2/abs4: Angelobung und Verschwiegenheit, Pflicht ohne Frist
    @nicht-modelliert 20000950/p2/abs5: öffentlicher Sanitätsdienst, Stellung ohne Rechtsfolge
    @nicht-modelliert 20000950/p3: eigener Wirkungsbereich, Zuordnung ohne Rechnung
    @nicht-modelliert 20000950/p5: Verweisung auf andere Landesgesetze, Auslegungsregel
    @key 20000950/p6/abs1
-/
def geltungsbeginn : Datum := { jahr := 2014, monat := 1, tag := 1 }

/-- Beginn der Fassung von § 2 Abs 1, 3 und 4 (§ 6 Abs 2): 1. September 2025. -/
def fassung2025Beginn : Datum := { jahr := 2025, monat := 9, tag := 1 }

/-- Gilt die Fassung von § 2 Abs 1, 3 und 4 aus 2025 am Tag `datum`? Vor dem 1. September 2025 `none`: die frühere Fassung ist nicht
    modelliert. @key 20000950/p6/abs2 -/
def fassung2025Gilt (datum : Datum) : Option Bool :=
  if datum.lt fassung2025Beginn then none else some true

/-- Vertragspflichten nach § 2 Abs 3 Satz 1 (Fassung 2025): schriftlich, der Ärztekammer bekannt gegeben, und alle vier Inhalte
    (Z 1 Aufgaben, Z 2 Hinweise auf Geheimhaltung und Befangenheit, Z 3 Entgeltregelung, Z 4 Auflösungsgründe). Kein Ausschlussgrund
    ohne genannte Rechtsfolge (Ordnungsvorschrift, siehe Annahmen). @key 20000950/p2/abs3 -/
def pflichtenAbs3Erfuellt (schriftlich bekanntgegeben inhalte : Bool) : Bool :=
  schriftlich && bekanntgegeben && inhalte

/-- Nur wenn alle drei Teile erfüllt sind, ist die Pflicht des § 2 Abs 3 erfüllt. @key 20000950/p2/abs3 -/
theorem pflichtenAbs3Erfuellt_nur_wenn :
    ∀ s b i : Bool, pflichtenAbs3Erfuellt s b i = true → s = true ∧ b = true ∧ i = true := by
  decide

/-- Die Gemeindeärztin oder der Gemeindearzt (§ 2 Abs 1 Satz 1): Allgemeinmedizin, Eintrag in der Liste nach § 27 des Ärztegesetzes 1998,
    selbständige Berufsberechtigung, und die Annahme, dass die Person die Aufgaben erfüllen kann (Eingabe `annehmbar`).
    @key 20000950/p2/abs1 -/
def geeigneterGemeindearzt (allgemeinmedizin inListe selbstaendig annehmbar : Bool) : Bool :=
  allgemeinmedizin && inListe && selbstaendig && annehmbar

/-- Vertreterinnen und Vertreter nach § 2 Abs 6: die Voraussetzungen des Abs 3 gelten sinngemäß. Verweisnorm, die Voraussetzungen werden
    übernommen. @key 20000950/p2/abs6 -/
def vertreterVertragErfuellt (schriftlich bekanntgegeben inhalte : Bool) : Bool :=
  pflichtenAbs3Erfuellt schriftlich bekanntgegeben inhalte

/-- Übergang nach § 4 Abs 1: §§ 1 bis 3 gelten für eine Gemeinde nicht, solange die bei Inkrafttreten bestellte Gemeinde- oder Kreisärztin oder
    der damals bestellte Gemeinde- oder Kreisarzt nach dem Gemeindesanitätsgesetz 1971 im Aktivstand tätig ist (`altarztNochImDienst`, beurteilt
    am Tag der Frage; Lesart).
    Offen: „insoweit“ lässt die Reichweite des Übergangs offen. Das Modell rechnet ihn als Schalter je Gemeinde.
    @key 20000950/p4/abs1 -/
def paragraphen1bis3GeltenFuerGemeinde (altarztNochImDienst : Bool) : Bool :=
  !altarztNochImDienst

/-! ## Beispiele und Sätze -/

example : pflichtenAbs3Erfuellt true true true = true := by decide
example : pflichtenAbs3Erfuellt true false true = false := by decide
example : pflichtenAbs3Erfuellt false true true = false := by decide

example : geeigneterGemeindearzt true true true true = true := by decide
example : geeigneterGemeindearzt true false true true = false := by decide
example : vertreterVertragErfuellt true true false = false := by decide

example : paragraphen1bis3GeltenFuerGemeinde false = true := by decide
example : paragraphen1bis3GeltenFuerGemeinde true = false := by decide

example : fassung2025Gilt ⟨2025, 8, 31⟩ = none := by decide
example : fassung2025Gilt ⟨2025, 9, 1⟩ = some true := by decide

end AustrianLawLean.BgldGSG.Gesetz
