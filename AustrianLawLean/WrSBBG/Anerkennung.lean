import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Sozialbetreuungsberufegesetz (WSBBG): Nachweise, Anerkennung ausländischer Ausbildung und Fristen (§§ 15, 16)

Keine Rechtsauskunft. Siehe README.

Fassung: WSBBG, Gesetzesnummer 20000248, am 1. Jänner 2027 geltend (RIS-Abruf 31. 12. 2026). Dokumentnummern der
geltenden Fassung: § 16 LWI40011590 (seit 5. April 2017), § 15 LWI40004619 (seit 1. Jänner 2014). § 14 (LWI40017814,
seit 19. November 2025) ist nur als Eingabe benutzt und nicht zitiert.

§ 16 Abs 4 Schlussteil (Wortlaut): „Nachweise gemäß Z 5 und 6 dürfen bei ihrer Vorlage nicht älter als drei Monate sein.“
§ 16 Abs 8 (Wortlaut): „Der Anpassungslehrgang darf höchstens einmal wiederholt werden.“
§ 16 Abs 9 (Wortlaut): „Die Eignungsprüfung darf höchstens zweimal wiederholt werden.“
§ 16 Abs 10 Satz 1 (Wortlaut): „Der Magistrat hat der Antragstellerin oder dem Antragsteller binnen eines Monats den Empfang der Unterlagen zu bestätigen …“
§ 16 Abs 10 Satz 2 (Wortlaut): „Die Entscheidung über den Antrag hat spätestens binnen vier Monaten nach vollständiger Vorlage der erforderlichen Unterlagen zu erfolgen.“
§ 16 Abs 7 (Wortlaut, Anfang): „ist an eine oder beide der folgenden Bedingungen zu knüpfen, wenn …“

## Geltungsbeginn

Die Funktionen `nachweisFrisch` und `entscheidungFristGewahrt` nehmen den Stichtag als ersten Parameter. Sie rechnen mit dem
Wortlaut der Fassung, die der Index für § 16 seit 5. April 2017 nennt (`geltungsbeginnNachweis`); davor steht `offen`. Ältere
Fassungen sind nicht gelesen. Für § 15 (seit 1. Jänner 2014) gibt es hier keine Funktion.

## Befunde

* **Frist für die Nachweise nach Abs 4 Z 5 und 6:** „nicht älter als drei Monate“ bei der Vorlage. Die Monatsberechnung
  folgt der Klemmregel (§ 32 Abs 2 AVG, `Datum.plusMonate`): aus dem 31. März wird der 30. Juni, aus dem 30. November der
  28. Februar. Das ist eine Lesart, weil der Text die Monatsrechnung selbst nicht sagt. An der Grenze hängt eine
  Handlung (die Vorlage); ob sich das Ende auf einen freien Tag nach § 33 Abs 2 AVG verschiebt, sagt der Text nicht: Am
  Sonntag 28. 2. 2027 endet die Frist, und die Vorlage am 1. 3. 2027 ist `offen`.
* **Entscheidungsfrist:** Abs 10 setzt die vier Monate („spätestens binnen vier Monaten“). Das Modell gibt `ja` bis zum
  rechnerischen Ende, `nein` nach dem Ende, wenn das Ende nicht auf einen freien Tag rückt, und `offen` dazwischen. Die
  Verschiebung auf einen freien Tag nach § 33 Abs 2 AVG ist eine Lesart (`Grundlagen.Fristende`, `rechtzeitigMitOderOhneVerschiebung`).
  Eine Rechtsfolge des Versäumens nennt das WSBBG nicht; die Funktion sagt nur, ob die Frist gewahrt ist.
* **Säumnisbeschwerde:** Entscheidet der Magistrat nicht rechtzeitig, ist eine Säumnisbeschwerde an das Verwaltungsgericht
  möglich (§ 8 Abs 1 VwGVG: nach Ablauf der gesetzlich vorgesehenen Entscheidungsfrist). Sie wird
  beim Magistrat eingebracht (§ 12 VwGVG) und ist abzuweisen, wenn die Verzögerung nicht überwiegend auf ein Verschulden
  der Behörde zurückgeht (§ 8 Abs 1 VwGVG). Der Magistrat kann den Bescheid noch binnen drei Monaten nachholen (§ 16
  Abs 1 VwGVG). Die vier Monate laufen nach § 16 Abs 10 WSBBG erst ab vollständiger Vorlage der Unterlagen, nicht schon ab
  dem Antrag (Lesart: die kürzere oder längere Frist des § 8 Abs 1 VwGVG samt ihrem Beginn).
* **Bedingungen nach Abs 6 sind „wenn“-Sätze:** Eine Anerkennung ist unter die Bedingung eines Lehrgangs oder einer
  Prüfung zu stellen, wenn einer der beiden Fälle vorliegt (lit a: Fächer der eigenen Ausbildung weichen wesentlich ab;
  lit b: der Beruf ist reglementiert, mit einer Tätigkeit, die im Herkunftsstaat nicht zum Berufsbild gehört, und die
  geforderte Ausbildung weicht in den Fächern wesentlich ab). Das Modell verknüpft beide Fälle mit „oder“ und behandelt
  die Berufspraxis (Satz „unter Berücksichtigung …“) als schon eingerechnet: Die Eingaben sind danach zu verstehen.
* **Schweigen ist nicht „nein“:** Abs 7 sagt nur, wann eine Bedingung zu knüpfen ist. Ist der Unterschied nicht
  festgestellt, gibt der Text keine Bedingung an: `offen`, nie `nein` (`drittstaat_nie_nein`).
* **Frühjahr 2020:** Eine Frist, die sich mit der COVID-19-Hemmung (22. März bis 30. April 2020) überschneidet, ist
  `offen`. Das Modell rechnet die Hemmung nicht selbst; die Regel steht im Gesetzesbestand des Bundes
  (COVID-19-VwBG), hier nicht im Wortlaut gelesen.
* **Wiederholungen zählen den ersten Versuch mit:** Der Anpassungslehrgang darf „höchstens einmal wiederholt“ werden:
  zwei Durchgänge insgesamt. Die Eignungsprüfung „höchstens zweimal“: drei Durchgänge insgesamt.
  Die Eingabe ist die Zahl der bisherigen Durchgänge (Lesart).

## Rechtsprechung

* Suche (Stand 31. 12. 2026) nach dem Titel des Gesetzes in VwGH, LVwG, VfGH ohne Rechtssatz im RIS. Keine
  Rechtssätze werden hier zitiert.

## Nicht modelliert

* § 15 und § 16 Abs 1 bis 3 (Qualifikationsnachweise, Richtlinie 2005/36/EG): die Gleichwertigkeit ist eine Wertung der
  Behörde; `EWRFall` enthält sie nicht (nur die Fälle des Abs 6). Die Voraussetzungen des § 16 Abs 3 Satz 2 und 3
  (Berechtigung in der Pflegeassistenz; Nachweis der Inhalte „Unterstützung bei der Basisversorgung“) prüft keine Funktion.
* Abs 6 lässt den Antragsteller zwischen Lehrgang und Prüfung wählen, Abs 7 die Behörde eine oder beide Bedingungen
  stellen; wer wählt, rechnet das Modell nicht.
* § 14 (Anrechnung von Prüfungen und Praktika durch die Schule): nicht modelliert; die Summen nach Anrechnung sind Eingabe in `Ausbildung.Umfang`.
* § 17 (Geldstrafe bis 3 600 Euro, Versuch strafbar): nicht modelliert.
* § 16 Abs 4 Z 1 bis 4 und Abs 5 (Nachweise der Ausbildung, Aufenthalt, Glaubhaftmachung): Dokumentenfragen, nicht als Regel.
* § 16 Abs 10 Satz 3 (nachträgliche Beurkundung im Bescheid) .
  Ob sich das Ende der Entscheidungsfrist nach § 33 AVG verschiebt, ist nicht entschieden (`offen`, siehe Befunde).
  Ein Entscheidungstag vor der vollständigen Vorlage wird nicht abgefangen.
* § 16 Abs 11 (Verordnung der Landesregierung zu Anpassungslehrgang und Eignungsprüfung): nicht gelesen.
-/

namespace AustrianLawLean.WrSBBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung von § 16 (Index: LWI40011590, seit 5. April 2017). Für Stichtage davor steht `offen`. -/
def geltungsbeginnNachweis : Datum := { jahr := 2017, monat := 4, tag := 5 }

/-- Stichtag für die Beispiele dieses Moduls (1. Jänner 2027, Fassung seit 2017 unverändert). -/
def stichtagJetzt : Datum := { jahr := 2027, monat := 1, tag := 1 }

/-- § 16 Abs 4 Schlussteil: Nachweise nach Z 5 und 6 (gesundheitliche Eignung, Vertrauenswürdigkeit) sind bei der
    Vorlage höchstens drei Monate alt. Lesart der Monatsfrist: Klemmregel (`Datum.plusMonate`, § 32 Abs 2 AVG).
    Ein Ausstellungsdatum nach dem Vorlagedatum ist ein Eingabefehler: `offen`. -/
def nachweisFrisch (st ausgestellt vorlage : Datum) : Wertung :=
  if Datum.lt st geltungsbeginnNachweis then offen
  else if Datum.lt vorlage ausgestellt then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate ausgestellt 3) vorlage

/-- Rechnerisches Ende der Bestätigungsfrist nach § 16 Abs 10 Satz 1: ein Monat nach dem Eingang (ohne Verschiebung; nicht geprüft). -/
def bestaetigungBis (eingang : Datum) : Datum :=
  Datum.plusMonate eingang 1

/-- Rechnerisches Ende der Entscheidungsfrist nach § 16 Abs 10 Satz 2: vier Monate nach der vollständigen Vorlage. -/
def entscheidungBis (vollstaendig : Datum) : Datum :=
  Datum.plusMonate vollstaendig 4

/-- Beginn und Ende der COVID-19-Hemmung im Frühjahr 2020 (COVID-19-VwBG, nicht gelesen; Lesart: Behördenfristen, die in den
    Zeitraum fallen, sind gehemmt). Das Modell rechnet die Hemmung nicht; es gibt bei einer Überlappung `offen`. -/
def fruehjahr2020Von : Datum := { jahr := 2020, monat := 3, tag := 22 }

/-- Ende der Hemmung im Frühjahr 2020 (siehe `fruehjahr2020Von`). -/
def fruehjahr2020Bis : Datum := { jahr := 2020, monat := 4, tag := 30 }

/-- Entscheidung am Tag `tag` innerhalb der Frist (§ 16 Abs 10 Satz 2): `ja` bis zum rechnerischen Ende, `nein` nach dem
    Ende, wenn es nicht auf einen freien Tag rückt, sonst `offen` (Lesart der Verschiebung, `rechtzeitigMitOderOhneVerschiebung`).
    Überlappt die Frist die Hemmung im Frühjahr 2020, ist es `offen`. -/
def entscheidungFristGewahrt (st vollstaendig tag : Datum) : Wertung :=
  if Datum.lt st geltungsbeginnNachweis then offen
  else if Datum.le vollstaendig fruehjahr2020Bis && Datum.le fruehjahr2020Von (entscheidungBis vollstaendig) then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (entscheidungBis vollstaendig) tag

/-- Die Fälle des § 16 Abs 6 für eine Ausbildung aus dem EWR oder der Schweiz. Jede Angabe ist Pflicht. -/
structure EWRFall where
  /-- § 16 Abs 6 lit a: die Fächer der eigenen Ausbildung weichen wesentlich von denen dieses Gesetzes ab. -/
  eigeneFaecherVerschieden : Wertung
  /-- § 16 Abs 6 lit b, erster Teil: der Beruf ist reglementiert und umfasst eine Tätigkeit, die im Herkunftsstaat nicht zum
      Berufsbild gehört. -/
  reglementiertMitFremderTaetigkeit : Wertung
  /-- § 16 Abs 6 lit b, zweiter Teil: die geforderte Ausbildung bezieht sich auf Fächer, die sich von der eigenen wesentlich
      unterscheiden. -/
  gefordertFaecherVerschieden : Wertung

/-- Anerkennung nur unter der Bedingung eines Anpassungslehrgangs oder einer Eignungsprüfung (§ 16 Abs 6): lit a oder lit b.
    `ja`, wenn einer der Fälle vorliegt. Sonst `offen` und nie `nein`: „wenn“ nennt einen hinreichenden Grund, aus dem
    Fehlen folgt nichts (Regel zu Umkehrschlüssen). -/
def ausgleichNoetig (f : EWRFall) : Wertung :=
  match oder f.eigeneFaecherVerschieden (und f.reglementiertMitFremderTaetigkeit f.gefordertFaecherVerschieden) with
  | ja => ja
  | _ => offen

/-- § 16 Abs 7: die Bedingung ist zu knüpfen, „wenn“ sich die Ausbildung wesentlich unterscheidet. `ja` bei einem
    festgestellten Unterschied; sonst `offen`, nie `nein` (das „wenn“ nennt einen hinreichenden Grund, siehe `ausgleichNoetig`). -/
def drittstaatBedingung (unterschied : Wertung) : Wertung :=
  match unterschied with
  | ja => ja
  | nein => offen
  | offen => offen

/-- Der Anpassungslehrgang darf „höchstens einmal wiederholt“ werden (§ 16 Abs 8): zwei Durchgänge insgesamt.
    Die Eingabe ist die Zahl der bisherigen Durchgänge; ein weiterer ist erlaubt, solange sie unter zwei liegt. -/
def anpassungslehrgangWiederholbar (bisherige : Nat) : Wertung :=
  ofBool (decide (bisherige < 2))

/-- Die Eignungsprüfung darf „höchstens zweimal wiederholt“ werden (§ 16 Abs 9): drei Durchgänge insgesamt. -/
def eignungspruefungWiederholbar (bisherige : Nat) : Wertung :=
  ofBool (decide (bisherige < 3))

/-- Nicht-Leerheit: die Entscheidung am 15. Mai 2026 (vier Monate nach einer Vorlage am 15. Jänner 2026) ist `ja`. -/
theorem beispiel_entscheidung_rechtzeitig :
    entscheidungFristGewahrt stichtagJetzt { jahr := 2026, monat := 1, tag := 15 } { jahr := 2026, monat := 5, tag := 15 } = ja := by
  decide

/-- Grenze: einen Tag später, am 16. Mai 2026 (Samstag, das Ende am Freitag rückt nicht), ist es `nein`. -/
theorem beispiel_entscheidung_einen_tag_spaeter :
    entscheidungFristGewahrt stichtagJetzt { jahr := 2026, monat := 1, tag := 15 } { jahr := 2026, monat := 5, tag := 16 } = nein := by
  decide

/-- Frühjahr 2020: die Frist läuft in die Hemmung hinein (vollständige Vorlage am 15. Jänner 2020, Ende am 15. Mai 2020),
    deshalb `offen`, auch schon am Tag vor dem rechnerischen Ende. -/
theorem entscheidung_fruehjahr_2020_offen :
    entscheidungFristGewahrt stichtagJetzt { jahr := 2020, monat := 1, tag := 15 } { jahr := 2020, monat := 5, tag := 14 } = offen := by
  decide

/-- Grenze am Monatsende (Klemmregel): aus dem 31. März 2026 werden drei Monate bis zum 30. Juni 2026. -/
theorem nachweis_grenze_maerz :
    nachweisFrisch stichtagJetzt { jahr := 2026, monat := 3, tag := 31 } { jahr := 2026, monat := 6, tag := 30 } = ja ∧
    nachweisFrisch stichtagJetzt { jahr := 2026, monat := 3, tag := 31 } { jahr := 2026, monat := 7, tag := 1 } = nein := by
  decide

/-- Klemmregel im Februar: aus dem 30. November 2026 werden drei Monate bis zum 28. Februar 2027. -/
theorem nachweis_grenze_februar :
    nachweisFrisch stichtagJetzt { jahr := 2026, monat := 11, tag := 30 } { jahr := 2027, monat := 2, tag := 28 } = ja ∧
    nachweisFrisch stichtagJetzt { jahr := 2026, monat := 11, tag := 30 } { jahr := 2027, monat := 3, tag := 1 } = offen ∧
    nachweisFrisch stichtagJetzt { jahr := 2026, monat := 11, tag := 30 } { jahr := 2027, monat := 3, tag := 2 } = nein := by
  decide

/-- Der Nachweis wird vor seinem Ausstellungsdatum vorgelegt: Eingabefehler, `offen`. -/
theorem nachweis_vor_ausstellung_offen :
    nachweisFrisch stichtagJetzt { jahr := 2026, monat := 5, tag := 2 } { jahr := 2026, monat := 5, tag := 1 } = offen := by
  decide

/-- Nicht-Leerheit für § 16 Abs 6: nur lit a erfüllt, die Bedingung ist nötig (`ja`). -/
theorem ausgleich_lit_a : ausgleichNoetig ⟨ja, nein, nein⟩ = ja := by
  decide

/-- Fehlt die reglementierte Fremdtätigkeit (lit b, erster Teil) und sind die Fächer der eigenen Ausbildung nicht
    verschieden (lit a), steht nichts fest: `offen`, nicht `nein`. -/
theorem ausgleich_lit_b_fehlt : ausgleichNoetig ⟨nein, nein, ja⟩ = offen := by
  decide

/-- Eine offene Angabe in lit b lässt die Bedingung offen, sofern lit a nicht schon `ja` ist. -/
theorem ausgleich_lit_b_offen : ausgleichNoetig ⟨nein, ja, offen⟩ = offen := by
  decide

/-- Schweigen ist nicht „nein“: bei Drittstaaten gibt das Modell nie `nein`. -/
theorem drittstaat_nie_nein (w : Wertung) : drittstaatBedingung w ≠ nein := by
  cases w <;> decide

/-- Dasselbe für § 16 Abs 6: kein `nein`, wenn die Fälle nicht vorliegen. -/
theorem ausgleichNoetig_nie_nein (f : EWRFall) : ausgleichNoetig f ≠ nein := by
  unfold ausgleichNoetig
  split <;> decide

/-- Nicht-Leerheit für die Wiederholungen: der erste Lehrgang ist noch wiederholbar, der dritte Durchgang nicht. -/
theorem wsbbg_wiederholung_grenze :
    anpassungslehrgangWiederholbar 1 = ja ∧ anpassungslehrgangWiederholbar 2 = nein ∧
    eignungspruefungWiederholbar 2 = ja ∧ eignungspruefungWiederholbar 3 = nein := by
  decide

-- Lit b allein genügt; der festgestellte Unterschied nach Abs 7; die Bestätigungsfrist im Februar.
example : ausgleichNoetig ⟨nein, ja, ja⟩ = ja ∧ drittstaatBedingung ja = ja := by decide
example : bestaetigungBis ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ := by decide

end AustrianLawLean.WrSBBG
