import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafbestimmungen (§ 130 ASchG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. ArbeitnehmerInnenschutzgesetz (ASchG)
§ 130 (`NOR40196065`). Künftige Fassung: keine angekündigt (abgefragt mit `--datum 2027-07-01`). Sie gilt seit
1. August 2017, frühere Zeiten sind nicht geprüft.

Zitate:
* **§ 130 Abs 1 Eingang ASchG:** „Eine Verwaltungsübertretung, die mit Geldstrafe von 166 bis 8 324 €,
  im Wiederholungsfall mit Geldstrafe von 333 bis 16 659 € zu bestrafen ist, begeht, wer als Arbeitgeber
  entgegen diesem Bundesgesetz oder den dazu erlassenen Verordnungen“ (es folgen die Z 1 bis 31).
* **§ 130 Abs 1 Z 5 bis 7 ASchG:** „5. die Verpflichtung zur Ermittlung und Beurteilung der Gefahren
  verletzt, 6. die durchzuführenden Schutzmaßnahmen nicht festlegt oder nicht für deren Einhaltung
  sorgt, 7. die Verpflichtungen betreffend die Sicherheits- und Gesundheitsschutzdokumente verletzt,“
* **§ 130 Abs 1 Z 25 ASchG:** „25. die Verpflichtungen betreffend Bildschirmarbeit verletzt,“
* **§ 130 Abs 1 Z 27c ASchG:** „27c. die Verpflichtungen betreffend Präventionszeit gemäß § 82a
  verletzt,“
* **§ 130 Abs 2 ASchG:** „Eine Verwaltungsübertretung, die mit Geldstrafe von 166 bis 8 324 €, im
  Wiederholungsfall mit Geldstrafe von 333 bis 16 659 € zu bestrafen ist, begeht, wer als Arbeitgeber
  Verpflichtungen, die ihm nach einem aufgrund dieses Bundesgesetzes erlassenen Bescheid oder
  verwaltungsgerichtlichen Erkenntnis obliegen, nicht einhält.“
* **§ 130 Abs 4 ASchG** (Eingang): „Eine Verwaltungsübertretung, die mit Geldstrafe bis 250 €, im
  Wiederholungsfall mit Geldstrafe bis 413 € zu bestrafen ist, begeht, wer als Arbeitnehmer trotz
  Aufklärung und nachweislich schriftlicher Aufforderung durch den Arbeitgeber oder das
  Arbeitsinspektorat entgegen diesem Bundesgesetz oder den dazu erlassenen Verordnungen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASchG §130" --gericht Vwgh` (194 Rechtssätze, zehn angezeigt). Sie
betreffen vor allem die Bestimmtheit des Tatvorwurfs (§ 44a Z 1 VStG; VwGH 2008/02/0118: Tatort ist
„der Sitz der Unternehmensführung“) und die Verantwortlichkeit nach § 9 VStG (VwGH Ra 2025/02/0191 zu
Z 19). Beides bleibt außerhalb des Modells (siehe `VStG/`). Für Z 5 siehe `ASchG/Gefahrenermittlung`
(VwGH Ra 2015/02/0145).

* **VwGH 22. 4. 2024, Ra 2024/02/0074:** Verstöße gegen die Bauarbeiterschutzverordnung werden nach § 130 Abs 5 Z 1 bestraft,
  nicht nach Abs 1. Der Strafrahmen ist derselbe.
* **VwGH 19. 6. 2024, Ra 2024/02/0103:** Der Arbeitgeber braucht ein wirksames Kontrollsystem, gerade für den Fall, dass
  Beschäftigte eigenmächtig gegen Vorschriften verstoßen.

## Befunde

* **Die Wiederholung verdoppelt grob (`wiederholung_nie_milder`):** Bei jedem Verstoß liegen im
  Wiederholungsfall untere und obere Grenze nicht niedriger als im Erstfall (166 bis 8 324 Euro gegen
  333 bis 16 659 Euro beim Arbeitgeber, bis 250 Euro gegen bis 413 Euro beim Arbeitnehmer).
* **Der Arbeitnehmer wird milder gestraft (`arbeitnehmer_milder`):** Selbst im Wiederholungsfall bleibt
  die Obergrenze für den Arbeitnehmer (413 Euro) unter der Obergrenze des Arbeitgebers im Erstfall
  (8 324 Euro). Der Arbeitnehmer wird nur nach schriftlicher Aufforderung bestraft.
* **Mindeststrafe (`unter_mindeststrafe_unzulaessig`):** Gegen einen Arbeitgeber sind im Erstfall
  weniger als 166 Euro unzulässig; für den Arbeitnehmer gibt es nur eine Obergrenze.

**Annahmen:** Beträge in ganzen Euro. Ob ein Wiederholungsfall vorliegt, ist ein Parameter.

## Zweifel

* **Schriftliche Aufforderung an Beschäftigte:** Ohne sie gibt es nach § 130 Abs 4 keine Strafe. Ob ein anderes Gesetz greift,
  etwa das Strafgesetzbuch nach einem Unfall, sagt das Modell nicht.
* **Mehrere Verstöße:** Ob je Person oder je Verstoß eine eigene Strafe zu verhängen ist, hängt von § 22 VStG ab.
* **Verstoß im Ausland:** Er gilt als dort begangen, wo er festgestellt wird (Abs 7). Für Beschäftigte (Abs 4) steht das nicht im Gesetz.

## Nicht modelliert

* Die Frage, wer für ein Unternehmen Täter ist (§ 9 VStG), Verschulden, Verjährung, außerordentliche Strafmilderung
  (§ 20 VStG), Ersatzfreiheitsstrafe und Strafbemessung im Rahmen (§ 19 VStG).
* @nicht-modelliert 10008910/p130/abs1/z31/satz2: aufgehobene Ziffer.
* Ab wann die Nichtbestellung von Sicherheitsvertrauenspersonen strafbar ist (Z 12), steht in
  `ASchG/Sicherheitsvertrauenspersonen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 130 ASchG: Verstöße, Strafrahmen, Strafe für Beschäftigte nur nach schriftlicher Aufforderung | `wiederholung_nie_milder`, `arbeitnehmer_milder`, `beschaeftigte_erst_nach_aufforderung`, `unter_mindeststrafe_unzulaessig`

namespace AustrianLawLean.ASchG.Strafbestimmungen

open Grundlagen.Wertung (Wertung)

/-- Wer begeht die Verwaltungsübertretung. -/
inductive Taeter where
  /-- Arbeitgeber: § 130 Abs 1, 2 und 5. -/
  | arbeitgeber
  /-- Überlasser oder Beschäftiger bei Leiharbeit: § 130 Abs 3. -/
  | ueberlasserOderBeschaeftiger
  /-- Wer ein sicherheitstechnisches oder arbeitsmedizinisches Zentrum betreibt: § 130 Abs 6. -/
  | zentrumsbetreiber
  /-- Arbeitnehmer: § 130 Abs 4. -/
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- Verstöße nach § 130 Abs 1 bis 6. -/
inductive Verstoss where
  /-- Abs 1 Z 1: nicht dafür gesorgt, dass Beschäftigte bei ernster und unmittelbarer Gefahr richtig vorgehen können (§ 3 Abs 3 und 4). -/
  | ernsteGefahr
  /-- Abs 1 Z 2: Arbeitgeber, der selbst mitarbeitet und dabei andere gefährdet (§ 3 Abs 5). -/
  | arbeitgeberGefaehrdetAndere
  /-- Abs 1 Z 3: keine geeignete Person nach § 3 Abs 6 bestellt. -/
  | beauftragtePersonFehlt
  /-- Abs 1 Z 4: Sicherheits- und Gesundheitsschutzkennzeichnung. -/
  | kennzeichnung
  /-- Abs 1 Z 5: Verpflichtung zur Ermittlung und Beurteilung der Gefahren. -/
  | gefahrenermittlung
  /-- Abs 1 Z 6: Schutzmaßnahmen nicht festgelegt oder nicht für Einhaltung gesorgt. -/
  | schutzmassnahmen
  /-- Abs 1 Z 7: Sicherheits- und Gesundheitsschutzdokumente. -/
  | dokumente
  /-- Abs 1 Z 8: Beschäftigte zu Arbeiten herangezogen, für die sie nicht geeignet sind (§ 6 Abs 1 bis 3). -/
  | ungeeigneteBeschaeftigt
  /-- Abs 1 Z 9: Verbote und Beschränkungen für Arbeitnehmerinnen oder behinderte Arbeitnehmer. -/
  | beschaeftigungsverbot
  /-- Abs 1 Z 10: Koordinationspflichten. -/
  | koordination
  /-- Abs 1 Z 11: Information, Beteiligung, Anhörung oder Unterweisung. -/
  | informationUnterweisung
  /-- Abs 1 Z 12: Sicherheitsvertrauenspersonen in Betrieben und Arbeitsstätten mit mehr als 50
      Arbeitnehmern oder Pflichten gegenüber ihnen. -/
  | sicherheitsvertrauenspersonen
  /-- Abs 1 Z 13: Aufzeichnungen und Berichte über Arbeitsunfälle. -/
  | unfallaufzeichnung
  /-- Abs 1 Z 14: Instandhaltung, Reinigung oder Prüfung. -/
  | instandhaltungPruefung
  /-- Abs 1 Z 15: Arbeitsstätten, Baustellen, Sozial- und Sanitäreinrichtungen. Verstöße gegen die Bauarbeiterschutzverordnung fallen unter Abs 5. -/
  | arbeitsstaetteBaustelle
  /-- Abs 1 Z 16: Arbeitsmittel. -/
  | arbeitsmittel
  /-- Abs 1 Z 17: Arbeitsstoffe. -/
  | arbeitsstoffe
  /-- Abs 1 Z 18: Eignungs- und Folgeuntersuchungen, Hörtests und besondere Untersuchungen. -/
  | untersuchungen
  /-- Abs 1 Z 19: Arbeitsvorgänge und Arbeitsplätze. -/
  | arbeitsvorgaengeArbeitsplaetze
  /-- Abs 1 Z 20: Arbeiten nach § 62 Abs 1 bis 3 ohne die Voraussetzungen, etwa Stapler ohne Schein. -/
  | fachkenntnisseFehlen
  /-- Abs 1 Z 21: Arbeiten nach § 62 Abs 4 von ungeeigneten Personen vorbereiten lassen. -/
  | vorbereitungOhneFachkenntnisse
  /-- Abs 1 Z 22: ohne die nach § 62 Abs 5 nötige Aufsicht. -/
  | aufsichtFehlt
  /-- Abs 1 Z 23: Handhabung von Lasten. -/
  | lasten
  /-- Abs 1 Z 24: Lärm oder sonstige Einwirkungen und Belastungen. -/
  | laermUndEinwirkungen
  /-- Abs 1 Z 25: Bildschirmarbeit. -/
  | bildschirmarbeit
  /-- Abs 1 Z 26: persönliche Schutzausrüstung oder Arbeitskleidung. -/
  | schutzausruestungKleidung
  /-- Abs 1 Z 27: Bestellung oder Beiziehung von Sicherheitsfachkräften und Arbeitsmedizinern. -/
  | praeventivfachkraefte
  /-- Abs 1 Z 27a: in Anspruch genommenes Präventionszentrum nicht angefordert oder nicht beigezogen. -/
  | praeventionszentrumNichtBeigezogen
  /-- Abs 1 Z 27b: Aufgaben im Unternehmermodell nicht ordnungsgemäß wahrgenommen. -/
  | unternehmermodellAufgaben
  /-- Abs 1 Z 27c: Präventionszeit nach § 82a. -/
  | praeventionszeit
  /-- Abs 1 Z 27d: sonstige Fachleute nach § 82b. -/
  | sonstigeFachleute
  /-- Abs 1 Z 28: Fach- und Hilfspersonal, Räume, Ausstattung oder Mittel. -/
  | fachpersonalUndMittel
  /-- Abs 1 Z 29: Arbeitsschutzausschuss oder zentraler Arbeitsschutzausschuss. -/
  | arbeitsschutzausschuss
  /-- Abs 1 Z 30: Arbeitsstätte ohne die erforderliche Bewilligung. -/
  | ohneBewilligung
  /-- Abs 1 Z 31: Meldepflichten. -/
  | meldepflicht
  /-- Abs 2: Verpflichtung aus Bescheid oder Erkenntnis nicht eingehalten. -/
  | bescheidNichtEingehalten
  /-- Abs 3: Verpflichtungen im Zusammenhang mit der Überlassung. -/
  | leiharbeit
  /-- Abs 4 Z 1: Arbeitnehmer benutzt ein Arbeitsmittel falsch und gefährdet dadurch andere. -/
  | arbeitnehmerArbeitsmittel
  /-- Abs 4 Z 2: Arbeitnehmer prüft ein Arbeitsmittel vor der Inbetriebnahme nicht oder vergewissert sich nicht, dass niemand in Gefahr kommt. -/
  | arbeitnehmerPrueftNicht
  /-- Abs 4 Z 3: Arbeitnehmer verwendet die Schutzausrüstung nicht, falsch oder lagert sie nicht am vorgesehenen Platz. -/
  | arbeitnehmerSchutzausruestung
  /-- Abs 4 Z 4: Arbeitnehmer entfernt eine Schutzeinrichtung (nach schriftlicher Aufforderung). -/
  | arbeitnehmerSchutzeinrichtung
  /-- Abs 4 Z 5: Arbeitnehmer versetzt sich durch Alkohol, Arzneimittel oder Suchtgift in einen
      gefährlichen Zustand (nach schriftlicher Aufforderung). -/
  | arbeitnehmerBerauscht
  /-- Abs 4 Z 6: Arbeitnehmer meldet Arbeitsunfall, ernste Gefahr oder Defekt nicht. -/
  | arbeitnehmerMeldetNicht
  /-- Abs 5: weitergeltende alte Bestimmung, auch die Bauarbeiterschutzverordnung, oder alte Vorschreibung (9. Abschnitt) nicht eingehalten. -/
  | alteBestimmung
  /-- Abs 6 Z 1 und 2: Zentrum ohne die Voraussetzungen nach § 75 Abs 1 oder § 80 Abs 1 betrieben. -/
  | zentrumOhneVoraussetzungen
  /-- Abs 6 Z 3: Meldepflichten oder Auskunftspflicht des Zentrums. -/
  | zentrumMeldungAuskunft
  deriving DecidableEq, Repr

/-- Absatz und Ziffer des § 130. -/
structure Fundstelle where
  absatz : Nat
  /-- Leer, wenn der Absatz keine Ziffern hat oder mehrere Ziffern zusammengefasst sind. -/
  ziffer : String := ""
  deriving DecidableEq, Repr

/-- § 130 Abs 1 bis 6: Wo steht die Strafe für diesen Verstoß?
    * @key 10008910/p130/abs1/z1
    * @key 10008910/p130/abs1/z2
    * @key 10008910/p130/abs1/z3
    * @key 10008910/p130/abs1/z4
    * @key 10008910/p130/abs1/z5
    * @key 10008910/p130/abs1/z6
    * @key 10008910/p130/abs1/z7
    * @key 10008910/p130/abs1/z8
    * @key 10008910/p130/abs1/z9
    * @key 10008910/p130/abs1/z10
    * @key 10008910/p130/abs1/z11
    * @key 10008910/p130/abs1/z13
    * @key 10008910/p130/abs1/z14
    * @key 10008910/p130/abs1/z15
    * @key 10008910/p130/abs1/z16
    * @key 10008910/p130/abs1/z17
    * @key 10008910/p130/abs1/z18
    * @key 10008910/p130/abs1/z19
    * @key 10008910/p130/abs1/z20
    * @key 10008910/p130/abs1/z21
    * @key 10008910/p130/abs1/z22
    * @key 10008910/p130/abs1/z23
    * @key 10008910/p130/abs1/z24
    * @key 10008910/p130/abs1/z25
    * @key 10008910/p130/abs1/z26
    * @key 10008910/p130/abs1/z27
    * @key 10008910/p130/abs1/z27a
    * @key 10008910/p130/abs1/z27b
    * @key 10008910/p130/abs1/z27c
    * @key 10008910/p130/abs1/z27d
    * @key 10008910/p130/abs1/z28
    * @key 10008910/p130/abs1/z29
    * @key 10008910/p130/abs1/z30
    * @key 10008910/p130/abs1/z31/satz1
    * @key 10008910/p130/abs3
    * @key 10008910/p130/abs4/z1
    * @key 10008910/p130/abs4/z2
    * @key 10008910/p130/abs4/z3
    * @key 10008910/p130/abs4/z4
    * @key 10008910/p130/abs4/z5
    * @key 10008910/p130/abs4/z6
    * @key 10008910/p130/abs5
    * @key 10008910/p130/abs6 -/
def fundstelle : Verstoss → Fundstelle
  | .ernsteGefahr => ⟨1, "1"⟩
  | .arbeitgeberGefaehrdetAndere => ⟨1, "2"⟩
  | .beauftragtePersonFehlt => ⟨1, "3"⟩
  | .kennzeichnung => ⟨1, "4"⟩
  | .gefahrenermittlung => ⟨1, "5"⟩
  | .schutzmassnahmen => ⟨1, "6"⟩
  | .dokumente => ⟨1, "7"⟩
  | .ungeeigneteBeschaeftigt => ⟨1, "8"⟩
  | .beschaeftigungsverbot => ⟨1, "9"⟩
  | .koordination => ⟨1, "10"⟩
  | .informationUnterweisung => ⟨1, "11"⟩
  | .sicherheitsvertrauenspersonen => ⟨1, "12"⟩
  | .unfallaufzeichnung => ⟨1, "13"⟩
  | .instandhaltungPruefung => ⟨1, "14"⟩
  | .arbeitsstaetteBaustelle => ⟨1, "15"⟩
  | .arbeitsmittel => ⟨1, "16"⟩
  | .arbeitsstoffe => ⟨1, "17"⟩
  | .untersuchungen => ⟨1, "18"⟩
  | .arbeitsvorgaengeArbeitsplaetze => ⟨1, "19"⟩
  | .fachkenntnisseFehlen => ⟨1, "20"⟩
  | .vorbereitungOhneFachkenntnisse => ⟨1, "21"⟩
  | .aufsichtFehlt => ⟨1, "22"⟩
  | .lasten => ⟨1, "23"⟩
  | .laermUndEinwirkungen => ⟨1, "24"⟩
  | .bildschirmarbeit => ⟨1, "25"⟩
  | .schutzausruestungKleidung => ⟨1, "26"⟩
  | .praeventivfachkraefte => ⟨1, "27"⟩
  | .praeventionszentrumNichtBeigezogen => ⟨1, "27a"⟩
  | .unternehmermodellAufgaben => ⟨1, "27b"⟩
  | .praeventionszeit => ⟨1, "27c"⟩
  | .sonstigeFachleute => ⟨1, "27d"⟩
  | .fachpersonalUndMittel => ⟨1, "28"⟩
  | .arbeitsschutzausschuss => ⟨1, "29"⟩
  | .ohneBewilligung => ⟨1, "30"⟩
  | .meldepflicht => ⟨1, "31"⟩
  | .bescheidNichtEingehalten => ⟨2, ""⟩
  | .leiharbeit => ⟨3, ""⟩
  | .arbeitnehmerArbeitsmittel => ⟨4, "1"⟩
  | .arbeitnehmerPrueftNicht => ⟨4, "2"⟩
  | .arbeitnehmerSchutzausruestung => ⟨4, "3"⟩
  | .arbeitnehmerSchutzeinrichtung => ⟨4, "4"⟩
  | .arbeitnehmerBerauscht => ⟨4, "5"⟩
  | .arbeitnehmerMeldetNicht => ⟨4, "6"⟩
  | .alteBestimmung => ⟨5, ""⟩
  | .zentrumOhneVoraussetzungen => ⟨6, ""⟩
  | .zentrumMeldungAuskunft => ⟨6, "3"⟩

/-- Täter des Verstoßes. -/
def taeter (v : Verstoss) : Taeter :=
  match (fundstelle v).absatz with
  | 3 => .ueberlasserOderBeschaeftiger
  | 4 => .arbeitnehmer
  | 6 => .zentrumsbetreiber
  | _ => .arbeitgeber

/-- Rahmen der Geldstrafe in Euro (untere, obere Grenze) nach Täter und Wiederholung (§ 130 Abs 1 bis 6).
    „Bis 250 €“ heißt untere Grenze 0.
    * @key 10008910/p130/abs1/satz1
    * @key 10008910/p130/abs2
    * @key 10008910/p130/abs4/satz1 -/
def rahmenVon : Taeter → Bool → Nat × Nat
  | .arbeitnehmer, false => (0, 250)
  | .arbeitnehmer, true => (0, 413)
  | _, false => (166, 8324)
  | _, true => (333, 16659)

/-- Rahmen der Geldstrafe für den Verstoß (Euro), im Erstfall oder `wiederholung`. -/
def rahmen (v : Verstoss) (wiederholung : Bool) : Nat × Nat := rahmenVon (taeter v) wiederholung

/-- Liegt die Strafe (Euro) im Rahmen? -/
def imRahmen (v : Verstoss) (wiederholung : Bool) (strafe : Nat) : Bool :=
  decide ((rahmen v wiederholung).1 ≤ strafe ∧ strafe ≤ (rahmen v wiederholung).2)

/-- § 130 Abs 4: Ist ein Verstoß von Beschäftigten strafbar? Erst nach Aufklärung und nachweislich schriftlicher Aufforderung durch Arbeitgeber oder Arbeitsinspektorat. Für die Verstöße der anderen Täter ist beides nicht nötig. -/
def strafbar (v : Verstoss) (aufgeklaert schriftlichAufgefordert : Bool) : Bool :=
  taeter v ≠ .arbeitnehmer || (aufgeklaert && schriftlichAufgefordert)

/-- § 130 Abs 7: Gilt ein nicht im Inland begangener Verstoß als dort begangen, wo er festgestellt wird? Abs 7 nennt Abs 4 (Beschäftigte) nicht.
    * @key 10008910/p130/abs7 -/
def tatortIstFeststellungsort (v : Verstoss) : Wertung := if (fundstelle v).absatz = 4 then .offen else .ja

/-- Im Wiederholungsfall sind untere und obere Grenze nie niedriger. -/
theorem wiederholung_nie_milder (v : Verstoss) :
    (rahmen v false).1 ≤ (rahmen v true).1 ∧ (rahmen v false).2 ≤ (rahmen v true).2 := by
  cases v <;> decide

/-- Der Arbeitnehmer wird selbst im Wiederholungsfall mit niedrigerer Obergrenze bestraft als der
    Arbeitgeber im Erstfall. -/
theorem arbeitnehmer_milder (v w : Verstoss) (hv : taeter v = .arbeitnehmer)
    (hw : taeter w = .arbeitgeber) :
    (rahmen v true).2 < (rahmen w false).2 := by
  simp [rahmen, hv, hw, rahmenVon]

/-- Unter 166 Euro ist eine Geldstrafe gegen einen Arbeitgeber im Erstfall unzulässig. -/
theorem unter_mindeststrafe_unzulaessig (v : Verstoss) (hv : taeter v = .arbeitgeber) (s : Nat)
    (hs : s < 166) : imRahmen v false s = false := by
  simp [imRahmen, rahmen, hv, rahmenVon]
  omega

/-- **Beschäftigte:** Wer den Helm nicht trägt, wird erst bestraft, wenn er aufgeklärt und schriftlich aufgefordert wurde. Der Arbeitgeber wird auch ohne Vorwarnung bestraft. -/
theorem beschaeftigte_erst_nach_aufforderung :
    strafbar .arbeitnehmerSchutzausruestung true false = false ∧ strafbar .arbeitnehmerSchutzausruestung false true = false ∧ strafbar .arbeitnehmerSchutzausruestung true true = true ∧ strafbar .schutzausruestungKleidung false false = true := by decide

/-- **Wer bestraft wird:** Leiharbeitsfirma oder Beschäftiger und Betreiber eines Zentrums haben denselben Strafrahmen wie der Arbeitgeber. -/
theorem gleicher_rahmen_fuer_andere_taeter :
    taeter .leiharbeit = .ueberlasserOderBeschaeftiger ∧ taeter .zentrumOhneVoraussetzungen = .zentrumsbetreiber ∧ taeter .alteBestimmung = .arbeitgeber ∧ taeter .arbeitnehmerMeldetNicht = .arbeitnehmer ∧ rahmen .leiharbeit false = (166, 8324) ∧ rahmen .zentrumMeldungAuskunft true = (333, 16659) ∧ rahmen .bescheidNichtEingehalten false = (166, 8324) := by decide

/-- **Fundstellen:** etwa Stapler ohne Schein in Z 20, Arbeiten ohne Bewilligung in Z 30, versäumte Meldungen in Z 31. -/
theorem fundstellen_beispiele :
    fundstelle .fachkenntnisseFehlen = ⟨1, "20"⟩ ∧ fundstelle .ohneBewilligung = ⟨1, "30"⟩ ∧ fundstelle .meldepflicht = ⟨1, "31"⟩ ∧ fundstelle .praeventionszeit = ⟨1, "27c"⟩ ∧ fundstelle .arbeitnehmerPrueftNicht = ⟨4, "2"⟩ := by decide

/-- **Aufteilung auf die Absätze:** Abs 1 zählt die Verstöße des Arbeitgebers auf, Abs 4 die der Beschäftigten, Abs 6 die der Zentren. -/
theorem fundstellen_nach_absatz :
    [Verstoss.ernsteGefahr, .arbeitgeberGefaehrdetAndere, .beauftragtePersonFehlt, .kennzeichnung, .gefahrenermittlung, .schutzmassnahmen, .dokumente, .ungeeigneteBeschaeftigt, .beschaeftigungsverbot, .koordination, .informationUnterweisung, .sicherheitsvertrauenspersonen, .unfallaufzeichnung, .instandhaltungPruefung, .arbeitsstaetteBaustelle, .arbeitsmittel, .arbeitsstoffe, .untersuchungen, .arbeitsvorgaengeArbeitsplaetze, .fachkenntnisseFehlen, .vorbereitungOhneFachkenntnisse, .aufsichtFehlt, .lasten, .laermUndEinwirkungen, .bildschirmarbeit, .schutzausruestungKleidung, .praeventivfachkraefte, .praeventionszentrumNichtBeigezogen, .unternehmermodellAufgaben, .praeventionszeit, .sonstigeFachleute, .fachpersonalUndMittel, .arbeitsschutzausschuss, .ohneBewilligung, .meldepflicht].all (fun v => (fundstelle v).absatz == 1) = true ∧
    [Verstoss.bescheidNichtEingehalten].all (fun v => (fundstelle v).absatz == 2) = true ∧
    [Verstoss.leiharbeit].all (fun v => (fundstelle v).absatz == 3) = true ∧
    [Verstoss.arbeitnehmerArbeitsmittel, .arbeitnehmerPrueftNicht, .arbeitnehmerSchutzausruestung, .arbeitnehmerSchutzeinrichtung, .arbeitnehmerBerauscht, .arbeitnehmerMeldetNicht].all (fun v => (fundstelle v).absatz == 4) = true ∧
    [Verstoss.alteBestimmung].all (fun v => (fundstelle v).absatz == 5) = true ∧
    [Verstoss.zentrumOhneVoraussetzungen, .zentrumMeldungAuskunft].all (fun v => (fundstelle v).absatz == 6) = true := by decide

/-- **Ausland:** Für Arbeitgeber, Leiharbeitsfirmen und Zentren gilt der Ort, an dem der Verstoß festgestellt wird. Für Beschäftigte steht das nicht im Gesetz. -/
theorem tatort_bei_verstoss_im_ausland : tatortIstFeststellungsort .leiharbeit = .ja ∧ tatortIstFeststellungsort .arbeitsmittel = .ja ∧ tatortIstFeststellungsort .arbeitnehmerBerauscht = .offen := by decide

/-- Beispiele: Ausgänge der Rahmenprüfung für beide Täter, Erstfall und Wiederholung. -/
example :
    rahmen .gefahrenermittlung false = (166, 8324) ∧
    rahmen .praeventionszeit true = (333, 16659) ∧
    rahmen .arbeitnehmerBerauscht false = (0, 250) ∧
    rahmen .arbeitnehmerSchutzeinrichtung true = (0, 413) ∧
    imRahmen .dokumente false 166 = true ∧ imRahmen .dokumente false 165 = false ∧
    imRahmen .dokumente false 8324 = true ∧ imRahmen .dokumente false 8325 = false ∧ imRahmen .bildschirmarbeit true 333 = true ∧
    imRahmen .arbeitnehmerBerauscht false 251 = false ∧ imRahmen .arbeitnehmerBerauscht false 0 = true := by
  decide

end AustrianLawLean.ASchG.Strafbestimmungen
