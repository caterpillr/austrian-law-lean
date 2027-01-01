import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Hinweisgeberschutzgesetz: Meldestellen, Fristen, Schutz und Strafen

Keine Rechtsauskunft. Siehe README.

Stand: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20001357, 1. Jänner 2027 (Dokumentnummern `LNO…`). Die hier
modellierten Bestimmungen stehen seit 4. November 2022 unverändert im Wortlaut (LGBl. Nr. 63/2022). Die Novelle LGBl. Nr. 32/2023 (ab 30. Juni 2023) hat § 0, § 21 und § 22 Abs 3 geändert; § 22 Abs 1 und 2 blieben gleich (Vorfassung bis 29. Juni 2023 ohne Änderung in diesen Absätzen; aktuelle Fassung `LNO40068128`).

Fassung: Gesetzesnummer `20001357`, § 1 (`LNO40063860`), § 2 (`LNO40063861`), § 3 (`LNO40063862`), § 4 (`LNO40063863`), § 5 (`LNO40063864`), § 6 (`LNO40063865`), § 7 (`LNO40063866`), § 8 (`LNO40063867`), § 9 (`LNO40063868`), § 10 (`LNO40063869`), § 11 (`LNO40063870`), § 12 (`LNO40063871`), § 13 (`LNO40063872`), § 14 (`LNO40063873`), § 15 (`LNO40063874`), § 16 (`LNO40063875`), § 17 (`LNO40063876`), § 18 (`LNO40063877`), § 19 (`LNO40063878`), § 20 (`LNO40063879`), § 21 (`LNO40068127`), § 22 (`LNO40068128`).

Zitate (Auszüge, im RIS geprüft, Dokumentnummern der Bestimmung):
* § 5 Abs 2 (`LNO40063864`): „nur insoweit, als hinweisgebende Personen Anspruch auf Schutz nach den Bestimmungen des 4. Abschnitts haben, wenn ihre Identität ohne ihr Zutun anderen bekannt wird“.
* § 9 Abs 1 Z 2 (`LNO40063868`): „mindestens 10 000 Einwohnerinnen oder Einwohner haben und mindestens 50 Arbeitnehmerinnen oder Arbeitnehmer beschäftigen“.
* § 10 Abs 1 Z 2 und Z 4 (`LNO40063869`): „binnen sieben Tagen nach Eingang der Meldung schriftlich zu bestätigen“; „spätestens drei Monate ab der Bestätigung des Eingangs der Meldung“.
* § 13 Abs 2 Z 4 (`LNO40063872`): „spätestens drei Monate oder, in hinreichend begründeten Fällen sechs Monate, ab der Bestätigung des Eingangs der Meldung“.
* § 17 (`LNO40063876`): „mit einer Geldstrafe bis zu € 5 000,--“.
* § 22 Abs 2 (`LNO40068128`): „erst ab dem 18. Dezember 2023 anwendbar“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Abgrenzung:** Der Bund (HSchG) und private Arbeitgeber ohne Bezug zum Land fallen nicht unter dieses Gesetz. Das Land
Niederösterreich ist immer verpflichtet (§ 9 Abs 1 Z 1).

## Geltungsbeginn

§ 22 Abs 1: Das Gesetz gilt seit dem Tag nach der Kundmachung, im RIS seit 4. November 2022. Für die Einrichtung der Stellen
war eine Übergangsfrist von drei Monaten vorgesehen; sie ist abgelaufen, das Modul rechnet sie nicht mehr.
§ 22 Abs 2: Die §§ 9 bis 11 gelten für private juristische Personen mit weniger als 250 Beschäftigten erst ab dem 18. Dezember 2023.
§ 22 Abs 3 (seit 30. Juni 2023): das Inkrafttreten des § 21 (Umsetzungshinweis); ohne Folgen für die Fristen.

## Rechtsprechung

Suchwortabfragen im RIS am 1. Jänner 2027 (Justiz, Vwgh, Vfgh, Lvwg; Rechtssätze und Entscheidungstexte). „Hinweisgeber“ ergibt Treffer, darunter
Justiz Rechtssätze 1 (RS0133423, zur StPO) und Entscheidungstexte 12, Vwgh Entscheidungstexte 7, Vfgh Entscheidungstexte 1, Lvwg 3.
„Hinweisgeberschutzgesetz“ ergibt Justiz Entscheidungstexte 1 (OLG Graz 7 Ra 39/25x) und Lvwg 1 (LVwG NÖ LVwG-AV-1193/002-2025, Normen: VVG § 4).
Gesichtet wurden nur Gericht, Zahl, Datum und angeführte Normen, nicht die Volltexte; keiner dieser Treffer führt dort das Gesetz dieses Moduls
an. Eine Suche nach einzelnen Paragraphen ist nicht erfolgt. Auf keine Entscheidung stützt sich das Modul.

## Befunde

* **Gemeinden brauchen beide Schwellen:** Nach § 9 Abs 1 Z 2 sind Gemeinden nur pflichtig, wenn sie mindestens 10 000 Einwohner *und* mindestens
  50 Arbeitnehmer haben. Die Einwohnerzahl ist eine Eingabe (Volkszählung); eine Gemeinde mit 9 999 Einwohnern bleibt frei (`noe_gemeinde_grenze`).
* **Die Rückmeldefrist läuft nicht überall vom gleichen Tag:** Intern (§ 10 Abs 1 Z 4) und extern (§ 13 Abs 2 Z 4) zählt sie erst ab der
  Bestätigung des Eingangs. Fehlt die Bestätigung, nennt der Text keinen Beginn: das Modul gibt `none` (nicht geregelt), keine Frist
  (`noe_rueckmeldung_beginn`). Der Vergleich mit Vorarlberg, wo die Frist ab dem Eingang läuft, steht im Modul `VbgHSchG`.
* **Die interne Bestätigung kennt keinen Ausnahmefall:** Nach § 10 Abs 1 Z 2 ist jeder Eingang zu bestätigen. Bei der externen Stelle
  (§ 13 Abs 2 Z 2) gibt es Verzicht und Gefährdung der Identität als Ausnahmen (`noe_externe_bestaetigung`).
* **Anonyme Meldungen:** Nach § 5 Abs 2 gilt das Gesetz für sie nur, soweit nach dem 4. Abschnitt Schutz besteht, wenn die Identität ohne
  Zutun bekannt wird. Die Fristen der §§ 10 und 13 gelten dafür nicht; das Modul gibt `none` (`noe_anonym`).
* **Keine Anspruchsfrist in NÖ:** Anders als Vorarlberg (§ 17) nennt das NÖ Gesetz selbst für den Schadenersatz bei Vergeltung keine Frist (§ 15); die allgemeine Verjährung ist nicht geprüft.
  Das Modul führt dafür keine Frist ein.

**Annahmen und Lesarten:**
* *Lesart (Fristen):* Der Tag des Eingangs oder der Bestätigung zählt nicht mit; eine Frist in Tagen oder Monaten endet am rechnerischen
  Tag, bei Wochenende oder Feiertag am nächsten Werktag (`fristEnde`: beide Enden, dazwischen `offen`).
* *Lesart (§ 22 Abs 2):* „Beschäftigten“ (§ 22) und „Arbeitnehmerinnen oder Arbeitnehmer“ (§ 9) werden gleich gezählt; die Zahl ist eine Eingabe.
* *Lesart (§ 6 Abs 2):* Die Verhältnismäßigkeit bezieht sich auf beide Gründe (a und b). Ohne ausdrückliche Zustimmung ist das Ergebnis nie `ja`:
  Nach § 6 Abs 2 darf nur offengelegt werden, wenn alle Voraussetzungen erfüllt sind, und § 6 Abs 3 (Unterrichtung) ist nicht modelliert.
* *Lesart (Vermutung § 16 Abs 1):* Gegenbeweis ist ein Ergebnis der Prüfung durch die Behörde oder das Gericht (Wertung).

## Nicht modelliert

§ 1 (Zweck), § 2 (Begriffe), § 3 (Persönlicher Geltungsbereich, außer den Eingaben `beruflich` und § 5), § 4 (Sachlicher Geltungsbereich, Unionsrecht
und die Ausnahmen des Abs 5), § 6 Abs 1 und 3 bis 4 (Vertraulichkeit, Unterrichtung, Offenlegung in der Stelle), § 7 (Dokumentation), § 9 Abs 2 bis 6
(Gestaltung des Systems, Betrieb, Mündlichkeit), § 10 Abs 1 Z 1 und 3, Abs 2 und 3 (Folgemaßnahmen, Nachfragen, Zurückweisung), § 11 (Information),
§ 12 (Externe Stelle, Vorrang der internen Stelle), § 13 Abs 1, Abs 2 Z 1 und Z 3, Abs 3 bis 8 (Verfahren, Zurückweisung, Weiterleitung; ohne die Fristen),
§ 14 (Veröffentlichung), § 15 Abs 2 (Katalog der Vergeltungsmaßnahmen, Schadenersatz, ohne Frist), § 16 Abs 2 (Haftung: es gilt dann die Schutzwürdigkeit
des § 5 Abs 1), § 18 (Datenschutz), § 19 (Evaluierung, Bericht), § 20 (Eigener Wirkungsbereich der Gemeinden), § 21 (Umsetzungshinweis).

@nicht-modelliert 20001357/p1: Zweck und Gegenstand, keine Rechtsfolge
@nicht-modelliert 20001357/p21: Umsetzungshinweis zur Richtlinie (EU) 2019/1937, ohne Rechtsfolge für die Fristen
@nicht-modelliert 20001357/p22/abs1: Inkrafttreten und Übergangsfrist von drei Monaten für die Einrichtung (abgelaufen, Februar 2023)
@nicht-modelliert 20001357/p2: Begriffsbestimmungen
@nicht-modelliert 20001357/p3: Personenkreis, nur als Eingabe `beruflich`
@nicht-modelliert 20001357/p4: Sachlicher Geltungsbereich, Unionsrecht
@nicht-modelliert 20001357/p6/abs1: Vertraulichkeit der Identität, Grundsatz ohne Frist
@nicht-modelliert 20001357/p6/abs3: Unterrichtung vor der Offenlegung, ohne Frist
@nicht-modelliert 20001357/p6/abs4: Offenlegung der Meldung innerhalb der Stelle, Verbot
@nicht-modelliert 20001357/p7: Dokumentation und Aufbewahrung, ohne Frist
@nicht-modelliert 20001357/p9/abs2: Gestaltung des internen Systems, Anreiz
@nicht-modelliert 20001357/p9/abs3: Gemeinsame interne Stelle der Gemeinden
@nicht-modelliert 20001357/p9/abs4: Betrauung und Auftragsverarbeiter
@nicht-modelliert 20001357/p9/abs5: Sicherheit des internen Systems
@nicht-modelliert 20001357/p9/abs6: Mündliche Meldung, Formen
@nicht-modelliert 20001357/p10/abs1/satz1: Einleitungssatz der Aufzählung der Pflichten, mit Z 2 und Z 4 gerechnet
@nicht-modelliert 20001357/p10/abs1/z1: Entgegennahme und Dokumentation
@nicht-modelliert 20001357/p10/abs1/z3: Folgemaßnahmen
@nicht-modelliert 20001357/p10/abs2: Nachfragen, ohne Frist
@nicht-modelliert 20001357/p10/abs3: Zurückweisung und offenkundig falsche Meldungen
@nicht-modelliert 20001357/p11: Informationspflicht der internen Stelle
@nicht-modelliert 20001357/p12: Externe Stelle, Weisungsfreiheit, Vorrang der internen Stelle
@nicht-modelliert 20001357/p13/abs1: Form der Meldung extern
@nicht-modelliert 20001357/p13/abs2/satz1: Einleitungssatz der Aufzählung der Pflichten der externen Stelle, mit Z 2 und Z 4 gerechnet
@nicht-modelliert 20001357/p13/abs2/z1: Entgegennahme und Dokumentation extern
@nicht-modelliert 20001357/p13/abs2/z3: Folgemaßnahmen und Weiterleitung extern
@nicht-modelliert 20001357/p13/abs3: Betriebs- und Geschäftsgeheimnisse
@nicht-modelliert 20001357/p13/abs4: Zurückweisung extern
@nicht-modelliert 20001357/p13/abs5: Nachfragen
@nicht-modelliert 20001357/p13/abs6: Weiterleitung an andere Stellen
@nicht-modelliert 20001357/p13/abs7: Unterstützung
@nicht-modelliert 20001357/p13/abs8: Unterstützung durch das Amt der Landesregierung
@nicht-modelliert 20001357/p14: Veröffentlichung der Informationen
@nicht-modelliert 20001357/p15/abs2: Schadenersatz, Anspruch ohne Frist
@nicht-modelliert 20001357/p16/abs2: Haftungsbefreiung, folgt der Schutzwürdigkeit des § 5 Abs 1
@nicht-modelliert 20001357/p17/z1: Behinderung und Druck durch mutwillige Verfahren, Tatbestand
@nicht-modelliert 20001357/p17/z2: Verstoß gegen die Vertraulichkeit, Tatbestand
@nicht-modelliert 20001357/p17/z3: Wissentlich falsche Informationen, Tatbestand
@nicht-modelliert 20001357/p17/z4: Vergeltung, Tatbestand
@nicht-modelliert 20001357/p18: Verarbeitung personenbezogener Daten
@nicht-modelliert 20001357/p19: Evaluierung, Statistik, Berichtspflicht
@nicht-modelliert 20001357/p20: Eigener Wirkungsbereich
@nicht-modelliert 20001357/p22/abs3: Inkrafttreten § 21

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 8, 9, 10, 13, 15, 16, 17, 22 NÖ Hinweisgeberschutzgesetz | `noe_gemeinde_grenze`, `noe_rueckmeldung_beginn`, `noe_uebergang_privat`

namespace AustrianLawLean.NOeHSchG.Hinweisgeber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Zeitliche Geltung -/

/-- `Datum.toTag` zählt die Tage ab dem 1. Jänner 1600; davor gibt es keine Antwort. -/
def zaehlbar (d : Datum) : Bool := 1600 ≤ d.jahr

/-- § 22 Abs 1: Das Gesetz gilt ab dem Tag nach der Kundmachung, im RIS seit 4. November 2022. Eingänge davor fallen nicht unter das Gesetz. -/
def inkrafttreten : Datum := ⟨2022, 11, 4⟩

/-- § 22 Abs 2: Für §§ 9 bis 11 bei privaten juristischen Personen mit weniger als 250 Beschäftigten gilt dieser Tag als erster Tag. -/
def privatFristTag : Datum := ⟨2023, 12, 18⟩

/-- § 22 Abs 2: Steht der Zeitpunkt der Pflicht einer privaten juristischen Person mit weniger als 250 Beschäftigten am Tag `tag` entgegen?
    `nein`: vor dem 18. Dezember 2023 ja; `ja`: dieser Satz steht nicht entgegen; `offen`: der Tag ist nicht zählbar.
    Die Zahl der Beschäftigten ist eine Eingabe (Lesart: gleiche Zählung wie in § 9). Der Satz betrifft nur die §§ 9 bis 11.
    @key 20001357/p22/abs2 -/
def uebergangPrivat (privat : Bool) (beschaeftigte : Nat) (tag : Datum) : Wertung :=
  if !zaehlbar tag then .offen
  else if privat && beschaeftigte < 250 && tag.toTag < privatFristTag.toTag then .nein
  else .ja

/-- Beispiel: Eine private Einrichtung mit 249 Beschäftigten ist am 17. Dezember 2023 noch nicht an §§ 9 bis 11 gebunden (`nein`), am 18. Dezember 2023
    steht der Satz nicht mehr entgegen (`ja`). Für Einrichtungen mit 250 Beschäftigten und für öffentliche Stellen gilt er nicht. -/
theorem noe_uebergang_privat :
    uebergangPrivat true 249 ⟨2023, 12, 17⟩ = .nein ∧
    uebergangPrivat true 249 ⟨2023, 12, 18⟩ = .ja ∧
    uebergangPrivat false 249 ⟨2023, 12, 17⟩ = .ja ∧
    uebergangPrivat true 250 ⟨2023, 12, 17⟩ = .ja := by decide +kernel

/-! ## Interne Meldestelle: wer ist verpflichtet (§ 9 Abs 1) -/

/-- Rechtsträger nach § 9 Abs 1. Die Zahlen sind Eingaben (Tatsachen, kein Standardwert). -/
inductive Rechtstraeger where
  /-- Das Land Niederösterreich (Z 1): immer verpflichtet. -/
  | land
  /-- Eine Gemeinde (Z 2), mit Einwohnerzahl (Volkszählung) und Zahl der Arbeitnehmer. -/
  | gemeinde (einwohner arbeitnehmer : Nat)
  /-- Ein Gemeindeverband (Z 3), mit Zahl der Arbeitnehmer. -/
  | gemeindeverband (arbeitnehmer : Nat)
  /-- Ein Selbstverwaltungskörper (Z 4): `landesgesetz` sagt, ob er durch Landesgesetz eingerichtet ist (Tatsache), mit Zahl der
      Arbeitnehmer. -/
  | selbstverwaltung (landesgesetz : Bool) (arbeitnehmer : Nat)
  /-- Eine sonstige juristische Person (Z 5): `landesrecht` sagt, ob sie durch Landesgesetz eingerichtet ist oder ihr
      Organisationsrecht durch Landesgesetz geregelt wird (Tatsache), mit Zahl der Arbeitnehmer. Eine gewöhnliche GmbH nach
      Bundesrecht ist das nicht; für sie kommt das Bundesgesetz in Betracht (nicht geprüft). -/
  | sonstige (landesrecht : Bool) (arbeitnehmer : Nat)

/-- § 9 Abs 1: Ist der Rechtsträger verpflichtet, ein internes Hinweisgebersystem einzurichten? Gemeinden müssen beide Schwellen erreichen
    (10 000 Einwohner und 50 Arbeitnehmer), die übrigen Rechtsträger die Zahl der Arbeitnehmer; Z 4 und Z 5 außerdem den Bezug zum
    Landesgesetz. `nein` nur, wenn eine Schwelle unterschritten ist oder der Bezug fehlt (`nein` heißt nur: nicht nach diesem Gesetz).
    Der Zeitpunkt des § 22 Abs 2 ist nicht hier, sondern in `uebergangPrivat`.
    @key 20001357/p9/abs1 -/
def internePflicht : Rechtstraeger → Wertung
  | .land => .ja
  | .gemeinde e a => if e < 10000 ∨ a < 50 then .nein else .ja
  | .gemeindeverband a => if a < 50 then .nein else .ja
  | .selbstverwaltung l a => if !l || a < 50 then .nein else .ja
  | .sonstige l a => if !l || a < 50 then .nein else .ja

/-- Schwellen des § 9 Abs 1: Eine Gemeinde mit 9 999 Einwohnern oder 49 Arbeitnehmern ist frei, 10 000 und 50 nicht. Gemeindeverbände und sonstige
    Stellen haben nur die Arbeitnehmerschwelle, Selbstverwaltungskörper und sonstige Personen brauchen den Bezug zum Landesgesetz. -/
theorem noe_gemeinde_grenze :
    internePflicht (.gemeinde 9999 60) = .nein ∧
    internePflicht (.gemeinde 10000 49) = .nein ∧
    internePflicht (.gemeinde 10000 50) = .ja ∧
    internePflicht (.gemeindeverband 49) = .nein ∧
    internePflicht (.gemeindeverband 50) = .ja ∧
    internePflicht (.selbstverwaltung true 49) = .nein ∧
    internePflicht (.selbstverwaltung true 50) = .ja ∧
    internePflicht (.selbstverwaltung false 50) = .nein ∧
    internePflicht (.sonstige true 49) = .nein ∧
    internePflicht (.sonstige true 50) = .ja ∧
    internePflicht (.sonstige false 50) = .nein := by decide +kernel

/-! ## Eingang, Bestätigung und Rückmeldung -/

/-- Eine eingegangene Meldung. `bestaetigt` ist der Tag der Bestätigung, `none` heißt: nicht bestätigt (Tatsache). -/
structure Meldung where
  /-- Tag des Eingangs. -/
  einlangen : Datum
  /-- Anonyme Meldungen: § 5 Abs 2 lässt das Gesetz für sie nur für den Schutz nach dem 4. Abschnitt gelten; die Fristen der §§ 10 und 13 gelten dann nicht (`none`). -/
  anonym : Bool
  /-- Tag der Bestätigung des Eingangs, falls erfolgt. -/
  bestaetigt : Option Datum

/-- Das Ende einer Frist ab dem rechnerischen Tag `rechnerisch`: beide möglichen Enden, dazwischen `offen` (Lesart, siehe Kopf). -/
def fristEnde (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- Die Voraussetzung, dass der Eingang zählbar ist und nach dem Inkrafttreten liegt. -/
def eingangGilt (m : Meldung) : Bool :=
  !m.anonym && zaehlbar m.einlangen && !(m.einlangen.toTag < inkrafttreten.toTag)

/-- § 10 Abs 1 Z 2: Die interne Stelle bestätigt das Einlangen binnen sieben Tagen nach Eingang. Ausnahmen kennt die Vorschrift nicht.
    `none`: anonym oder nicht zählbar. Vorausgesetzt ist, dass die Stelle nach § 9 verpflichtet ist (`internePflicht`) und § 22 Abs 2 nicht entgegensteht
    (`uebergangPrivat`); die Frist rechnet das Modul nicht gegen diese Voraussetzungen.
    @key 20001357/p10/abs1/z2 -/
def interneBestaetigungEnde (m : Meldung) : Option Ende :=
  if eingangGilt m then some (fristEnde (m.einlangen.plusTage 7)) else none

/-- § 10 Abs 1 Z 4 (Voraussetzung wie bei Z 2, siehe `interneBestaetigungEnde`): Rückmeldung spätestens drei Monate ab der Bestätigung des Eingangs. Fehlt die Bestätigung, nennt der Text keinen Beginn:
    `none` (nicht geregelt). Eine Bestätigung vor dem Eingang ist unmöglich: ebenfalls `none`.
    @key 20001357/p10/abs1/z4 -/
def interneRueckmeldungEnde (m : Meldung) : Option Ende :=
  if !eingangGilt m then none else
  match m.bestaetigt with
  | none => none
  | some d => if !zaehlbar d || d.toTag < m.einlangen.toTag then none else some (fristEnde (d.plusMonate 3))

/-- § 10 Abs 1 Z 4 an einem Beispiel: Eingang Montag, 2. März 2026, bestätigt Donnerstag, 5. März 2026. Die Rückmeldung ist bis Freitag,
    5. Juni 2026 fällig; am Samstag, 6. Juni zu spät. Ohne Bestätigung gibt es keine Frist. -/
theorem noe_rueckmeldung_beginn :
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 5⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 6⟩ : Datum).toTag) = some .nein ∧
    interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ = none := by decide +kernel

/-- Wochenende: Bestätigung Freitag, 6. März 2026, Rückmeldung rechnerisch am Samstag, 6. Juni 2026; das Ende liegt zwischen Samstag, 6. Juni und
    Montag, 8. Juni (Lesart: beide Enden). Am 6. Juni ist es rechtzeitig, am 9. Juni zu spät. -/
theorem noe_rueckmeldung_wochenende :
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 6⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 6⟩ : Datum).toTag) = some .ja ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 6⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 7⟩ : Datum).toTag) = some .offen ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 6⟩⟩).map (fun e => e.rechtzeitig (⟨2026, 6, 9⟩ : Datum).toTag) = some .nein := by
  decide +kernel

/-- § 10 Abs 1 Z 2: Eingang am Montag, 2. März 2026; Bestätigung bis Montag, 9. März 2026. Am 10. März zu spät. -/
theorem noe_intern_bestaetigung :
    (interneBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    (interneBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some .nein := by
  decide +kernel

/-- Anonyme Meldungen: Das Gesetz gibt für sie keine Bestätigungs- und Rückmeldefrist (`none`). -/
theorem noe_anonym :
    interneBestaetigungEnde ⟨⟨2026, 3, 2⟩, true, none⟩ = none ∧
    interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, true, some ⟨2026, 3, 5⟩⟩ = none := by decide +kernel

/-! ## Externe Meldestelle (§ 13) -/

/-- § 13 Abs 2 Z 2: Die externe Stelle bestätigt das Einlangen binnen sieben Tagen, außer die hinweisgebende Person hat sich ausdrücklich
    dagegen ausgesprochen (`verzicht`) oder die Bestätigung würde ihre Identität gefährden (`identitaetGefaehrdet`). `ja`: zu bestätigen;
    `nein`: davon ist abzusehen; `none`: nicht geregelt (anonym oder nicht zählbar).
    @key 20001357/p13/abs2/z2 -/
def externeBestaetigungPflicht (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Wertung :=
  if eingangGilt m then some (Wertung.und (Wertung.ofBool (!verzicht)) (Wertung.nicht identitaetGefaehrdet)) else none

/-- Ende der sieben Tage, wenn zu bestätigen ist (ein `offen` zählt mit; das Ende ist dann nur vorläufig). Es ist nur die Höchstfrist: „unverzüglich“
    prüft das Modell nicht. -/
def externeBestaetigungEnde (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Ende :=
  match externeBestaetigungPflicht m verzicht identitaetGefaehrdet with
  | some .ja | some .offen => some (fristEnde (m.einlangen.plusTage 7))
  | _ => none

/-- § 13 Abs 2 Z 4: Die Rückmeldung ist spätestens drei Monate, in hinreichend begründeten Fällen sechs Monate, ab der Bestätigung zu erstatten.
    Wie intern fehlt ohne Bestätigung der Beginn (`none`). `begruendet` ist die Wertung der hinreichenden Begründung; `offen` ergibt ein Ende zwischen
    beiden Fristen.
    @key 20001357/p13/abs2/z4 -/
def externeRueckmeldungEnde (m : Meldung) (begruendet : Wertung) : Option Ende :=
  if !eingangGilt m then none else
  match m.bestaetigt with
  | none => none
  | some d =>
    if !zaehlbar d || d.toTag < m.einlangen.toTag then none else some <|
    match begruendet with
    | .ja => fristEnde (d.plusMonate 6)
    | .nein => fristEnde (d.plusMonate 3)
    | .offen => Ende.offen (fristEnde (d.plusMonate 3)).frueh (fristEnde (d.plusMonate 6)).spaet

/-- Extern: Bestätigung am Montag, 2. März 2026, begründet bis Mittwoch, 2. September 2026, sonst bis Dienstag, 2. Juni 2026. -/
theorem noe_externe_rueckmeldung :
    (externeRueckmeldungEnde ⟨⟨2026, 2, 2⟩, false, some ⟨2026, 3, 2⟩⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 2, 2⟩, false, some ⟨2026, 3, 2⟩⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 2, 2⟩, false, some ⟨2026, 3, 2⟩⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 2, 2⟩, false, none⟩ .nein) = none := by decide +kernel

/-- Extern: Eingang am 2. März 2026. Verzicht oder Gefahr für die Identität heben die Bestätigung auf; ist die Gefahr offen,
    bleibt auch die Pflicht offen. -/
theorem noe_externe_bestaetigung :
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein = some .ja ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ true .nein = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ false .ja = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ false .offen = some .offen ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, true, none⟩ false .nein = none := by decide +kernel

/-- Die sieben Tage der externen Bestätigung: Eingang am Montag, 2. März 2026; bis Montag, 9. März rechtzeitig, am 10. März zu spät. Mit
    Verzicht gibt es keine Frist. -/
theorem noe_externe_bestaetigung_ende :
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some .nein ∧
    externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ true .nein = none := by decide +kernel

/-! ## Offenlegung (§ 8) -/

/-- § 8 Z 1: Die Person hat vorher intern oder extern gemeldet (`zuvorGemeldet`), und innerhalb der Rückmeldefrist wurden keine
    geeigneten Folgemaßnahmen getroffen, wobei die Frist am Tag `tag` abgelaufen ist. `folgemassnahmen`: `ja`, wenn es solche gibt.
    Ohne vorherige Meldung `nein`; ist die Frist nicht bestimmbar (`none`, etwa ohne Bestätigung) oder der Tag nicht zählbar, `offen`.
    @key 20001357/p8/z1 -/
def fristOhneFolgemassnahmen (zuvorGemeldet : Bool) (ende : Option Ende) (tag : Datum) (folgemassnahmen : Wertung) : Wertung :=
  if !zuvorGemeldet then .nein
  else match ende with
    | none => .offen
    | some e =>
      if !zaehlbar tag then .offen
      else Wertung.und (Wertung.nicht (e.rechtzeitig tag.toTag)) (Wertung.nicht folgemassnahmen)

/-- § 8: Die Offenlegung ist nach diesem Gesetz geschützt, wenn die Person schutzwürdig ist (`schutzwuerdig`, Einleitung) und einer
    der drei Fälle gilt: Z 1 (`z1`, siehe `fristOhneFolgemassnahmen`), Z 2 (`vergeltungOderAussichtslos`: hinreichender Grund zur
    Annahme, dass bei vorheriger externer Meldung Vergeltung droht oder wegen der Umstände wenig Aussicht auf wirksames Vorgehen
    besteht) oder Z 3 (`oeffentlicheGefahr`: der Verstoß kann eine unmittelbare oder offenkundige Gefährdung des öffentlichen
    Interesses darstellen). `nein` heißt: nicht nach diesem Gesetz geschützt.
    @key 20001357/p8/t1
    @key 20001357/p8/z2
    @key 20001357/p8/z3 -/
def offenlegungGeschuetzt (schutzwuerdig z1 vergeltungOderAussichtslos oeffentlicheGefahr : Wertung) : Wertung :=
  Wertung.und schutzwuerdig (Wertung.oder z1 (Wertung.oder vergeltungOderAussichtslos oeffentlicheGefahr))

/-- Beispiel Z 1: Rückmeldung bis 5. Juni 2026 fällig, keine geeignete Folgemaßnahme. Am 8. Juni ist Z 1 erfüllt, am 5. Juni noch
    nicht; mit Folgemaßnahme nicht; ohne vorherige Meldung nicht; ohne Frist offen. -/
theorem noe_offenlegung_nach_frist :
    fristOhneFolgemassnahmen true (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩) ⟨2026, 6, 8⟩ .nein = .ja ∧
    fristOhneFolgemassnahmen true (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩) ⟨2026, 6, 5⟩ .nein = .nein ∧
    fristOhneFolgemassnahmen true (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩) ⟨2026, 6, 8⟩ .ja = .nein ∧
    fristOhneFolgemassnahmen false none ⟨2026, 6, 8⟩ .nein = .nein ∧
    fristOhneFolgemassnahmen true none ⟨2026, 6, 8⟩ .nein = .offen := by decide +kernel

/-- Jeder der drei Fälle reicht allein, eine offene Wertung bleibt offen; ohne Schutzwürdigkeit kein Schutz. -/
theorem noe_offenlegung_faelle :
    offenlegungGeschuetzt .ja .ja .nein .nein = .ja ∧ offenlegungGeschuetzt .ja .nein .ja .nein = .ja ∧
    offenlegungGeschuetzt .ja .nein .nein .ja = .ja ∧ offenlegungGeschuetzt .ja .nein .nein .nein = .nein ∧
    offenlegungGeschuetzt .ja .nein .offen .nein = .offen ∧ offenlegungGeschuetzt .nein .ja .ja .ja = .nein := by decide +kernel

/-- Ohne Schutzwürdigkeit gibt es in keinem Fall Schutz. -/
theorem noe_offenlegung_ohne_schutzwuerdigkeit (z1 z2 z3 : Wertung) : offenlegungGeschuetzt .nein z1 z2 z3 = .nein := by
  unfold offenlegungGeschuetzt
  cases z1 <;> cases z2 <;> cases z3 <;> rfl

/-! ## Schutz der hinweisgebenden Person (§ 5) -/

/-- § 5 Abs 1 und 2: Schutz nach dem 4. Abschnitt hat, wer beruflich informiert ist (`beruflich`, § 3), zum Zeitpunkt der Meldung oder Offenlegung hinreichenden
    Grund zur Annahme hat, dass die Informationen wahr sind (`wahrAnzunehmen`), und der Verstoß in den Geltungsbereich fällt (`geltungAnzunehmen`).
    Bei anonymen Meldungen gilt das Gesetz nur, wenn die Identität ohne Zutun bekannt wird (§ 5 Abs 2: „nur insoweit … wenn“): fehlt das, ist es `nein`.
    `identitaetOhneZutunBekannt` ist nur wahr, wenn die Identität ohne Zutun der Person bekannt wurde. Die Ausnahmen des § 4 Abs 5 prüft die
    Funktion nicht.
    @key 20001357/p5/abs1
    @key 20001357/p5/abs2 -/
def schutzberechtigt (beruflich wahrAnzunehmen geltungAnzunehmen : Wertung) (anonym identitaetOhneZutunBekannt : Bool) : Wertung :=
  if anonym && !identitaetOhneZutunBekannt then .nein
  else Wertung.und beruflich (Wertung.und wahrAnzunehmen geltungAnzunehmen)

/-- Alle drei Voraussetzungen tragen den Schutz; eine fehlende verneint ihn; bei einer anonymen Meldung ohne bekannte Identität gibt es keinen
    Schutz, auch wenn alles andere feststeht. -/
theorem noe_schutz :
    schutzberechtigt .ja .ja .ja false false = .ja ∧
    schutzberechtigt .nein .ja .ja false false = .nein ∧
    schutzberechtigt .ja .offen .ja false false = .offen ∧
    schutzberechtigt .ja .ja .ja true false = .nein ∧
    schutzberechtigt .ja .ja .ja true true = .ja := by decide +kernel

/-! ## Offenlegung der Identität (§ 6 Abs 2) -/

/-- § 6 Abs 1: Die Identität darf anderen nur mit ausdrücklicher Zustimmung der hinweisgebenden Person offengelegt werden (`zustimmung`; `ja`
    heißt: ausdrücklich erteilt). Ohne Zustimmung gilt die Ausnahme des § 6 Abs 2: Die Identität darf nur offengelegt werden, wenn die Offenlegung
    im Verfahren notwendig ist (`notwendig`) und im Hinblick auf die Rechte der betroffenen Person (`verhaeltnismaessigRechte`) und auf die
    Gefährdung der hinweisgebenden Person (`verhaeltnismaessigGefaehrdung`) verhältnismäßig ist. Bei Zustimmung gibt es `ja`. Ohne Zustimmung nennt
    § 6 Abs 2 eine notwendige Bedingung: Fehlt sie, ist es `nein`; ist sie erfüllt, bleibt es `offen`, weil § 6 Abs 3 nicht modelliert ist.
    Ist die Zustimmung offen, ist es `offen`.
    @key 20001357/p6/abs1
    @key 20001357/p6/abs2 -/
def identitaetOffenlegbar (zustimmung notwendig verhaeltnismaessigRechte verhaeltnismaessigGefaehrdung : Wertung) : Wertung :=
  match zustimmung with
  | .ja => .ja
  | .offen => .offen
  | .nein =>
    match Wertung.und notwendig (Wertung.und verhaeltnismaessigRechte verhaeltnismaessigGefaehrdung) with
    | .nein => .nein
    | _ => .offen

/-- Ohne Zustimmung: ein fehlender Grund ergibt `nein`, alle erfüllt ergibt `offen`, nie `ja`. Mit ausdrücklicher Zustimmung: `ja`, auch wenn die
    Gründe des § 6 Abs 2 fehlen. Ist die Zustimmung offen, bleibt auch das Ergebnis `offen`. -/
theorem noe_identitaet_offenlegbar :
    identitaetOffenlegbar .nein .nein .ja .ja = .nein ∧
    identitaetOffenlegbar .nein .ja .nein .ja = .nein ∧
    identitaetOffenlegbar .nein .ja .ja .ja = .offen ∧
    identitaetOffenlegbar .nein .ja .ja .offen = .offen ∧
    identitaetOffenlegbar .ja .nein .nein .nein = .ja ∧
    identitaetOffenlegbar .offen .nein .ja .ja = .offen := by decide +kernel

/-! ## Vergeltung und Beweislast (§ 15, § 16) -/

/-- § 15 Abs 1: Eine Maßnahme in Vergeltung einer gerechtfertigten Meldung (§ 5 Abs 1) ist rechtsunwirksam. `ja`: die Maßnahme ist unwirksam;
    die Wertung `gerechtfertigt` ist die Schutzwürdigkeit aus `schutzberechtigt`.
    @key 20001357/p15/abs1 -/
def massnahmeUnwirksam (vergeltung gerechtfertigt : Wertung) : Wertung :=
  Wertung.und vergeltung gerechtfertigt

/-- Unwirksam ist die Maßnahme nur, wenn sie Vergeltung ist und die Meldung gerechtfertigt war. -/
theorem noe_massnahme_unwirksam :
    massnahmeUnwirksam .ja .ja = .ja ∧ massnahmeUnwirksam .ja .nein = .nein ∧ massnahmeUnwirksam .nein .ja = .nein ∧
    massnahmeUnwirksam .ja .offen = .offen := by decide +kernel

/-- § 16 Abs 1: In einem Verfahren, in dem die hinweisgebende Person die Benachteiligung wegen ihrer Meldung geltend macht, wird vermutet, dass die
    Benachteiligung eine Vergeltung war, bis zum Beweis des Gegenteils. Ohne Geltendmachung greift die Vermutung nicht (`nein`). `gegenbeweis` ist
    die Wertung, ob der Gegenbeweis gelungen ist. `ja`: die Vermutung gilt; `nein`: sie ist widerlegt.
    @key 20001357/p16/abs1 -/
def vermutungVergeltung (geltendGemacht : Bool) (gegenbeweis : Wertung) : Wertung :=
  if !geltendGemacht then .nein else Wertung.nicht gegenbeweis

/-- Beispiel: Wird eine Benachteiligung geltend gemacht und der Gegenbeweis gelingt nicht, gilt die Vermutung; gelingt er, nicht. Ohne Geltendmachung
    greift sie nicht. -/
theorem noe_vermutung :
    vermutungVergeltung true .nein = .ja ∧
    vermutungVergeltung true .ja = .nein ∧
    vermutungVergeltung true .offen = .offen ∧
    vermutungVergeltung false .nein = .nein := by decide +kernel

/-! ## Strafen (§ 17) -/

/-- § 17: Verwaltungsübertretung, Geldstrafe bis 5 000 Euro (Bezirksverwaltungsbehörde). In Cent. Nur die Obergrenze: Tatbestand,
    Strafmündigkeit und Verschulden prüft das Modul nicht.
    @key 20001357/p17 -/
def hoechststrafeCent : Nat := 500000

/-- Ausgewiesen (entfaltet nur die Definition): 5 000 Euro sind 500 000 Cent. -/
theorem noe_strafe : hoechststrafeCent = 500000 := rfl

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: die Grenze 1600 in `zaehlbar` (technische Sperre, weil `Datum.toTag` erst ab 1600 zählt; kein
Geltungsfall liegt dort) und vertauschte Argumente von `Wertung.und` und `Wertung.oder`.
-/

/-- Inkrafttreten: am Tag selbst gilt das Gesetz, am Tag davor nicht. -/
example : eingangGilt ⟨⟨2022, 11, 4⟩, false, none⟩ = true ∧
    eingangGilt ⟨⟨2022, 11, 3⟩, false, none⟩ = false ∧
    uebergangPrivat true 10 ⟨1500, 1, 1⟩ = .offen ∧
    internePflicht .land = .ja ∧
    fristOhneFolgemassnahmen true (some (fristEnde ⟨2026, 6, 5⟩)) ⟨1500, 1, 1⟩ .nein = .offen ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 2⟩⟩).isSome = true ∧
    (interneRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 1⟩⟩).isSome = false ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 2⟩⟩ .nein).isSome = true ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 1⟩⟩ .nein).isSome = false := by
  decide +kernel

/-- Rückmeldung der externen Stelle: drei oder sechs Monate. -/
example : (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 4⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 8⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 6, 5⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 6, 8⟩ : Datum).toTag) = some .offen ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 9, 7⟩ : Datum).toTag) = some .offen ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 9, 8⟩ : Datum).toTag) = some .nein := by
  decide +kernel

end AustrianLawLean.NOeHSchG.Hinweisgeber
