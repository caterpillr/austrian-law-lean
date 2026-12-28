import AustrianLawLean.GemeindeOrdnung.Haushalt
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Gemeindeordnung 1967: Kassenstärker, Voranschlag, Rechnungsabschluss und Genehmigungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, Fassung vom 26. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LST…`):

* **§ 77 Abs 1 und 2** (`LST40032536`): Ohne Voranschlag darf der Bürgermeister im ersten Viertel „die gemäß § 76 Abs. 2 Z 2 für
  das vorangegangene Haushaltsjahr beschlossenen Kassenstärker in Anspruch“ nehmen; danach „für ein weiteres Vierteljahr Abs. 1
  sinngemäß mit der Maßgabe“, „dass der Kassenstärker in der noch nicht in Anspruch genommenen Höhe verwendet werden darf“. Er
  hat der Aufsichtsbehörde „binnen 14 Tagen nach Ablauf des ersten Viertels des Haushaltsjahres schriftlich“ zu berichten.
* **§ 78** (`LST40024908`): Änderungen nur durch Nachtragsvoranschlag, „der spätestens bis zum Ablauf des Haushaltsjahres in
  Kraft treten muss“; Pflicht unter anderem, wenn Mittel „in einem im Verhältnis zu den Gesamtaufwendungen oder
  Gesamtauszahlungen wesentlichen Umfang (mehr als ein Prozent) geleistet werden müssen“ (Z 2) oder für „bisher nicht
  veranschlagte Investitionsvorhaben oder sonstige Investitionen“ (Z 3).
* **§ 80 Abs 3** (`LST40024911`): Die Ermächtigung zur Darlehensaufnahme „gilt bis zum Ende des auf das laufende Haushaltsjahr
  folgenden Haushaltsjahres“.
* **§ 82 Abs 2** (`LST40024913`): Kassenstärker „bis zu einem Sechstel der ‚Summe Erträge des Ergebnisvoranschlages
  Gesamthaushaltes‘“; „innerhalb eines Jahres abzudecken, sofern der Gemeinderat nicht eine Verlängerung dieser Frist beschlossen
  hat“.
* **§ 89 Abs 6** (`LST40025947`): Beschluss „binnen drei Monaten nach dem Ende des Haushaltsjahres“, Vorlage an die Aufsicht
  „spätestens vier Monate nach dem Ende des Haushaltsjahres“.
* **§ 90** (`LST40035722`): Genehmigung der Aufsichtsbehörde; frei zum Beispiel: Darlehensaufnahme, die „drei Prozent der
  Sachanlagen des zweitvorangegangenen Haushaltsjahres nicht übersteigt und durch die Annuitätenleistung der Ausgleich des
  Ergebnishaushaltes und die Sicherstellung der Liquidität nicht gefährdet ist“; Entscheidung „innerhalb von drei Monaten ab
  Einlangen“, bei Erhebungen oder Parteiengehör sechs.

**§ 81a Abs 1** (`LST40024950`): „Derivative Finanzgeschäfte ohne Grundgeschäft sowie Finanzgeschäfte mit Fremdwährungsrisiko
dürfen nicht eingegangen werden.“ Die Genehmigungsfrage (`genehmigungNoetig`) prüft dieses Verbot nicht.

## COVID-19

LGBl. (Steiermark) Nr. 34/2020 hat § 82a eingefügt: Die Landesregierung konnte vom 8. April bis 31. Dezember 2020 die Grenze
des § 82 Abs 2 bis zu einem Drittel anheben. Die Verordnung LGBl. Nr. 52/2020 (KAVO, in Kraft ab 14. Mai 2020) hob sie für
2020 bis zu einem Viertel an, LGBl. Nr. 117/2020 (mit dem neuen § 82a aus LGBl. Nr. 114/2020) für 2021; der Gemeinderat musste
die Höhe gesondert beschließen, der angehobene Teil durfte nicht für Vorhaben der Investitionstätigkeit verwendet werden.
Beträge, die am Jahresende in Anspruch genommen waren, sind binnen fünf Haushaltsjahren zurückzuführen (mit Wiederausnutzung).
Daher: 14. Mai 2020 bis 31. Dezember 2021 ja bis zu einem Viertel unter diesen Bedingungen; 2022 bis 2026 zwischen einem
Sechstel und darüber `offen` (Rückführung mit Wiederausnutzung, die nicht an den laufenden Erträgen hängt). LGBl. Nr. 34/2020
hatte auch die Fristen des § 89 Abs 6 für 2020 verlängert; das Modell rechnet Abschlüsse erst ab dem Haushaltsjahr 2020, die
2021 fällig waren. Graz hat eigene Verordnungen.

## Geltungsbeginn

§ 77 ab dem 18. April 2024, §§ 78, 80 und 82 im Modell ab dem 1. Jänner 2020 (in Kraft seit 1. Juli 2019, aber nach § 106e Abs 4 sind für das
Haushaltsjahr 2019 die Bestimmungen in der Fassung LGBl. Nr. 131/2014 weiter anzuwenden), § 89 ab dem
1. Jänner 2021, § 90 in der Fassung ab dem 27. Februar 2026. Für einen früheren Stichtag antwortet das Modell mit `none`.
Frühere Fassungen des § 90 (bis zum 26. Februar 2026, `LST40032545`) kennt das Modell nicht.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 in den Rechtssätzen (Justiz, VwGH, VfGH, LVwG): ‚GdO Stmk 1967‘ §§ 77, 80, 82, 89 und 90 ohne
Treffer. In den Entscheidungstexten: OGH 18. Februar 2020, 10 Ob 14/19k (`ECLI:AT:OGH0002:2020:0100OB00014.19K.0218.000`), zu
§ 90 in der Fassung LGBl. Nr. 81/2010: Ein genehmigungspflichtiges Geschäft ohne Genehmigung ist schwebend unwirksam; das
Zivilgericht prüft die Genehmigungspflicht als Vorfrage und hielt sie für einen Zinsen-Collar als »zumindest nicht
denkunmöglich«. Weitere Treffer zu § 90 alter Fassung (etwa 5 Ob 31/24f) lassen die Genehmigungsfrage offen. Zur Wirkung einer fehlenden Genehmigung nach der
NÖ Gemeindeordnung siehe OGH 5 Ob 20/20g (Modul `NOeGO/Haushalt.lean`); dort verweist der OGH für das Firmenbuch auf
6 Ob 73/14z (§ 71 Stmk GO, nicht gelesen).

## Antrag auch bei Genehmigungsfreiheit

Abs 2 beginnt mit „Anträge gemäß Abs. 1 sind von der Aufsichtsbehörde unter folgenden Voraussetzungen formlos als genehmigungsfrei
zu erklären“: Die Gemeinde beantragt die Genehmigung auch dann; nur die in Abs 6 genannten Geschäfte bedürfen „jedenfalls
keiner Genehmigung“.

## Lesarten

* **Darlehensgewährung.** § 90 Abs 2 Z 3 nennt nur die Darlehensaufnahme; für die Gewährung gibt es keine Freigrenze.
* **Mündelsichere Veranlagungen** nimmt Abs 2 Z 7 (Finanzinstrumente) von der Freigrenze aus; Abs 6 nennt sie nicht. Nach
  Abs 1 Z 9 brauchen sie daher die Genehmigung.
* **Bezugsgröße Finanzinstrumente.** Abs 2 Z 7 rechnet von den aktiven Finanzinstrumenten, dem langfristigen und dem
  kurzfristigen Finanzvermögen; das Modell nimmt deren Summe (`finanzinstrumente`).
* **Sechsmonatsfrist.** Abs 4 nennt „Sachverhaltserhebungen … und der Wahrung des Parteiengehörs“; das Modell verlängert, wenn
  eines von beiden vorliegt (`verlaengert`).
* **Kassenstärker im dritten Vierteljahr** ohne Voranschlag: § 77 regelt nur zwei Vierteljahre; das Modell gibt `none`.
* **Fristen an freien Tagen** wie in `GemeindeOrdnung/Sitzungsfristen.lean`.

## Befunde

* **Kassenstärker höchstens ein Sechstel (`StmkGO.Haushalt.kassenstaerkerGrenzeEingehalten`)**, 2020 und 2021 mit Beschluss bis ein Viertel.
* **Unter den Grenzen wird trotzdem beantragt.** Die Geschäfte des Abs 2 erklärt die Aufsichtsbehörde formlos für frei.
* **Gewährte Darlehen sind nicht nach der Höhe frei (`gewaehrung_nie_frei`).** Auch ein sehr kleines Darlehen, das die Gemeinde
  gibt, braucht die Genehmigung; ausgenommen sind Gehaltsvorschüsse für Gemeindebedienstete (Abs 6 Z 3).
* **Zweites Vierteljahr nur der Rest (`zweites_viertel_rest`).**

## Nicht modelliert

* § 78 Abs 2 Z 1 im Einzelnen (Wertung), § 82 Abs 1, 3 und 4 sowie die Grenze für wirtschaftliche Unternehmungen in Abs 2,
  § 88 (Entwurf und Auflage), § 89 Abs 1 bis 5. Die Auflage, die Haushaltsführung ohne Voranschlag, der Vollzug, Darlehen und
  Haftungen (§§ 76, 77, 79 bis 81) stehen, mit dem dort Offengelassenen, in `StmkGO.Haushaltsfuehrung`.
* § 90 Abs 3 (wirtschaftliche Betrachtung), Abs 4 Versagungsgründe, Abs 5 und 5a (Rechtswirksamkeit erst mit Genehmigung).
* § 76 Abs 2 Z 2: Der Gemeinderat beschließt mit dem Voranschlag die Höhe der erforderlichen Kassenstärker; ob ein Betrag
  diese Höhe einhält, prüft das Modell nicht (nur die Grenze des § 82 Abs 2).
* § 106g Abs 2 (Übergang): für vor dem 1. Jänner 2025 errichtete oder übernommene Beteiligungen an bestimmten
  Erneuerbare-Energie-Genossenschaften bis 3 000 Euro besteht keine Genehmigungspflicht nach § 90 Abs 1 Z 7.

-/

-- Modultabelle: §§ 77, 78, 80, 82, 89 und 90 Stmk. GemO (Steiermark) | `gewaehrung_nie_frei`, `zweites_viertel_rest`, `ueber_sechstel_nie_ab_2027`

namespace AustrianLawLean.StmkGO.Haushalt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Haushalt
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 82: Kassenstärker -/

/-- § 82 Abs 2, § 81a Abs 1 und die COVID-Verordnungen: Hält ein Stand von `betrag` Cent die Höchstgrenze ein, bei Erträgen des
Ergebnisvoranschlags von `ertraege` Cent? Kein Fremdwährungsrisiko. `angehobenBeschlossen`: Der Gemeinderat hat die angehobene
Höhe beschlossen; `fuerVorhaben`: Der angehobene Teil dient Vorhaben der Investitionstätigkeit (beide nur 2020 bis 2026 von
Bedeutung, über einem Sechstel). Zweck und Abdeckung prüft die Funktion sonst nicht. -/
def kassenstaerkerGrenzeEingehalten (betrag ertraege : Nat) (fremdwaehrungsrisiko angehobenBeschlossen fuerVorhaben : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if fremdwaehrungsrisiko then .nein
     else if imAnteil betrag ertraege 1 6 then .ja
     else if Datum.lt stichtag ⟨2020, 5, 14⟩ || fuerVorhaben || Datum.le ⟨2027, 1, 1⟩ stichtag then .nein
     else if Datum.le stichtag ⟨2021, 12, 31⟩ then
       Wertung.ofBool (angehobenBeschlossen && imAnteil betrag ertraege 1 4)
     else .offen)

/-- Über einem Sechstel der Erträge ist ein Kassenstärker ab 2027 nie in der Grenze. -/
theorem ueber_sechstel_nie_ab_2027 (b e : Nat) (w a v : Bool) (s : Datum) (hs : Datum.le ⟨2027, 1, 1⟩ s = true)
    (h : e < b * 6) : kassenstaerkerGrenzeEingehalten b e w a v s ≠ some .ja := by
  have hn : imAnteil b e 1 6 = false := by
    unfold imAnteil
    rw [decide_eq_false_iff_not]
    omega
  unfold kassenstaerkerGrenzeEingehalten seit
  split
  · cases w <;> simp [hn, hs]
  · simp

/-- § 82 Abs 2 Satz 2: abzudecken innerhalb eines Jahres ab `aufnahme`; mit beschlossener Verlängerung sagt der Text das neue
Ende nicht. -/
def abdeckungRechtzeitig (aufnahme rueckzahlung : Datum) (verlaengert : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt rueckzahlung aufnahme then none
  else seit ⟨2020, 1, 1⟩ stichtag
    (let w := binnenMonaten aufnahme rueckzahlung 12
     -- in der Zeit der angehobenen Grenze (14. Mai 2020 bis Ende 2021) hatte der angehobene Teil fünf Jahre
     let pandemie := Datum.le ⟨2020, 5, 14⟩ aufnahme && Datum.le aufnahme ⟨2021, 12, 31⟩
     if verlaengert || pandemie then (if w = .ja then .ja else .offen) else w)

/-- Beispiel: 600 000 Euro Erträge erlauben 100 000 Euro, 2020 und 2021 mit Beschluss bis 150 000 Euro. -/
example : kassenstaerkerGrenzeEingehalten 10000000 60000000 false false false ⟨2026, 1, 1⟩ = some .ja ∧
    kassenstaerkerGrenzeEingehalten 10000001 60000000 false true false ⟨2027, 1, 1⟩ = some .nein ∧
    kassenstaerkerGrenzeEingehalten 10000001 60000000 false true false ⟨2026, 1, 1⟩ = some .offen ∧
    kassenstaerkerGrenzeEingehalten 15000000 60000000 false true false ⟨2020, 5, 14⟩ = some .ja ∧
    kassenstaerkerGrenzeEingehalten 15000000 60000000 false true false ⟨2020, 5, 13⟩ = some .nein ∧
    kassenstaerkerGrenzeEingehalten 15000000 60000000 false true false ⟨2021, 12, 31⟩ = some .ja ∧
    kassenstaerkerGrenzeEingehalten 15000001 60000000 false true false ⟨2021, 1, 1⟩ = some .nein ∧
    kassenstaerkerGrenzeEingehalten 15000000 60000000 false false false ⟨2021, 1, 1⟩ = some .nein ∧
    kassenstaerkerGrenzeEingehalten 15000000 60000000 false true true ⟨2021, 1, 1⟩ = some .nein ∧
    kassenstaerkerGrenzeEingehalten 100 60000000 false false false ⟨2019, 12, 31⟩ = none ∧
    kassenstaerkerGrenzeEingehalten 100 60000000 true false false ⟨2026, 1, 1⟩ = some .nein ∧
    abdeckungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ false ⟨2026, 3, 2⟩ = some .ja ∧
    abdeckungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ false ⟨2026, 3, 2⟩ = some .nein ∧
    abdeckungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ true ⟨2026, 3, 2⟩ = some .offen ∧
    abdeckungRechtzeitig ⟨2021, 3, 1⟩ ⟨2023, 3, 1⟩ false ⟨2021, 3, 1⟩ = some .offen ∧
    abdeckungRechtzeitig ⟨2020, 5, 13⟩ ⟨2021, 6, 1⟩ false ⟨2020, 5, 13⟩ = some .nein ∧
    abdeckungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false ⟨2026, 3, 2⟩ = none := by decide +kernel

/-- Die fünf Jahre gelten für Aufnahmen vom 14. Mai 2020 bis 31. Dezember 2021; rechtzeitig bleibt auch dann `ja`. -/
example : abdeckungRechtzeitig ⟨2020, 5, 14⟩ ⟨2022, 5, 16⟩ false ⟨2020, 5, 14⟩ = some .offen ∧
    abdeckungRechtzeitig ⟨2021, 12, 31⟩ ⟨2023, 1, 2⟩ false ⟨2021, 12, 31⟩ = some .offen ∧
    abdeckungRechtzeitig ⟨2022, 1, 3⟩ ⟨2023, 1, 4⟩ false ⟨2022, 1, 3⟩ = some .nein ∧
    abdeckungRechtzeitig ⟨2021, 3, 1⟩ ⟨2022, 3, 1⟩ false ⟨2021, 3, 1⟩ = some .ja := by decide +kernel

/-! ## § 77: Haushaltsführung ohne Voranschlag -/

/-- § 77 Abs 1 Z 2 und Abs 2: Kassenstärker, die der Bürgermeister ohne Voranschlag im Vierteljahr `viertel` noch nutzen darf.
`vorjahr` ist der für das Vorjahr beschlossene Rahmen, `verbraucht` der im ersten Viertel genutzte Teil. `none` auch, wenn mehr
genutzt wäre als der Rahmen. -/
def verfuegbar (viertel vorjahr verbraucht : Nat) (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2024, 4, 18⟩ stichtag && decide (verbraucht ≤ vorjahr) then
    if viertel = 1 then some vorjahr else if viertel = 2 then some (vorjahr - verbraucht) else none
  else none

/-- Im zweiten Vierteljahr ist nur der Rest verfügbar, nie mehr als im ersten. -/
theorem zweites_viertel_rest (v u n m : Nat) (s : Datum) (h1 : verfuegbar 1 v u s = some n) (h2 : verfuegbar 2 v u s = some m) :
    m ≤ n := by
  unfold verfuegbar at h1 h2
  split at h1
  · rw [ite_eq_left (by assumption)] at h2
    simp at h1 h2
    omega
  · simp at h1

/-- § 77 Abs 2 Satz 2: Der Bericht über die nicht erfolgte Beschlussfassung geht binnen 14 Tagen nach dem ersten Viertel
(31. März) an die Aufsichtsbehörde. -/
def berichtRechtzeitig (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if Datum.lt tag ⟨jahr, 3, 31⟩ then none
  else seit ⟨2024, 4, 18⟩ stichtag (binnenTagen ⟨jahr, 3, 31⟩ tag 14)

/-- Beispiel: 100 000 Euro Vorjahresrahmen, 70 000 Euro im ersten Viertel genutzt. -/
example : verfuegbar 1 10000000 7000000 ⟨2026, 1, 2⟩ = some 10000000 ∧
    verfuegbar 2 10000000 7000000 ⟨2026, 4, 2⟩ = some 3000000 ∧
    verfuegbar 3 10000000 7000000 ⟨2026, 7, 2⟩ = none ∧
    verfuegbar 2 10000000 10000001 ⟨2026, 4, 2⟩ = none ∧
    berichtRechtzeitig 2027 ⟨2027, 4, 14⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    berichtRechtzeitig 2027 ⟨2027, 4, 15⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    berichtRechtzeitig 2027 ⟨2027, 3, 30⟩ ⟨2027, 4, 1⟩ = none ∧
    berichtRechtzeitig 2027 ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = some .ja := by decide +kernel

/-! ## § 78: Nachtragsvoranschlag -/

/-- § 78 Abs 2: Verpflichtet Abs 2 den Bürgermeister, einen Nachtragsvoranschlag vorzulegen (`nein`: nicht nach Abs 2)? `ausgleich` ist die ganze Z 1 (erheblich negatives
Nettoergebnis trotz Ausnutzung jeder Sparmöglichkeit, und der Ausgleich oder die Vermeidung des höheren Fehlbetrags ist nur
durch eine Änderung des Voranschlages möglich, lit a oder b),
`zusatz` die zusätzliche Mittelverwendung bei einer einzelnen Voranschlagsstelle (Z 2; Stellen nicht zusammenzählen), `aufwendungen` und `auszahlungen` die Gesamtaufwendungen und Gesamtauszahlungen in
Cent (Z 2; an welcher Größe gemessen wird, sagt „oder“ nicht: liegt der Zusatz nur bei einer über 1 %, `offen`), `neueInvestition` Z 3. -/
def nachtragPflichtAbs2 (ausgleich : Wertung) (zusatz aufwendungen auszahlungen : Nat) (neueInvestition : Bool) (stichtag : Datum) :
    Option Wertung :=
  let a := imAnteil zusatz aufwendungen 1 100
  let z := imAnteil zusatz auszahlungen 1 100
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.oder ausgleich
      (if neueInvestition || (!a && !z) then .ja else if a && z then .nein else .offen))

/-- § 78 Abs 1: Der Nachtragsvoranschlag muss bis zum Ablauf des Haushaltsjahres in Kraft treten (Datumsvergleich ohne Stichtag). -/
def nachtragZeitig (jahr : Nat) (inkraft : Datum) : Bool := Datum.le inkraft ⟨jahr, 12, 31⟩

/-- Neue Investitionen verlangen den Nachtrag unabhängig von der Höhe. -/
theorem neue_investition_immer (a : Wertung) (z g h : Nat) (s : Datum) (hs : Datum.le ⟨2020, 1, 1⟩ s = true) :
    nachtragPflichtAbs2 a z g h true s = some .ja := by
  unfold nachtragPflichtAbs2 seit
  rw [ite_eq_left hs]
  cases a <;> rfl

/-- Beispiel: Bei 1 Mio. Euro Aufwendungen sind 10 000 Euro noch nicht mehr als ein Prozent. -/
example : nachtragPflichtAbs2 .nein 1000000 100000000 100000000 false ⟨2026, 1, 1⟩ = some .nein ∧
    nachtragPflichtAbs2 .nein 1000001 100000000 100000000 false ⟨2026, 1, 1⟩ = some .ja ∧
    nachtragPflichtAbs2 .offen 100 100000000 100000000 false ⟨2026, 1, 1⟩ = some .offen ∧
    nachtragZeitig 2026 ⟨2026, 12, 31⟩ = true ∧ nachtragZeitig 2026 ⟨2027, 1, 1⟩ = false := by decide +kernel

/-! ## §§ 80 und 89: Darlehensermächtigung und Rechnungsabschluss -/

/-- § 80 Abs 3: Die Ermächtigung aus dem Voranschlag des Jahres `jahr` gilt bis 31. Dezember des Folgejahres. -/
def darlehenErmaechtigungGilt (jahr : Nat) (tag stichtag : Datum) : Option Bool :=
  if jahr < 2020 then none
  else seit ⟨2020, 1, 1⟩ stichtag (Datum.le ⟨jahr, 1, 1⟩ tag && Datum.le tag ⟨jahr + 1, 12, 31⟩)

/-- § 89 Abs 6: Beschluss des Gemeinderates binnen drei Monaten nach dem Ende des Haushaltsjahres. -/
def abschlussBeschlossen (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2020 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit ⟨2021, 1, 1⟩ stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 3)

/-- § 89 Abs 6: Vorlage an die Aufsichtsbehörde spätestens vier Monate nach dem Ende des Haushaltsjahres. -/
def abschlussAnAufsicht (jahr : Nat) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2020 || Datum.lt tag ⟨jahr, 12, 31⟩ then none
  else seit ⟨2021, 1, 1⟩ stichtag (binnenMonaten ⟨jahr, 12, 31⟩ tag 4)

/-- Beispiel. -/
example : darlehenErmaechtigungGilt 2026 ⟨2027, 12, 31⟩ ⟨2026, 1, 1⟩ = some true ∧
    darlehenErmaechtigungGilt 2026 ⟨2028, 1, 1⟩ ⟨2026, 1, 1⟩ = some false ∧
    abschlussBeschlossen 2026 ⟨2027, 3, 31⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussBeschlossen 2026 ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    abschlussAnAufsicht 2026 ⟨2027, 4, 30⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    abschlussBeschlossen 2019 ⟨2020, 3, 1⟩ ⟨2021, 1, 1⟩ = none ∧
    abschlussBeschlossen 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2019 ⟨2020, 3, 1⟩ ⟨2021, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2026 ⟨2026, 12, 30⟩ ⟨2027, 1, 1⟩ = none ∧
    abschlussAnAufsicht 2020 ⟨2020, 12, 31⟩ ⟨2021, 1, 1⟩ = some .ja := by decide +kernel

/-! ## § 90: Genehmigung -/

/-- § 90 Abs 1 Z 1 bis 11 samt den immer freien Geschäften des Abs 6. -/
inductive Geschaeft where
  | verkaufGrund (gutachtenVorBeschluss : Bool) (kaufpreis ortsueblich : Nat)
  | belastungGrund (baurechtOderSuperaedifikat : Bool) (wert : Nat)
  | darlehensAufnahme (wert : Nat) (annuitaetUnbedenklich : Wertung)
  /-- Darlehensgewährung außer Gehaltsvorschüssen für Gemeindebedienstete (diese: `jedenfallsFrei`, Abs 6 Z 3). -/
  | darlehensGewaehrung (wert : Nat)
  | haftung (wert : Nat)
  | leasing (wert : Nat) (belastungUnbedenklich : Wertung)
  /-- Z 6: derivatives Finanzgeschäft mit Grundgeschäft (ohne Grundgeschäft ist es nach § 81a Abs 1 verboten). -/
  | derivatMitGrundgeschaeft
  | beteiligung (anteilBasispunkte : Nat) (beherrschung errichtung : Bool)
  | verzichtHypothek (forderung : Nat)
  | verzichtDienstbarkeit (wert : Nat)
  | finanzinstrument (wert : Nat) (muendelsicher : Bool)
  | forderungsGeschaeft (wert : Nat)
  | nachstehung (forderung : Nat)
  | jedenfallsFrei

/-- Die Bezugsgrößen des zweitvorangegangenen Haushaltsjahres in Cent. -/
structure Bezug where
  sachanlagen : Nat
  forderungen : Nat
  finanzinstrumente : Nat

/-- § 90 Abs 2 und 6: ist das Geschäft genehmigungsfrei? -/
def frei (g : Geschaeft) (b : Bezug) : Wertung :=
  match g with
  | .verkaufGrund gut p o => Wertung.ofBool (gut && decide (o ≤ p))
  | .belastungGrund bau w => Wertung.ofBool (!bau && imAnteil w b.sachanlagen 1 100)
  | .darlehensAufnahme w a => Wertung.und (Wertung.ofBool (imAnteil w b.sachanlagen 3 100)) a
  | .darlehensGewaehrung _ => .nein
  | .haftung _ => .nein
  | .leasing w a => Wertung.und (Wertung.ofBool (imAnteil w b.sachanlagen 3 100)) a
  | .derivatMitGrundgeschaeft => .nein
  | .beteiligung anteil beherrschung errichtung => Wertung.ofBool (decide (anteil ≤ 2000) && !beherrschung && !errichtung)
  | .verzichtHypothek f => Wertung.ofBool (imAnteil f b.forderungen 1 100)
  | .verzichtDienstbarkeit w => Wertung.ofBool (imAnteil w b.sachanlagen 1 100)
  | .finanzinstrument w m => if m then .nein else Wertung.ofBool (imAnteil w b.finanzinstrumente 1 100)
  | .forderungsGeschaeft w => Wertung.ofBool (imAnteil w b.forderungen 1 100)
  | .nachstehung f => Wertung.ofBool (imAnteil f b.forderungen 1 100)
  | .jedenfallsFrei => .ja

/-- § 90 Abs 1: genehmigungspflichtig ist, was nicht frei ist. `nein` heißt bei den Fällen des Abs 2: die Aufsichtsbehörde hat den
Antrag formlos als genehmigungsfrei zu erklären; der Antrag ist auch dann zu stellen. Nur bei Abs 6 braucht es keinen. -/
def genehmigungNoetig (g : Geschaeft) (b : Bezug) (stichtag : Datum) : Option Wertung :=
  seit ⟨2026, 2, 27⟩ stichtag (Wertung.nicht (frei g b))

/-- Die Gewährung eines Darlehens, das kein Gehaltsvorschuss ist, ist nie genehmigungsfrei, so klein es ist. -/
theorem gewaehrung_nie_frei (w : Nat) (b : Bezug) (s : Datum) (hs : Datum.le ⟨2026, 2, 27⟩ s = true) :
    genehmigungNoetig (.darlehensGewaehrung w) b s = some .ja := by
  unfold genehmigungNoetig seit
  rw [ite_eq_left hs]
  rfl

/-- § 90 Abs 4: Die Aufsichtsbehörde entscheidet binnen drei Monaten ab Einlangen, bei Erhebungen oder Parteiengehör binnen sechs.
Eine Folge des Schweigens nennt der Text nicht; die Funktion sagt nur, ob die Frist am Tag `tag` noch läuft. `none`: Tag vor
dem Einlangen. -/
def entscheidungsfristOffen (einlangen tag : Datum) (verlaengert : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt tag einlangen then none
  else seit ⟨2026, 2, 27⟩ stichtag (binnenMonaten einlangen tag (if verlaengert then 6 else 3))

/-- Beispiel: Sachanlagen 10 Mio. Euro, Forderungen 1 Mio. Euro. -/
example : genehmigungNoetig (.darlehensAufnahme 30000000 .ja) ⟨1000000000, 100000000, 0⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    genehmigungNoetig (.darlehensAufnahme 30000001 .ja) ⟨1000000000, 100000000, 0⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig (.darlehensAufnahme 100 .offen) ⟨1000000000, 100000000, 0⟩ ⟨2026, 3, 1⟩ = some .offen ∧
    genehmigungNoetig (.belastungGrund false 10000000) ⟨1000000000, 100000000, 0⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    genehmigungNoetig (.belastungGrund true 100) ⟨1000000000, 100000000, 0⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig (.beteiligung 2000 false false) ⟨0, 0, 0⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    genehmigungNoetig (.beteiligung 2001 false false) ⟨0, 0, 0⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig (.forderungsGeschaeft 1000001) ⟨0, 100000000, 0⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig .jedenfallsFrei ⟨0, 0, 0⟩ ⟨2026, 3, 1⟩ = some .nein ∧
    genehmigungNoetig (.finanzinstrument 1 true) ⟨0, 0, 100⟩ ⟨2026, 3, 1⟩ = some .ja ∧
    genehmigungNoetig .derivatMitGrundgeschaeft ⟨0, 0, 0⟩ ⟨2026, 2, 26⟩ = none ∧
    entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ false ⟨2026, 3, 2⟩ = some .ja ∧
    entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ false ⟨2026, 3, 2⟩ = some .nein ∧
    entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ true ⟨2026, 3, 2⟩ = some .ja ∧
    entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false ⟨2026, 3, 2⟩ = none := by decide +kernel

end AustrianLawLean.StmkGO.Haushalt
