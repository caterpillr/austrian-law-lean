import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landeslehrer-Personalvertretungs-Wahlordnung: Wahlausschuss, Monatsfrist, Zulassung, Wahlzahl, Fristende

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Landeslehrer-Personalvertretungs-Wahlordnung (Gesetzesnummer 10000153), geltende Fassung am 30. Dezember 2026.
Abgerufen über den Zwischenspeicher des Projekts (Sammelabruf der Gruppe, 29. Dezember 2026). Dokumentnummern der modellierten Paragraphen:
§ 2 (`LSB40006277`, seit 26. 10. 2004), § 8 (`LSB40006280`, seit 26. 10. 2004), § 11 (`LSB12001818`, seit 12. 11. 1975), § 25 (`LSB12001832`, seit 12. 11. 1975
dieser Fassung), § 45 (`LSB12001852`, seit 23. 9. 1967).

## Geltungsbeginn

* **§ 2 und § 8** gelten in der Fassung ab 26. Oktober 2004. Die frühere Fassung (bis 25. Oktober 2004) ist nicht
  abgeglichen. Die Funktionen unten rechnen deshalb nur für Wahlen nach diesem Tag.
* **Die Änderungen ab 1. Jänner 2027** (LGBl. Nr. 110/2026) betreffen § 6 Abs 2, § 7 Abs 1, § 9 Abs 1
  und § 33 Abs 2 und sind hier **nicht** modelliert. Diese Paragraphen fehlen in diesem Modul; die übrigen Paragraphen ändern sich dort nicht.
* **§ 25 und § 45** haben keine abweichende frühere Fassung im Text (§ 25 seit 1975, § 45 seit 1967).

## Zitate

* **§ 2:** „Der Dienststellenwahlausschuss (§ 16 des Bundes-Personalvertretungsgesetzes) besteht in Dienststellen mit 20 bis 300 Landeslehrern aus drei
  Mitgliedern, in Dienststellen mit mehr als 300 bis 1.000 Landeslehrern aus fünf Mitgliedern und mit mehr als 1.000 Landeslehrern aus sieben Mitgliedern.“
* **§ 8 Abs 1:** „Der Dienststellenausschuß hat an Hand der Verzeichnisse (§ 7) die Wahlberechtigten festzustellen, indem er jene Landeslehrer ausscheidet,
  die am Tage der Wahlausschreibung noch nicht einen Monat Landeslehrer des Dienststandes sind oder gemäß § 15 Abs. 3 und 4 […] kein Wahlrecht haben.“
* **§ 11 Abs 3:** „Der Dienststellenwahlausschuß darf einem Wahlvorschlag nur dann die Zulassung verweigern, wenn er a) nicht innerhalb der
  Einreichungsfrist […] überreicht wurde; b) nicht die erforderliche Anzahl von Unterschriften […] trägt; c) nicht mindestens einen wählbaren Wahlwerber […] enthält.“
* **§ 25 Abs 1 lit a:** „Als Wahlzahl gilt, wenn drei Mitglieder des Dienststellenausschusses zu wählen sind, die drittgrößte, bei vier Mitgliedern des
  Dienststellenausschusses die viertgrößte usw. der angeschriebenen Zahlen.“
* **§ 25 Abs 1 lit b:** „Jeder Wählergruppe werden so viele Mandate zugezählt, als die Wahlzahl in der Zahl der für sie gültig abgegebenen Stimmen enthalten ist.“
* **§ 25 Abs 1 lit c:** „Haben nach dieser Berechnung mehrere Wählergruppen den gleichen Anspruch auf ein Mandat, so entscheidet das Los.“
* **§ 45 Abs 3:** „Der Beginn und der Lauf einer Frist wird durch Sonn- und Feiertage, einen Samstag oder den Karfreitag nicht behindert.“
* **§ 45 Abs 4:** „Fällt das Ende einer Frist auf einen Sonn- oder Feiertag, auf einen Samstag oder Karfreitag, so endet die Frist am nächstfolgenden Arbeitstag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Monat (§ 8 Abs 1):** „einen Monat“ wird mit `Datum.plusMonate` gezählt: Ein Dienstbeginn am 31. Jänner endet die Monatsfrist am 28. Februar (Klemmregel).
  Der Text sagt nichts über den Monatsletzten; die Klemmregel ist eine Lesart.
* **Lesart Wahlausschuss (§ 2):** Die Zahl der Landeslehrer ist eine Eingabe (Stichtag nicht im Text). Unter 20 Landeslehrern nennt der Text keine Zahl:
  das Ergebnis ist `none` (nicht geregelt), nie 0.
* **Lesart Wahlzahl (§ 25):** Die ‚Ermittlung der Wahlzahl als n-te größte der Quotienten `v/k`‘ ist die übliche Lesart des Textes
  („die drittgrößte … der angeschriebenen Zahlen“). Der Text lässt die Wahlzahl in Dezimalzahlen zu, wir rechnen exakt mit einem Bruch `p/q`.
  Bei Gleichstand an der Wahlzahl zählen die Mandate über den Sitzen hinaus; das Los entscheidet nach dem Text, es ist nicht modelliert.
* **Äquivalenz Fristende (§ 45 Abs 3 und 4):** Die Regel `art5` mit dem Karfreitag als freiem Tag rechnet dieselben Tage wie § 45 Abs 4 (Sonntag,
  Feiertag, Samstag, Karfreitag). Der Feiertagskalender ist der des § 7 Abs 2 ARG (`argKalender`); für Landesfeiertage gibt es keinen Unterschied.

## Rechtsprechung

Suche im RIS nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh, Justiz; Stand 29. Dezember 2026): keine Entscheidung mit dieser Verordnung als Norm.
Einzelne Paragraphen wurden nicht einzeln abgefragt. Ohne Judikatur ist jede Lesart oben eine Lesart des Textes, keine gesicherte Auslegung.

## Befunde

* **Der Wahlausschuss hat immer eine ungerade Zahl von Mitgliedern** (3, 5 oder 7; `wahlausschuss_ungerade`). Unter 20 Landeslehrern ist die Größe nicht geregelt.
* **Die Monatsfrist des § 8 Abs 1 wird am Tag der Ausschreibung geprüft, nicht am Wahltag.** Wer am Tag der Ausschreibung schon einen Monat im Dienststand
  ist, erfüllt sie (`sbg_monatsfrist_grenze`). Ob er wahlberechtigt ist, entscheidet außerdem § 15 BPVG; das ist nicht geprüft.
* **§ 11 Abs 3 ist eine notwendige Bedingung für die Verweigerung.** Ein Grund zur Verweigerung macht die Verweigerung nicht zur Pflicht; ohne Grund darf
  der Ausschuss nicht verweigern (`verweigerung_ohne_grund`). Die Gründe sind Tatfragen und werden als Wertungen eingegeben.
* **Die Wahlzahl ist eine Bruchzahl, und bei Gleichstand überschreiten die Mandate die Sitzzahl** (`gleichstand_beispiel`: 4 Mandate für 3 Sitze). Dann
  entscheidet das Los, das nicht modelliert ist.
* **Trifft das rechnerische Ende einer Frist den Karfreitag, verschiebt sich das Ende über Ostermontag bis zum nächsten Arbeitstag** (`fristende_karfreitag_2027`:
  26. März 2027 wird 30. März 2027).

## Nicht modelliert

* § 2, Schwelle unter 20 Landeslehrern: `none`, nicht geregelt (Befund oben). Stichtag vor 2004: `none` (Geltungsbeginn).
* § 3, § 3a, § 4 bis § 7, § 9 bis § 10: Bildung und Besetzung der Wahlausschüsse, Sprengel, Wählerliste, Einwendungen, Wahlvorschläge
  (Mängelbehebung in drei Arbeitstagen, § 11 Abs 1, und Entscheidungsfrist, § 11 Abs 2: Fristen, nicht als eigene Funktion modelliert).
* § 6 und § 7 und § 9 Abs 1 und § 33 Abs 2: Änderungen ab 1. Jänner 2027 (siehe Geltungsbeginn).
* § 11 Abs 4 und 5, § 12 (Briefwahl, zwei Arbeitstage nach Antrag), § 16 bis § 24 (Stimmzettel, Stimmabgabe, Auszählung), § 26 bis § 29
  (Zuteilung an Bewerber, Wahlanfechtung), § 30 bis § 44 (Zentralausschuss, Vertrauenspersonen, Farben der Stimmzettel): Verfahren, keine Rechtsfolge
  mit Zahl, Frist oder Schwelle für die Auswertung.
* § 25 Abs 1 lit c, das Los bei Gleichstand: nicht modelliert (der Ausgang des Loses ist kein Teil des Textes, nur seine Form).
* § 45 Abs 1, 2, 5: Berechnung nach Wochen und das Postlaufen werden nicht gerechnet; die Funktion `fristende` rechnet nach Tagen.
* § 15 BPVG (Wahlrecht selbst) und § 16, § 20 BPVG (Wahlausschuss und Einreichungsfrist): fremdes Recht, als Eingabe gelassen.
-/

-- Modultabelle: §§ 2, 8 Abs 1, 11 Abs 3, 25, 45 Salzburger Landeslehrer-Personalvertretungs-Wahlordnung (Wahlausschuss, Monatsfrist, Zulassung, Wahlzahl, Fristende) | `wahlausschussGroesse`, `monatsfristErfuellt`, `verweigerungZulaessig`, `istWahlzahl`, `mandate`, `fristende`

namespace AustrianLawLean.SbgLehrerPVWO.Wahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung, die hier modelliert ist (§ 2 und § 8: seit 26. Oktober 2004). Für frühere Stichtage rechnen die Funktionen nicht. -/
def fassungSeit2004 : Datum := ⟨2004, 10, 26⟩

/-- Der Stichtag der Beispiele: die Fassung vom 30. Dezember 2026. -/
def stichtagFassung : Datum := ⟨2026, 12, 30⟩

/-! ## § 2: Größe des Dienststellenwahlausschusses -/

/-- Anzahl der Mitglieder des Dienststellenwahlausschusses nach § 2 bei `n` Landeslehrern der Dienststelle am Stichtag `stichtag`. `none` für weniger als
    20 Landeslehrer (der Text nennt dafür keine Zahl: nicht geregelt, nie 0) und `none` für einen Stichtag vor der Fassung von 2004. -/
def wahlausschussGroesse (stichtag : Datum) (n : Nat) : Option Nat :=
  if Datum.lt stichtag fassungSeit2004 then none
  else if 20 ≤ n ∧ n ≤ 300 then some 3
  else if 300 < n ∧ n ≤ 1000 then some 5
  else if 1000 < n then some 7
  else none

/-- Die Grenzen des § 2: 300 und 1 000 gehören zur unteren Stufe, 20 zur ersten, 19 ist nicht geregelt. -/
theorem wahlausschuss_grenzen :
    wahlausschussGroesse stichtagFassung 19 = none ∧ wahlausschussGroesse stichtagFassung 20 = some 3 ∧
      wahlausschussGroesse stichtagFassung 300 = some 3 ∧ wahlausschussGroesse stichtagFassung 301 = some 5 ∧
      wahlausschussGroesse stichtagFassung 1000 = some 5 ∧ wahlausschussGroesse stichtagFassung 1001 = some 7 := by
  decide

/-- Vor der Fassung von 2004 rechnet das Modell nicht: `none`, auch bei 350 Landeslehrern. -/
theorem wahlausschuss_vor_2004 : wahlausschussGroesse ⟨2004, 10, 25⟩ 350 = none := by
  decide

/-- Jede geregelte Größe ist ungerade: der Wahlausschuss hat eine Mehrheit, die eindeutig ist. -/
theorem wahlausschuss_ungerade (stichtag : Datum) (n m : Nat) (h : wahlausschussGroesse stichtag n = some m) : m % 2 = 1 := by
  unfold wahlausschussGroesse at h
  split at h <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> cases h <;> omega

/-! ## § 8 Abs 1: Monatsfrist am Tag der Ausschreibung -/

/-- Erfüllt ein Landeslehrer die Monatsfrist des § 8 Abs 1 am Tag der Wahlausschreibung? `ja`, wenn er am Tag der Ausschreibung seit dem Beginn des
    Dienststandes mindestens einen Monat Landeslehrer ist (`Datum.plusMonate`, Lesart der Klemmregel); `nein`, wenn nicht; `offen` für eine Ausschreibung
    vor der Fassung von 2004 (nicht verglichen). Nur diese Frist: das Wahlrecht nach § 15 BPVG ist nicht geprüft. -/
def monatsfristErfuellt (dienststandBeginn ausschreibung : Datum) : Wertung :=
  if Datum.lt ausschreibung fassungSeit2004 then .offen
  else if Datum.le (dienststandBeginn.plusMonate 1) ausschreibung then .ja else .nein

/-- Die Grenze der Monatsfrist: einen Monat nach dem 1. März 2026 ist der 1. April 2026 (ja); am Tag davor noch nicht (nein). -/
theorem sbg_monatsfrist_grenze :
    monatsfristErfuellt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧ monatsfristErfuellt ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide

/-- Die Klemmregel der Lesart: ein Dienstbeginn am 31. Jänner 2026 endet die Monatsfrist am 28. Februar (nicht am 31. Februar). Am 27. Februar ist
    die Frist noch nicht erfüllt, am 28. Februar schon. -/
theorem monatsfrist_klemme :
    monatsfristErfuellt ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ = .nein ∧ monatsfristErfuellt ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = .ja := by
  decide

/-- Vor 2004 ist nichts entschieden (`offen`), nicht `nein`. -/
theorem monatsfrist_vor_2004 : monatsfristErfuellt ⟨2003, 1, 1⟩ ⟨2004, 1, 1⟩ = .offen := by
  decide

/-! ## § 11 Abs 3: Verweigerung der Zulassung nur bei einem Grund -/

/-- Darf der Dienststellenwahlausschuss die Zulassung eines Wahlvorschlages verweigern? § 11 Abs 3 sagt „nur dann … wenn“: Einer der drei Gründe
    (zu spät eingereicht; zu wenige Unterschriften; kein wählbarer Wahlwerber) ist eine notwendige Bedingung der Verweigerung. Die Gründe sind Tatfragen und
    werden als Wertungen eingegeben (keine Voreinstellung). `ja`: ein Grund liegt vor, die Verweigerung ist zulässig, nicht geboten. `nein`: kein Grund,
    keine Verweigerung. `offen`: ohne ein `ja` ist mindestens ein Grund unbekannt. -/
def verweigerungZulaessig (fristVersaeumt unterschriftenFehlen keinWaehlbarer : Wertung) : Wertung :=
  Wertung.oder fristVersaeumt (Wertung.oder unterschriftenFehlen keinWaehlbarer)

/-- Ohne jeden Grund darf nicht verweigert werden. -/
theorem verweigerung_ohne_grund : verweigerungZulaessig .nein .nein .nein = .nein := by
  decide

/-- Ein einziger Grund genügt, um die Verweigerung zuzulassen (nicht, um sie zu gebieten). -/
theorem verweigerung_ein_grund : verweigerungZulaessig .nein .ja .nein = .ja := by
  decide

/-- Ein `ja` gibt es nur mit einem Grund, der `ja` ist: die Verweigerung wird nie ohne Tatbestand bejaht. -/
theorem verweigerung_ja_braucht_grund (a b c : Wertung) (h : verweigerungZulaessig a b c = .ja) :
    a = .ja ∨ b = .ja ∨ c = .ja := by
  cases a <;> cases b <;> cases c <;> simp_all [verweigerungZulaessig, Wertung.oder]

/-! ## § 25: Wahlzahl und Mandate -/

/-- Zahl der Quotienten `v / k` mit `k = 1 … n` über alle Stimmenzahlen `stimmen`, die `≥ p/q` (`streng = false`) bzw. `> p/q` (`streng = true`)
    sind. Die Bedingung `v / k ≥ p / q` ist in ganzen Zahlen `p * k ≤ v * q`. -/
def anzahlQuotienten (stimmen : List Nat) (n p q : Nat) (streng : Bool) : Nat :=
  stimmen.foldl (fun acc v =>
    acc + ((List.range n).filter (fun j =>
      if streng then decide (p * (j + 1) < v * q) else decide (p * (j + 1) ≤ v * q))).length) 0

/-- `p/q` ist die Wahlzahl für `n` Mandate (§ 25 Abs 1 lit a): Es gibt mindestens `n` Quotienten `≥ p/q`, aber weniger als `n` `> p/q`; also ist sie
    die `n`-größte der angeschriebenen Zahlen (mit ihrer Vielfachheit). `p` und `q` sind positiv. -/
def istWahlzahl (stimmen : List Nat) (n p q : Nat) : Bool :=
  decide (0 < p) && decide (0 < q) && decide (n ≤ anzahlQuotienten stimmen n p q false) &&
    decide (anzahlQuotienten stimmen n p q true < n)

/-- Die Mandate einer Wählergruppe mit `v` Stimmen bei der Wahlzahl `p/q` (§ 25 Abs 1 lit b): so oft wie die Wahlzahl in `v` enthalten ist, also
    `⌊v / (p/q)⌋ = ⌊v * q / p⌋`. -/
def mandate (v p q : Nat) : Nat := v * q / p

/-- Beispiel: drei Sitze, Stimmen 600, 300 und 100. Die drittgrößte angeschriebene Zahl ist 300 (600, 300, 300, 200, 150, …): Wahlzahl 300.
    Mandate 2, 1 und 0, zusammen 3. -/
theorem wahlzahl_beispiel :
    istWahlzahl [600, 300, 100] 3 300 1 = true ∧ mandate 600 300 1 = 2 ∧ mandate 300 300 1 = 1 ∧ mandate 100 300 1 = 0 := by
  decide

/-- Gleichstand an der Wahlzahl: Stimmen 400, 200 und 200 für drei Sitze. Wahlzahl 200 (400, 200, 200, 200, …). Die Mandate 2, 1 und 1 ergeben
    zusammen 4 statt 3 Sitzen: Dann entscheidet das Los (§ 25 Abs 1 lit c), das hier nicht modelliert ist. -/
theorem gleichstand_beispiel :
    istWahlzahl [400, 200, 200] 3 200 1 = true ∧
      mandate 400 200 1 + mandate 200 200 1 + mandate 200 200 1 = 4 := by
  decide

/-- Eine höhere Stimmenzahl bekommt nie weniger Mandate (bei gleicher Wahlzahl). -/
theorem mandate_mono (v w p q : Nat) (h : v ≤ w) : mandate v p q ≤ mandate w p q :=
  Nat.div_le_div_right (Nat.mul_le_mul_right q h)

/-! ## § 45 Abs 3 und 4: Fristende -/

/-- Das Ende einer nach Tagen bestimmten Frist nach § 45 Abs 4: fällt der rechnerische letzte Tag auf Sonntag, Feiertag, Samstag oder Karfreitag,
    endet die Frist am nächsten Tag, der kein solcher ist. Gerechnet wie `Regel.art5` mit dem Karfreitag als freiem Tag (Äquivalenz im Kopf). `none` für
    Daten aus einem Jahr unter 2000 (die Tageszahl `Datum.toTag` zählt erst von dort). -/
def fristende (rechnerisch : Datum) : Option Datum :=
  if rechnerisch.jahr < 2000 then none
  else some (Datum.ofTag (Regel.verschiebe Regel.art5 (argKalender .ja) true rechnerisch.toTag))

set_option maxRecDepth 100000 in
/-- Karfreitag 2027 (26. März) und Ostermontag (29. März): das Ende wandert bis Dienstag, 30. März 2027. -/
theorem fristende_karfreitag_2027 : fristende ⟨2027, 3, 26⟩ = some ⟨2027, 3, 30⟩ := by
  decide

set_option maxRecDepth 100000 in
/-- Ein gewöhnlicher Donnerstag bleibt das Ende; ein Samstag (6. März 2027) wandert auf den Montag, 8. März 2027. -/
theorem sbg_fristende_beispiele :
    fristende ⟨2027, 3, 25⟩ = some ⟨2027, 3, 25⟩ ∧ fristende ⟨2027, 3, 6⟩ = some ⟨2027, 3, 8⟩ := by
  decide

end AustrianLawLean.SbgLehrerPVWO.Wahl
