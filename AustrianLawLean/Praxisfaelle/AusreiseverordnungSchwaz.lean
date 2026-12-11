import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StGG.Freizuegigkeit

/-!
# Praxisfall 31: Ausreiseverordnung für den Bezirk Schwaz (VfGH V90/2021 ua)

Im März 2021 verordnet die Bezirkshauptmannschaft Schwaz nach § 24 und § 43a Abs 3 des Epidemiegesetzes 1950, dass Personen mit Wohnsitz im Bezirk dessen Grenzen nur überschreiten dürfen, wenn sie einen höchstens 48 Stunden alten negativen Antigen-Test oder einen höchstens 72 Stunden alten negativen molekularbiologischen Test mit sich führen. Der VfGH weist die
Individualanträge auf Aufhebung ab: kein Verstoß gegen das Recht auf Freizügigkeit. Der Fall rechnet nach, was das Modell (`StGG/Freizuegigkeit.lean`) mit den Wertungen des Gerichts ergibt, und die Zahlen der Verordnung (48 und 72 Stunden, mehr als 24 Stunden Aufenthalt, Geltungsdauer). **Das gilt für diese Verordnung unter den Verhältnissen vom März 2021**; es ist keine Aussage
über Ausreisebeschränkungen allgemein.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH V90/2021 ua, 24. 6. 2021 (ein Donnerstag)
* **ECLI:** ECLI:AT:VFGH:2021:V90.2021
* **RIS-Dokumentnummer:** JFT_20210624_21V00090_00 (Rechtssatz: JFR_20210624_21V00090_01)
* **Angewandter Rechtssatz (RIS):** „Die Verkehrsbeschränkung bei der Ausreise aus dem Bezirk Schwaz dient dem Ziel des Gesundheitsschutzes, nämlich der Verhinderung der (Weiter-)Verbreitung von COVID-19 (bzw sämtlicher Virusmutationen), im Sinne des Art2 Abs3 4. ZPEMRK.“
* **Tragende Stellen (Volltext, Abschnitt 2.4.2.1 und 2.4.2.3):** „Einschränkungen der durch Art4 Abs1 StGG und Art2 Abs1 4. ZPEMRK gewährleisteten Freizügigkeit sind daher verfassungsrechtlich nur zulässig, wenn sie gesetzlich zum Zwecke eines legitimen öffentlichen Interesses vorgesehen und zur Zielerreichung geeignet, erforderlich sowie verhältnismäßig im engeren Sinn sind“. Und:
  „um keinen schwerwiegenden Eingriff in Art4 Abs1 StGG und Art2 Abs1 4. ZPEMRK“. Der besondere Gesetzesvorbehalt des Art 2 Abs 4 des 4. ZP „spielt im Zusammenhang mit den hier in Rede stehenden Maßnahmen keine Rolle“.
* **Spruch:** „Die Anträge werden abgewiesen.“

## Sachverhalt

Nach der Wiedergabe der Verordnung in der Entscheidung (Abschnitt II „Rechtslage“, Nummern 4 und 5): Die „Verordnung der Bezirkshauptmannschaft Schwaz vom 9. März 2021 über zusätzliche Maßnahmen zur Bekämpfung der Verbreitung von COVID-19 betreffend die Ausreise aus dem politischen Bezirk Schwaz“ (Stammfassung) gilt für alle Gemeinden des Bezirks mit Ausnahme des Rißtals im Gemeindegebiet von Vomp
und Eben am Achensee. Nach § 2 Abs 1 dürfen Personen mit Wohnsitz im Gebiet dessen Grenzen nach außen nur überschreiten, wenn sie einen Nachweis über ein negatives Antigen-Testergebnis, dessen Abnahme nicht mehr als 48 Stunden zurückliegen darf, oder über ein negatives molekularbiologisches Testergebnis, dessen Abnahme nicht mehr als 72 Stunden zurückliegen darf, mit sich führen; Abs 2: das gilt auch für Personen
ohne Wohnsitz, die sich dort durchgehend über einen Zeitraum von mehr als 24 Stunden aufgehalten haben. § 3 Abs 1 nimmt unter anderem „Kinder bis zum vollendeten zehnten Lebensjahr“ aus. § 5 Abs 1: in Kraft mit 11. März 2021, außer Kraft „mit dem Ablauf des 25. März 2021“. Mit Verordnung vom 10. März 2021 kam ein weiterer Ausnahmetatbestand hinzu (in Kraft ebenfalls 11. März 2021). Nach der Äußerung der Bezirkshauptmannschaft wurde die Verordnung danach noch verlängert
(bis 1. April und bis 8. April 2021); das ist nicht Gegenstand dieses Falls. Die Antragsteller (die Entscheidung nennt unter anderem einen Rechtsanwalt mit Wohnsitz im Bezirk, der täglich nach Innsbruck pendelt) fechten die Verordnung als gesetz- und verfassungswidrig an.

## Wertungen des Gerichts

* **Freizügigkeit betroffen (Wertung des VfGH):** Die Ausreisebeschränkung greift in Art 4 Abs 1 StGG und Art 2 Abs 1 des 4. ZP ein (Eingriff). Der Schutzbereich ist `ja`.
* **Gesetz und Ziel (Wertungen des VfGH):** Grundlage ist § 24 iVm § 43a Abs 3 EpiG idF BGBl. I Nr. 33/2021 (`ja`); Ziel ist der Gesundheitsschutz im Sinn von Art 2 Abs 3 des 4. ZP (`ja`).
* **Verhältnismäßigkeit (Wertung des VfGH):** geeignet, kein schwerwiegender Eingriff, „unbedingt erforderlich“ im Sinn von § 24 EpiG: `ja`.
* **Ergebnis des Gerichts:** vereinbar mit dem Recht auf Freizügigkeit (Abschnitt 2.4.3). Die Gleichheitsprüfung (2.5) ist nicht modelliert.

## Ergebnis

Spruch: Die Anträge werden abgewiesen. Das Modell kommt mit den Wertungen des Gerichts zum selben Ergebnis für Art 4 StGG und Art 2 des 4. ZP: `gerechtfertigt` (`ergebnis_nach_v90`). Das heißt **nur**: Mit diesen Wertungen des VfGH für diese Verordnung; es gilt nicht für andere Maßnahmen. Nimmt man dem Sachverhalt die Wertung des Gerichts (Gesetz `nein`, Verhältnismäßigkeit `nein`)
weg, ändert sich das Ergebnis (`gegenprobe`). Ob die Person Staatsbürger ist, ändert an Art 4 StGG und Art 2 des 4. ZP nichts; für Art 6 Abs 1 StGG hängt es davon ab: Der Rechtssatz prüft Art 6 hier nicht, das Modell macht keine Aussage dazu.

## Verwendete Module

* `AustrianLawLean.StGG.Freizuegigkeit`: `pruefe`, `Fall`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `wochentag`

## Nicht nachgerechnet

* Der Gleichheitssatz (2.5), die Zuständigkeit des Bezirkshauptmanns nach § 43a Abs 3 EpiG (2.4.2.4), die Verlängerungen der Verordnung, die Evaluierungen der Landessanitätsdirektion, die Ausnahmen in § 3 im Einzelnen und die Feststellung, ob die Antragsteller Staatsbürger waren (die Entscheidung stellt es für die Prüfung von Art 4 und Art 2 des 4. ZP nicht fest).
* Die Rechtsprechung des EGMR, die der Volltext zitiert (nicht selbst gelesen); VfGH V363/2020 (nur zitiert).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.AusreiseverordnungSchwaz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StGG.Freizuegigkeit

/-- Die Verordnung (Dienstag, 9. 3. 2021), das Inkrafttreten (Donnerstag, 11. 3. 2021), das Außerkrafttreten der Stammfassung mit Ablauf des 25. 3. 2021 (Donnerstag) und die Entscheidung des VfGH (Donnerstag, 24. 6. 2021). -/
theorem wochentage :
    (Datum.mk 2021 3 9).wochentag = 1 ∧ (Datum.mk 2021 3 11).wochentag = 3 ∧ (Datum.mk 2021 3 25).wochentag = 3 ∧
    (Datum.mk 2021 6 24).wochentag = 3 := by
  decide

/-- Die Zahlen: Die Stammfassung galt vom 11. 3. bis zum Ablauf des 25. 3. 2021, das sind 15 Tage (beide Tage mitgezählt, also 14 Tage Unterschied); von der Erlassung bis zum Inkrafttreten
    2 Tage; vom Außerkrafttreten bis zur Entscheidung 91 Tage, von der Erlassung bis zur Entscheidung 107 Tage. Grenzen: Der 10. 3. 2021 liegt vor dem Inkrafttreten, der 26. 3. 2021 nach dem Außerkrafttreten. -/
theorem geltungsdauer :
    (Datum.mk 2021 3 25).toTag - (Datum.mk 2021 3 11).toTag + 1 = 15 ∧ (Datum.mk 2021 3 11).toTag - (Datum.mk 2021 3 9).toTag = 2 ∧
    (Datum.mk 2021 6 24).toTag - (Datum.mk 2021 3 25).toTag = 91 ∧ (Datum.mk 2021 6 24).toTag - (Datum.mk 2021 3 9).toTag = 107 ∧
    Datum.lt ⟨2021, 3, 10⟩ ⟨2021, 3, 11⟩ = true ∧ Datum.lt ⟨2021, 3, 25⟩ ⟨2021, 3, 26⟩ = true := by
  decide

/-- Ein Testnachweis nach § 2 Abs 1: Antigen-Test (Abnahme nicht mehr als 48 Stunden her) oder molekularbiologischer Test (nicht mehr als 72 Stunden). -/
inductive Test where
  | antigen
  | molekularbiologisch
  deriving DecidableEq, Repr

/-- Genügt der Nachweis? `stundenSeitAbnahme`: Stunden seit der Abnahme. Grenzen: 48 Stunden beim Antigen-Test noch, 49 nicht mehr; 72 Stunden beim molekularbiologischen Test noch, 73 nicht mehr. -/
def nachweisGenuegt (t : Test) (stundenSeitAbnahme : Nat) : Bool :=
  match t with
  | .antigen => decide (stundenSeitAbnahme ≤ 48)
  | .molekularbiologisch => decide (stundenSeitAbnahme ≤ 72)

/-- Gilt § 2 für eine Person ohne Wohnsitz im Gebiet? Nur bei einem durchgehenden Aufenthalt von mehr als 24 Stunden (§ 2 Abs 2): 24 Stunden noch nicht, 25 schon. -/
def gilteFuerAuswaertige (stundenImGebiet : Nat) : Bool := decide (24 < stundenImGebiet)

/-- Die Zahlen von § 2 (48, 72, 24 Stunden) mit ihren Grenzen beidseitig. -/
theorem stundengrenzen :
    nachweisGenuegt .antigen 48 = true ∧ nachweisGenuegt .antigen 49 = false ∧
    nachweisGenuegt .molekularbiologisch 72 = true ∧ nachweisGenuegt .molekularbiologisch 73 = false ∧
    nachweisGenuegt .antigen 60 = false ∧ nachweisGenuegt .molekularbiologisch 60 = true ∧
    gilteFuerAuswaertige 24 = false ∧ gilteFuerAuswaertige 25 = true := by
  decide

/-- Der Sachverhalt mit den Wertungen des VfGH: Freizügigkeit betroffen, § 24 EpiG als Grundlage, Gesundheitsschutz als Ziel (Art 2 Abs 3 des 4. ZP), verhältnismäßig. Der Art-2-Abs-4-Gesichtspunkt „spielt keine Rolle“: nicht gebietsbezogen angewandt.
    Die Staatsbürgerschaft ist angenommen (Art 4 StGG und Art 2 des 4. ZP hängen nicht von ihr ab). -/
def sachverhaltV90 : Fall :=
  { recht := .bewegungUndWohnsitz, staatsbuerger := true, eingriff := true, gebietsbezogen := false, ziel := some .gesundheit,
    schutzbereich := .ja, rechtmaessigerAufenthalt := .ja, grundlage := .ja, zielVerfolgt := .ja, verhaeltnismaessig := .ja }

/-- Das Ergebnis nach den Wertungen des VfGH für Art 4 StGG und Art 2 des 4. ZP: gerechtfertigt; die Staatsbürgerschaft ändert daran nichts. -/
theorem ergebnis_nach_v90 :
    pruefeArt4 sachverhaltV90 = .gerechtfertigt ∧ pruefeZP sachverhaltV90 = .gerechtfertigt ∧
    pruefeArt4 { sachverhaltV90 with staatsbuerger := false } = .gerechtfertigt ∧
    pruefeZP { sachverhaltV90 with staatsbuerger := false } = .gerechtfertigt := by
  decide

/-- Gegenprobe: Ohne gesetzliche Grundlage (`nein`) wäre die Beschränkung verletzt, bei verneinter Verhältnismäßigkeit unverhältnismäßig, bei offener Verhältnismäßigkeit offen: nie „gerechtfertigt“.
    Die Wertungen des Gerichts tragen das Ergebnis. -/
theorem gegenprobe :
    pruefeArt4 { sachverhaltV90 with grundlage := .nein } = .verletzt .keineGesetzlicheGrundlage ∧
    pruefeZP { sachverhaltV90 with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    pruefeZP { sachverhaltV90 with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    pruefeZP { sachverhaltV90 with ziel := none } = .verletzt .keinLegitimesZiel := by
  decide

end AustrianLawLean.Praxisfaelle.AusreiseverordnungSchwaz
