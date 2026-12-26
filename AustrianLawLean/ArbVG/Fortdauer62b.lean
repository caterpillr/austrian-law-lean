import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Wahlrecht
import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.Grundlagen.Wertung

/-!
# Betriebsrat nach Umbau, Stillstand und Ausscheiden: Zuständigkeit, Fortsetzung, Mitgliedschaft, Ersatzmitglieder (§§ 62b bis 65 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 62b (`NOR12097032`), § 62c (`NOR12112278`), § 63 (`NOR12097034`), § 64 (`NOR12097035`), § 65 (`NOR12097036`),
§ 169 (`NOR12112274`), § 170 (`NOR40222272`).

Übergang: § 170 Abs 1 betrifft das Jahr 2020; der Endtermin 31. Oktober 2020 wurde durch BGBl. II Nr. 460/2020 (nach § 272 Abs 34)
bis 31. Dezember 2020 verlängert. Zur Schwelle der Nachfolgewahl gilt der Wortlaut: Eine Wahl ‚nach dem 31. Oktober 2020‘ genügt, auch zwischen
1. November und 31. Dezember 2020, weil die Verordnung nur den Zeitraum verlängert (Gegenlesart: die Schwelle wandert mit dem Zeitraum, dann wäre erst eine Wahl
ab 1. Jänner 2021 maßgeblich). § 272 Abs 4 ArbVG: § 62b Abs 1 letzter Satz und § 62c ab
1. Juli 1993.

Zitate:
* **§ 62b Abs 1 ArbVG** (Auszug): „so bleibt der Betriebsrat für diese verselbständigten Teile bis zur Neuwahl eines Betriebsrates
  in diesen Teilen, längstens aber bis zum Ablauf von vier Monaten nach der organisatorischen Verselbständigung zur Vertretung der
  Interessen der Arbeitnehmer im Sinne dieses Bundesgesetzes zuständig“
* **§ 62b Abs 2 ArbVG:** „Der Beginn der Frist für die vorübergehende Beibehaltung des Zuständigkeitsbereiches kann durch
  Betriebsvereinbarung festgelegt werden.“ und „Die Frist für die vorübergehende Beibehaltung des Zuständigkeitsbereiches kann
  über die Dauer von vier Monaten hinaus durch Betriebsvereinbarung bis zum Ablauf der Tätigkeitsdauer des Betriebsrates
  (§ 61 Abs. 1) verlängert werden.“
* **§ 62c Abs 1 ArbVG:** „Werden Betriebe oder Betriebsteile zu einem neuen Betrieb im Sinne des § 34 zusammengeschlossen, so
  bilden die Betriebsräte (Betriebsausschüsse) bis zur Neuwahl eines Betriebsrates, längstens aber bis zum Ablauf eines Jahres
  nach dem Zusammenschluß, ein Organ der Arbeitnehmerschaft (einheitlicher Betriebsrat).“
* **§ 63 ArbVG:** „Nach Wiederaufnahme eines eingeschränkten oder stillgelegten Betriebes kann die Betriebs(Gruppen)versammlung an
  Stelle von Neuwahlen die Fortsetzung der Tätigkeit des früheren Betriebsrates bis zur Beendigung seiner ursprünglichen
  Tätigkeitsdauer beschließen“
* **§ 64 Abs 3 ArbVG:** „Die Mitgliedschaft aller Mitglieder des Betriebsrates erlischt, wenn die Konstituierung des Betriebsrates
  nicht innerhalb von sechs Wochen nach Ablauf der im § 66 Abs. 1 gesetzten Frist erfolgt.“
* **§ 65 Abs 2 ArbVG:** „Ersatzmitglieder sind die auf einem Wahlvorschlag den gewählten Mitgliedern des Betriebsrates folgenden
  Wahlwerber.“
* **§ 170 Abs 1 ArbVG:** „Die Tätigkeitsdauer von Organen der betrieblichen Interessenvertretung nach diesem Gesetz sowie der
  Behindertenvertrauenspersonen nach § 22a BEinstG, die im Zeitraum von 16. März 2020 bis 31. Oktober 2020 endet, verlängert sich
  bis zur Konstituierung eines entsprechenden Organs der betrieblichen Interessenvertretung, das nach dem 31. Oktober 2020 unter
  Einhaltung der dafür vorgesehenen Fristen gewählt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (26. 12. 2026): OGH-Rechtssätze zu §§ 62b bis 65 ArbVG (Justiz), Auswahl. Unter ‚ArbVG §62b‘, ‚§62c‘ und ‚§63‘ nichts
verzeichnet (je 0 Treffer). VwGH und VfGH nicht abgefragt. Zum Kündigungsschutz der Ersatzmitglieder siehe auch `ArbVG.Betriebsratsschutz`.

* **OGH RS0119397** (ECLI:AT:OGH0002:2004:RS0119397): »Die in § 66 Abs 4 ArbVG geregelte Rücklegung einer Funktion ist vom § 64 Abs 1 ArbVG normierten Rücktritt eines Betriebsratsmitglieds zu unterscheiden.«
* **OGH RS0113149** (ECLI:AT:OGH0002:2000:RS0113149): »Der Widerruf eines bereits erfolgten Rücktritts ist nicht möglich.«
* **OGH RS0051017** (ECLI:AT:OGH0002:1979:RS0051017): »Wortlaut und Normzweck ergeben, daß das betreffende Mitglied aus dem Betrieb im Sinne des § 34 Abs 1 ArbVG und nicht etwa aus einer anderen Arbeitsstätte, wie etwa aus einem unselbständigen Betriebsteil (Betriebsabteilung) ausgeschieden sein muß, um seine Mitgliedschaft zum Betriebsrat zu verlieren.«
* **OGH RS0051191** (ECLI:AT:OGH0002:1979:RS0051191): »Wird ein Betriebsrat - Mitglied nach bescheidmäßiger Feststellung des Vorliegens eines einheitlichen Betriebes von einem bisher als selbständig nunmehr als unselbständig zu wertenden Betriebsteil versetzt, liegt kein Ausscheiden im Sinne des § 64 Abs 1 Z 3 ArbVG (unter Ablehnung Spielbüchler, DRA 1979,207 f) vor.«
* **OGH RS0051185** (ECLI:AT:OGH0002:1979:RS0051185): »Ein Feststellungsbescheid des Einigungsamtes gemäß § 34 Abs 2 ArbVG, wonach nicht mehrere Betriebe sondern nur ein einheitlicher Betrieb vorliegt, bewirkt keine Endigung der Tätigkeitsdauer des Zentralbetriebsrates oder des Betriebsrates.«
* **OGH RS0107594** (ECLI:AT:OGH0002:1997:RS0107594): »Wird eine nicht wählbare Person in den Betriebsrat gewählt, ist dann nicht die Betriebsratswahl als Ganzes, sondern nur die Wahl dieser Person mit der Wirkung anfechtbar, daß dem betreffenden Betriebsratsmitglied die Mitgliedschaft vom Gericht aberkannt wird.«
* **OGH RS0021638** (ECLI:AT:OGH0002:1982:RS0021638): »Der Dienstnehmer, der Betriebsrat ist, versäumt nicht absichtlich eine anderweitige Verwendung, wenn er sich durch die Annahme einer anderen Beschäftigung der Gefahr ausgesetzt hätte, daß der Dienstgeber die Auffassung vertritt, das Mandat des Dienstnehmers und damit sein Kündigungsschutz und Entlassungsschutz seien durch Ausscheiden aus dem Betrieb im Sinne des § 64 Abs 1 Z 3 ArbVG infolge des Eintrittes in einen anderen Betrieb erloschen.«
* **OGH RS0051024** (ECLI:AT:OGH0002:1975:RS0051024): »Das Aufrücken eines Ersatzmitgliedes an die Stelle eines Mitgliedes des Betriebsrates erfolgt grundsätzlich von Gesetzes wegen bei Eintritt des entsprechenden Tatbestandes ohne Rücksicht darauf, ob und wann der Betriebsinhaber oder das Einigungsamt verständigt werden (Arb 5360).«
* **OGH RS0120119** (ECLI:AT:OGH0002:2005:RS0120119): »§ 65 Abs 2 Satz 3 ArbVG ermöglicht nur einen Verzicht des zum Nachrücken berufenen Ersatzmitglieds für den konkreten Anlassfall.«
* **OGH RS0051026** (ECLI:AT:OGH0002:1990:RS0051026): »Für die Zeit der Vertretung gilt für Ersatzmitglieder der Schutz der aktiven Betriebsratsmitglieder.«
* **OGH RS0051031** (ECLI:AT:OGH0002:1990:RS0051031): »Das nachgerückte und zum aktiven Betriebsratsmitglied gewordene Ersatzmitglied verliert den besonderen Kündigungsschutz auch dann nicht, wenn es selbst vorübergehend an der Ausübung des Mandats - etwa durch Krankheit - verhindert ist.«
* **OGH RS0051142** (ECLI:AT:OGH0002:1994:RS0051142): »Ist mit einem Betriebsübergang keine Betriebsstillegung im betriebsverfassungsrechtlichen Sinn verbunden, tritt der Übernehmer des Betriebes in die Arbeitsverhältnisse der Mitglieder des Betriebsrats ex lege ein.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Welche Frist § 64 Abs 3 meint:** § 66 Abs 1 nennt zwei Wochen für die Einberufung und sechs Wochen für die Sitzung. Das
  Modell rechnet beide Lesarten (zusammen zwölf oder acht Wochen); führen sie zu verschiedenen Ergebnissen, ist das Ergebnis
  offen (`arbvg_konstituierung_lesarten`).
* **Ende der vier Monate und des Jahres (§§ 62b, 62c):** Bloßer Zeitablauf, das Modell verschiebt den Endtag nicht auf einen
  Werktag. Die Gegenlesart nach § 33 Abs 2 AVG verschöbe ihn.
* **‚Binnen vier Wochen‘ in § 64 Abs 1 Z 4:** Das Modell rechnet ab dem Verlust der Gruppenzugehörigkeit.

## Befunde

* **Ein Übergang nach dem Zusammenschluss dauert höchstens ein Jahr (`arbvg_zusammenschluss_ohne_verlaengerung`):** Der Beginn der
  Frist kann verschoben werden, die Dauer nicht.
* **Zwischen acht und zwölf Wochen ist offen, ob alle Mandate erloschen sind (`arbvg_konstituierung_lesarten`).**

## Annahmen

* Fristen nach § 169 ArbVG mit §§ 32, 33 AVG. Ob eine rechtliche Verselbständigung eine organisatorische Einheit bestehen lässt
  (§ 34), ist Eingabe.

## Nicht modelliert

* § 62c Abs 1 Satz 3 verweist für Tätigkeitsdauer, Geschäftsführung und Mitgliedschaft auf die Regeln für den Betriebsrat (diese
  Module).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62b bis 65 ArbVG, OGH RS0119397, RS0113149, RS0120119 | `arbvg_zustaendigkeit_beispiele`, `arbvg_fortsetzung_grenzen`, `arbvg_konstituierung_frist`, `arbvg_konstituierung_lesarten`, `arbvg_nachruecken_verzicht`

namespace AustrianLawLean.ArbVG.Fortdauer62b

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Beibehaltung des Zuständigkeitsbereichs (§ 62b) -/

/-- Die spätere der beiden Daten. -/
def spaeter (a b : Datum) : Datum := if a.le b then b else a

/-- Die frühere der beiden Daten. -/
def frueher (a b : Datum) : Datum := if a.le b then a else b

/-- Ab diesem Tag gelten § 62b Abs 1 letzter Satz und § 62c (§ 272 Abs 4). Für frühere Ereignisse geben die Funktionen nichts an; die
Fassung davor wurde nicht geprüft. -/
def ab62 : Datum := ⟨1993, 7, 1⟩

/-- **Längstes Ende der Zuständigkeit (§ 62b Abs 1 und 2):** vier Monate ab der organisatorischen Verselbständigung oder ab dem in
der Betriebsvereinbarung festgelegten Beginn; eine Betriebsvereinbarung kann über die vier Monate hinaus verlängern. Nie länger als
die Tätigkeitsdauer (`taetigkeitsEnde`), auch ohne Betriebsvereinbarung; eine kürzere Frist kann sie nicht setzen. `none` bei
Verselbständigung vor dem 1. Juli 1993.
@key p62b/abs2/satz1
@key p62b/abs2/satz2 -/
def arbvgBeibehaltungsEnde (verselbstaendigung : Datum) (bvBeginn bvEnde : Option Datum) (taetigkeitsEnde : Datum) :
    Option Datum :=
  if verselbstaendigung.lt ab62 then none
  else
    let vier := (bvBeginn.getD verselbstaendigung).plusMonate 4
    some (frueher (spaeter vier (bvEnde.getD vier)) taetigkeitsEnde)

/-- **Zuständig am Tag (§ 62b Abs 1):** nicht, wenn in dem Teil kein Betriebsrat zu errichten ist oder die Zuständigkeit ohnehin
(wegen der organisatorischen Einheit, § 34) fortbesteht; sonst bis zur Neuwahl, längstens bis zum Ende. Am Tag der Neuwahl offen.
`einheitBesteht` ergibt ‚ja, ohnehin zuständig‘.
@key p62b/abs1/satz1
@key p62b/abs1/satz2 -/
def arbvgZustaendig (einheitBesteht betriebsratZuErrichten : Bool) (neuwahl : Option Datum) (ende tag : Datum) : Wertung :=
  if einheitBesteht then .ja
  else if !betriebsratZuErrichten then .nein
  else if !tag.le ende then .nein
  else
    match neuwahl with
    | none => .ja
    | some n => if tag.lt n then .ja else if tag = n then .offen else .nein

/-- **Kein Ende durch den Umbau (§ 62b Abs 3, sinngemäß auch beim Zusammenschluss, § 62c Abs 2):** Führt die Verselbständigung oder der
Zusammenschluss zur dauernden Einstellung oder zum Ausscheiden von Mitgliedern, treten während der Übergangszeit das Ende der
Tätigkeitsdauer (§ 62 Z 1) und das Erlöschen der Mitgliedschaft (§ 64 Abs 1 Z 3) nicht ein (`some false`). Außerhalb dieses Falls
sagt die Bestimmung nichts (`none`).
@key p62b/abs3
@key p62c/abs2 -/
def arbvgEndeTrittEin (durchUmbau imUebergangszeitraum : Bool) : Option Bool :=
  if durchUmbau && imUebergangszeitraum then some false else none

/-! ## Zusammenschluss (§ 62c) -/

/-- **Spätestes Ende des einheitlichen Betriebsrats (§ 62c Abs 1 und 2):** ein Jahr nach dem Zusammenschluss oder nach dem in der
Betriebsvereinbarung festgelegten Beginn (früher endet er mit der Neuwahl); eine Verlängerung gibt es nicht. `none` bei
Zusammenschluss vor dem 1. Juli 1993.
@key p62c/abs1/satz1
@key p62c/abs2 -/
def arbvgEinheitlichEnde (zusammenschluss : Datum) (bvBeginn : Option Datum) : Option Datum :=
  if zusammenschluss.lt ab62 then none else some ((bvBeginn.getD zusammenschluss).plusMonate 12)

/-- **Wer die konstituierende Sitzung einberuft (§ 62c Abs 1 Satz 2):** bei mehreren Einberufungen die des Vorsitzenden, der die
größere Zahl von Arbeitnehmern vertritt; gleiche Zahl regelt der Satz nicht. Paare: (Index, Zahl der vertretenen Arbeitnehmer).
@key p62c/abs1/satz2 -/
def arbvgEinberufungGilt (einberufungen : List (Nat × Nat)) : Option Nat :=
  let m := (einberufungen.map Prod.snd).foldl max 0
  match einberufungen.filter (fun p => p.2 = m) with
  | [p] => some p.1
  | _ => none

/-! ## Fortsetzung nach Wiederaufnahme (§ 63) -/

/-- **Fortsetzung der Tätigkeit (§ 63):** nach Wiederaufnahme des eingeschränkten oder stillgelegten Betriebs; Beschluss der Versammlung, die ursprüngliche Tätigkeitsdauer läuft noch, die verbliebenen und
wiedereingestellten ehemaligen Mitglieder erreichen mindestens die Hälfte der Mandate, und am Tag des Beschlusses sind mindestens
halb so viele Arbeitnehmer beschäftigt wie am Tag der Wahlausschreibung.
@key p63/t1/satz1
@key p63/z1
@key p63/z2 -/
def arbvgFortsetzung (wiederaufgenommen beschlossen dauerOffen : Bool)
    (mitglieder mandate arbeitnehmerBeschluss arbeitnehmerAusschreibung : Nat) : Bool :=
  wiederaufgenommen && beschlossen && dauerOffen && decide (mandate ≤ 2 * mitglieder) && decide (arbeitnehmerAusschreibung ≤ 2 * arbeitnehmerBeschluss)

/-! ## Mitgliedschaft (§ 64) -/

/-- Gründe des Erlöschens (§ 64 Abs 1 und 2). -/
inductive Erloschen where
  | dauerEndet
  | ruecktritt
  | ausscheidenAusBetrieb
  /-- Enthebung durch die Gruppe nach Verlust der Zugehörigkeit (Z 4). -/
  | enthebung (verlust : Datum) (enthoben : Datum)
  /-- Ende der Funktion bei der Berufsvereinigung (Abs 2, nur für Mitglieder nach § 53 Abs 4). -/
  | berufsvereinigungEndet (gewaehltNachAbs4 : Bool)
  deriving DecidableEq, Repr

/-- **Erlöschen (§ 64 Abs 1 und 2):** Die Enthebung nach Z 4 muss binnen vier Wochen ab dem Verlust der Gruppenzugehörigkeit
geschehen (Fristende nach § 169).
@key p64/abs1/satz1
@key p64/abs1/z1
@key p64/abs1/z2
@key p64/abs1/z3
@key p64/abs1/z4
@key p64/abs2 -/
def arbvgErlischt (k : Kalender) (g : Erloschen) : Bool :=
  match g with
  | .dauerEndet | .ruecktritt | .ausscheidenAusBetrieb => true
  | .enthebung v e => e.le (Datum.ofTag (fristEndeWochen k v.toTag 4))
  | .berufsvereinigungEndet abs4 => abs4

/-- **Bis wann konstituiert sein muss (§ 64 Abs 3 mit § 66 Abs 1):** sechs Wochen nach der Wahl (§ 66 Abs 1) und weitere sechs Wochen.
`fristWochen` ist die erste Frist (6 nach der Lesart des Modells, 2 nach der Gegenlesart). -/
def arbvgKonstituierungsGrenze (k : Kalender) (wahl : Datum) (fristWochen : Nat) : Datum :=
  Datum.ofTag (fristEndeWochen k (fristEndeWochen k wahl.toTag fristWochen) 6)

/-- **Alle Mitgliedschaften erlöschen (§ 64 Abs 3),** wenn bis zur Grenze nicht konstituiert ist. `konstituiert` ist der Tag der
konstituierenden Sitzung, falls sie stattgefunden hat. Gerechnet werden beide Lesarten der ersten Frist (6 oder 2 Wochen, siehe
oben); stimmen sie nicht überein, `offen`.
@key p64/abs3
@key p169/t1 -/
def arbvgAlleErloschen (k : Kalender) (wahl : Datum) (konstituiert : Option Datum) (heute : Datum) : Wertung :=
  let erloschen := fun (wochen : Nat) =>
    let grenze := arbvgKonstituierungsGrenze k wahl wochen
    match konstituiert with
    | some t => !t.le grenze
    | none => grenze.lt heute
  if erloschen 6 = erloschen 2 then ofBool (erloschen 6) else .offen

/-- Wer die Aberkennung beantragt. -/
inductive Klaeger where
  | betriebsrat
  | mitglied
  | betriebsinhaber
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- **Aberkennung der Mitgliedschaft (§ 64 Abs 4):** Fehlt die Wählbarkeit, erkennt das Gericht auf Klage ab; klageberechtigt sind der
Betriebsrat, jedes Mitglied und der Betriebsinhaber.
@key p64/abs4/satz1
@key p64/abs4/satz2 -/
def arbvgAberkennung (waehlbar : Wertung) (klaeger : Klaeger) : Wertung :=
  if klaeger = .arbeitnehmer then .nein else nicht waehlbar

/-! ## Ersatzmitglieder (§ 65) -/

/-- **Ob jemand nachrückt (§ 65 Abs 1):** beim Erlöschen der Mitgliedschaft oder bei Verhinderung; nicht, wenn alle Mitgliedschaften
nach § 64 Abs 3 erloschen sind.
@key p65/abs1/satz1
@key p65/abs1/satz2 -/
def arbvgNachrueckenFindetStatt (erloschen verhindert alleErloschen : Bool) : Bool :=
  (erloschen || verhindert) && !alleErloschen

/-- **Reihenfolge nach der Liste (§ 65 Abs 2):** die nach den Gewählten folgenden Wahlwerber in der Reihung des Vorschlags; wer für
diesen Anlass verzichtet, bleibt in der Reihung.
@key p65/abs2/satz1
@key p65/abs2/satz2
@key p65/abs2/satz3 -/
def arbvgNaechstes (liste : List Nat) (gewaehlte : Nat) (verzichtet : List Nat) : Option Nat :=
  (liste.drop gewaehlte).find? (fun p => !verzichtet.contains p)

/-- **Ohne Wahlvorschläge (§ 65 Abs 3):** die höchste Stimmenzahl unter den Ersatzmitgliedern; bei gleicher Zahl das Los.
`stimmen`: je Ersatzmitglied seine Stimmen.
@key p65/abs3/satz1
@key p65/abs3/satz2 -/
def arbvgOhneVorschlaege (stimmen : List Nat) : List Nat :=
  let m := stimmen.foldl max 0
  (List.range stimmen.length).filter (fun i => stimmen.getD i 0 = m)

/-! ## Jahr 2020 (§ 170 Abs 1) -/

/-- Ergebnis für die Tätigkeitsdauer, die im Zeitraum 16. März bis 31. Dezember 2020 endet. -/
inductive Ende2020 where
  | regulaer (tag : Datum)
  /-- Verlängert bis zur Konstituierung des neuen Organs, das nach dem 31. Oktober 2020 unter Einhaltung der Fristen gewählt wurde. -/
  | verlaengert (bisKonstituierung : Option Datum)
  deriving DecidableEq, Repr

/-- **Verlängerung (§ 170 Abs 1):** Endet die Tätigkeitsdauer vom 16. März bis 31. Dezember 2020 (Endtermin nach
BGBl. II Nr. 460/2020), verlängert sie sich bis zur Konstituierung des nach dem 31. Oktober 2020 fristgerecht gewählten Organs
(`neueKonstituierung`; ob die Wahl gültig in diesem Sinn war, prüft der Aufrufer).
@key p170/abs1 -/
def arbvgEnde2020 (regulaer : Datum) (neueKonstituierung : Option Datum) : Ende2020 :=
  if (⟨2020, 3, 16⟩ : Datum).le regulaer && regulaer.le ⟨2020, 12, 31⟩ then .verlaengert neueKonstituierung
  else .regulaer regulaer

/-! ## Nicht gerechnet

@nicht-modelliert p170/abs2: Fristenhemmung im Frühjahr 2020 nur für §§ 105 Abs 4 und 107; dort gerechnet (`ArbVG.Kuendigungsverfahren.coronaFristEnde`)
@nicht-modelliert p170/abs3: Betriebsvereinbarungen zur Kurzarbeit im Frühjahr 2020
@nicht-modelliert p170/abs4: Geltung im Landarbeitsrecht
@nicht-modelliert p62c/abs1/satz3: Verweis auf die Regeln für den Betriebsrat; die Module gelten dafür
-/

/-! ## Grenzfälle -/

theorem arbvg_zustaendigkeit_beispiele :
    arbvgBeibehaltungsEnde ⟨2026, 3, 1⟩ none none ⟨2029, 1, 1⟩ = some ⟨2026, 7, 1⟩ ∧
    arbvgBeibehaltungsEnde ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) none ⟨2029, 1, 1⟩ = some ⟨2026, 8, 1⟩ ∧
    arbvgBeibehaltungsEnde ⟨2026, 3, 1⟩ none (some ⟨2027, 12, 31⟩) ⟨2029, 1, 1⟩ = some ⟨2027, 12, 31⟩ ∧
    arbvgBeibehaltungsEnde ⟨2026, 3, 1⟩ none (some ⟨2030, 1, 1⟩) ⟨2029, 1, 1⟩ = some ⟨2029, 1, 1⟩ ∧
    arbvgBeibehaltungsEnde ⟨2026, 3, 1⟩ none (some ⟨2026, 4, 1⟩) ⟨2029, 1, 1⟩ = some ⟨2026, 7, 1⟩ ∧
    arbvgBeibehaltungsEnde ⟨2026, 3, 1⟩ none none ⟨2026, 5, 1⟩ = some ⟨2026, 5, 1⟩ := by decide +kernel

theorem arbvg_uebergang_stichtag :
    arbvgBeibehaltungsEnde ⟨1993, 6, 30⟩ none none ⟨1995, 1, 1⟩ = none ∧
    arbvgBeibehaltungsEnde ⟨1993, 7, 1⟩ none none ⟨1995, 1, 1⟩ = some ⟨1993, 11, 1⟩ ∧
    arbvgEinheitlichEnde ⟨1993, 6, 30⟩ none = none ∧ arbvgEinheitlichEnde ⟨1993, 7, 1⟩ none = some ⟨1994, 7, 1⟩ := by
  decide +kernel

theorem arbvg_zustaendig_grenzen :
    arbvgZustaendig true false none ⟨2026, 7, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    arbvgZustaendig false false none ⟨2026, 7, 1⟩ ⟨2026, 4, 1⟩ = .nein ∧
    arbvgZustaendig false true none ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = .ja ∧
    arbvgZustaendig false true none ⟨2026, 7, 1⟩ ⟨2026, 7, 2⟩ = .nein ∧
    arbvgZustaendig false true (some ⟨2026, 5, 4⟩) ⟨2026, 7, 1⟩ ⟨2026, 5, 3⟩ = .ja ∧
    arbvgZustaendig false true (some ⟨2026, 5, 4⟩) ⟨2026, 7, 1⟩ ⟨2026, 5, 4⟩ = .offen ∧
    arbvgZustaendig false true (some ⟨2026, 5, 4⟩) ⟨2026, 7, 1⟩ ⟨2026, 5, 5⟩ = .nein := by decide +kernel

theorem arbvg_umbau_ende :
    arbvgEndeTrittEin true true = some false ∧ arbvgEndeTrittEin true false = none ∧ arbvgEndeTrittEin false true = none := by
  decide

theorem arbvg_zusammenschluss_ohne_verlaengerung :
    arbvgEinheitlichEnde ⟨2026, 3, 1⟩ none = some ⟨2027, 3, 1⟩ ∧
    arbvgEinheitlichEnde ⟨2026, 3, 1⟩ (some ⟨2026, 6, 1⟩) = some ⟨2027, 6, 1⟩ := by
  decide +kernel

theorem arbvg_zusammenschluss_einberufung :
    arbvgEinberufungGilt [(1, 40), (2, 70)] = some 2 ∧ arbvgEinberufungGilt [(1, 70), (2, 70)] = none ∧
    arbvgEinberufungGilt [(1, 3)] = some 1 := by decide

theorem arbvg_fortsetzung_grenzen :
    arbvgFortsetzung true true true 2 4 50 100 = true ∧ arbvgFortsetzung true true true 1 4 50 100 = false ∧
    arbvgFortsetzung true true true 2 4 49 100 = false ∧ arbvgFortsetzung true false true 4 4 100 100 = false ∧
    arbvgFortsetzung true true false 4 4 100 100 = false ∧ arbvgFortsetzung false true true 4 4 100 100 = false := by decide

theorem arbvg_erloeschen_faelle :
    arbvgErlischt kalender2026 .dauerEndet = true ∧ arbvgErlischt kalender2026 .ruecktritt = true ∧
    arbvgErlischt kalender2026 .ausscheidenAusBetrieb = true ∧
    arbvgErlischt kalender2026 (.enthebung ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩) = true ∧
    arbvgErlischt kalender2026 (.enthebung ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩) = false ∧
    arbvgErlischt kalender2026 (.berufsvereinigungEndet true) = true ∧
    arbvgErlischt kalender2026 (.berufsvereinigungEndet false) = false := by decide +kernel

/-- Wahl am 2. März 2026: sechs Wochen und weitere sechs Wochen, also bis 25. Mai; das ist Pfingstmontag, also 26. Mai. -/
theorem arbvg_konstituierung_frist :
    arbvgKonstituierungsGrenze kalender2026 ⟨2026, 3, 2⟩ 6 = ⟨2026, 5, 26⟩ ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 4, 27⟩) ⟨2026, 6, 1⟩ = .nein ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 5, 26⟩) ⟨2026, 6, 1⟩ = .offen ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 5, 27⟩) ⟨2026, 6, 1⟩ = .ja ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 4, 1⟩ = .nein ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 4, 28⟩ = .offen ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 5, 26⟩ = .offen ∧
    arbvgAlleErloschen kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 5, 27⟩ = .ja := by decide +kernel

theorem arbvg_konstituierung_lesarten :
    arbvgKonstituierungsGrenze kalender2026 ⟨2026, 3, 2⟩ 6 ≠ arbvgKonstituierungsGrenze kalender2026 ⟨2026, 3, 2⟩ 2 := by
  decide +kernel

theorem arbvg_aberkennung_faelle :
    arbvgAberkennung .nein .betriebsinhaber = .ja ∧ arbvgAberkennung .nein .mitglied = .ja ∧ arbvgAberkennung .nein .betriebsrat = .ja ∧
    arbvgAberkennung .nein .arbeitnehmer = .nein ∧ arbvgAberkennung .ja .mitglied = .nein ∧ arbvgAberkennung .offen .mitglied = .offen := by
  decide

theorem arbvg_nachruecken_findet_statt :
    arbvgNachrueckenFindetStatt true false false = true ∧ arbvgNachrueckenFindetStatt false true false = true ∧
    arbvgNachrueckenFindetStatt false false false = false ∧ arbvgNachrueckenFindetStatt true false true = false := by decide

theorem arbvg_nachruecken_verzicht :
    arbvgNaechstes [1, 2, 3, 4] 2 [] = some 3 ∧ arbvgNaechstes [1, 2, 3, 4] 2 [3] = some 4 ∧
    arbvgNaechstes [1, 2, 3, 4] 2 [3, 4] = none ∧ arbvgNaechstes [1, 2, 3, 4] 2 [] = some 3 := by decide

theorem arbvg_ohne_vorschlaege_los : arbvgOhneVorschlaege [3, 9, 9] = [1, 2] ∧ arbvgOhneVorschlaege [3, 9] = [1] := by decide

theorem arbvg_ende_2020_grenzen :
    arbvgEnde2020 ⟨2020, 3, 15⟩ none = .regulaer ⟨2020, 3, 15⟩ ∧ arbvgEnde2020 ⟨2020, 3, 16⟩ none = .verlaengert none ∧
    arbvgEnde2020 ⟨2020, 10, 31⟩ (some ⟨2020, 12, 1⟩) = .verlaengert (some ⟨2020, 12, 1⟩) ∧
    arbvgEnde2020 ⟨2020, 11, 1⟩ none = .verlaengert none ∧ arbvgEnde2020 ⟨2020, 12, 31⟩ none = .verlaengert none ∧
    arbvgEnde2020 ⟨2021, 1, 1⟩ none = .regulaer ⟨2021, 1, 1⟩ := by decide +kernel

theorem arbvg_ohne_stimmen_und_haelfte :
    arbvgEinberufungGilt [(1, 0)] = some 1 ∧ arbvgOhneVorschlaege [0, 0] = [0, 1] ∧
    arbvgFortsetzung true true true 1 3 50 100 = false := by decide

end AustrianLawLean.ArbVG.Fortdauer62b
