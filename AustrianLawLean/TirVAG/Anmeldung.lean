import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Veranstaltungsgesetz 2003: Anmeldepflicht, Anmeldefristen, Strafrahmen (§§ 4, 6, 32)

Fassung: RIS, Landesrecht konsolidiert, Gesetzesnummer 20000208, Dokumentnummer LTI30000209 (Kopf); Kundmachung
„LGBl.Nr. 86/2003“, zuletzt geändert durch LGBl. Nr. 39/2025; Inkrafttreten 1. Dezember 2003. Die Paragraphen wurden
am 23. Dezember 2026 je Dokumentnummer gelesen (§ 4: LTI40052286, § 6: LTI40052288, § 32: LTI40049217, § 33: LTI40049218). CC BY 4.0.

Wortlaut (RIS, Auszug):

§ 4 Abs 1: „Öffentliche Veranstaltungen sind bei der nach § 25 Abs. 1 zuständigen Behörde anzumelden, soweit im Abs. 2
nichts anderes bestimmt ist.“

§ 4 Abs 2 (Satz 1): „Sofern bei einer Veranstaltung nicht mehr als 1.000 Besucher erwartet werden und eine
Beeinträchtigung der Erfordernisse nach § 3 erfahrungsgemäß nicht zu erwarten ist, bedürfen keiner Anmeldung:“, danach
eine Aufzählung der Ausnahmen (lit a bis h; Spielautomaten nur mit Einschränkung). Die Aufzählung wird hier
nicht Wort für Wort modelliert (siehe „Nicht modelliert“).

§ 6 Abs 2: „Die Anmeldung muss spätestens vier Wochen vor dem geplanten Beginn bei der Behörde eingelangt sein;
abweichend davon beträgt die Anmeldefrist a) für Veranstaltungen, zu denen mehr als 1.000 Personen gleichzeitig
erwartet werden, sechs Wochen, b) für die Darbietung von Straßenmusik eine Woche.“

§ 32 Abs 1: „Wer eine Veranstaltung entgegen dem Verbot nach § 19 Abs. 1 lit. c durchführt, begeht eine
Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 22.000,– Euro zu
bestrafen.“

§ 32 Abs 3: „mit einer Geldstrafe bis zu 5.000,– Euro zu bestrafen.“

§ 32 Abs 2: Verwaltungsübertretung, wer unter anderem den Verpflichtungen nach den §§ 5 Abs. 5, 10 Abs. 4, 11 Abs. 1 und 2,
12 Abs. 1 und 4, 13 Abs. 1 und 2, 14, 16 oder 17 nicht nachkommt oder eine Veranstaltung „entgegen dem Verbot nach § 19
Abs. 1 lit. a, b oder d durchführt“; „mit einer Geldstrafe bis zu 15.000,– Euro zu bestrafen.“ Modelliert
ist von Abs 2 der Strafrahmen: die lit a (ohne Anmeldung oder trotz Untersagung) als eigener Fall, die lit b bis e zusammen.

## Geltungsbeginn

Das Gesetz trat am 1. Dezember 2003 in Kraft. Modelliert sind aber nur die am 23. Dezember 2026 geltenden Fassungen: §§ 4 und 6
in Kraft seit 24. Mai 2025 (LGBl. Nr. 39/2025), § 32 seit 6. Mai 2023 (LGBl. Nr. 38/2023). Die Entscheidungsfunktionen geben für
frühere Tage `none` bzw. `offen`, weil der frühere Wortlaut nicht gelesen ist. Zum Übergang beim Inkrafttreten 2003 ordnet § 33 Abs 1
an: „Die zum Zeitpunkt des Inkrafttretens dieses Gesetzes anhängigen Verfahren sind von den nach diesem Gesetz zuständigen Behörden
weiterzuführen.“ Nach § 33 Abs 2 bleiben rechtskräftige Bewilligungen und rechtmäßige Anmeldungen nach dem Tiroler
Veranstaltungsgesetz 1982 aufrecht.

## Rechtsprechung

Gesucht am 23. Dezember 2026 im RIS (LVwG, Suchworte ‚Tiroler Veranstaltungsgesetz‘, Tirol: 54 Treffer). Gelesen sind:

* VwGH 30. 9. 2024, Ra 2023/02/0164, ECLI:AT:VWGH:2024:RA2023020164.L01 (Rechtssatz zu §§ 3 und 7 TVG 2003 und zum Gesetz von 1982:
  keine Parteistellung der Nachbarn): keine der hier modellierten Regeln. Die übrigen Treffer der Volltextsuche beim VwGH sind nicht
  gelesen; beim VfGH ist nicht abgefragt.
* LVwG Tirol 6. 8. 2025, LVwG-2025/24/1693-1, ECLI:AT:LVWGTI:2025:LVwG.2025.24.1693.1 (§ 8 TVG, nachträgliche Maßnahmen): keine der
  hier modellierten Regeln.
* LVwG Tirol 14. 6. 2024, LVwG-2024/30/1099-7, ECLI:AT:LVWGTI:2024:LVwG.2024.30.1099.7, und 3. 7. 2024, LVwG-2024/24/1011-1,
  ECLI:AT:LVWGTI:2024:LVwG.2024.24.1011.1 (Veranstaltung ohne Anmeldung): Verfahren gegen Mitarbeiterinnen eingestellt, weil sie nicht
  Veranstalterin und bei einer juristischen Person nicht nach § 5 Abs 5 TVG verantwortlich waren (damalige Zählung, seit LGBl. Nr. 39/2025 § 5 Abs 6). Wer verantwortlich ist, ist nicht
  modelliert.
* LVwG Tirol 20. 6. 2024, LVwG-2024/45/1100-7, ECLI:AT:LVWGTI:2024:LVwG.2024.45.1100.7: ein Sommerfest eines Vereins diente
  gemeinnützigen und mildtätigen Zwecken und fiel unter § 4 Abs 2 lit b (zu den früheren Fassungen der §§ 4 und 6). Das Modell führt
  die Aufzählung als Eingabe; ob eine Litera erfüllt ist, entscheidet der Aufrufer.

Die übrigen Treffer sind nicht gelesen.

## Annahmen und Lesarten

1. **Schwelle (§ 4 Abs 2):** „nicht mehr als 1.000 Besucher“ schließt 1.000 ein. § 4 Abs 2 zählt erwartete Besucher, § 6 Abs 2 lit a
   gleichzeitig erwartete Personen; das sind zwei Eingaben.
2. **Beide abweichenden Fristen:** Straßenmusik mit mehr als 1.000 gleichzeitig erwarteten Personen: Das Gesetz sagt nicht,
   welche Frist gilt; beide werden gerechnet, gehen sie verschieden aus, ist die Antwort `offen`.
3. **Rückwärtsfrist:** Vier Wochen sind 28 Tage vor dem Beginn. Die Anmeldung geht an eine Verwaltungsbehörde. Fällt der Tag auf einen
   Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist zwischen ihm und dem letzten nicht freien Tag davor `offen`
   (`Grundlagen.Fristende.Fristfunktion.rueckwaertsBehoerde`): § 33 Abs 2 AVG verschiebt ein Fristende auf den nächsten Tag, und ob er auf
   eine zurückberechnete Frist spiegelbildlich anzuwenden ist, sagt der Text nicht. Gegenlesart: § 33 Abs 2 AVG gilt nur für
   verfahrensrechtliche Fristen (VwGH 95/18/0786); ist die Anmeldefrist materiellrechtlich, stünde etwa ein Samstag als letzter Tag fest.
4. **Wertungen:** Ob eine Beeinträchtigung „erfahrungsgemäß nicht zu erwarten ist“ und ob eine Litera der Aufzählung zutrifft (etwa
   „ortsüblich“, „lokalen Charakters“), entscheidet der Aufrufer (`Wertung`); bleibt es offen, kann auch die Antwort offen sein.

## Befunde

* § 32 Abs 2 lit b verweist auf § 5 Abs 5. LGBl. Nr. 39/2025 hat in § 5 einen neuen Abs 3 eingefügt und die Absätze 3 bis 6 zu 4 bis 7
  gemacht, ohne § 32 mitzuändern: Die Pflichten zum Geschäftsführer stehen seither in Abs 6, Abs 5 regelt Befugnisse der Behörde.
  Das Modell führt § 32 Abs 2 lit b bis e nur als gemeinsamen Fall und entscheidet den Verweis nicht.

## Nicht modelliert

* §§ 1 bis 3 (Geltungsbereich, öffentliche Veranstaltung): vorausgesetzt.
* In eigenen Modulen: §§ 5, 6a, 16 Abs 1, 18 Abs 2 (`TirVAG.Veranstalter`), §§ 7 und 9 (`TirVAG.Untersagung`), §§ 11 bis 15
  (`TirVAG.Betriebsanlage`), §§ 19 Abs 1 lit d und Abs 2, 21, 26a Abs 2 (`TirVAG.Filmalter`).
* Die Aufzählung des § 4 Abs 2 (lit a bis h) ist eine Eingabe (`ausnahmeListe`); § 4 Abs 3 (Feststellungsbescheid).
* § 6 Abs 1 und 3 bis 6 (Arten der Anmeldung, Inhalt, Unterlagen, elektronische Einbringung; lit f in `TirVAG.Veranstalter`);
  § 6b (Verhandlung).
* § 16 Abs 2, 3, 5, 6 und 8 (Verbot) und § 33 Abs 8 stehen in `TirVAG.Pflichten` und `TirVAG.Begriffe`; § 16 Abs 4 und 7 sind
  dort nicht modelliert.
* §§ 8, 10, 17, 22, 25, 26 stehen in `TirVAG.Pflichten` und `TirVAG.Vollzug`; §§ 20, 26b bis 31 (Trauer, Sachverständige,
  Mitwirkung, Daten, Verweisungen) sind nicht modelliert.
* § 32 Abs 3 lit b (Auflagen und Vorschreibungen), Abs 5 (Versuch); Verjährung (§ 31 VStG) und Tilgung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6, 32 Tiroler Veranstaltungsgesetz 2003 | `schwelle_1000`, `anmeldefrist_vier_wochen`, `anmeldefrist_sechs_wochen`

namespace AustrianLawLean.TirVAG.Anmeldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Eine öffentliche Veranstaltung mit den Tatsachen, nach denen §§ 4 und 6 fragen. -/
structure Veranstaltung where
  /-- Erwartete Besucher (§ 4 Abs 2). -/
  besucher : Nat
  /-- Gleichzeitig erwartete Personen (§ 6 Abs 2 lit a). -/
  gleichzeitig : Nat
  /-- Beeinträchtigung der Erfordernisse nach § 3 erfahrungsgemäß zu erwarten. -/
  beeintraechtigung : Wertung
  /-- Fällt unter eine Litera der Aufzählung des § 4 Abs 2. -/
  ausnahmeListe : Wertung
  /-- Darbietung von Straßenmusik (§ 6 Abs 2 lit b). -/
  strassenmusik : Bool
  deriving Repr

/-- Inkrafttreten der modellierten Fassung der §§ 4 und 6 (LGBl. Nr. 39/2025). -/
def fassungAnmeldung : Datum := { jahr := 2025, monat := 5, tag := 24 }

/-- Inkrafttreten der modellierten Fassung des § 32 (LGBl. Nr. 38/2023). -/
def fassungStrafe : Datum := { jahr := 2023, monat := 5, tag := 6 }

/-- § 4 Abs 1 und 2: anzumelden, außer höchstens 1.000 Besucher werden erwartet, keine Beeinträchtigung ist zu erwarten und die
Veranstaltung steht in der Aufzählung. Bis 1.000 Besucher ist die Antwort `offen`, solange die Wertungen sie nicht entscheiden. Vor der
modellierten Fassung `none`. Vorausgesetzt ist, dass das Gesetz gilt (§ 1 Abs 2 nimmt etwa Veranstaltungen von Körperschaften
öffentlichen Rechts, Kirchen und Schulen aus, mit der Rückausnahme des Abs 3); `nein` heißt nur: keine Anmeldung nach § 4, nicht, dass die
Veranstaltung erlaubt ist (§ 19). -/
def anmeldepflichtig (stichtag : Datum) (v : Veranstaltung) : Option Wertung :=
  if Datum.le fassungAnmeldung stichtag then
    some (if 1000 < v.besucher then .ja else Wertung.oder v.beeintraechtigung (Wertung.nicht v.ausnahmeListe))
  else none

/-- § 6 Abs 2: die in Betracht kommenden Anmeldefristen in Tagen; zwei, wenn lit a und lit b zugleich zutreffen. -/
def fristTage (v : Veranstaltung) : List Nat :=
  if v.strassenmusik then
    if 1000 < v.gleichzeitig then [7, 42] else [7]
  else [if 1000 < v.gleichzeitig then 42 else 28]

/-- Die zurückberechnete Frist von `n` Tagen (Annahme 3). `offen` auch für Tage vor 2000 und wenn der Beginn oder der
rechnerische letzte Tag vor der modellierten Fassung liegt. -/
def rechtzeitigNach (n : Nat) (beginn eingelangt : Datum) : Wertung :=
  if decide (2000 ≤ beginn.jahr) && decide (2000 ≤ eingelangt.jahr) && Datum.le fassungAnmeldung beginn
      && decide (fassungAnmeldung.toTag ≤ beginn.toTag - n) then
    (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - n)).rechtzeitig eingelangt.toTag
  else .offen

/-- § 6 Abs 2: Ist die Anmeldung, die am Tag `eingelangt` bei der Behörde ist, für den `beginn` rechtzeitig? Kommen zwei Fristen in
Betracht (Annahme 2), steht das Ergebnis nur fest, wenn beide gleich ausgehen. -/
def rechtzeitig (v : Veranstaltung) (beginn eingelangt : Datum) : Wertung :=
  match (fristTage v).map (rechtzeitigNach · beginn eingelangt) with
  | [a] => a
  | [a, b] => if a = b then a else .offen
  | _ => .offen

/-- Die Fälle der Strafbestimmung, die das Modell kennt. -/
inductive Tatbestand where
  /-- § 32 Abs 1: entgegen dem Verbot nach § 19 Abs 1 lit c. -/
  | verbotLitC
  /-- § 32 Abs 2 lit a: anmeldepflichtige Veranstaltung ohne Anmeldung oder trotz Untersagung. -/
  | ohneAnmeldung
  /-- § 32 Abs 2 lit b bis e: Pflichten, Anordnungen, Verbote nach § 19 Abs 1 lit a, b, d, zeitliche Beschränkungen. -/
  | abs2Sonstige
  /-- § 32 Abs 3 lit a: Zuwiderhandlung außer in den Fällen nach Abs 1 oder 2. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 32: Höchststrafe in Cent am Tag der Tat. -/
def hoechststrafeCent (tattag : Datum) (t : Tatbestand) : Option Nat :=
  if Datum.le fassungStrafe tattag then
    some (match t with
      | .verbotLitC => 2200000
      | .ohneAnmeldung => 1500000
      | .abs2Sonstige => 1500000
      | .sonstige => 500000)
  else none

/-- § 4 Abs 2, ausgewiesen (entfaltet nur die Definition): Über 1.000 erwarteten Besuchern greift diese Ausnahme nicht. -/
theorem ueber_1000_keine_ausnahme_abs2 (d : Datum) (v : Veranstaltung) (hd : Datum.le fassungAnmeldung d = true)
    (h : 1000 < v.besucher) : anmeldepflichtig d v = some .ja := by
  simp [anmeldepflichtig, hd, h]

/-- Ein Fest in einem Gebäude mit passender Betriebsform (in der Aufzählung). -/
def beispielFest (besucher : Nat) : Veranstaltung :=
  { besucher := besucher, gleichzeitig := besucher, beeintraechtigung := .nein, ausnahmeListe := .ja, strassenmusik := false }

/-- Beispiel für den 1. Juni 2027 mit 1.001 Besuchern. -/
example : anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } (beispielFest 1001) = some .ja :=
  ueber_1000_keine_ausnahme_abs2 _ _ (by decide) (by decide)

/-- Genau 1.000 Besucher: ausgenommen. Vor dem 24. Mai 2025 gibt das Modell keine Antwort. -/
theorem schwelle_1000 :
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } (beispielFest 1000) = some .nein ∧
    anmeldepflichtig { jahr := 2025, monat := 5, tag := 23 } (beispielFest 1000) = none ∧
    anmeldepflichtig { jahr := 2025, monat := 5, tag := 24 } (beispielFest 1000) = some .nein := by
  decide +kernel

/-- § 4 Abs 2 bei 1.000 Besuchern: Eine zu erwartende Beeinträchtigung oder das Fehlen in der Aufzählung genügt für die Anmeldepflicht,
auch wenn das andere Merkmal offen ist; sonst bleibt die Antwort offen. -/
theorem ausnahme_wertungen :
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } { beispielFest 1000 with beeintraechtigung := .ja, ausnahmeListe := .offen }
      = some .ja ∧
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } { beispielFest 1000 with beeintraechtigung := .offen, ausnahmeListe := .nein }
      = some .ja ∧
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } { beispielFest 1000 with beeintraechtigung := .offen } = some .offen ∧
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } { beispielFest 1000 with ausnahmeListe := .offen } = some .offen := by
  decide +kernel

/-- Der Beginn der Beispiele. -/
def beispielBeginn : Datum := { jahr := 2027, monat := 6, tag := 15 }

/-- Vier Wochen vor dem 15. Juni 2027: am 18. Mai rechtzeitig, am 19. Mai nicht. -/
theorem anmeldefrist_vier_wochen :
    rechtzeitig (beispielFest 200) beispielBeginn { jahr := 2027, monat := 5, tag := 18 } = .ja ∧
    rechtzeitig (beispielFest 200) beispielBeginn { jahr := 2027, monat := 5, tag := 19 } = .nein ∧
    rechtzeitig (beispielFest 200) { jahr := 2025, monat := 6, tag := 1 } { jahr := 2025, monat := 4, tag := 1 } = .offen := by
  decide +kernel

/-- Mehr als 1.000 Personen: sechs Wochen, am 4. Mai rechtzeitig, am 5. Mai nicht. -/
theorem anmeldefrist_sechs_wochen :
    rechtzeitig (beispielFest 1001) beispielBeginn { jahr := 2027, monat := 5, tag := 4 } = .ja ∧
    rechtzeitig (beispielFest 1001) beispielBeginn { jahr := 2027, monat := 5, tag := 5 } = .nein := by
  decide +kernel

/-- § 6 Abs 2 lit a: genau 1.000 gleichzeitig erwartete Personen lassen es bei vier Wochen (am 18. Mai rechtzeitig, am 19. Mai nicht),
1.001 verlangen sechs; die Frist hängt an den gleichzeitig erwarteten, die Anmeldepflicht an den insgesamt erwarteten Besuchern. -/
theorem gleichzeitig_und_besucher :
    rechtzeitig (beispielFest 1000) beispielBeginn { jahr := 2027, monat := 5, tag := 18 } = .ja ∧
    rechtzeitig (beispielFest 1000) beispielBeginn { jahr := 2027, monat := 5, tag := 19 } = .nein ∧
    rechtzeitig { beispielFest 1000 with besucher := 5000 } beispielBeginn { jahr := 2027, monat := 5, tag := 18 } = .ja ∧
    rechtzeitig { beispielFest 500 with gleichzeitig := 1001 } beispielBeginn { jahr := 2027, monat := 5, tag := 18 } = .nein ∧
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } { beispielFest 500 with gleichzeitig := 1001 } = some .nein ∧
    anmeldepflichtig { jahr := 2027, monat := 6, tag := 1 } { beispielFest 1001 with gleichzeitig := 500 } = some .ja := by
  decide +kernel

/-- Der rechnerische Tag ist ein Sonntag (13. Juni 2027, Beginn 11. Juli): bis Freitag sicher rechtzeitig, am Samstag und Sonntag offen. -/
theorem frist_sonntag_offen :
    rechtzeitig (beispielFest 200) { jahr := 2027, monat := 7, tag := 11 } { jahr := 2027, monat := 6, tag := 11 } = .ja ∧
    rechtzeitig (beispielFest 200) { jahr := 2027, monat := 7, tag := 11 } { jahr := 2027, monat := 6, tag := 12 } = .offen ∧
    rechtzeitig (beispielFest 200) { jahr := 2027, monat := 7, tag := 11 } { jahr := 2027, monat := 6, tag := 13 } = .offen ∧
    rechtzeitig (beispielFest 200) { jahr := 2027, monat := 7, tag := 11 } { jahr := 2027, monat := 6, tag := 14 } = .nein := by
  decide +kernel

/-- Eine Straßenmusik. -/
def beispielStrassenmusik (gleichzeitig : Nat) : Veranstaltung :=
  { besucher := gleichzeitig, gleichzeitig := gleichzeitig, beeintraechtigung := .nein, ausnahmeListe := .nein,
    strassenmusik := true }

/-- Straßenmusik: eine Woche. Mit mehr als 1.000 Personen ist offen, was zwischen den beiden Fristen liegt. -/
theorem strassenmusik_eine_woche :
    rechtzeitig (beispielStrassenmusik 50) beispielBeginn { jahr := 2027, monat := 6, tag := 8 } = .ja ∧
    rechtzeitig (beispielStrassenmusik 50) beispielBeginn { jahr := 2027, monat := 6, tag := 9 } = .nein ∧
    rechtzeitig (beispielStrassenmusik 1001) beispielBeginn { jahr := 2027, monat := 6, tag := 8 } = .offen ∧
    rechtzeitig (beispielStrassenmusik 1001) beispielBeginn { jahr := 2027, monat := 1, tag := 4 } = .ja ∧
    rechtzeitig (beispielStrassenmusik 1001) beispielBeginn { jahr := 2027, monat := 6, tag := 14 } = .nein := by
  decide +kernel

/-- § 6 Abs 2 an den Grenzen: Straßenmusik mit genau 1.000 Personen kennt nur die Wochenfrist; mit 1.001 ist am 9. Juni keine der beiden
Fristen gewahrt, am 4. Mai beide, am 5. Mai nur die kürzere. Am ersten Tag der modellierten Fassung rechnet das Modell, einen Tag früher
nicht. -/
theorem tirol_frist_grenzen :
    rechtzeitig (beispielStrassenmusik 1000) beispielBeginn { jahr := 2027, monat := 6, tag := 8 } = .ja ∧
    rechtzeitig (beispielStrassenmusik 1001) beispielBeginn { jahr := 2027, monat := 6, tag := 9 } = .nein ∧
    rechtzeitig (beispielStrassenmusik 1001) beispielBeginn { jahr := 2027, monat := 5, tag := 4 } = .ja ∧
    rechtzeitig (beispielStrassenmusik 1001) beispielBeginn { jahr := 2027, monat := 5, tag := 5 } = .offen ∧
    rechtzeitig (beispielFest 200) { jahr := 2025, monat := 6, tag := 21 } { jahr := 2025, monat := 4, tag := 1 } = .ja ∧
    rechtzeitig (beispielFest 200) { jahr := 2025, monat := 6, tag := 20 } { jahr := 2025, monat := 4, tag := 1 } = .offen := by
  decide +kernel

/-- § 32: die Höchstbeträge und der Tag vor der Fassung. -/
theorem hoechststrafen :
    hoechststrafeCent beispielBeginn .verbotLitC = some 2200000 ∧
    hoechststrafeCent beispielBeginn .ohneAnmeldung = some 1500000 ∧
    hoechststrafeCent beispielBeginn .abs2Sonstige = some 1500000 ∧
    hoechststrafeCent beispielBeginn .sonstige = some 500000 ∧
    hoechststrafeCent { jahr := 2023, monat := 5, tag := 5 } .sonstige = none ∧
    hoechststrafeCent { jahr := 2023, monat := 5, tag := 6 } .sonstige = some 500000 := by
  decide +kernel

end AustrianLawLean.TirVAG.Anmeldung
