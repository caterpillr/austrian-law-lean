import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Landesrechnungshofgesetz: Berichte und ihre Fristen (§ 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer `20000274`, Stand 2. Jänner 2027. § 7 `LTI40041655` gilt ab 1. Jänner 2019.
Die Vorfassung ist nicht gelesen.

## Geltungsbeginn

Gelesen: § 12 Abs 1 (Inkrafttreten 1. März 2003). Die Fassung von § 7 gilt ab 1. Jänner 2019. Für Vorgänge vor diesem Tag sagen alle Funktionen
`offen` (`inFassung`). Übergangsvorschriften zu § 7 enthält der Text nicht.

Zählweise und Lesarten:
* „innerhalb von zwei Monaten“ (Abs 1) und „innerhalb von drei Monaten“ (Abs 3) rechnen ab der Übersendung; das Ende ist der gleiche Tag im
  Monat, bei fehlendem Tag der letzte des Monats (`Datum.plusMonate`).
* Der Text sagt nicht, ob ein Fristende auf Samstag, Sonntag oder Feiertag verschoben wird (§ 903 ABGB, § 33 AVG). Deshalb bleibt ein Eingang bis sieben Tage
  nach dem rechnerischen Ende `offen`; erst danach `nein`. Die sieben Tage sind eine Annahme, die eine Verschiebung über Wochenende und Feiertage deckt;
  die Verschiebung selbst ist nicht gelesen.
* Frühjahr 2020 bis Mitte 2021: Fristen können durch das COVID-19-Verwaltungsverfahrensgesetz-Begleitgesetz gehemmt gewesen sein. Das ist nicht gelesen.
  Endet eine Frist in diesem Zeitraum, sagt das Modell nie `nein` (`covidFenster`; `tirLRH_aeusserung_nein_nach_fenster`).
* Abs 3 Satz 2 setzt die drei Monate für die Stellungnahme und die Mitteilung der Maßnahmen; die Lesart verbindet beides mit derselben Frist.
* „spätestens zwölf Monate nach der Behandlung“ (Abs 2) rechnet ab der Behandlung im Landtag.
* Abs 2 verlangt den Maßnahmenbericht nur, wenn der Bericht „ausdrücklich als solche bezeichnete Empfehlungen“ enthält („so“: hinreichende Bedingung).
  Fehlen sie, sagt der Text nichts: dann `offen`, nie `nein`.
* Abs 4 „bis 31. Dezember des Jahres der Prüfung“: Lesart Kalenderjahr, in dem die Prüfung stattfand (Eingabe).
* Abs 5 „jährlich bis spätestens 15. April“ über das vorangegangene Kalenderjahr: die Frist liegt im folgenden Jahr.

## Nicht modelliert

@nicht-modelliert p7@LTI40041655/abs1/satz1: Übersendung des vorläufigen Ergebnisses; ihr Tag ist Eingabe für die Fristen, selbst ohne Frist.
@nicht-modelliert p7@LTI40041655/abs1/satz3: Einbeziehung einer rechtzeitigen Äußerung in den Bericht; kein Datum.
@nicht-modelliert p7@LTI40041655/abs1/satz4: Beilage der Äußerung zum Bericht; kein Datum.
@nicht-modelliert p7@LTI40041655/abs2/satz1: Übermittlung und Veröffentlichung des Berichts; kein Datum.
@nicht-modelliert p7@LTI40041655/abs2/satz3: Darlegung der Gründe im Maßnahmenbericht; Inhalt, kein Datum.
@nicht-modelliert p7@LTI40041655/abs3/satz1: Übersendung an den Bürgermeister; ihr Tag ist Eingabe.
@nicht-modelliert p7@LTI40041655/abs3/satz3: Einbeziehung der Stellungnahme; kein Datum.
@nicht-modelliert p7@LTI40041655/abs3/satz4: Beilage der Stellungnahme; kein Datum.
@nicht-modelliert p7@LTI40041655/abs4/satz2: Veröffentlichung nach der Vorlage an den Gemeinderat; kein Datum.
@nicht-modelliert p7@LTI40041655/abs5/satz2: Darstellung der Prüfergebnisse ist nicht Inhalt des Tätigkeitsberichts; kein Datum.
@nicht-modelliert p7@LTI40041655/abs5/satz3: Übermittlung des Tätigkeitsberichts an die Landesregierung; kein Datum.
@nicht-modelliert p7@LTI40041655/abs6/satz1: „angemessenen, zwei Monate nicht übersteigenden Frist“; „angemessen“ ist eine Wertung, das Modell rechnet sie nicht.
@nicht-modelliert p7@LTI40041655/abs6/satz2: Inhalt der Stellungnahme zum Rechnungsabschluss; kein Datum.

Die Tags oben stehen, weil die Paragraphen beansprucht sind; die gerechneten Sätze stehen bei den Funktionen unten.
-/

namespace AustrianLawLean.TirLRHG.Berichte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung von § 7 (LTI40041655): 1. Jänner 2019. -/
def fassungAb : Datum := ⟨2019, 1, 1⟩

/-- Ein Vorgang gehört zur gelesenen Fassung, wenn er am 1. Jänner 2019 oder später liegt. -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungAb stichtag

/-- Fristen, die in die Zeit der COVID-19-Hemmung fallen (2020 bis Mitte 2021, nicht gelesen): kein `nein`. -/
def covidFenster (ende : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ ende && Datum.le ende ⟨2021, 6, 30⟩

/-- `ja`, wenn der Eingang bis zum rechnerischen Ende reicht. Bis sieben Tage danach, und in einem COVID-Fenster, `offen`
(Verschiebung und Hemmung nicht entschieden); später `nein`. -/
def rechtzeitigBis (ende eingang : Datum) : Wertung :=
  if Datum.le eingang ende then .ja
  else if covidFenster ende || Datum.le eingang (Datum.plusTage ende 7) then .offen
  else .nein

/-- § 7 Abs 1 Satz 2: Äußerung der Landesregierung zum vorläufigen Ergebnis innerhalb von zwei Monaten ab Übersendung.
@key p7@LTI40041655/abs1/satz2 -/
def aeusserungRechtzeitig (uebersendung eingang : Datum) : Wertung :=
  if inFassung uebersendung then rechtzeitigBis (Datum.plusMonate uebersendung 2) eingang else .offen

/-- § 7 Abs 3 Satz 2: Stellungnahme des Bürgermeisters einer Gemeinde unter 10.000 Einwohnern und Mitteilung der Maßnahmen innerhalb von drei Monaten ab Übersendung.
@key p7@LTI40041655/abs3/satz2 -/
def buergermeisterRechtzeitig (uebersendung eingang : Datum) : Wertung :=
  if inFassung uebersendung then rechtzeitigBis (Datum.plusMonate uebersendung 3) eingang else .offen

/-- Ergebnis der Frist für den Maßnahmenbericht der Landesregierung (§ 7 Abs 2). `offen` heißt: der Text sagt für diesen Fall nichts. -/
inductive Massnahmenfrist where
  /-- Der Bericht ist spätestens an diesem Datum vorzulegen. -/
  | frist (spaetestens : Datum)
  /-- Der Text legt für diesen Fall keine Frist fest, oder die Fassung ist nicht gelesen. -/
  | offen

/-- § 7 Abs 2 Satz 2: zwölf Monate nach der Behandlung im Landtag, wenn der Bericht ausdrücklich Empfehlungen an die Landesregierung enthält.
@key p7@LTI40041655/abs2/satz2 -/
def massnahmenFrist (behandlung : Datum) (ausdruecklicheEmpfehlungen : Bool) : Massnahmenfrist :=
  if inFassung behandlung && ausdruecklicheEmpfehlungen then .frist (Datum.plusMonate behandlung 12) else .offen

/-- § 7 Abs 4 Satz 1: Bericht über eine Prüfung einer Gemeinde unter 10.000 Einwohnern bis spätestens 31. Dezember des Jahres der Prüfung.
@key p7@LTI40041655/abs4/satz1 -/
def gemeindeBerichtFrist (pruefJahr : Nat) : Datum := ⟨pruefJahr, 12, 31⟩

/-- § 7 Abs 4 Satz 1, Eingang rechtzeitig (Frist fest, keine Verschiebung entschieden: danach `offen`). -/
def gemeindeBerichtRechtzeitig (pruefJahr : Nat) (eingang : Datum) : Wertung :=
  if inFassung ⟨pruefJahr, 1, 1⟩ then rechtzeitigBis (gemeindeBerichtFrist pruefJahr) eingang else .offen

/-- § 7 Abs 5 Satz 1: Tätigkeitsbericht an den Landtag bis spätestens 15. April des Folgejahres über das vorangegangene Kalenderjahr.
@key p7@LTI40041655/abs5/satz1 -/
def taetigkeitsberichtFrist (kalenderjahr : Nat) : Datum := ⟨kalenderjahr + 1, 4, 15⟩

/-- § 7 Abs 5 Satz 1, Eingang rechtzeitig. -/
def taetigkeitsberichtRechtzeitig (kalenderjahr : Nat) (eingang : Datum) : Wertung :=
  if inFassung ⟨kalenderjahr + 1, 1, 1⟩ then rechtzeitigBis (taetigkeitsberichtFrist kalenderjahr) eingang else .offen

/-! ## Beispiele

Die Daten sind Rechenbeispiele. -/

theorem tirLRH_aeusserung_zwei_monate :
    aeusserungRechtzeitig ⟨2022, 3, 1⟩ ⟨2022, 5, 1⟩ = .ja ∧
    aeusserungRechtzeitig ⟨2022, 3, 1⟩ ⟨2022, 5, 2⟩ = .offen := by
  decide

theorem tirLRH_aeusserung_vor_fassung :
    aeusserungRechtzeitig ⟨2018, 3, 1⟩ ⟨2018, 3, 2⟩ = .offen := by
  decide

/-- Erst nach dem Verschiebungsfenster von sieben Tagen ist die Äußerung verspätet; in der COVID-Zeit bleibt sie `offen`. -/
theorem tirLRH_aeusserung_nein_nach_fenster :
    aeusserungRechtzeitig ⟨2022, 3, 1⟩ ⟨2022, 5, 10⟩ = .nein ∧
    aeusserungRechtzeitig ⟨2020, 3, 1⟩ ⟨2020, 7, 10⟩ = .offen := by
  decide

theorem tirLRH_massnahmen_ohne_empfehlung :
    massnahmenFrist ⟨2020, 6, 1⟩ false = .offen := rfl

theorem tirLRH_massnahmen_mit_empfehlung :
    massnahmenFrist ⟨2020, 6, 1⟩ true = .frist (Datum.plusMonate ⟨2020, 6, 1⟩ 12) := rfl

theorem tirLRH_massnahmen_zwoelf_monate :
    Datum.plusMonate ⟨2020, 6, 1⟩ 12 = ⟨2021, 6, 1⟩ := by
  decide

theorem tirLRH_gemeinde_bericht_jahresende :
    gemeindeBerichtRechtzeitig 2025 ⟨2025, 12, 31⟩ = .ja ∧
    gemeindeBerichtRechtzeitig 2025 ⟨2026, 1, 1⟩ = .offen := by
  decide

theorem tirLRH_taetigkeitsbericht_15_april :
    taetigkeitsberichtRechtzeitig 2024 ⟨2025, 4, 15⟩ = .ja ∧
    taetigkeitsberichtRechtzeitig 2024 ⟨2025, 4, 16⟩ = .offen := by
  decide

end AustrianLawLean.TirLRHG.Berichte
