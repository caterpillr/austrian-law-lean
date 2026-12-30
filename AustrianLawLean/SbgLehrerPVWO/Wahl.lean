import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landeslehrer-Personalvertretungs-Wahlordnung: Wahlausschuss, Monatsfrist, Zulassung, Wahlzahl, Fristende

@nicht-modelliert 10000153/p8/abs2: Wählerverzeichnis: Verfahren.
@nicht-modelliert 10000153/p8/abs3: Wählerlisten bei Sprengelwahlkommissionen.
@nicht-modelliert 10000153/p11/abs1/satz2: Streichen von Wahlwerbern; Verfahren.
@nicht-modelliert 10000153/p11/abs4: Änderungsrecht der Wählergruppe; Frist nicht gerechnet.
@nicht-modelliert 10000153/p11/abs6: Rechtsmittel.
@nicht-modelliert 10000153/p25/abs1/satz1: Einleitung der Mandatsberechnung.
@nicht-modelliert 10000153/p25/abs1/satz2: Einleitung.
@nicht-modelliert 10000153/p25/abs1/litc: Losentscheid bei Gleichstand; nicht gerechnet.
@nicht-modelliert 10000153/p25/abs2: Niederschrift.
@nicht-modelliert 10000153/p45/abs1: Zählung der Tagesfristen; das rechnerische Ende ist Eingabe.
@nicht-modelliert 10000153/p45/abs3: Lauf der Frist über freie Tage.
@nicht-modelliert 10000153/p45/abs5: Postlauf.

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Salzburger Landeslehrer-Personalvertretungs-Wahlordnung (Gesetzesnummer 10000153), geltende Fassung am 30. Dezember 2026.
Abgerufen über den Zwischenspeicher des Projekts (Sammelabruf der Gruppe, 29. Dezember 2026). Dokumentnummern der modellierten Paragraphen:
§ 2 (`LSB40006277`, seit 26. 10. 2004), § 8 (`LSB40006280`, seit 26. 10. 2004), § 11 (`LSB12001818`, seit 12. 11. 1975), § 25 (`LSB12001832`, seit
12. 11. 1975), § 45 (`LSB12001852`, seit 23. 9. 1967).

## Geltungsbeginn

* **§ 2 und § 8** gelten in der Fassung ab 26. Oktober 2004. Die frühere Fassung (bis 25. Oktober 2004) ist nicht abgeglichen: Vor diesem Tag geben
  `wahlausschussGroesse` (`none`) und `monatsfristErfuellt` (`offen`) nichts aus.
  Das ist vorsichtig: § 8 Abs 1 dürfte seit 1975 unverändert sein (2004 wurde nach § 47 nur Abs 3 geändert), abgeglichen ist das nicht.
* **Die Änderungen ab 1. Jänner 2027** (LGBl. Nr. 110/2026) betreffen § 6 Abs 2, § 7 Abs 1, § 9 Abs 1 und § 33 Abs 2 und sind hier **nicht** modelliert.
  Diese Paragraphen fehlen in diesem Modul; die übrigen Paragraphen ändern sich dort nicht.
* **§ 25** gilt in der Fassung seit 12. November 1975 (§ 47 Abs 1 nennt die Novelle LGBl. 96/1975). Eine ältere Fassung ist im Index nicht gelistet und nicht
  geprüft. **§ 45** steht im Index seit 1967 unverändert.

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
* **§ 45 Abs 2:** „Nach Wochen bestimmte Fristen beginnen mit dem Tage, in den der Zeitpunkt oder die Ereignung fällt, […] und enden mit dem Ablaufe desjenigen Tages der
  nach der betreffenden Fristbestimmung in Betracht kommenden Woche, der durch seine Benennung dem Tage entspricht, an dem die Frist begonnen hat.“
* **§ 45 Abs 6:** „Arbeitstage im Sinne dieser Verordnung sind die Werktage ohne die Samstage und den Karfreitag.“
* **§ 45 Abs 3:** „Der Beginn und der Lauf einer Frist wird durch Sonn- und Feiertage, einen Samstag oder den Karfreitag nicht behindert.“
* **§ 45 Abs 4:** „Fällt das Ende einer Frist auf einen Sonn- oder Feiertag, auf einen Samstag oder Karfreitag, so endet die Frist am nächstfolgenden Arbeitstag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Monat (§ 8 Abs 1):** „einen Monat“ wird mit `Datum.plusMonate` gezählt. Hat der Zielmonat den Tag des Dienstbeginns nicht (31. Jänner, Februar),
  ist der letzte Tag des Zielmonats (28. Februar) `offen`: ob die Frist an diesem Tag schon erfüllt ist, sagt der Text nicht.
* **Lesart Wahlausschuss (§ 2):** Die Zahl der Landeslehrer ist eine Eingabe (Stichtag nicht im Text). Unter 20 Landeslehrern nennt der Text keine Zahl:
  das Ergebnis ist `none` (nicht geregelt), nie 0.
* **Lesart Wahlzahl (§ 25):** Die ‚Ermittlung der Wahlzahl als n-te größte der Quotienten `v/k`‘ ist die übliche Lesart des Textes
  („die drittgrößte … der angeschriebenen Zahlen“). Der Text verlangt Dezimalzahlen; wir rechnen exakt mit einem Bruch `p/q` (Stellenzahl ungeregelt: eine Lesart).
  Bei Gleichstand an der Wahlzahl zählen die Mandate über den Sitzen hinaus; das Los entscheidet nach dem Text, es ist nicht modelliert.
* **Gleichheit Fristende (§ 45 Abs 4):** Die Regel `art5` mit dem Karfreitag als freiem Tag rechnet dieselben Tage wie § 45 Abs 4 (Sonntag, Feiertag,
  Samstag, Karfreitag). Das ist an den Beispielen nachgerechnet, nicht allgemein bewiesen. Die Feiertage sind die des § 7 Abs 2 ARG (`argKalender`);
  ob Landesfeiertage hinzukommen, ist eine Lesart und nicht geprüft. § 45 Abs 3 (Beginn und Lauf) ist ohne Wirkung, weil nur das Ende gerechnet wird.

## Rechtsprechung

Suche im RIS nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh, Justiz; Stand 29. Dezember 2026): keine Entscheidung mit dieser Verordnung als Norm.
Einzelne Paragraphen wurden nicht einzeln abgefragt. Ohne Judikatur ist jede Lesart oben eine Lesart des Textes, keine gesicherte Auslegung.

## Befunde

* **Der Wahlausschuss hat immer eine ungerade Zahl von Mitgliedern** (3, 5 oder 7; `wahlausschuss_ungerade`). Unter 20 Landeslehrern ist die Größe nicht geregelt.
* **Die Monatsfrist des § 8 Abs 1 wird am Tag der Ausschreibung geprüft, nicht am Wahltag.** Wer am Tag der Ausschreibung schon einen Monat im Dienststand
  ist, erfüllt sie (`sbg_monatsfrist_grenze`). Ob er wahlberechtigt ist, entscheidet außerdem § 15 BPVG; das ist nicht geprüft.
* **§ 11 Abs 3 ist eine notwendige Bedingung für die Verweigerung.** `verweigerungNichtAusgeschlossen` sagt nur, dass diese Vorschrift nicht entgegensteht;
  ohne Grund ist die Verweigerung ausgeschlossen (`verweigerung_ohne_grund`). Die Mängelbehebung nach § 11 Abs 1 (drei Arbeitstage) ist eine weitere
  Bedingung und nicht geprüft.
* **Die Wahlzahl ist eine Bruchzahl. Bei Gleichstand können die Mandate die Sitzzahl überschreiten** (`gleichstand_beispiel`: 4 Mandate für 3 Sitze).
  Dann entscheidet das Los, das nicht modelliert ist.
* **Trifft das rechnerische Ende einer Frist den Karfreitag, verschiebt sich das Ende über Ostermontag bis zum nächsten Arbeitstag** (`fristende_karfreitag_2027`:
  26. März 2027 wird 30. März 2027).

## Nicht modelliert

* § 2, Schwelle unter 20 Landeslehrern: `none`, nicht geregelt (Befund oben). Stichtag vor 2004: `none` (Geltungsbeginn).
* Zurückgerechnete Fristen (§ 6 Abs 2, § 7 Abs 1, § 9 Abs 1, § 34): nicht gerechnet. Nur die des § 11 Abs 5 ist gerechnet (`zurueckziehungNichtAusgeschlossen`);
  ob sich ihr Ende an freien Tagen verschiebt, ist dort `offen`.
* § 3 (Sitzverteilung im Wahlausschuss nach Ermittlungszahl mit zwei Dezimalstellen und Restquotienten), § 3a (Sprengelkommission, drei Mitglieder),
  § 4 (erste Sitzung binnen zwei Arbeitstagen), § 5 bis § 7, § 9 (Einwendungen; Beschwerde binnen drei Arbeitstagen und sechs Wochen, Abs 3), § 10.
* § 6 (Fristen für Ausschreibung und Wahlkundmachung), § 7 und § 9 Abs 1 und § 33 Abs 2: Änderungen ab 1. Jänner 2027 (siehe Geltungsbeginn).
* § 11 Abs 1 Satz 2 (Streichen von Wahlwerbern) und Abs 4 (Änderung des Wahlvorschlages durch die Wählergruppe).
* § 12 (Briefwahl; Entscheidung binnen zwei Arbeitstagen, Abs 2), § 16 (Reserve von höchstens 50 v. H., Abs 3), § 16 bis § 24 (Stimmzettel, Stimmabgabe,
  Auszählung), § 26 Abs 2 (Inhalt der Erklärung; die Wochenfrist rechnet `wochenfristEnde`), § 29 (Anfechtung), § 32 (Zentralwahlausschuss, fünf Mitglieder), § 34 (Mitteilung acht Tage
  bis zur Wahl), § 36 bis § 44 (Zentralausschuss, Vertrauenspersonen, Farben der Stimmzettel), § 46 Abs 1 (Bestellung acht Wochen bis zur Wahl).
* § 25 Abs 1 lit c, das Los bei Gleichstand: nicht modelliert.
* § 45 Abs 1 (Beginn der Tagesfristen: das rechnerische Ende ist Eingabe von `fristende`), Abs 5 (Postlauf).
* § 15 BPVG (Wahlrecht selbst), § 16 und § 20 BPVG (Wahlausschuss, Einreichungsfrist, Unterschriftenzahl): fremdes Recht, als Eingabe gelassen.
-/

-- Modultabelle: §§ 2, 8 Abs 1, 11 Abs 3, 25, 45 Abs 4 Salzburger Landeslehrer-Personalvertretungs-Wahlordnung (Wahlausschuss, Monatsfrist, Zulassung, Wahlzahl, Fristende) | `wahlausschuss_grenzen`, `sbg_monatsfrist_grenze`, `verweigerung_ein_grund`, `wahlzahl_beispiel`, `sbg_fristende_beispiele`, `sbg_drei_arbeitstage`, `sbg_wochenfrist`, `sbg_zurueckziehung`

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
    20 Landeslehrer (der Text nennt dafür keine Zahl: nicht geregelt, nie 0) und `none` für einen Stichtag vor der Fassung von 2004.
    @key 10000153/p2 -/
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

/-- Jede geregelte Größe des Wahlausschusses ist ungerade. -/
theorem wahlausschuss_ungerade (stichtag : Datum) (n m : Nat) (h : wahlausschussGroesse stichtag n = some m) : m % 2 = 1 := by
  unfold wahlausschussGroesse at h
  split at h <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> cases h <;> omega

/-! ## § 8 Abs 1: Monatsfrist am Tag der Ausschreibung -/

/-- Erfüllt ein Landeslehrer die Monatsfrist des § 8 Abs 1 am Tag der Wahlausschreibung? `ja`, wenn er am Tag der Ausschreibung seit dem Beginn des
    Dienststandes mindestens einen Monat Landeslehrer ist (`Datum.plusMonate`); `nein`, wenn nicht. Hat der Zielmonat den Tag des Dienstbeginns nicht
    (Klemmung: 31. Jänner → 28. Februar), ist der Klemmtag selbst `offen` und der Tag danach `ja` (Lesart: die Frist endet am Klemmtag oder erst am Tag
    danach). `offen` auch für eine Ausschreibung vor der Fassung von 2004. Nur diese Frist: das Wahlrecht nach § 15 BPVG ist nicht geprüft.
    @key 10000153/p8/abs1 -/
def monatsfristErfuellt (dienststandBeginn ausschreibung : Datum) : Wertung :=
  let frueh := dienststandBeginn.plusMonate 1
  let spaet := if frueh.tag < dienststandBeginn.tag then frueh.folgetag else frueh
  if Datum.lt ausschreibung fassungSeit2004 then .offen
  else if Datum.le spaet ausschreibung then .ja
  else if Datum.le frueh ausschreibung then .offen
  else .nein

/-- Die Grenze der Monatsfrist: einen Monat nach dem 1. März 2026 ist der 1. April 2026 (ja); am Tag davor noch nicht (nein). -/
theorem sbg_monatsfrist_grenze :
    monatsfristErfuellt ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧ monatsfristErfuellt ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide

/-- Die Klemmung: ein Dienstbeginn am 31. Jänner 2026 hat am 28. Februar einen Monat nicht sicher vollendet (`offen`); am 27. Februar ist die Frist
    nicht erfüllt, am 1. März erfüllt. -/
theorem monatsfrist_klemme :
    monatsfristErfuellt ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ = .nein ∧ monatsfristErfuellt ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = .offen ∧
      monatsfristErfuellt ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = .ja := by
  decide

/-- Vor 2004 ist nichts entschieden (`offen`), nicht `nein`. -/
theorem monatsfrist_vor_2004 : monatsfristErfuellt ⟨2003, 1, 1⟩ ⟨2004, 1, 1⟩ = .offen := by
  decide

/-! ## § 11 Abs 3: Verweigerung der Zulassung nur bei einem Grund -/

/-- Steht § 11 Abs 3 einer Verweigerung der Zulassung eines Wahlvorschlages nicht entgegen? § 11 Abs 3 sagt „nur dann … wenn“: Einer der drei Gründe
    (zu spät eingereicht; zu wenige Unterschriften; kein wählbarer Wahlwerber) ist eine notwendige Bedingung der Verweigerung. Die Gründe sind Tatfragen und
    werden als Wertungen eingegeben (keine Voreinstellung). `ja`: ein Grund liegt vor, damit ist die Verweigerung nicht ausgeschlossen (nicht geboten; die
    Mängelbehebung nach § 11 Abs 1 ist nicht geprüft). `nein`: kein Grund, die Zulassung ist geboten. `offen`: ohne ein `ja` ist mindestens ein Grund unbekannt.
    @key 10000153/p11/abs3 -/
def verweigerungNichtAusgeschlossen (fristVersaeumt unterschriftenFehlen keinWaehlbarer : Wertung) : Wertung :=
  Wertung.oder fristVersaeumt (Wertung.oder unterschriftenFehlen keinWaehlbarer)

/-- Ohne jeden Grund ist die Verweigerung ausgeschlossen (Ausweis-Beispiel zur Definition). -/
theorem verweigerung_ohne_grund : verweigerungNichtAusgeschlossen .nein .nein .nein = .nein := by
  decide

/-- Ein einziger Grund genügt, damit die Verweigerung nicht ausgeschlossen ist (nicht, um sie zu gebieten; Ausweis-Beispiel). -/
theorem verweigerung_ein_grund : verweigerungNichtAusgeschlossen .nein .ja .nein = .ja := by
  decide

/-- Ein `ja` gibt es nur mit einem Grund, der `ja` ist: die Verweigerung wird nie ohne Tatbestand als zulässig bejaht. -/
theorem verweigerung_ja_braucht_grund (a b c : Wertung) (h : verweigerungNichtAusgeschlossen a b c = .ja) :
    a = .ja ∨ b = .ja ∨ c = .ja := by
  cases a <;> cases b <;> cases c <;> simp_all [verweigerungNichtAusgeschlossen, Wertung.oder]

/-! ## § 25: Wahlzahl und Mandate -/

/-- Zahl der Quotienten `v / k` mit `k = 1 … n` über alle Stimmenzahlen `stimmen`, die `≥ p/q` (`streng = false`) bzw. `> p/q` (`streng = true`)
    sind. Die Bedingung `v / k ≥ p / q` ist in ganzen Zahlen `p * k ≤ v * q`. -/
def anzahlQuotienten (stimmen : List Nat) (n p q : Nat) (streng : Bool) : Nat :=
  stimmen.foldl (fun acc v =>
    acc + ((List.range n).filter (fun j =>
      if streng then decide (p * (j + 1) < v * q) else decide (p * (j + 1) ≤ v * q))).length) 0

/-- `p/q` ist die Wahlzahl für `n` Mandate (§ 25 Abs 1 lit a): Es gibt mindestens `n` Quotienten `≥ p/q`, aber weniger als `n` `> p/q`; also ist sie
    die `n`-größte der angeschriebenen Zahlen (mit ihrer Vielfachheit). `p` und `q` sind positiv.
    @key 10000153/p25/abs1/lita -/
def istWahlzahl (stimmen : List Nat) (n p q : Nat) : Bool :=
  decide (0 < p) && decide (0 < q) && decide (n ≤ anzahlQuotienten stimmen n p q false) &&
    decide (anzahlQuotienten stimmen n p q true < n)

/-- Die Mandate einer Wählergruppe mit `v` Stimmen bei der Wahlzahl `p/q` (§ 25 Abs 1 lit b): so oft wie die Wahlzahl in `v` enthalten ist, also
    `⌊v / (p/q)⌋ = ⌊v * q / p⌋`.
    @key 10000153/p25/abs1/litb -/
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

/-- Das Ende einer Frist nach Tagen (§ 45 Abs 1) nach § 45 Abs 4: fällt der rechnerische letzte Tag auf Sonntag, Feiertag, Samstag oder Karfreitag,
    endet die Frist am nächsten Tag, der kein solcher ist. Gerechnet wie `Regel.art5` mit dem Karfreitag als freiem Tag (Gleichheit an den Beispielen,
    im Kopf). Fristen nach Wochen (§ 45 Abs 2) sind nicht gerechnet. Gemeint sind nur vorwärts laufende
    Fristen; zurückgerechnete (etwa bis zum zehnten Tag vor dem Wahltag, § 11 Abs 5) entscheidet diese Funktion nicht. `none` für Daten aus einem Jahr unter 2000: die Tageszahl ist dort nicht geprüft
    @key 10000153/p45/abs4 -/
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

/-! ## § 45 Abs 6 und § 11 Abs 1 und 2: drei Arbeitstage -/

/-- Ist der Tag `d` (Tageszahl) ein Arbeitstag nach § 45 Abs 6: kein Sonntag, Feiertag, Samstag oder Karfreitag (Feiertage wie bei `fristende`). -/
def arbeitstag (d : Nat) : Bool := Regel.verschiebe Regel.art5 (argKalender .ja) true d == d

/-- Der `n`-te Arbeitstag nach dem Tag `d`, gesucht in höchstens `grenze` Tagen. -/
def nterArbeitstag : Nat → Nat → Nat → Option Nat
  | 0, _, d => some d
  | _ + 1, 0, _ => none
  | n + 1, grenze + 1, d =>
    if arbeitstag (d + 1) then nterArbeitstag n grenze (d + 1) else nterArbeitstag (n + 1) grenze (d + 1)

/-- Das Ende der Frist „innerhalb von drei Arbeitstagen“ (§ 11 Abs 1: Mängel beheben; Abs 2: über die Zulassung entscheiden): der dritte Arbeitstag
    nach dem Ereignis (Aufforderung, Überreichung oder Ablauf der Behebungsfrist). Der Tag des Ereignisses zählt nicht (§ 45 Abs 1). `none` vor 2000.
    @key 10000153/p11/abs2, 10000153/p11/abs1/satz1, 10000153/p45/abs6 -/
def dreiArbeitstage (ereignis : Datum) : Option Datum :=
  if ereignis.jahr < 2000 then none
  else (nterArbeitstag 3 30 ereignis.toTag).map Datum.ofTag

set_option maxRecDepth 100000 in
/-- Über den Karfreitag 2027: auf Mittwoch, 24. März, folgen als Arbeitstage der 25., 30. und 31. März. -/
theorem sbg_drei_arbeitstage : dreiArbeitstage ⟨2027, 3, 24⟩ = some ⟨2027, 3, 31⟩ := by
  decide +kernel

/-! ## § 45 Abs 2: Fristen nach Wochen -/

/-- Das Ende einer Frist von `wochen` Wochen ab dem Tag des Ereignisses (§ 45 Abs 2): der gleich benannte Wochentag, an freien Tagen nach Abs 4
    verschoben. `none` vor 2000.
    @key 10000153/p45/abs2 -/
def wochenfristEnde (ereignis : Datum) (wochen : Nat) : Option Datum :=
  fristende (Datum.plusTage ereignis (7 * wochen))

set_option maxRecDepth 100000 in
/-- Eine Woche ab Freitag, 19. März 2027, endete am Karfreitag, 26. März, und läuft darum bis Dienstag, 30. März. -/
theorem sbg_wochenfrist : wochenfristEnde ⟨2027, 3, 19⟩ 1 = some ⟨2027, 3, 30⟩ := by
  decide +kernel

/-! ## § 11 Abs 5: Zurückziehung einer Unterschrift -/

/-- Der letzte Arbeitstag am oder vor dem Tag `d`, gesucht in höchstens `grenze` Tagen. -/
def arbeitstagBis : Nat → Nat → Nat
  | 0, d => d
  | grenze + 1, d => if arbeitstag d then d else arbeitstagBis grenze (d - 1)

/-- Steht § 11 Abs 5 der Zurückziehung einer Unterschrift nicht entgegen? Nötig sind beides: glaubhaft wesentlicher Irrtum, arglistige Täuschung oder
    Drohung, und die Zurückziehung spätestens am zehnten Tag vor dem ersten Wahltag. Ist dieser Tag kein Arbeitstag, ist offen, ob die Frist davor
    oder danach endet: dazwischen `offen`. `nein`: die Zurückziehung ist nicht zur Kenntnis zu nehmen.
    @key 10000153/p11/abs5 -/
def zurueckziehungNichtAusgeschlossen (glaubhaft : Wertung) (ersterWahltag erklaert : Datum) : Wertung :=
  if ersterWahltag.jahr < 2000 then .offen
  else
    let r := ersterWahltag.toTag - 10
    let frueh := arbeitstagBis 30 r
    let spaet := Regel.verschiebe Regel.art5 (argKalender .ja) true r
    Wertung.und glaubhaft
      (if erklaert.toTag ≤ frueh then .ja else if spaet < erklaert.toTag then .nein else .offen)

set_option maxRecDepth 100000 in
/-- Wahltag Mittwoch, 10. März 2027: der zehnte Tag davor ist Sonntag, 28. Februar. Bis Freitag, 26. Februar, rechtzeitig, ab 2. März zu spät. -/
theorem sbg_zurueckziehung :
    zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 10⟩ ⟨2027, 2, 26⟩ = .ja ∧
      zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 10⟩ ⟨2027, 3, 1⟩ = .offen ∧
      zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 10⟩ ⟨2027, 3, 2⟩ = .nein ∧
      zurueckziehungNichtAusgeschlossen .nein ⟨2027, 3, 10⟩ ⟨2027, 2, 1⟩ = .nein := by
  decide +kernel

set_option maxRecDepth 100000 in
example : wochenfristEnde ⟨2027, 6, 1⟩ 2 = some ⟨2027, 6, 15⟩ := by decide +kernel
set_option maxRecDepth 100000 in
example : dreiArbeitstage ⟨2027, 6, 1⟩ = some ⟨2027, 6, 4⟩ ∧ dreiArbeitstage ⟨2027, 6, 3⟩ = some ⟨2027, 6, 8⟩ ∧
    dreiArbeitstage ⟨2000, 6, 6⟩ = some ⟨2000, 6, 9⟩ ∧ dreiArbeitstage ⟨1999, 6, 1⟩ = none := by decide +kernel
set_option maxRecDepth 100000 in
/-- Wahltag 9. März 2027: der zehnte Tag davor ist Samstag, 27. Februar; Wahltag 12. März: Dienstag, 2. März. -/
example : zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 9⟩ ⟨2027, 2, 26⟩ = .ja ∧
    zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 12⟩ ⟨2027, 3, 2⟩ = .ja ∧
    zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 12⟩ ⟨2027, 3, 3⟩ = .nein ∧
    zurueckziehungNichtAusgeschlossen .ja ⟨1999, 3, 12⟩ ⟨1999, 2, 1⟩ = .offen ∧
    zurueckziehungNichtAusgeschlossen .ja ⟨2000, 3, 15⟩ ⟨2000, 3, 1⟩ = .ja := by decide +kernel

set_option maxRecDepth 100000 in
/-- Ab einem Freitag zählt das Wochenende nicht; Samstag, 27. Februar, ist nicht sicher rechtzeitig. -/
example : dreiArbeitstage ⟨2027, 6, 4⟩ = some ⟨2027, 6, 9⟩ ∧ dreiArbeitstage ⟨2027, 6, 2⟩ = some ⟨2027, 6, 7⟩ ∧ dreiArbeitstage ⟨2027, 1, 4⟩ = some ⟨2027, 1, 8⟩ ∧
    zurueckziehungNichtAusgeschlossen .ja ⟨2027, 3, 9⟩ ⟨2027, 2, 27⟩ = .offen := by decide +kernel

end AustrianLawLean.SbgLehrerPVWO.Wahl
