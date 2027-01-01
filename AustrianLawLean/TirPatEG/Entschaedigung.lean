import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Patientenentschädigungsfonds-Gesetz: Aufgabe des Fonds, Schadenstag (§§ 2, 17 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer `20000122`): § 2 (`LTI40053869`, seit 30. Dezember 2025),
§ 17 (`LTI40041796`, seit 1. Jänner 2019), § 3 (`LTI40015488`, seit 12. September 2001),
§ 9 (`LTI40049866`, seit 1. Jänner 2024), § 14 (`LTI40049867`, seit 1. Jänner 2024). Die Vorfassung des § 2 (bis 29. Dezember 2025) ist gelesen, aber
nicht modelliert: Sie kannte nur die nicht eindeutig gegebene Haftung, nicht den Fall der seltenen, schwerwiegenden Komplikation.
Für Tage davor antwortet `voraussetzung` `offen`. Quelle: Rechtsinformationssystem des Bundes (RIS) bzw. Landesrecht Tirol,
CC BY 4.0.

**Neufassung ab 1. Jänner 2027 (LGBl. Nr. 107/2026 vom 28. Dezember 2026, Art 7 und 10).** § 14 Abs 5: *Der Fonds hat der
Landesregierung den Rechnungsabschluss und den Tätigkeitsbericht für jedes Kalenderjahr bis zum 30. September des Folgejahres
zu übermitteln.* § 7 Abs 2 verlangt die Beschlussfassung entsprechend rechtzeitig. Bis 31. Dezember 2026 gilt die Frist von sechs
Monaten (§ 14 Abs 3). Eine Übergangsbestimmung fehlt; dass der Bericht über 2026 schon der neuen Frist folgt, ist eine
Lesart (die alte Pflicht wäre erst nach dem Außerkrafttreten fällig geworden). Die Novelle ändert außerdem § 3 Abs 1 (Verweis;
Darlehen sind außer zur kurzfristigen Liquiditätsvorsorge unzulässig), § 4 und § 7 (Richtlinien, Aufgaben der Kommission), § 9
Abs 1 und 5 (mindestens zweimal jährlich eine Sitzung, Geschäftsordnung), § 13 und § 14 (Aufsicht, Genehmigungsvorbehalt); diese
Änderungen sind nicht gerechnet.

**Kein Höchstbetrag und keine Antragsfrist im Gesetz.** Die Höchstleistung und die Voraussetzungen im Einzelnen stehen in den
Richtlinien nach § 4 (bis 31. Dezember 2026 von der Landesregierung, ab 1. Jänner 2027 vom Fonds erlassen und von der
Landesregierung genehmigt). Das Modell kennt deshalb keine Grenze und keine Frist; die Höhe ist nicht modelliert.

**Fondskrankenanstalt ab 1. Jänner 2027.** LGBl. Nr. 107/2026 (Art 3 Z 5) fasst den ersten Satz des § 2 Abs 4 des Tiroler
Gesundheitsfondsgesetzes neu; die bisherige Ausnahme der Pflegeabteilungen in Krankenanstalten für Psychiatrie steht darin
nicht mehr. Wer die Tatsache `fondskrankenanstalt` setzt, nimmt die Fassung des Behandlungstages (Übergang nicht geregelt).

**Fondskrankenanstalt (Verweis).** Der Begriff „Tiroler Fondskrankenanstalten“ ist in § 2 Abs 4 des Tiroler Gesundheitsfondsgesetzes
(LGBl. Nr. 2/2006) bestimmt, nicht in diesem Gesetz. Das Modell nimmt die Zugehörigkeit als Tatsache (`fondskrankenanstalt`).

## Geltungsbeginn

Das Gesetz tritt mit dem Ablauf des Tages der Kundmachung in Kraft (§ 17 Abs 1). Die Fassung des § 2 gilt laut RIS seit 30. Dezember 2025
(`LTI40053869`), die des § 17 seit 1. Jänner 2019 (`LTI40041796`). Davor antworten die Funktionen mit Stichtag
`offen`. Die Übergangsregel des § 17 Abs 2 (Schäden nach dem 31. Dezember 2000) gilt für alle Fälle; sie steht in `schadenNachStichtag`.
§ 3 gilt seit dem 12. September 2001, §§ 9 und 14 seit dem 1. Jänner 2024; davor antworten die
Funktionen mit Stichtag `offen`. Gelesen: §§ 2, 3, 9, 14, 17 samt Anmerkungen.

Die Funktionen antworten ab dem 30. Dezember 2025 (`fassungStichtag2`) bzw. ab dem 1. Jänner 2019 (`fassungStichtag17`).

**Überweisungs- und Berichtsfristen im Frühjahr 2020.** Das sind Fälligkeiten aus dem materiellen Recht zwischen Trägern, Fonds und
Landesregierung, keine Fristen in einem Verfahren vor Behörde oder Gericht: Die COVID-19-Regeln zu Verfahrensfristen sind darauf
nicht angewendet.

## Rechtsprechung

Suche nach dem Titel ‚Tiroler Patientenentschädigungsfonds-Gesetz‘ im RIS ergab keinen Rechtssatz (Stand 29. Dezember 2026). Die Suche mit dem Wort
‚Patientenentschädigungsfonds‘ fand eine Entscheidung des OGH (22. November 2011, 4 Ob 144/11x), die den Tiroler Fonds nur im
Sachverhalt nennt und das Gesetz nicht auslegt.

`stichtag` ist der Tag der Beurteilung (welche Fassung gilt), nicht der Schadenstag. Dass die heutigen Grenzen auch für früher
eingetretene Schäden gelten, ist eine Lesart: Eine Übergangsregel dazu wurde nicht gefunden.

## Befunde

* **Der Stichtag 31. Dezember 2000 steht im § 17 Abs 2 und gilt nur für Schäden**: Die Gewährung ist nur für Schäden
  zulässig, die nach dem 31. Dezember 2000 eingetreten sind (`schadenNachStichtag`). Ein früher eingetretener Schaden ist `nein`, nicht bloß „nicht geregelt“.
* **Die Voraussetzung nach § 2 Abs 1 ist eine Aufgabe, kein Anspruch** (`voraussetzung`): § 2 Abs 2 sagt ausdrücklich, dass auf
  Entschädigungsleistungen kein Rechtsanspruch besteht. `ja` heißt deshalb nur, dass die Aufgabe des Fonds den Fall erfasst.

## Nicht modelliert

* § 1: Errichtung des Fonds, Rechtspersönlichkeit.
* § 2 Abs 2: kein Rechtsanspruch auf Entschädigungsleistungen (Aussage über die Gewährung, kein Tatbestand).
* § 3 Abs 1: Mittel des Fonds.
* § 4: Entschädigungsrichtlinien (Voraussetzungen, Höchstausmaß, Verfahren; ab 2027 vom Fonds erlassen).
* § 5: Organe, Geschäftsstelle.
* § 6: Zusammensetzung der Entschädigungskommission (Amtsdauer vier Jahre).
* § 7: Aufgaben der Kommission (Entscheidung über Gewährung und Rückforderung, Budget).
* § 8: Aufgaben des Vorsitzes.
* § 9 Abs 1 bis 3, 5: Einberufung, Videokonferenz, Beschlussfähigkeit (alle Mitglieder oder Ersatzmitglieder), Geschäftsordnung.
* § 10: Entschädigungsbeauftragter (Prüfung der Anträge).
* § 11: Aufgaben des Entschädigungsbeauftragten.
* § 12: Geheimhaltung.
* § 13: Mitwirkungspflicht der Träger der Fondskrankenanstalten (Auskünfte, Kopien kostenlos).
* § 14 Abs 1, 2: Aufsicht der Landesregierung, Auskünfte.
* § 15: Verarbeitung personenbezogener Daten; Aufbewahrung bis 30 Jahre (Abs 3).
* § 17 Abs 1: Inkrafttreten mit dem Ablauf des Tages der Kundmachung.


## Stellen ohne Rechenregel

@nicht-modelliert 20000122/p14/abs1: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 20000122/p14/abs2: Verfahren und Behördenpflichten, keine Rechenregel
@nicht-modelliert 20000122/p14/abs4: Aufsicht der Landesregierung (Genehmigung, Aufhebung von Beschlüssen), keine Rechenregel
@nicht-modelliert 20000122/p14/abs5: Berichtspflicht bis 30. September des Folgejahres, nicht gerechnet
@nicht-modelliert 20000122/p14/abs6: Vorlage an den Landtag, keine Rechenregel
@nicht-modelliert 20000122/p17/abs1: Inkrafttreten
@nicht-modelliert 20000122/p2/abs2: Entschädigungsarten: nicht gerechnet
@nicht-modelliert 20000122/p3/abs1: Beiträge der Krankenanstalten: gerechnet wird die Frist des Abs 2
@nicht-modelliert 20000122/p9/abs1: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 20000122/p9/abs2: Organisation und Zuständigkeit, keine Rechenregel
@nicht-modelliert 20000122/p9/abs5: Organisation und Zuständigkeit, keine Rechenregel
-/

-- Modultabelle: §§ 2, 3 Abs 2, 9 Abs 4, 14 Abs 3 (ab 2027 Abs 5), 17 Abs 2 Tiroler Patientenentschädigungsfonds-Gesetz (Aufgabe, Schadenstag, Umlaufbeschluss, Fristen des Fonds) | `schweigen_ist_ablehnung`

namespace AustrianLawLean.TirPatEG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Fassung des § 2 gilt ab dem 30. Dezember 2025 (`LTI40053869`); davor `offen`. -/
def fassungStichtag2 : Datum := ⟨2025, 12, 30⟩

/-- Die Fassung des § 17 gilt ab dem 1. Jänner 2019 (`LTI40041796`). -/
def fassungStichtag17 : Datum := ⟨2019, 1, 1⟩

/-- § 2 Abs 1: Aufgabe des Fonds ist die Entschädigung nach Schäden, die durch die Behandlung in Tiroler Fondskrankenanstalten
entstanden sind, und bei denen die Haftung des Rechtsträgers a) nicht eindeutig gegeben ist oder b) nicht gegeben ist, wenn es sich
um eine seltene, schwerwiegende Komplikation handelt und daraus ein erheblicher Schaden resultierte. `fondskrankenanstalt` ist
eine Tatsache (Verweis auf das Gesundheitsfondsgesetz), die Verursachung durch die Behandlung (`durchBehandlung`) und die
Haftungsfragen sind Wertungen. `nein` bei fehlender Anstalt.
‚haftungNichtGegeben‘: die Haftung ist ‚nicht gegeben‘ (Z b). Stelle: § 2 Abs 1.
@key p2/abs1 -/
def voraussetzung (stichtag : Datum) (fondskrankenanstalt : Bool)
    (durchBehandlung haftungUnklar haftungNichtGegeben seltenSchwerErheblich : Wertung) : Wertung :=
  if Datum.lt stichtag fassungStichtag2 then .offen
  else if fondskrankenanstalt then
    Wertung.und durchBehandlung (Wertung.oder haftungUnklar (Wertung.und haftungNichtGegeben seltenSchwerErheblich))
  else .nein

/-- § 17 Abs 2: Entschädigungsleistungen dürfen nur für Schäden gewährt werden, die nach dem 31. Dezember 2000 eingetreten sind.
`ja`: der Schadenstag steht nicht entgegen. `nein`: vor dem 1. Jänner 2001 eingetreten. Vor dem 1. Jänner 2019 `offen`.
Stelle: § 17 Abs 2.
@key p17/abs2 -/
def schadenNachStichtag (stichtag schaden : Datum) : Wertung :=
  if Datum.lt stichtag fassungStichtag17 then .offen
  else if Datum.lt ⟨2000, 12, 31⟩ schaden then .ja else .nein

/-- Eine Stimme im Umlauf: `zustimmung` die abgegebene Stimme, `abgegeben` der Tag, an dem sie beim Vorsitzenden einlangt. -/
structure Stimme where
  /-- Zustimmung zum Antrag. -/
  zustimmung : Bool
  /-- Einlangen; `none`: keine Stimme. -/
  abgegeben : Option Datum
  /-- § 9 Abs 4 Satz 3: „schriftlich mit Angabe des Datums der Entscheidung“. -/
  schriftlichMitDatum : Bool

/-- § 9 Abs 4: „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“ Die Stimme ist eine Zustimmung nur,
wenn sie zustimmt und bis zum Fristende `ende` (vom Vorsitzenden gesetzt, ein Tag) einlangt. -/
def Stimme.zaehltAlsZustimmung (s : Stimme) (ende : Datum) : Bool :=
  s.zustimmung && s.schriftlichMitDatum && (match s.abgegeben with
    | none => false
    | some t => Datum.le t ende)

/-- § 9 Abs 3 Satz 2 und Abs 4: Im Umlauf, nur „In dringenden Fällen“ (`dringend`), gilt die einfache Mehrheit; Schweigen ist
Ablehnung, eine Enthaltung gibt es nicht. `stimmen` sind die „übrigen Mitglieder“, denen der Vorsitz den Antrag zuleitet. Ob der
Vorsitz selbst mitstimmt, sagt der Text nicht: Gerechnet wird ohne und mit seiner Stimme (`vorsitz`), bei Abweichung `offen`.
Angenommen ist die Zuleitung mit Fristsetzung per technischem Kommunikationsmittel. Ob `stimmen` so viele Mitglieder hat, wie die
Kommission zählt, prüft die Funktion nicht (Annahme). Vor dem 1. Jänner 2024 und ohne Mitglieder `offen`.
@key p9/abs3/satz2, p9/abs3/satz3, p9/abs4 -/
def umlaufAngenommen (stichtag ende : Datum) (dringend vorsitz : Wertung) (stimmen : List Stimme) : Wertung :=
  if Datum.lt stichtag ⟨2024, 1, 1⟩ || stimmen.isEmpty then .offen
  else
    let k := (stimmen.filter (·.zaehltAlsZustimmung ende)).length
    let ohne : Bool := stimmen.length < 2 * k
    let mitJa : Bool := stimmen.length + 1 < 2 * (k + 1)
    let mitNein : Bool := stimmen.length + 1 < 2 * k
    let mit : Wertung := match vorsitz with
      | .ja => if mitJa then .ja else .nein
      | .nein => if mitNein then .ja else .nein
      | .offen => if mitJa == mitNein then (if mitJa then .ja else .nein) else .offen
    Wertung.und dringend (if mit == (if ohne then .ja else .nein) then mit else .offen)

/-- § 3 Abs 2: Die in einem Monat (`jahr`, `monat`) eingehobenen Beträge sind „bis spätestens zum Ende des jeweiligen
Folgemonats“ zu überweisen. `ja` bis dahin, `nein` nach dem verschobenen Tag, dazwischen `offen`. Unmöglicher Monat oder ein Tag
vor der Fassung vom 12. September 2001 sowie Monate vor September 2001: `offen`.
@key p3/abs2 -/
def ueberweisungRechtzeitig (stichtag : Datum) (jahr monat : Nat) (ueberwiesen : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2001, 9, 12⟩ || jahr < 2001 || monat < 1 || 12 < monat || (jahr == 2001 && monat < 9) then .offen
  else
    let ende := Datum.ofTag ((Datum.plusMonate ⟨jahr, monat, 1⟩ 2).toTag - 1)
    Fristende.rechtzeitigMitOderOhneVerschiebung ende ueberwiesen

/-- § 14 Abs 3: Rechnungsabschluss und Tätigkeitsbericht über das Jahr `jahr` sind „spätestens sechs Monate nach dem Ablauf eines
Kalenderjahres“ zu übermitteln, also bis 30. Juni des Folgejahres (Lesart). Ab der Fassung LGBl. Nr. 107/2026 (§ 14 Abs 5) bis
30. September des Folgejahres; sie gilt nach der Lesart im Kopf für die Berichte ab dem Jahr 2026, ein Beurteilungstag vor dem
1. Jänner 2027 gibt für diese Jahre `offen`. Vor dem 1. Jänner 2024 `offen`.
@key p14/abs3 -/
def berichtRechtzeitig (stichtag : Datum) (jahr : Nat) (uebermittelt : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2024, 1, 1⟩ || jahr < 2001 then .offen
  else if jahr < 2026 then Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 6, 30⟩ uebermittelt
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 9, 30⟩ uebermittelt

/-! ## Beispiele und Sätze -/

/-- Ein Schaden am 31. Dezember 2000 ist nicht erfasst, am 1. Jänner 2001 schon. -/
example : schadenNachStichtag ⟨2026, 1, 1⟩ ⟨2000, 12, 31⟩ = .nein := by decide +kernel

example : schadenNachStichtag ⟨2026, 1, 1⟩ ⟨2001, 1, 1⟩ = .ja := by decide +kernel

/-- Vor dem Stichtag des § 17 nichts entschieden. -/
example : schadenNachStichtag ⟨2018, 12, 31⟩ ⟨2001, 1, 1⟩ = .offen := by decide +kernel

/-- Die Voraussetzung: ohne Fondskrankenanstalt `nein`, mit ihr hängt es an Verursachung und Haftung. -/
example : voraussetzung ⟨2026, 1, 1⟩ false .ja .ja .ja .ja = .nein
    ∧ voraussetzung ⟨2026, 1, 1⟩ true .ja .offen .offen .nein = .offen
    ∧ voraussetzung ⟨2026, 1, 1⟩ true .nein .ja .ja .ja = .nein
    ∧ voraussetzung ⟨2026, 1, 1⟩ true .ja .nein .nein .nein = .nein
    ∧ voraussetzung ⟨2026, 1, 1⟩ true .ja .nein .ja .ja = .ja := by decide +kernel

/-- Ein Schadensfall vor der Fassung des § 2 (vor dem 30. Dezember 2025) bleibt offen, auch bei `ja`. -/
example : voraussetzung ⟨2025, 12, 29⟩ true .ja .ja .ja .nein = .offen := by decide +kernel

/-- Ausgewiesen: Ist die Haftung eindeutig gegeben und keine seltene Komplikation, ist der Fall nicht erfasst. -/
theorem haftung_eindeutig_nicht_erfasst (s : Datum) (d : Wertung) (hs : Datum.lt s fassungStichtag2 = false) :
    voraussetzung s true d .nein .nein .nein = .nein := by
  unfold voraussetzung
  cases d <;> simp [hs, Wertung.oder, Wertung.und]

example : voraussetzung ⟨2026, 1, 1⟩ true .offen .nein .nein .nein = .nein :=
  haftung_eindeutig_nicht_erfasst _ _ (by decide +kernel)

/-- Gibt niemand rechtzeitig eine Zustimmung ab und stimmt der Vorsitz nicht zu, ist der Antrag nie angenommen. -/
theorem schweigen_ist_ablehnung (s ende : Datum) (d : Wertung) (stimmen : List Stimme)
    (h : ∀ st ∈ stimmen, st.zaehltAlsZustimmung ende = false) :
    umlaufAngenommen s ende d .nein stimmen ≠ .ja := by
  unfold umlaufAngenommen
  have : stimmen.filter (·.zaehltAlsZustimmung ende) = [] := by
    rw [List.filter_eq_nil_iff]
    intro st hst
    simp [h st hst]
  split
  · simp
  · cases d <;> simp [this, Wertung.und]

/-- Zwei rechtzeitige Zustimmungen von zwei nehmen an, gleich wie der Vorsitz stimmt; eine verspätete zählt nicht. Bei einer
Zustimmung und einem Schweigen hängt es am Vorsitz. Ohne Dringlichkeit kein Umlauf. -/
example : umlaufAngenommen ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ .ja .offen
      [⟨true, some ⟨2026, 3, 9⟩, true⟩, ⟨true, some ⟨2026, 3, 10⟩, true⟩] = .ja
    ∧ umlaufAngenommen ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ .ja .ja
      [⟨true, some ⟨2026, 3, 9⟩, true⟩, ⟨true, some ⟨2026, 3, 11⟩, true⟩] = .offen
    ∧ umlaufAngenommen ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ .ja .nein
      [⟨true, some ⟨2026, 3, 9⟩, true⟩, ⟨true, some ⟨2026, 3, 9⟩, false⟩] = .nein
    ∧ umlaufAngenommen ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ .nein .ja
      [⟨true, some ⟨2026, 3, 9⟩, true⟩, ⟨true, some ⟨2026, 3, 9⟩, true⟩] = .nein
    ∧ umlaufAngenommen ⟨2023, 12, 31⟩ ⟨2026, 3, 10⟩ .ja .ja [⟨true, some ⟨2026, 3, 9⟩, true⟩] = .offen := by
  decide +kernel

/-- § 3 Abs 2: Beträge aus Jänner 2026 bis 28. Februar (Samstag). -/
example : ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 1 ⟨2026, 2, 28⟩ = .ja
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 1 ⟨2026, 3, 2⟩ = .offen
    ∧ ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2026 1 ⟨2026, 3, 3⟩ = .nein := by decide +kernel

/-- § 14 Abs 3: Bericht über 2025 bis 30. Juni 2026. -/
example : berichtRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 6, 30⟩ = .ja
    ∧ berichtRechtzeitig ⟨2026, 12, 29⟩ 2025 ⟨2026, 7, 1⟩ = .nein := by decide +kernel

/-- Neue Frist (§ 14 Abs 5): Bericht über 2026 bis 30. September 2027; am 1. Juli, nach der alten Frist, ist er noch rechtzeitig,
am 1. Oktober nicht mehr; vor dem 1. Jänner 2027 beurteilt das Modell die Berichte ab 2026 nicht. -/
theorem bericht_2026_neue_frist :
    berichtRechtzeitig ⟨2027, 1, 1⟩ 2026 ⟨2027, 7, 1⟩ = .ja ∧
    berichtRechtzeitig ⟨2027, 1, 1⟩ 2026 ⟨2027, 9, 30⟩ = .ja ∧
    berichtRechtzeitig ⟨2027, 1, 1⟩ 2026 ⟨2027, 10, 1⟩ = .nein ∧
    berichtRechtzeitig ⟨2026, 12, 31⟩ 2026 ⟨2027, 7, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.TirPatEG.Entschaedigung
