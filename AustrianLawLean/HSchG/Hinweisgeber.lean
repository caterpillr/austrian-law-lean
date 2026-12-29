import AustrianLawLean.Grundlagen.Fristende

/-!
# HinweisgeberInnenschutzgesetz (HSchG): Geltung der internen Stelle, Fristen, Strafrahmen, Aufbewahrung, Vergeltung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetzesnummer 20012184, Fassung vom 28. Dezember 2026 (Abruf für diese Sitzung), CC BY 4.0. Dokumentnummern (NOR):
§ 0 `NOR40251224`, § 8 `NOR40251203`, § 9 `NOR40251204`, § 11 `NOR40251206`, § 13 `NOR40251208`, § 17 `NOR40251212`,
§ 23 `NOR40251218`, § 24 `NOR40251219`, § 28 `NOR40283208` (ab 24. Dezember 2026). Der RIS-Kopf nennt als Beginn des Gesetzes den 25. Februar 2023;
§ 28 Abs 2 setzt die §§ 11 bis 13 für Unternehmen und juristische Personen mit weniger als 250 Beschäftigten auf den 17. Dezember 2023.
Die RIS-Liste führt die modellierten Bestimmungen (§§ 8, 9, 11, 13, 17, 23, 24) in der Fassung ab dem 25. Februar 2023; die
Novelle BGBl. I Nr. 111/2024 betrifft § 5 Z 13 und § 28 Abs 2a, die Novelle BGBl. I Nr. 109/2026 § 3 Abs 3 Z 12, § 26 und § 28 Abs 3;
beide ändern nichts an den modellierten Bestimmungen, § 28 Abs 1 und 2 sind unverändert.

## Rechtsprechung

Keine. Abfragen in den Entscheidungstexten (Justiz, VwGH, VfGH) unter ‚HinweisgeberInnenschutzgesetz‘ und unter dem Kürzel
‚HSchG‘ ergaben keinen Treffer. Das RIS sucht die Norm in den Entscheidungstexten und nicht in den Rechtssätzen. Null Treffer
heißen nur, dass unter dieser Abfrage nichts verzeichnet ist. Die Rechtsprechung zu den Strafbestimmungen (§ 24) und zum
Vergeltungsschutz (§ 20) ist nicht abgefragt.

## Geltungsbeginn

Die Pflicht zu einem internen Hinweisgebersystem trifft Unternehmen und juristische Personen des öffentlichen Sektors mit mindestens
50 Beschäftigten oder in einem Bereich des § 3 Abs 2 (§ 11 Abs 1). ‚Unternehmen‘ sind nach § 5 Z 14 juristische Personen des
Privatrechts und rechtsfähige Personengesellschaften; ein Einzelunternehmen fällt nicht darunter, und welche Rechtsträger zum
öffentlichen Sektor zählen, bestimmt § 5 Z 7. Ob die Stelle ein solcher Rechtsträger ist, ist eine Eingabe. Für Stellen mit 250 oder mehr Beschäftigten gilt § 11 ab dem
Inkrafttreten (25. Februar 2023); die Übergangsfrist von sechs Monaten für die Einrichtung (§ 28 Abs 1 Satz 2) schiebt die Pflicht auf den
25. August 2023 (Lesart: Einrichtungsfrist). Für Stellen mit weniger als 250 Beschäftigten gilt § 11 ab dem 17. Dezember 2023 (§ 28 Abs 2);
ob bei ihnen die Sechs-Monats-Frist zusätzlich läuft, ist nicht eindeutig und wird hier nicht gerechnet (Lesart offen).

## Fristen

* § 9 Abs 1: Eingang eines schriftlichen Hinweises spätestens nach sieben Kalendertagen bestätigen.
* § 13 Abs 5 und § 17 Abs 2: Auf Ersuchen eine Zusammenkunft spätestens innerhalb von 14 Kalendertagen.
* § 13 Abs 9: Rückmeldung an die Hinweisgeberin spätestens drei Monate nach Entgegennahme (interne Stelle).
* § 17 Abs 6: Rückmeldung spätestens drei Monate, in hinreichend begründeten Fällen spätestens sechs Monate (externe Stelle).

Das Gesetz selbst sagt nichts zu freien Tagen. Das Modell rechnet deshalb mit der Regel für Erklärungsfristen aus
`Grundlagen.Fristende` (Voreinstellung `Fristfunktion.zivilrecht`: Art 5 EuFrÜb, § 903 Satz 3 ABGB): Ein Ende auf Samstag, Sonntag oder
Feiertag rückt auf den nächsten Werktag, der 24. Dezember ist kein freier Tag, beim Karfreitag bleibt das Ergebnis `offen`. Der Rahmen
ist ein Parameter (`regel`); wer für eine externe Stelle § 33 Abs 2 AVG anwenden will, gibt ihn an.
§ 9 Abs 1 verlangt die Bestätigung „unverzüglich“; die Frist von sieben Tagen ist nur die äußerste Grenze, die frühere Pflicht
ist nicht als Frist modelliert.

## Strafrahmen und Aufbewahrung

* § 24 (Verwaltungsübertretung): Geldstrafe bis 20 000 Euro, im Wiederholungsfall bis 40 000 Euro. Lesart: Der Strafsatz steht nach Z 4
  und gilt für Z 1 bis 4; der Text sagt es nicht ausdrücklich. Ist die Tat nach einer anderen Bestimmung mit strengerer Strafe bedroht,
  gilt der Satz nicht (das Modell gibt `none`; das heißt nicht straflos).
* § 8 Abs 11 Satz 1: personenbezogene Daten fünf Jahre ab der letztmaligen Verarbeitung aufbewahren und darüber hinaus, solange ein
  Verwaltungs-, Gerichts- oder Ermittlungsverfahren läuft. Lesart: Die Frist endet mit dem Jahrestag (der Jahrestag selbst zählt noch).

## Vergeltung

§ 23: Dass eine Maßnahme als Vergeltung erfolgte, ist nicht anzunehmen, wenn ein anderes Motiv überwiegt. Ohne dieses Gegenbild
bleibt die Vergeltung glaubhaft zu machen. Der Text macht sie nie allein durch das Fehlen eines Gegenbeweises zu ‚ja‘.

## Befunde

* `bestaetigung_grenze`: Fällt der siebte Tag auf den Feiertag 8. Dezember (Eingang 1. Dezember 2026), endet die Frist am
  9. Dezember: am 9. Dezember `ja`, am 10. Dezember `nein`.
* `bestaetigung_heiligabend`: Fällt der siebte Tag auf den 24. Dezember 2026 (Eingang 17. Dezember 2026), endet die Frist an diesem
  Tag (Art 5 EuFrÜb): am 25. Dezember `nein`.
* `bestaetigung_karfreitag`: Fällt der siebte Tag auf den Karfreitag (Eingang 19. März 2027), ist der 27. März `offen`.
* `rueckmeldung_extern_begruendet_offen`: Ob die Begründung für sechs Monate reicht, wird nicht von selbst entschieden. Solange offen,
  ist das Ergebnis nach drei Monaten `offen` und erst nach sechs Monaten `nein`.
* `vergeltung_ja_nur_glaubhaft`: `ja` gibt es nur, wenn die Glaubhaftmachung gelungen ist (Eingabe); ein überwiegendes anderes Motiv
  ergibt `nein`.
* `aufbewahrung_jahrestag`: Der Jahrestag der letzten Verarbeitung ist der letzte Tag der Aufbewahrungspflicht (Lesart).
* `internePflicht_grenzen`: Außerhalb der Bereiche des § 3 Abs 2 begründen 49 Beschäftigte keine Pflicht, 50 ab 17. Dezember 2023;
  249 ab 17. Dezember 2023; 250 ab 25. August 2023 (Ende der Sechs-Monats-Frist). Ohne Rechtsträger nach § 11 Abs 1 nie.

## Nicht modelliert

* § 2 (persönlicher Geltungsbereich), § 3 (sachlicher Geltungsbereich, Bereiche und Ausnahmen des Abs 6), § 4 (Verhältnis zu anderen
  Gesetzen): Tatbestandsfragen, die als Eingaben entscheiden; nicht als Regeln formalisiert.
* § 5 (Begriffe), § 6 (Schutzwürdigkeit: ‚hinreichende Gründe‘ ist eine Wertung), § 7 (Vertraulichkeit), § 8 Abs 1 bis 10 und 12
  (Datenschutz, Protokollierung), § 10 (Information), § 14 Abs 2 (Veröffentlichung), § 15 und § 16 (externe Stellen, Eignung),
  § 18 und § 19 (Überprüfung, Statistik): keine Frist und kein Ergebnis, das ein Ja oder Nein in einem Einzelfall ausmacht, oder
  Wertungen, die ein Gericht trifft.
* § 20 (Vergeltungsmaßnahmen, Rechtsunwirksamkeit und Schadenersatz), § 21 (Verfahrenshilfe), § 22 (Haftungsbefreiung): Rechtsfolgen ohne
  Zahl, Frist oder Betrag; Wertungen.
* § 24 Z 1 bis 3 (Behinderung, Vergeltung, Verletzung der Vertraulichkeit): der Strafsatz hängt an der Wortlautlesart (oben); die
  Tatbestände selbst sind nicht formalisiert.
* § 13 Abs 8 Satz 2 und § 17 Abs 5 (Bestätigung von Ergänzungen binnen sieben Kalendertagen): dieselbe Rechnung wie § 9 Abs 1, nicht als Satz ausgeführt.
* § 8 Abs 12 (Protokolldaten bis drei Jahre nach Entfall der Aufbewahrungspflicht): trifft jeden Verantwortlichen, auch private
  Unternehmen; nicht modelliert.
* § 19 Abs 2 (Jahresübersichten 31. März, Gesamtstatistik 31. Mai): Fristen für Behörden ohne Wirkung auf die Stellung der Hinweisgeberin.
* § 9 Abs 1 „unverzüglich“: nur die äußerste Grenze (sieben Tage) ist modelliert.
* § 28 Abs 4 (Evaluierung 2026): keine Rechtsfolge für Betroffene.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0, 8, 9, 11, 13, 17, 23, 24, 28 HSchG (Geltung der internen Stelle, Fristen, Strafrahmen, Aufbewahrung, Vergeltung) | `bestaetigung_grenze`, `rueckmeldung_extern_begruendet_offen`
namespace AustrianLawLean.HSchG.Hinweisgeber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 28 Abs 1 (Beginn laut RIS-Kopf: 25. Februar 2023). -/
def inkrafttretenGross : Datum := ⟨2023, 2, 25⟩

/-- § 28 Abs 2: §§ 11 bis 13 für Unternehmen und juristische Personen mit weniger als 250 Beschäftigten. -/
def inkrafttretenKlein : Datum := ⟨2023, 12, 17⟩

/-- § 28 Abs 1 Satz 2: Übergangsfrist von sechs Monaten ab dem Inkrafttreten für die Einrichtung (Lesart: die Pflicht gilt ab diesem Tag). -/
def uebergangsfristEnde : Datum := Datum.plusMonate inkrafttretenGross 6

/-- § 11 Abs 1 und § 28 Abs 1, 2: Pflicht zu einem internen Hinweisgebersystem. `istRechtstraegerNach11`: ‚Unternehmen‘ im Sinn
    des § 5 Z 14 oder juristische Person des öffentlichen Sektors (§ 5 Z 7); Eingabe. `beschaeftigte` ist die Zahl der Beschäftigten (bei
    wechselnder Zahl der Jahresdurchschnitt des Vorjahres, § 11 Abs 2), `bereich3Abs2` die Tatsache, dass ein Bereich des § 3 Abs 2 berührt ist (Eingabe).
    Ab 250 Beschäftigten gilt die Pflicht nach Ende der Sechs-Monats-Frist, darunter ab dem 17. Dezember 2023 (Lesart, siehe Dateikopf). -/
def internePflicht (istRechtstraegerNach11 : Bool) (beschaeftigte : Nat) (bereich3Abs2 : Bool) (tag : Datum) : Bool :=
  let beginn := if 250 ≤ beschaeftigte then uebergangsfristEnde else inkrafttretenKlein
  istRechtstraegerNach11 && (50 ≤ beschaeftigte || bereich3Abs2) && Datum.le beginn tag

/-- § 9 Abs 1 Satz 1: Eingang eines schriftlichen Hinweises „unverzüglich, spätestens“ nach sieben Kalendertagen bestätigen (nur die
    Grenze ist hier modelliert). Ein Verzicht der Hinweisgeberin und die Gefahr für ihre Identität (Satz 2) befreien; sie sind Eingaben. -/
def bestaetigungPflicht (verzichtet identitaetsGefahr : Bool) : Bool :=
  !(verzichtet || identitaetsGefahr)

/-- Ob eine Handlung am Tag `tag` rechtzeitig ist, wenn die Frist rechnerisch am Tag `rechnerisch` endet; `regel` ist der Rahmen der
    Verschiebung an freien Tagen. Vor dem Jahr 2000 `offen` (der Kalender zählt erst ab 2000). -/
def fristgerecht (regel : Fristende.Fristfunktion) (rechnerisch tag : Datum) : Wertung :=
  if rechnerisch.jahr < 2000 || tag.jahr < 2000 then .offen
  else (regel.ende (Fristende.argKalender .offen) rechnerisch.toTag).rechtzeitig tag.toTag

/-- § 9 Abs 1: Bestätigung rechtzeitig am Tag `tag`, wenn der Hinweis am Tag `eingang` einlangte. -/
def bestaetigungRechtzeitig (eingang tag : Datum) (regel : Fristende.Fristfunktion := .zivilrecht) : Wertung :=
  fristgerecht regel (Datum.plusTage eingang 7) tag

/-- § 13 Abs 5 und § 17 Abs 2: Auf Ersuchen spätestens innerhalb von 14 Kalendertagen eine Zusammenkunft. -/
def zusammenkunftRechtzeitig (ersuchen tag : Datum) (regel : Fristende.Fristfunktion := .zivilrecht) : Wertung :=
  fristgerecht regel (Datum.plusTage ersuchen 14) tag

/-- § 13 Abs 9 (interne Stelle): Rückmeldung spätestens drei Monate nach Entgegennahme. -/
def rueckmeldungIntern (eingang tag : Datum) (regel : Fristende.Fristfunktion := .zivilrecht) : Wertung :=
  fristgerecht regel (Datum.plusMonate eingang 3) tag

/-- § 17 Abs 6 (externe Stelle): drei Monate, in hinreichend begründeten Fällen sechs Monate. `begruendet` ist die Wertung, ob der
    Fall hinreichend begründet ist; `offen` heißt: das Ergebnis ist `ja` innerhalb von drei Monaten, `nein` nach sechs Monaten
    und sonst `offen`. -/
def rueckmeldungExtern (begruendet : Wertung) (eingang tag : Datum) (regel : Fristende.Fristfunktion := .zivilrecht) : Wertung :=
  let drei := fristgerecht regel (Datum.plusMonate eingang 3) tag
  let sechs := fristgerecht regel (Datum.plusMonate eingang 6) tag
  match begruendet with
  | .ja => sechs
  | .nein => drei
  | .offen => if drei = .ja then .ja else if sechs = .nein then .nein else .offen

/-- § 24 (Verwaltungsübertretung), Beträge in Cent: 20 000 Euro, im Wiederholungsfall 40 000 Euro. `none`, wenn eine andere Bestimmung
    mit strengerer Strafe gilt (dann trifft § 24 die Tat nicht; das heißt nicht straflos). -/
def verwaltungsstrafeHoechstbetrag (wiederholt andereStrengereStrafe : Bool) : Option Nat :=
  if andereStrengereStrafe then none
  else if wiederholt then some 4000000
  else some 2000000

/-- § 8 Abs 11 Satz 1: personenbezogene Daten sind fünf Jahre ab der letzten Verarbeitung aufzubewahren und darüber hinaus, soweit
    für ein bereits eingeleitetes Verfahren erforderlich (`verfahrenErforderlich`, Eingabe). Lesart: Der Jahrestag zählt noch zur Frist. -/
def aufbewahrungPflicht (letzteVerarbeitung tag : Datum) (verfahrenErforderlich : Bool) : Bool :=
  verfahrenErforderlich || Datum.le tag (Datum.plusJahre letzteVerarbeitung 5)

/-- § 23 Satz 1 und 2: Vergeltung ist glaubhaft zu machen (`glaubhaftGemacht`, Eingabe des Gerichts oder der Behörde). Ist ein anderes Motiv
    überwiegend, ist sie nicht anzunehmen (`nein`). Überwiegt keines, zählt die Glaubhaftmachung. Ist das Motiv offen, bleibt das Ergebnis
    `offen`, außer die Glaubhaftmachung ist schon misslungen (`nein`). -/
def vergeltungAnnahme (glaubhaftGemacht anderesMotivUeberwiegt : Wertung) : Wertung :=
  match anderesMotivUeberwiegt with
  | .ja => .nein
  | .nein => glaubhaftGemacht
  | .offen => if glaubhaftGemacht = .nein then .nein else .offen

/-- Ein Eingang am 1. Dezember 2026 hat den siebten Tag am 8. Dezember, einen Feiertag (Mariä Empfängnis). Das Ende rückt auf den
    9. Dezember: am 9. Dezember `ja`, am 10. Dezember `nein`. Ein Eingang am 30. November 2026 endet am 7. Dezember, einem Montag ohne
    Verschiebung: am 8. Dezember `nein`. -/
theorem bestaetigung_grenze :
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = .ja ∧
    bestaetigungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = .nein ∧
    bestaetigungRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 12, 8⟩ = .nein := by decide +kernel

/-- Eingang am 17. Dezember 2026: der siebte Tag ist der 24. Dezember, nach Art 5 EuFrÜb kein freier Tag. -/
theorem bestaetigung_heiligabend :
    bestaetigungRechtzeitig ⟨2026, 12, 17⟩ ⟨2026, 12, 24⟩ = .ja ∧
    bestaetigungRechtzeitig ⟨2026, 12, 17⟩ ⟨2026, 12, 25⟩ = .nein := by decide +kernel

/-- Eingang am 19. März 2027: der siebte Tag ist der Karfreitag, ob er verschiebt, ist offen. -/
theorem bestaetigung_karfreitag :
    bestaetigungRechtzeitig ⟨2027, 3, 19⟩ ⟨2027, 3, 27⟩ = .offen := by decide +kernel

/-- Eine Begründung, die offen ist, ergibt nach drei Monaten `offen` und erst nach sechs Monaten `nein`. -/
theorem rueckmeldung_extern_begruendet_offen :
    rueckmeldungExtern .offen ⟨2026, 1, 15⟩ ⟨2026, 6, 1⟩ = .offen ∧
    rueckmeldungExtern .offen ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = .nein := by decide +kernel

/-- Ohne gelungene Glaubhaftmachung ist die Vergeltung nie `ja` (§ 23 Satz 1). -/
theorem vergeltung_ja_nur_glaubhaft (g a : Wertung) : vergeltungAnnahme g a = .ja → g = .ja := by
  cases g <;> cases a <;> decide

/-- Der Jahrestag der letzten Verarbeitung ist der letzte Tag der Pflicht (Lesart). -/
theorem aufbewahrung_jahrestag :
    aufbewahrungPflicht ⟨2026, 12, 28⟩ ⟨2031, 12, 28⟩ false = true ∧
    aufbewahrungPflicht ⟨2026, 12, 28⟩ ⟨2031, 12, 29⟩ false = false := by decide +kernel

/-- Die Pflicht zur internen Stelle außerhalb des § 3 Abs 2: 49 Beschäftigte nie, 50 erst ab 17. Dezember 2023, 250 erst ab 25. August 2023
    (Ende der Sechs-Monats-Frist). Ein Einzelunternehmen (`false`) trifft sie nicht. -/
theorem internePflicht_grenzen :
    internePflicht true 49 false ⟨2030, 1, 1⟩ = false ∧
    internePflicht true 50 false ⟨2023, 12, 16⟩ = false ∧
    internePflicht true 50 false ⟨2023, 12, 17⟩ = true ∧
    internePflicht true 249 false ⟨2023, 2, 25⟩ = false ∧
    internePflicht true 250 false ⟨2023, 8, 24⟩ = false ∧
    internePflicht true 250 false ⟨2023, 8, 25⟩ = true ∧
    internePflicht false 250 false ⟨2023, 8, 25⟩ = false := by decide +kernel

/-- Beispiele für die Strafe, die Bestätigungspflicht und die Vergeltung. -/
example : verwaltungsstrafeHoechstbetrag false true = none := rfl
example : verwaltungsstrafeHoechstbetrag true false = some 4000000 := rfl
example : bestaetigungPflicht true false = false := rfl
example : vergeltungAnnahme .nein .ja = .nein := rfl
example : vergeltungAnnahme .ja .nein = .ja := rfl
example : vergeltungAnnahme .ja .offen = .offen := rfl
example : vergeltungAnnahme .nein .offen = .nein := rfl

end AustrianLawLean.HSchG.Hinweisgeber
