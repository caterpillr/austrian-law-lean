import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Erholungsurlaub (§§ 26 bis 26h)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
25. Dezember 2026.

**§ 26 GVBG (LST40027513, in Kraft seit 1. März 2015).** Abs 2: „In jedem Kalenderjahr gebührt ein Erholungsurlaub im Ausmaß
von 200 Stunden. Das Urlaubsausmaß erhöht sich ab dem Kalenderjahr, in dem der 43. Geburtstag vor dem 1. Juli liegt, auf
240 Stunden. Liegt der 43. Geburtstag in diesem Kalenderjahr nach dem 30. Juni, erhöht sich das Urlaubsausmaß ab dem darauf
folgenden Kalenderjahr.“ Abs 3: „In dem Kalenderjahr, in dem das Dienstverhältnis begründet wurde, beträgt das Urlaubsausmaß
für jeden begonnenen Monat des Dienstverhältnisses ein Zwölftel des jährlichen Ausmaßes.“ Abs 5 sagt dasselbe für das Jahr, in
dem ein befristetes Dienstverhältnis beendet wird. Abs 6: „Ergeben sich bei der Ermittlung des Urlaubsausmaßes gemäß Abs. 3 bis
5 Teile von Stunden, so sind diese auf ganze Stunden aufzurunden.“ Abs 9: Fällt während des Urlaubs bei Fünftagewoche „ein
gesetzlicher Feiertag auf einen Samstag, so hat sie/er Anspruch auf einen zusätzlichen Urlaub von acht Stunden.“

**§ 26a Abs 2 GVBG (LST40027514, in Kraft seit 1. März 2015):** Bei einer Änderung des Beschäftigungsausmaßes werden die nicht verbrauchten Stunden angepasst, „indem die noch nicht verbrauchten Urlaubsstunden mit demselben Faktor
vervielfacht werden, um den sich das Beschäftigungsausmaß ändert.“ Satz 2: „Nicht verfallene Ansprüche auf Erholungsurlaub aus
vorangegangenen Kalenderjahren bleiben davon unberührt.“

**§ 26b GVBG (LST40027515, in Kraft seit 1. März 2015):** „Die/Der Vertragsbedienstete hat Anspruch auf Erhöhung des ihr/ihm
gemäß § 26 Abs. 2 gebührenden Urlaubsausmaßes um 16 Stunden, wenn am 1. Juli des jeweiligen Kalenderjahres eine der folgenden
Voraussetzungen gegeben ist“ (Renten nach den Versorgungsgesetzen oder aus einem Dienstunfall, Bescheid oder
Gleichstellungsbescheinigung nach dem Behinderteneinstellungsgesetz). Abs 2: Das Ausmaß von 16 Stunden „erhöht sich bei einer
Minderung der Erwerbstätigkeit von mindestens 40 % auf 32 Stunden, 50 % auf 40 Stunden.“ Abs 3: „Die/Der blinde
Vertragsbedienstete hat jedenfalls Anspruch auf Erhöhung des Urlaubsausmaßes um 40 Stunden.“

**§ 26h GVBG (LST40027521, in Kraft seit 1. März 2015).** Abs 1: „Der Anspruch auf Erholungsurlaub verfällt, wenn die/der
Vertragsbedienstete den Erholungsurlaub nicht bis zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht
hat.“ Ist der Verbrauch aus dienstlichen Gründen, wegen Krankheit, Unfall oder Gebrechen oder eines Beschäftigungsverbots nicht
möglich, „so tritt der Verfall erst mit Ablauf des folgenden Kalenderjahres ein.“ Eine Karenz nach dem St. MSchKG schiebt den
Verfallstermin „um den Zeitraum der Karenz“ hinaus.

## Geltungsbeginn

Die §§ 26, 26a, 26b und 26h stehen in der seit dem 1. März 2015 geltenden Fassung (Urlaub in Stunden). Die Funktionen nehmen das
Urlaubsjahr und geben für Jahre vor 2016 `none`: Im Jahr 2015 gilt die neue Fassung nur für einen Teil des Jahres, und die
Überleitung von Werktagen auf Stunden ist nicht gelesen.

## Lesarten

* **Begonnene Monate:** Vom Beginn des Dienstverhältnisses bis zum 31. Dezember zählt jeder begonnene Dienstmonat; das sind
  13 minus der Monat des Beginns. Beim Ende eines befristeten Dienstverhältnisses ist die Zahl der begonnenen Monate Eingabe.
* **Jährliches Ausmaß (Lesart):** Die Erhöhung für Behinderte gehört zum jährlichen Ausmaß, von dem die Zwölftel gerechnet
  werden.
* **§ 26b Abs 2:** Die Erhöhung auf 32 und 40 Stunden setzt die Voraussetzungen des Abs 1 voraus; die Blindheit (Abs 3)
  braucht sie nicht.
* **Karenz (Lesart):** Der Verfallstag wird um die Tage der Karenz hinausgeschoben.

## Spannungen

### Verfall des Urlaubs auch ohne Aufklärung durch die Gemeinde
**Art:** Unionsrecht

**Wortlaut:** § 26h Abs 1 GVBG „Der Anspruch auf Erholungsurlaub verfällt, wenn die/der Vertragsbedienstete den Erholungsurlaub
nicht bis zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat.“ (LST40027521)

**Rechtsprechung:** EuGH 6. November 2018, C-684/16 (Max-Planck-Gesellschaft), ECLI:EU:C:2018:874: Art. 7 RL 2003/88 und
Art. 31 Abs. 2 der Charta stehen einer Regelung entgegen, nach der der Anspruch ohne Antrag automatisch erlischt, ohne dass
geprüft wird, ob der Arbeitgeber den Arbeitnehmer durch angemessene Aufklärung tatsächlich in die Lage versetzt hat, den
Urlaub zu nehmen. VwGH 11. Oktober 2021, Ro 2020/12/0013 (ECLI:AT:VWGH:2021:RO2020120013.J03), verlangt zum
Beamtendienstrecht, den Bediensteten aufzufordern und auf den Verfall hinzuweisen; die Übertragung auf § 26h ist
**Anwendung**.

**Modell:** `verfallen` gibt nach dem Verfallstag für den unionsrechtlichen Mindesturlaub von vier Wochen nur bei festgestellter
Aufklärung `ja`, sonst `offen`; für den darüber hinausgehenden Urlaub `ja` wie der Wortlaut (siehe
`stmk_verfall_ohne_aufklaerung_offen`).

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
‚Gemeindevertragsbedienstetengesetz‘ mit ‚Urlaub‘ (4 und 6 Treffer) und ‚Urlaubsersatzleistung‘ (3 und 1). Die Treffer
betreffen auch Gesetze anderer Länder und wurden nur zum Teil gelesen; eine zu den §§ 26 bis 26h wurde dabei nicht
gefunden. Rechtssätze der Justiz, des VwGH und des VfGH zu ‚Urlaub‘: keine Treffer. Außerdem VwGH-Rechtssätze zu ‚C-684/16‘
(Ro 2020/12/0013, zum BDG 1979). Unionsrecht: siehe Spannungen.

## Befunde

* **Urlaub wächst mit 43 (`stmk_urlaub_grenze`):** Wer im ersten Halbjahr 43 wird, hat 240 Stunden schon in diesem Jahr, wer ab
  dem 1. Juli 43 wird, erst im nächsten.
* **Aufrunden im Eintrittsjahr (`stmk_eintritt_hoechstens_jahr`):** Das Ausmaß im Eintrittsjahr ist nie größer als das
  Jahresausmaß.

## Nicht modelliert

* § 1 Abs 1 GVBG: Die Städte mit eigenem Statut sind ausgenommen (Annahme: eine andere steirische Gemeinde).
* § 26a Abs 1 (Teilzeit und Freistellungen: nur die Umrechnung nach Abs 2), § 26b über die Höhe hinaus (welche Rente oder
  welcher Bescheid vorliegt: Eingabe).
* § 26 Abs 4 (Kürzung bei Karenz und Abwesenheit), Abs 7 (verlängerter Dienstplan) und Abs 8 (tageweiser Verbrauch).
* §§ 26e, 26f, 26g (Verbrauch, Vorgriff, Erkrankung), § 26i (Unterbrechung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 26a Abs 2, 26b, 26h GVBG (Steiermark) | `stmk_urlaub_grenze`, `stmk_eintritt_hoechstens_jahr`, `stmk_verfall_ohne_aufklaerung_offen`

namespace AustrianLawLean.StmkGVBG.Urlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erstes Urlaubsjahr, für das das Modul rechnet (Fassung seit dem 1. März 2015; 2015 selbst ist gemischt). -/
def erstesJahr : Nat := 2016

/-- § 26 Abs 2: Kalenderjahr, ab dem 240 Stunden gebühren: das Jahr des 43. Geburtstags, wenn er vor dem 1. Juli liegt, sonst
das folgende. -/
def jahrMit240 (geburt : Datum) : Nat :=
  if geburt.monat ≤ 6 then geburt.jahr + 43 else geburt.jahr + 44

/-- § 26b Abs 1 bis 3: Erhöhung in Stunden. `voraussetzung` ist eine der Voraussetzungen des Abs 1 am 1. Juli des Jahres, `mde`
die Minderung der Erwerbsfähigkeit in vom Hundert, `blind` die Blindheit. -/
def behindertenErhoehung (voraussetzung : Bool) (mde : Nat) (blind : Bool) : Nat :=
  if blind then 40
  else if voraussetzung = false then 0
  else if 50 ≤ mde then 40
  else if 40 ≤ mde then 32
  else 16

/-- §§ 26 Abs 2, 26b: jährliches Ausmaß in Stunden im Kalenderjahr `jahr`. `none` vor dem ersten modellierten Jahr. -/
def jahresausmass (jahr : Nat) (geburt : Datum) (erhoehung : Nat) : Option Nat :=
  if jahr < erstesJahr then none
  else some ((if jahrMit240 geburt ≤ jahr then 240 else 200) + erhoehung)

/-- § 26 Abs 3 und 5 mit Abs 6: Ausmaß für `monate` begonnene Monate (höchstens zwölf zählen), auf ganze Stunden aufgerundet. -/
def anteil (jahresStunden monate : Nat) : Nat := (jahresStunden * min monate 12 + 11) / 12

/-- § 26 Abs 3: Ausmaß im Eintrittsjahr, wenn das Dienstverhältnis über den 31. Dezember läuft (endet ein befristetes im selben
Jahr, ist `anteil` mit den begonnenen Monaten zu rechnen). Begonnene Dienstmonate vom Beginn bis Jahresende: 13 minus Monat des Beginns. `none`
vor dem ersten modellierten Jahr. -/
def eintrittsjahr (beginn geburt : Datum) (erhoehung : Nat) : Option Nat :=
  (jahresausmass beginn.jahr geburt erhoehung).map (anteil · (13 - beginn.monat))

/-- § 26 Abs 9: zusätzliche Stunden, wenn ein gesetzlicher Feiertag während des Urlaubs auf einen Samstag fällt und die
Fünftagewoche gilt. -/
def samstagFeiertag (fuenftagewoche feiertagSamstagImUrlaub : Bool) : Nat :=
  if fuenftagewoche && feiertagSamstagImUrlaub then 8 else 0

/-- § 26a Abs 2: nicht verbrauchte Stunden des laufenden Jahres (Übertrag aus Vorjahren bleibt nach Satz 2 unberührt) nach einer Änderung des Beschäftigungsausmaßes von `alt` auf `neu` (vom Hundert),
als Zähler und Nenner (der Text ordnet keine Rundung an). -/
def anpassung (rest alt neu : Nat) : Nat × Nat := (rest * neu, alt)

/-- § 26h Abs 1: letzter Tag, an dem der Urlaub des Jahres `jahr` verbraucht werden kann. `verhindert` = Verbrauch aus
dienstlichen Gründen, wegen Krankheit, Unfall oder Gebrechen oder eines Beschäftigungsverbots nicht möglich; `karenzTage` =
Dauer der Karenz nach dem St. MSchKG. `none` vor dem ersten modellierten Jahr. -/
def verfallstag (jahr : Nat) (verhindert : Bool) (karenzTage : Nat) : Option Datum :=
  if jahr < erstesJahr then none
  else some (Datum.plusTage ⟨jahr + (if verhindert then 2 else 1), 12, 31⟩ karenzTage)

/-- § 26h Abs 1 mit EuGH C-684/16: Ist der Urlaub am `tag` verfallen? Bis zum Verfallstag nein. Danach ja, wenn die Gemeinde
die Aufklärung und Gelegenheit zum Verbrauch nachweislich gegeben hat, sonst offen (Unionsrecht). `mindesturlaub`: der
gefragte Teil gehört zu den ersten vier Wochen; der darüber hinausgehende Teil verfällt nach dem Wortlaut. -/
def verfallen (jahr : Nat) (verhindert : Bool) (karenzTage : Nat) (mindesturlaub : Bool) (aufgeklaert : Wertung) (tag : Datum) :
    Option Wertung :=
  (verfallstag jahr verhindert karenzTage).map fun ende =>
    if Datum.le tag ende then .nein
    else if mindesturlaub = false then .ja
    else match aufgeklaert with
      | .ja => .ja
      | _ => .offen

/-! ## Sätze -/

/-- Grenze beidseitig (§ 26 Abs 2): Geburt am 30. Juni 1985: 240 Stunden ab 2028; am 1. Juli 1985 erst ab 2029. -/
theorem stmk_urlaub_grenze :
    jahresausmass 2027 ⟨1985, 6, 30⟩ 0 = some 200 ∧ jahresausmass 2028 ⟨1985, 6, 30⟩ 0 = some 240 ∧
    jahresausmass 2028 ⟨1985, 7, 1⟩ 0 = some 200 ∧ jahresausmass 2029 ⟨1985, 7, 1⟩ 0 = some 240 := by
  decide

/-- Vor 2016 sagt das Modell nichts. -/
example : jahresausmass 2015 ⟨1960, 1, 1⟩ 0 = none ∧ verfallstag 2015 false 0 = none := by decide

/-- Grenze beidseitig (§ 26b): 39 v. H. Minderung ergeben 16 Stunden, 40 v. H. 32, 50 v. H. 40; ohne Voraussetzung nichts,
blind 40. -/
theorem stmk_behinderten_grenzen :
    behindertenErhoehung true 39 false = 16 ∧ behindertenErhoehung true 40 false = 32 ∧
    behindertenErhoehung true 49 false = 32 ∧ behindertenErhoehung true 50 false = 40 ∧
    behindertenErhoehung false 80 false = 0 ∧ behindertenErhoehung false 0 true = 40 := by
  decide

/-- § 26 Abs 3 und 6: Das Ausmaß im Eintrittsjahr ist nie größer als das Jahresausmaß. -/
theorem stmk_eintritt_hoechstens_jahr (h m : Nat) : anteil h m ≤ h := by
  unfold anteil
  have hm : min m 12 ≤ 12 := Nat.min_le_right _ _
  have : h * min m 12 ≤ h * 12 := Nat.mul_le_mul_left h hm
  omega

/-- Beispiel: Anwendung bei 240 Stunden und sechs Monaten. -/
example : anteil 240 6 ≤ 240 := stmk_eintritt_hoechstens_jahr 240 6

/-- Grenze beidseitig (§ 26 Abs 6): 200 Stunden und ein Monat sind 17 Stunden (16,66 aufgerundet), zwölf Monate 200. Eintritt am
15. März: zehn Monate, 167 Stunden. -/
theorem stmk_eintritt_beispiele :
    anteil 200 1 = 17 ∧ anteil 200 12 = 200 ∧ eintrittsjahr ⟨2027, 3, 15⟩ ⟨1990, 1, 1⟩ 0 = some 167 ∧
    eintrittsjahr ⟨2027, 12, 31⟩ ⟨1990, 1, 1⟩ 0 = some 17 := by
  decide

/-- § 26 Abs 9: acht Stunden nur bei Fünftagewoche und Samstagsfeiertag. -/
theorem stmk_samstag : samstagFeiertag true true = 8 ∧ samstagFeiertag false true = 0 ∧ samstagFeiertag true false = 0 := by
  decide

/-- Beispiel (§ 26a Abs 2): 80 Stunden bei Wechsel von 100 auf 50 v. H. sind 40 Stunden. -/
example : anpassung 80 100 50 = (4000, 100) := by decide

/-- Grenze beidseitig (§ 26h): Urlaub 2027 verfällt mit 31. Dezember 2028, bei Verhinderung 2029; 30 Tage Karenz verschieben auf
den 30. Jänner 2029. -/
theorem stmk_verfall_grenze :
    verfallstag 2027 false 0 = some ⟨2028, 12, 31⟩ ∧ verfallstag 2027 true 0 = some ⟨2029, 12, 31⟩ ∧
    verfallstag 2027 false 30 = some ⟨2029, 1, 30⟩ := by
  decide +kernel

/-- Nach dem Verfallstag bleibt der Urlaub ohne festgestellte Aufklärung offen; mit ihr ist er verfallen; am Verfallstag selbst
nicht. -/
theorem stmk_verfall_ohne_aufklaerung_offen :
    verfallen 2027 false 0 true .offen ⟨2029, 1, 1⟩ = some .offen ∧
    verfallen 2027 false 0 true .nein ⟨2029, 1, 1⟩ = some .offen ∧
    verfallen 2027 false 0 true .ja ⟨2029, 1, 1⟩ = some .ja ∧
    verfallen 2027 false 0 false .nein ⟨2029, 1, 1⟩ = some .ja ∧
    verfallen 2027 false 0 true .ja ⟨2028, 12, 31⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.StmkGVBG.Urlaub
