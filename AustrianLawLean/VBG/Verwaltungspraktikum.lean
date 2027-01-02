import AustrianLawLean.VBG.Entlohnung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungspraktikum beim Bund: Dauer, Ausbildungsbeitrag, Freistellung, Beendigung (§§ 36a bis 36e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 36a (`NOR40265666`), § 36b (`NOR40249708`), § 36c (`NOR40047681`), § 36d (`NOR40047682`), § 36e (`NOR40134030`), § 84b (`NOR40249749`).
Personenkreis: Verwaltungspraktikantinnen und -praktikanten des Bundes (kein Dienstverhältnis). Nicht Vertragsbedienstete, nicht Praktika bei
Ländern und Gemeinden. Für Praktika, die vor dem 1. Jänner 2023 begonnen haben, gelten nach § 84b VBG § 36a Abs 1 und 2 und § 36b Abs 1 in der
Fassung bis 31. Dezember 2022 weiter (nicht modelliert; solche Praktika sind nach der heutigen Höchstdauer von zwölf Monaten längst beendet).

Zitate:
* **§ 36a Abs 1 Schlussteil VBG:** „Durch das Eingehen dieses Ausbildungsverhältnisses wird kein Dienstverhältnis begründet.“
* **§ 36a Abs 2 Sätze 3 und 4 VBG:** „Ein Kurzpraktikum endet spätestens nach einer durchgehenden Zeitspanne von höchstens drei Monaten und kann nach einer Wartefrist von mindestens neun Monaten erneut begründet werden. Eine Vorbereitungsausbildung endet hingegen nach einer Gesamtdauer von höchstens zwölf Monaten, wobei früher zurückgelegte Zeiten einer Vorbereitungsausbildung auf die Gesamtdauer anzurechnen sind.“
* **§ 36b Abs 1 Sätze 1 und 2 VBG:** „Der Verwaltungspraktikantin oder dem Verwaltungspraktikanten gebührt für die Dauer der ordnungsgemäßen Teilnahme am Verwaltungspraktikum ein monatlicher Ausbildungsbeitrag. Dieser beträgt für ein Kurzpraktikum 50% und für eine Vorbereitungsausbildung 100% des Monatsentgelts einer Vertragsbediensteten oder eines Vertragsbediensteten in der Entlohnungsstufe 1 gemäß § 71 Abs. 1.“
* **§ 36b Abs 4 VBG:** „Hinsichtlich der Ansprüche bei Verhinderung an der Teilnahme durch Unfall oder Krankheit ist § 24 Abs. 1 mit der Maßgabe anzuwenden, dass ein Anspruch auf den Ausbildungsbeitrag nach Abs. 1 bis zur Dauer von höchstens 28 Kalendertagen besteht.“
* **§ 36b Abs 6 Sätze 1, 3, 4, 5 und 6 VBG:** „Die Verwaltungspraktikantin oder der Verwaltungspraktikant hat für ein Verwaltungspraktikum in der Dauer von zwölf Monaten Anspruch auf Freistellung im Ausmaß von 200 Stunden.“ „Wird das Verwaltungspraktikum für einen kürzeren Zeitraum eingegangen, reduziert sich das Ausmaß entsprechend dem Verhältnis der vereinbarten Dauer zur Höchstdauer des Verwaltungspraktikums von zwölf Monaten.“ „In den ersten sechs Monaten des Verwaltungspraktikums beträgt das Freistellungsausmaß für jeden begonnenen Monat des Verwaltungspraktikums ein Zwölftel des für ein Verwaltungspraktikum von zwölf Monaten gemäß dem ersten und zweiten Satz vorgesehenen Ausmaßes. Hat das Verwaltungspraktikum sechs Monate gedauert, gebührt die volle nach dem ersten bis dritten Satz zustehende Freistellung. Ergeben sich bei der Ermittlung des Freistellungsanspruchs Teile von Stunden, sind sie auf ganze Stunden aufzurunden.“
* **§ 36b Abs 6a Satz 1 VBG:** „In den ersten sechs Monaten des Verwaltungspraktikums darf der Verbrauch des Freistellungsanspruches ein Zwölftel von 200 Stunden für jeden begonnenen Monat nicht übersteigen.“
* **§ 36c Abs 2 Satz 2 VBG:** „Die Erklärung ist spätestens zehn Arbeitstage vor der beabsichtigten Beendigung des Verwaltungspraktikums bekannt zu geben.“
* **§ 36e VBG:** „Die Begründung eines unentgeltlichen Ausbildungs- oder Beschäftigungsverhältnisses zum Bund ist unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VBG §36a"`, `§36b`, `§36c`, `§36d`, `§36e` mit `--gericht Justiz`: jeweils 0 Treffer unter der Norm. Keine
Volltextsuche; VwGH und VfGH nicht abgefragt.

## Spannungen

* **Wortlaut:** § 36b Abs 6a Satz 1 bemisst die Verbrauchsgrenze mit „200 Stunden“, auch wenn das Wochenstundenausmaß nach Abs 6 Satz 2
  herabgesetzt ist. Das Modell begrenzt den Verbrauch zusätzlich auf den herabgesetzten Anspruch.
* **Wortlaut:** Abs 6 Satz 6 rundet den Anspruch auf ganze Stunden auf, Abs 6a Satz 1 nennt ein Zwölftel von 200 Stunden ohne Rundung. Das Modell
  rundet die Grenze nicht auf: im ersten Monat sind 17 Stunden Anspruch, aber nur 16 ganze Stunden verbrauchbar. Gegenlesart: Die Rundung gilt auch für
  die Verbrauchsgrenze (17 Stunden).

## Befunde

* Ein Kurzpraktikum dauert höchstens drei Monate, eine Vorbereitungsausbildung mit früheren Zeiten höchstens zwölf (`vbg_praktikum_gesamtdauer`).
* Wer krank ist, erhält den Ausbildungsbeitrag höchstens 28 Kalendertage (`vbg_praktikum_krankheit_28_tage`).
* Wer nach dem Praktikum in ein Dienstverhältnis zum Bund übernommen wird, erhält keine Ersatzleistung (`vbg_praktikum_keine_ersatzleistung_bei_uebernahme`).

## Annahmen

* Die neunmonatige Wartefrist beginnt am Tag nach dem Ende und ist mit dem Tag mit derselben Zahl neun Monate später abgelaufen; frühester neuer
  Beginn ist der Tag danach.
* Ein herabgesetztes Wochenstundenausmaß reduziert die Freistellung im Verhältnis zu 40 Stunden.
* Zeitraum und Dauer werden in ganzen Monaten gezählt.

## Mutation

`tools/mutiere.py` (2. Jänner 2027): 314 Mutanten, 303 gültig, 299 getötet; 11 ungültig. Die vier Überlebenden vertauschen Wochenstunden und
Dauer in `gesamtanspruch` (`anspruchNach` zweimal, `ersatzStunden`, `ersatzleistung`): Beide gehen nur als Produkt ein, der Mutant rechnet
dasselbe. Jeder Satz hat einen brechenden Mutanten; `gruppe` hat keinen gültigen Mutanten und ist durch ein Beispiel festgelegt.

## Nicht modelliert

Die Kinderzuschüsse und Vergütungen in der Bemessungsbasis (Eingabe), die Reisegebühren, die Kranken-, Unfall-, Pensions- und
Arbeitslosenversicherung nach ASVG und AlVG, das Mutterschutzgesetz selbst.

@nicht-modelliert p84b/t1: Für vor dem 1. Jänner 2023 begonnene Praktika gelten die alten §§ 36a Abs 1 und 2 und 36b Abs 1 weiter (Bemessung nach dem Monatsentgelt des § 71 Abs 1 statt der Ausbildungsphase); ein solches Praktikum ist nach zwölf Monaten (Kurzpraktikum drei) beendet, die alte Höchstdauer und offene Ansprüche sind nicht geprüft.
@nicht-modelliert p36a/abs1/satz1, p36a/abs1/z1: Zweck des Praktikums ohne eigene Rechtsfolge; die Art ist Eingabe.
@nicht-modelliert p36a/abs2/satz1, p36a/abs2/satz2: Inhalte der Ausbildung und Zuweisung zur Grundausbildung ohne eigene Rechtsfolge für Anspruch und Dauer.
@nicht-modelliert p36a/abs3/satz2, p36a/abs3/satz3: Die Maßgaben (Ausbildungsbeitrag statt Monatsentgelt, Wochenstunden) treffen die §§ 5c, 18, 20 und 21, die hier nicht neu gerechnet werden.
@nicht-modelliert p36b/abs3: Den Kalendertagsteiler nennt das Gesetz nicht (Monatstage oder Dreißigstel); der Teilmonatsbetrag bleibt offen.
@nicht-modelliert p36b/abs4a/satz2, p36b/abs5: Der Zeitraum des Zuschusses ist in `fahrtkostenzuschussMoeglich` abgebildet; Reisegebührenvorschrift ist ein eigenes Regelwerk.
@nicht-modelliert p36b/abs6/satz7: Verweis auf § 27a Abs 5 (tageweiser Verbrauch, Anrechnung nach Dienstplan); der Urlaub nach § 27a ist nicht Teil dieses Pakets.
@nicht-modelliert p36b/abs6a/satz2, p36b/abs9/satz2: Verweise auf §§ 27e, 27g bis 28 und 28b Abs 4 (Urlaubsrecht, Rückforderung), die nicht Teil dieses Pakets sind.
@nicht-modelliert p36b/abs11: Die Freistellung bis zu drei Arbeitstagen aus wichtigen Gründen ist Ermessen.
@nicht-modelliert p36d/abs1/satz1, p36d/abs1/satz2, p36d/abs2: Versicherungspflicht und Mutterschutz richten sich nach ASVG, AlVG und MSchG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36a bis 36e VBG (Verwaltungspraktikum: Vorbildung, Dauer, Ausbildungsbeitrag, Freistellung, Ende) | `vbg_praktikum_gesamtdauer`, `vbg_praktikum_krankheit_28_tage`, `vbg_praktikum_beitrag_2026`, `vbg_praktikum_freistellung`

namespace AustrianLawLean.VBG.Verwaltungspraktikum

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Art, Vorbildung, Dauer (§ 36a) -/

/-- § 36a Abs 1: Kurzpraktikum oder Vorbereitungsausbildung (mindestens sechs Monate); kein Dienstverhältnis.
    @key p36a/abs1/z2 @key p36a/abs1/s1 -/
inductive Art where
  | kurz
  | vorbereitung
  deriving DecidableEq, Repr

/-- § 36a Abs 1a Z 1 bis 4: Die Vorbildung. -/
inductive Vorbildung where
  | studium
  | hoehereSchule
  | mittlereSchuleOderLehre
  | schulpflicht
  deriving DecidableEq, Repr

/-- § 36b Abs 1 Z 1 bis 4: Die Entlohnungsgruppe des Ausbildungsbeitrags nach der Vorbildung (bei entsprechender Verwendung).
    @key p36a/abs1a/satz1 @key p36a/abs1a/z1 @key p36a/abs1a/z2 @key p36a/abs1a/z3 @key p36a/abs1a/z4 @key p36b/abs1/satz3 @key p36b/abs1/z1 @key p36b/abs1/z2 @key p36b/abs1/z3 @key p36b/abs1/z4 -/
def gruppe : Vorbildung → VBG.Entlohnung.Entlohnungsgruppe
  | .studium => .v1
  | .hoehereSchule => .v2
  | .mittlereSchuleOderLehre => .v3
  | .schulpflicht => .v4

example : gruppe .studium = .v1 ∧ gruppe .hoehereSchule = .v2 ∧ gruppe .mittlereSchuleOderLehre = .v3 ∧ gruppe .schulpflicht = .v4 := by decide

/-- § 36a Abs 2 Satz 3 und 4: Ist die Dauer zulässig? Kurzpraktikum höchstens drei Monate durchgehend, Vorbereitungsausbildung mindestens sechs und
    mit früheren Zeiten höchstens zwölf Monate.
    @key p36a/abs2/satz3 @key p36a/abs2/satz4 -/
def dauerZulaessig (a : Art) (monate frueherVorbereitungMonate : Nat) : Bool :=
  match a with
  | .kurz => decide (monate ≤ 3)
  | .vorbereitung => decide (6 ≤ monate) && decide (monate + frueherVorbereitungMonate ≤ 12)

/-- Befund: Die Höchstdauern. Ein Kurzpraktikum endet nach drei Monaten, die Vorbereitung zählt frühere Zeiten mit. -/
theorem vbg_praktikum_gesamtdauer :
    dauerZulaessig .kurz 3 0 = true ∧ dauerZulaessig .kurz 4 0 = false ∧ dauerZulaessig .vorbereitung 12 0 = true ∧
    dauerZulaessig .vorbereitung 13 0 = false ∧ dauerZulaessig .vorbereitung 6 6 = true ∧ dauerZulaessig .vorbereitung 6 7 = false ∧
    dauerZulaessig .vorbereitung 5 0 = false := by decide

/-- § 36a Abs 2 Satz 3: Ein neues Kurzpraktikum nach Ablauf der Wartefrist von neun Monaten nach dem letzten Tag `ende`. -/
def neuesKurzpraktikumZulaessig (ende neuerBeginn : Datum) : Bool := lt (plusMonate ende 9) neuerBeginn

example : neuesKurzpraktikumZulaessig ⟨2027, 3, 31⟩ ⟨2028, 1, 1⟩ = true ∧ neuesKurzpraktikumZulaessig ⟨2027, 3, 31⟩ ⟨2027, 12, 31⟩ = false := by
  decide

/-- § 36a Abs 4: Herabgesetztes Wochenstundenausmaß: mindestens 20 Stunden, Ausmaß und Lage zu Beginn vereinbart; die Höchstdauer verlängert sich
    dadurch nicht (`dauerZulaessig` hat keinen Parameter dafür).
    @key p36a/abs4/satz1 @key p36a/abs4/satz2 @key p36a/abs4/satz3 -/
def herabsetzungZulaessig (wochenstunden : Nat) (zuBeginnVereinbart : Bool) : Bool := decide (20 ≤ wochenstunden) && zuBeginnVereinbart

example : herabsetzungZulaessig 20 true = true ∧ herabsetzungZulaessig 19 true = false ∧ herabsetzungZulaessig 20 false = false := by decide

/-! ## Anwendung des Abschnitts I (§ 36a Abs 3) -/

/-- § 36a Abs 3 Satz 1: Paragraphen des Abschnitts I, die auf Verwaltungspraktikanten **zur Gänze** nicht anzuwenden sind. `buchstabe` ist 0 ohne
    Buchstaben, 1 für „a“, 2 für „b“ und so fort. Teilweise ausgenommene Paragraphen (§§ 4, 20, 21, 24, 27a, 27e, 28b) erfasst die Funktion
    nicht (`false` heißt nur: nicht zur Gänze ausgeschlossen).
    @key p36a/abs3/satz1 -/
def ganzAusgeschlossen (nummer buchstabe : Nat) : Bool :=
  (nummer == 6 && buchstabe ≤ 2) || (nummer == 7 && buchstabe == 1) || (nummer == 8 && buchstabe == 1) ||
  (decide (9 ≤ nummer) && decide (nummer ≤ 15)) || nummer == 17 || nummer == 19 || (nummer == 20 && decide (1 ≤ buchstabe) && decide (buchstabe ≤ 3)) ||
  nummer == 22 || (nummer == 23 && buchstabe == 0) || (nummer == 24 && buchstabe == 1) || (decide (25 ≤ nummer) && decide (nummer ≤ 26)) ||
  (nummer == 27 && buchstabe == 0) || (nummer == 27 && (buchstabe == 2 || buchstabe == 3 || buchstabe == 6)) ||
  (nummer == 29 && decide (buchstabe ≤ 11)) || (nummer == 29 && (buchstabe == 15 || buchstabe == 16)) || nummer == 30 && buchstabe == 0 ||
  nummer == 32 || nummer == 33 || nummer == 36 && buchstabe == 0

/-- Befund: Die Bestimmungen über die Kündigung (§§ 30, 32, 33, 33a) gelten für Praktikanten nicht, das Zeugnis (§ 31) und die Entlassung (§ 34) schon. -/
theorem vbg_praktikum_kein_kuendigungsrecht :
    ganzAusgeschlossen 30 0 = true ∧ ganzAusgeschlossen 32 0 = true ∧ ganzAusgeschlossen 33 0 = true ∧ ganzAusgeschlossen 33 1 = true ∧
    ganzAusgeschlossen 31 0 = false ∧ ganzAusgeschlossen 34 0 = false := by decide

example : ganzAusgeschlossen 6 0 = true ∧ ganzAusgeschlossen 6 2 = true ∧ ganzAusgeschlossen 6 3 = false ∧ ganzAusgeschlossen 8 1 = true ∧
    ganzAusgeschlossen 15 1 = true ∧ ganzAusgeschlossen 16 0 = false ∧ ganzAusgeschlossen 29 11 = true ∧ ganzAusgeschlossen 29 12 = false ∧
    ganzAusgeschlossen 29 15 = true ∧ ganzAusgeschlossen 29 16 = true ∧ ganzAusgeschlossen 20 0 = false ∧ ganzAusgeschlossen 20 1 = true ∧
    ganzAusgeschlossen 27 6 = true ∧ ganzAusgeschlossen 27 1 = false ∧ ganzAusgeschlossen 36 1 = false := by decide

/-- Die Grenzen der Liste, je Paragraph und Buchstabe. -/
example : [(6, 0), (6, 2), (7, 1), (8, 1), (9, 0), (15, 0), (17, 0), (19, 0), (20, 1), (20, 3), (22, 0), (23, 0), (24, 1), (25, 0), (26, 0),
      (27, 0), (27, 2), (27, 3), (27, 6), (29, 0), (29, 11), (29, 15), (29, 16), (30, 0), (32, 0), (33, 0), (36, 0)].all
      (fun p => ganzAusgeschlossen p.1 p.2) = true ∧
    [(6, 3), (7, 0), (7, 2), (8, 0), (8, 2), (16, 0), (18, 0), (20, 0), (20, 4), (21, 0), (23, 1), (24, 0), (24, 2), (27, 1), (27, 4), (27, 5),
      (27, 7), (28, 0), (29, 12), (29, 14), (29, 17), (30, 1), (31, 0), (35, 0), (36, 1), (37, 0)].all
      (fun p => !ganzAusgeschlossen p.1 p.2) = true := by decide

/-! ## Ausbildungsbeitrag und Sonderzahlung (§ 36b Abs 1 bis 4a) -/

/-- § 36b Abs 1: Der monatliche Ausbildungsbeitrag in Cent (bei ordnungsgemäßer Teilnahme): 50 % (Kurzpraktikum) oder 100 % (Vorbereitung) des
    Monatsentgelts in Entlohnungsstufe 1 (`VBG.Entlohnung.monatsentgelt`); `none` ohne ordnungsgemäße Teilnahme.
    @key p36b/abs1/satz1 @key p36b/abs1/satz2 -/
def ausbildungsbeitrag (a : Art) (v : Vorbildung) (ordnungsgemaessTeilgenommen : Bool) : Option Nat :=
  if !ordnungsgemaessTeilgenommen then none
  else (VBG.Entlohnung.monatsentgelt (gruppe v) 1).map (fun e => match a with | .kurz => e / 2 | .vorbereitung => e)

/-- Befund: Beträge ab Juli 2026: Vorbereitung mit Studium 3 635,20 Euro, Kurzpraktikum mit Matura 1 422,90 Euro im Monat. -/
theorem vbg_praktikum_beitrag_2026 :
    ausbildungsbeitrag .vorbereitung .studium true = some 363520 ∧ ausbildungsbeitrag .kurz .hoehereSchule true = some 142290 := by decide

example : ausbildungsbeitrag .vorbereitung .schulpflicht true = some 241930 ∧
    ausbildungsbeitrag .kurz .mittlereSchuleOderLehre true = some 128030 ∧ ausbildungsbeitrag .kurz .studium false = none := by decide

/-- § 36b Abs 2: Die Sonderzahlung je Kalendervierteljahr als Bruch in Cent (Zähler, Nenner): die Hälfte des Beitrags des Auszahlungsmonats, beim
    Beenden des Monats des Ausscheidens; bei nicht ununterbrochen vollem Bezug der entsprechende Teil (`teil` von `ganz`).
    @key p36b/abs2/satz1 @key p36b/abs2/satz2 @key p36b/abs2/satz3 -/
def sonderzahlung (beitragAuszahlungsmonat beitragAusscheidensmonat : Nat) (ausgeschieden vollUndUnunterbrochen : Bool) (teil ganz : Nat) :
    Nat × Nat :=
  let b := if ausgeschieden then beitragAusscheidensmonat else beitragAuszahlungsmonat
  if vollUndUnunterbrochen then (b, 2) else (b * teil, 2 * ganz)

example : sonderzahlung 363520 300000 false true 1 1 = (363520, 2) ∧ sonderzahlung 363520 300000 true true 1 1 = (300000, 2) ∧
    sonderzahlung 363520 300000 false false 2 3 = (727040, 6) ∧ sonderzahlung 363520 300000 true false 1 3 = (300000, 6) := by decide

/-- § 36b Abs 4: Gebührt der Beitrag am `n`-ten Tag (ab 1) einer Verhinderung durch Krankheit oder Unfall? Höchstens 28 Kalendertage, nur nach
    Antritt und ohne vorsätzliches oder grob fahrlässiges Herbeiführen (§ 24 Abs 1).
    @key p36b/abs4 -/
def beitragBeiKrankheit (nachAntritt : Bool) (vorsaetzlichOderGrobFahrlaessig : Wertung) (tag : Nat) : Wertung :=
  if !nachAntritt || !decide (tag ≤ 28) then .nein else .nicht vorsaetzlichOderGrobFahrlaessig

/-- Befund: Der Beitrag bei Krankheit endet nach dem 28. Kalendertag. -/
theorem vbg_praktikum_krankheit_28_tage : beitragBeiKrankheit true .nein 28 = .ja ∧ beitragBeiKrankheit true .nein 29 = .nein := by decide

example : beitragBeiKrankheit false .nein 1 = .nein ∧ beitragBeiKrankheit true .ja 1 = .nein ∧ beitragBeiKrankheit true .offen 1 = .offen := by decide

/-- § 36b Abs 4a: Ein Fahrtkostenzuschuss nach § 20b GehG ist nur für Zeiträume möglich, für die ein Ausbildungsbeitrag gebührt; ob die
    Voraussetzungen des § 20b GehG vorliegen, ist Eingabe.
    @key p36b/abs4a/satz1 -/
def fahrtkostenzuschussMoeglich (beitragGebuehrt : Bool) (voraussetzungenGehG20b : Wertung) : Wertung :=
  .und (.ofBool beitragGebuehrt) voraussetzungenGehG20b

example : fahrtkostenzuschussMoeglich true .ja = .ja ∧ fahrtkostenzuschussMoeglich false .ja = .nein ∧
    fahrtkostenzuschussMoeglich true .offen = .offen := by decide

/-! ## Freistellung (§ 36b Abs 6, 6a) -/

/-- Aufgerundeter Quotient. -/
def aufrunden (z n : Nat) : Nat := (z + n - 1) / n

example : aufrunden 480 480 = 1 ∧ aufrunden 481 480 = 2 := by decide

/-- § 36b Abs 6 Sätze 1 bis 3 und 6: Der Freistellungsanspruch in Stunden für ein Praktikum der vereinbarten Dauer in Monaten (höchstens zwölf) mit
    `wochenstunden` (40 ist das volle Ausmaß), auf ganze Stunden aufgerundet.
    @key p36b/abs6/satz1 @key p36b/abs6/satz2 @key p36b/abs6/satz3 @key p36b/abs6/satz6 -/
def gesamtanspruch (wochenstunden dauerMonate : Nat) : Nat := aufrunden (200 * wochenstunden * dauerMonate) (40 * 12)

/-- § 36b Abs 6 Sätze 4 und 5: Der Anspruch zu einem Zeitpunkt nach `begonneneMonate` begonnenen Monaten: in den ersten sechs Monaten je begonnenem Monat
    ein Zwölftel des Zwölfmonatsausmaßes (aber nie mehr als der Gesamtanspruch), nach sechs Monaten der volle Anspruch.
    @key p36b/abs6/satz4 @key p36b/abs6/satz5 -/
def anspruchNach (wochenstunden dauerMonate begonneneMonate : Nat) (sechsMonateGedauert : Bool) : Nat :=
  if sechsMonateGedauert then gesamtanspruch wochenstunden dauerMonate
  else min (gesamtanspruch wochenstunden dauerMonate) (aufrunden (200 * wochenstunden * begonneneMonate) (40 * 12))

/-- Befund: Für zwölf Monate 200 Stunden, für sechs 100, bei halbem Ausmaß die Hälfte; im ersten Monat 17. -/
theorem vbg_praktikum_freistellung :
    gesamtanspruch 40 12 = 200 ∧ gesamtanspruch 40 6 = 100 ∧ gesamtanspruch 20 12 = 100 ∧ anspruchNach 40 12 1 false = 17 ∧
    anspruchNach 40 12 6 false = 100 ∧ anspruchNach 40 12 6 true = 200 ∧ anspruchNach 40 3 6 false = 50 := by decide

example : anspruchNach 25 12 5 false = 53 := by decide

/-- § 36b Abs 6a Satz 1: Darf so viele Stunden verbraucht werden? In den ersten sechs Monaten höchstens ein Zwölftel von 200 Stunden je begonnenem
    Monat und höchstens der Anspruch; nach sechs Monaten bis zum Anspruch.
    @key p36b/abs6a/satz1 -/
def verbrauchZulaessig (wochenstunden dauerMonate begonneneMonate verbraucht : Nat) (sechsMonateGedauert : Bool) : Bool :=
  decide (verbraucht ≤ anspruchNach wochenstunden dauerMonate begonneneMonate sechsMonateGedauert) &&
  (sechsMonateGedauert || decide (12 * verbraucht ≤ 200 * begonneneMonate))

example : verbrauchZulaessig 40 12 2 33 false = true ∧ verbrauchZulaessig 40 12 2 34 false = false ∧ verbrauchZulaessig 40 12 7 200 true = true ∧
    verbrauchZulaessig 20 12 2 18 false = false ∧ verbrauchZulaessig 20 12 2 17 false = true ∧
    verbrauchZulaessig 40 12 3 50 false = true ∧ verbrauchZulaessig 40 12 4 67 false = false := by decide

/-! ## Ersatzleistung (§ 36b Abs 7 bis 10) -/

/-- § 36b Abs 7, 8a und 9: Die abzugeltenden Stunden bei Beendigung: der aliquote Anspruch abzüglich verbrauchter Freistellung; bei unberechtigtem
    vorzeitigen Austritt mit dem Vierfachen des Wochenstundenausmaßes statt der Zwölfmonatsfreistellung. Keine bei Übernahme in ein Dienstverhältnis zum
    Bund.
    @key p36b/abs7/satz1 @key p36b/abs7/satz2 @key p36b/abs8a @key p36b/abs9/satz1 -/
def ersatzStunden (wochenstunden dauerMonate verbraucht : Nat) (unberechtigterAustritt uebernahmeInBundesdienst : Bool) : Nat :=
  if uebernahmeInBundesdienst then 0
  else
    let jahr := if unberechtigterAustritt then 4 * wochenstunden else gesamtanspruch wochenstunden 12
    aufrunden (jahr * dauerMonate) 12 - verbraucht

/-- Befund: Bei Übernahme in ein Dienstverhältnis zum Bund gibt es keine Ersatzleistung. -/
theorem vbg_praktikum_keine_ersatzleistung_bei_uebernahme (w d v : Nat) (a : Bool) : ersatzStunden w d v a true = 0 := by
  simp [ersatzStunden]

example : ersatzStunden 40 6 20 false false = 80 ∧ ersatzStunden 40 6 20 true false = 60 ∧ ersatzStunden 40 12 250 false false = 0 ∧
    ersatzStunden 20 6 0 false false = 50 ∧ ersatzStunden 40 12 0 true false = 160 := by decide

/-- § 36b Abs 8: Die Ersatzleistung in Cent: der Anteil der Bemessungsbasis, der den abzugeltenden Stunden im Verhältnis zur Freistellung für zwölf Monate
    entspricht. `bemessungsbasis` sind die in Abs 8 genannten Bezüge für den Zeitraum der Zwölfmonatsfreistellung.
    Beim unberechtigten Austritt (Abs 8a) tritt in Basis und Verhältnis das Vierfache des Wochenstundenausmaßes an deren Stelle; das kürzt sich, der Betrag
    bleibt bei gleichem Stundensatz derselbe.
    @key p36b/abs8/satz1 @key p36b/abs8/satz2 @key p36b/abs8/z1 @key p36b/abs8/z3 @key p36b/abs8/z4 @key p36b/abs8/s1 -/
def ersatzleistung (bemessungsbasis wochenstunden stunden : Nat) : Nat := bemessungsbasis * stunden / gesamtanspruch wochenstunden 12

/-- § 36b Abs 8 Z 2: Die aliquoten Sonderzahlungen in der Bemessungsbasis: ein Sechstel des monatlichen Ausbildungsbeitrags.
    @key p36b/abs8/z2 -/
def basisMonat (beitrag kinderzuschuss verguetungen : Nat) : Nat := beitrag + beitrag / 6 + kinderzuschuss + verguetungen

example : ersatzleistung 500000 40 80 = 200000 ∧ ersatzleistung 500000 20 50 = 250000 ∧ basisMonat 363520 10000 5000 = 439106 := by decide

/-- Wem die Ersatzleistung gebührt. -/
inductive Empfaenger where
  | praktikant
  | erben
  | niemand
  deriving DecidableEq, Repr

/-- § 36b Abs 10: Endet das Praktikum durch Tod, gebührt die Ersatzleistung den Erbinnen und Erben; ohne abzugeltende Stunden niemandem.
    @key p36b/abs10 -/
def ersatzEmpfaenger (endeDurchTod : Bool) (stunden : Nat) : Empfaenger :=
  if stunden = 0 then .niemand else if endeDurchTod then .erben else .praktikant

example : ersatzEmpfaenger true 10 = .erben ∧ ersatzEmpfaenger false 10 = .praktikant ∧ ersatzEmpfaenger true 0 = .niemand := by decide

/-! ## Beendigung (§ 36c) -/

/-- § 36c Abs 1: Wie das Praktikum endet.
    @key p36c/abs1/satz1 @key p36c/abs1/z1 @key p36c/abs1/z2 @key p36c/abs1/z3 @key p36c/abs1/z4 -/
inductive Ende where
  | tod
  | einvernehmlich
  | vorzeitigeAufloesung
  | zeitablauf
  | erklaerungPraktikant
  | erklaerungLeiter
  | probezeit
  deriving DecidableEq, Repr

/-- § 36c Abs 1 Z 5 bis 7 und Abs 2: Beendet eine Erklärung das Praktikum? Praktikantin oder Praktikant: schriftlich, spätestens zehn Arbeitstage vorher.
    Leiter der Dienststelle: ebenso, aber nur aus Gründen des § 32 Abs 2 Z 1, 2, 3, 5 oder 6. In der Probezeit jederzeit durch beide. Für die
    übrigen Enden gibt es keine Erklärung: `none`.
    @key p36c/abs1/z5 @key p36c/abs1/z6 @key p36c/abs1/z7 @key p36c/abs2/satz1 @key p36c/abs2/satz2 -/
def erklaerungBeendet (e : Ende) (schriftlich : Bool) (arbeitstageVorher : Nat) (grundZiffer : Nat) : Option Bool :=
  match e with
  | .erklaerungPraktikant => some (schriftlich && decide (10 ≤ arbeitstageVorher))
  | .erklaerungLeiter =>
    some (schriftlich && decide (10 ≤ arbeitstageVorher) && (grundZiffer == 1 || grundZiffer == 2 || grundZiffer == 3 || grundZiffer == 5 || grundZiffer == 6))
  | .probezeit => some true
  | _ => none

example : erklaerungBeendet .erklaerungPraktikant true 10 0 = some true ∧ erklaerungBeendet .erklaerungPraktikant true 9 0 = some false ∧
    erklaerungBeendet .erklaerungPraktikant false 20 0 = some false ∧ erklaerungBeendet .erklaerungLeiter true 10 1 = some true ∧
    erklaerungBeendet .erklaerungLeiter true 9 1 = some false ∧
    erklaerungBeendet .erklaerungLeiter true 10 2 = some true ∧ erklaerungBeendet .erklaerungLeiter true 10 3 = some true ∧
    erklaerungBeendet .erklaerungLeiter true 10 5 = some true ∧ erklaerungBeendet .erklaerungLeiter true 10 6 = some true ∧
    erklaerungBeendet .erklaerungLeiter true 10 4 = some false ∧ erklaerungBeendet .erklaerungLeiter false 10 1 = some false ∧
    erklaerungBeendet .probezeit false 0 0 = some true ∧ erklaerungBeendet .zeitablauf true 10 1 = none := by decide

/-! ## Mutterschutz und unentgeltliche Verhältnisse (§§ 36d, 36e) -/

/-- § 36d Abs 3: Der Ausbildungsbeitrag in Cent für die Zeit des Beschäftigungsverbots nach § 3 Abs 1 bis 3 und § 5 Abs 1 MSchG: die Ergänzung der
    Barleistungen auf den vollen Beitrag, null, wenn sie ihn erreichen.
    @key p36d/abs3 -/
def mutterschutzErgaenzung (vollerBeitrag barleistung : Nat) : Nat := vollerBeitrag - barleistung

example : mutterschutzErgaenzung 363520 300000 = 63520 ∧ mutterschutzErgaenzung 363520 363520 = 0 ∧ mutterschutzErgaenzung 363520 400000 = 0 := by decide

/-- § 36e: Ein unentgeltliches Ausbildungs- oder Beschäftigungsverhältnis zum Bund ist unzulässig (`some false`); für ein entgeltliches sagt
    § 36e nichts (`none`).
    @key p36e/t1 -/
def verhaeltnisZulaessig (entgeltlich : Bool) : Option Bool := if entgeltlich then none else some false

example : verhaeltnisZulaessig false = some false ∧ verhaeltnisZulaessig true = none := by decide

end AustrianLawLean.VBG.Verwaltungspraktikum
