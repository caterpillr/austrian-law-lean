import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ADBG.Uebergang

/-!
# Anti-Doping: Pflichten der Sportorganisationen, Sportlerinnen und Sportler (ADBG 2021 §§ 1 Abs 2 Z 4, 24, 25; ADBG 2027 §§ 1 Abs 2 Z 4, 23 bis 25)

Fassung: RIS, Anti-Doping-Bundesgesetz 2021 (Gesetzesnummer `20011421`), geltende Fassung am 30. Dezember 2026:
§ 1 (`NOR40229450`), § 24 (`NOR40229473`), § 25 (`NOR40229474`). RIS, CC BY 4.0.

§ 25 Abs 7: „Sportlerinnen und Sportler, die zum Zeitpunkt der Beendigung der aktiven Laufbahn dem Nationalen Testpool angehört haben, haben sechs Monate vor dem ersten internationalen oder nationalen Wettkampf die Wiederaufnahme der aktiven Laufbahn der Unabhängigen Dopingkontrolleinrichtung und dem zuständigen internationalen Sportfachverband schriftlich zu melden und nach erneuter Verpflichtungserklärung gemäß Abs. 1 für Dopingkontrollen zur Verfügung zu stehen.“

§ 24 Abs 6 (Satz 4): „Sportlerinnen bzw. Sportlern von Mannschaftssportarten kann vom zuständigen Bundes-Sportfachverband zwei Monate vor Ablauf der Sperre die Teilnahme am Training mit der Mannschaft gestattet werden, wenn durch das Verhalten während der Sperre – insbesondere durch Teilnahme an Dopingpräventionsmaßnahmen – ein weiterer Verstoß der Sportlerin bzw. des Sportlers gegen Anti-Doping-Regelungen nicht zu erwarten ist.“

## Geltungsbeginn

Das ADBG 2021 gilt seit 1. Jänner 2021 (§ 35 Abs 1) und tritt mit Ablauf des 31. Dezember 2026 außer Kraft; ab 1. Jänner 2027 gilt das ADBG 2027 (BGBl. I Nr. 132/2026, `ADBG/Uebergang`; dort § 36 Abs 3: Sportorganisationen haben bis 30. Juni 2027 ihren Pflichten nachzukommen). Sportorganisationen hatten ihre Reglements nach dem ADBG 2021 bis 30. Juni 2021 anzupassen (§ 36 Abs 3). Die Funktionen rechnen mit Tagen ab 2021; für frühere Tage ist das Ergebnis offen oder das Modell sagt nichts darüber.

## Wortlaut des ADBG 2027 (Kundmachung, kursiv)

§ 25 Abs 3: Meldung *bis jeweils 15. März, 15. Juni, 15. September und 15. Dezember* für das nachfolgende Quartal; Z 1 ist das 60-Minuten-Fenster. Änderungen *unverzüglich nach Kenntnis*, *sofern diese Änderungen vor dem maßgeblichen Zeitfenster bzw. Zeitraum bzw. Ereignis* erfolgen. Abs 4: Im Basissegment gilt Abs 3 *mit Ausnahme der Z 1*.

§ 25 Abs 8: *Sportlerinnen und Sportler, die zum Zeitpunkt der Beendigung der aktiven Laufbahn dem Topsegment des Nationalen Testpools gemäß § 9 Abs. 4 angehört haben, haben sechs Monate vor dem ersten internationalen oder nationalen Wettkampf die Wiederaufnahme der aktiven Laufbahn* zu melden.

§ 23 Abs 5: Das Training darf *zwei Monate vor Ablauf der Sperre* gestattet werden (ohne Prognose über weitere Verstöße); für besonders schutzbedürftige Personen *der zweiten Hälfte der verhängten Sperre*.

## ADBG 2021 gegen ADBG 2027

| Regel | ADBG 2021 | ADBG 2027 |
|---|---|---|
| Quartalsangaben Top und Basis | Basis ohne Zeitfenster | Basis ohne Zeitfenster |
| Meldetermin | von der Dopingkontrolleinrichtung festgelegt | 15. März, Juni, September, Dezember |
| Zeitfenster ändern | spätestens zwei Stunden vorher | unverzüglich, vor dem Zeitfenster |
| Fenster für abwesende Mannschaftsmitglieder | § 25 Abs 6 Z 4 | nicht mehr vorgesehen |
| Rückkehr nach Laufbahnende | jedes Testpoolmitglied | nur Topsegment |
| Training vor Sperrende | zwei Monate, nur ohne Rückfallsprognose | zwei Monate ohne Prognose, Schutzbedürftige zweite Hälfte |
| Meisterschaftsmeldung, Verpflichtungserklärung, Betreuersperre, Sperre der Sportler | gleich | gleich (§§ 23, 24, 25) |

## Annahmen (Lesarten)

* **Sperre:** Sie ist ein Zeitraum vom ersten bis zum letzten Tag; ohne Ende ist sie lebenslang. „Übersteigt die Dauer der Sperre 24 Monate“: der letzte Tag liegt am oder nach dem Tag 24 Monate nach Beginn.
* **Sechs Jahre ab Beginn:** Gesperrt ist man bis zum Tag vor dem sechsten Jahrestag des Beginns; am Jahrestag selbst ist offen. Ist die Sperre länger als sechs Jahre, gilt sie nach dem ersten Satz weiter.
* **Letztes Viertel der Sperre:** Die Tage werden ganzzahlig verglichen (viermal die Resttage höchstens die Sperrtage).
* **Zwei Monate vor Ablauf:** Ein Tag gehört dazu, wenn zwei Monate danach der Tag nach dem Ende liegt oder später. Bei Monatsenden mit verschiedener Länge ist es offen.
* **Zurückgerechnete Fristen** (Meisterschaftsmeldung, Rückkehrmeldungen): Fällt der letzte Tag auf einen Sonntag oder Feiertag, ist offen, ob er bleibt oder der vorangehende Werktag gilt (`Fristende.Fristfunktion.rueckwaerts`).
* **Monate vor dem Wettkampf** (§ 25 Abs 7 und 8): Die Meldung ist rechtzeitig, wenn sechs Monate danach der Wettkampftag noch nicht vorbei ist. Fehlt der Tag im Zielmonat, bleibt der Grenzfall offen.
* **Zeitfenster** (§ 25 Abs 3 Z 4 ADBG 2021, Z 1 ADBG 2027): Es liegt ganz zwischen 5.00 und 23.00 Uhr. Wird es verschoben und liegt die Änderung zwischen den beiden Grenzen (zwei Stunden vor dem früheren oder dem späteren Beginn), ist offen.
* **Drei Versäumnisse in zwölf Monaten:** Liegt das dritte genau zwölf Monate nach dem ersten, ist offen.

* **Training nach Jahreswechsel:** Liegt der Verstoß vor 2027 und der Trainingstag ab 2027, gilt die Antwort nur, wenn altes und neues Recht übereinstimmen, sonst offen (ob § 36 günstiger ist, ist Frage des Einzelfalls).
* **Meldetermin ab 2027:** Die Meldung für das erste Quartal 2027 war am 15. Dezember 2026 fällig, als das neue Gesetz noch nicht galt; sie ist offen.
* **Meldepflichten entstanden:** Quartalsangaben, Versäumnisse und Mannschaftsmeldung setzen voraus, dass die Meldepflichten schon entstanden sind (Information durch den Bundes-Sportfachverband und Verpflichtungserklärung, § 9 Abs 8 letzter Satz).

## Rechtsprechung

Gesucht am 30. Dezember 2026 im RIS: Justiz nach den Normen ADBG §§ 12, 20, 23, 24, 25 und nach Wörtern, VfGH, VwGH, BVwG und DSK nach ‚Anti-Doping‘; LVwG nicht. Zu §§ 24 und 25 wurde kein Rechtssatz gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 24 Abs 4 Z 1 sagt nicht, ob die sechs Jahre auch die schon abgelaufene Sperrzeit einschließen („insgesamt“ wird so gelesen).
* § 25 Abs 8 nennt „oder in einem Zeitraum“: gelesen als längere der beiden Fristen (sechs Monate oder die beim Ausscheiden verbliebene Sperre).

## Befunde

* Wer beim Ende der aktiven Laufbahn im Nationalen Testpool war und zurückkommt, muss sich sechs Monate vor dem ersten Wettkampf melden; ab 2027 gilt das nur noch für das Topsegment.
* Wer während einer Sperre aufhört und zurückkommt, braucht mindestens sechs Monate Vorlauf, und länger, wenn beim Ausscheiden mehr als sechs Monate Sperre übrig waren.
* Eine Betreuungsperson mit einer Sperre von mehr als 24 Monaten darf sechs Jahre ab Beginn der Sperre nicht eingesetzt werden.

## Nicht modelliert

* § 24 Abs 1, 2 (außer Z 6 lit a und b nur als Teil der Entsendung), Abs 3 Z 2 bis 4, Abs 5, 7, 10: Organisations- und Reglementspflichten (ADBG 2027: § 23 Abs 1, 2, 3 Z 2 bis 4, 4, 6, 10, § 24 Abs 1).
* ADBG 2027: § 25 Abs 1 Z 10 und § 24 Abs 1 Z 8 (Offenlegung früherer Verstöße ohne Frist), die Nachfrist für neu in den Testpool Aufgenommene (§ 25 Abs 3).
* § 24 Abs 6 Satz 2 und 3 (kein Anschein der Unterstützung).
* § 25 Abs 1, Abs 2 Z 1 bis 3 (Meldungen ohne Frist außer „unverzüglich“), Abs 5 (Meldesystem, Speicherung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 Abs 2 Z 4, 24, 25 ADBG 2021 und §§ 23 bis 25 ADBG 2027: Fristen und Verbote für Sport und Betreuung | `rueckkehr_vorlauf_mindestens_sechs_monate`, `basis_ohne_stundenfenster`

namespace AustrianLawLean.ADBG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ADBG.Uebergang (neuesRecht)

/-- Beginn des Gesetzes (§ 35 Abs 1).
    @nicht-modelliert 20011421/p25/abs2/s1/satz2: Geltung der Erklärung für die Zeit der Zugehörigkeit: keine Rechenregel
    @nicht-modelliert 20011421/p25/abs1: Verhaltenspflichten ohne Frist oder Betrag
    @nicht-modelliert 20011421/p25/abs5: Meldesystem und Speicherdauer nach Erforderlichkeit
    @nicht-modelliert 20011421/p24/abs1: Unterstützungs- und Überwachungspflicht
    @nicht-modelliert 20011421/p24/abs2: Reglementspflichten der Sportorganisationen
    @nicht-modelliert 20011421/p24/abs5: sonstige Personen: Sicherstellung der Unterwerfung
    @nicht-modelliert 20011421/p24/abs7: Aufnahme und Auflösung von Mitgliedschaften
    @nicht-modelliert 20011421/p24/abs10: Verschwiegenheit
    @nicht-modelliert 20011421/p24/abs3/z2: Meldung der Trainingszeiten und -orte „unverzüglich“: keine bezifferte Frist
    @nicht-modelliert 20011421/p24/abs3/z3: Vorsorge für die Infrastruktur der Kontrollstation
    @nicht-modelliert 20011421/p24/abs3/z4: Zutrittsgewährung
    @nicht-modelliert 20011421/p24/abs6/satz2: Unterlassen des Anscheins der Unterstützung
    @nicht-modelliert 20011421/p24/abs6/satz3: Unterstützungsverbot: Voraussetzungen wie in `nachSperreNichtAusgeschlossen` und `nachSanktionNichtAusgeschlossen`
    @nicht-modelliert 20011421/p24/abs8/satz2: Bekanntgabe von Daten ohne bezifferte Frist
    @nicht-modelliert 20011421/p25/abs2/satz1: Einleitung zu den Z 1 bis 3
    @nicht-modelliert 20011421/p25/abs2/z1: Meldung des Laufbahnendes „unverzüglich“
    @nicht-modelliert 20011421/p25/abs2/z2: Verweis auf die Meldepflichten der Abs 3 und 4
    @nicht-modelliert 20011421/p25/abs2/z3: Adressänderungen ohne bezifferte Frist
    @nicht-modelliert 20011421/p25/abs6/z1: Inhalt der Mannschaftsmeldung
    @nicht-modelliert 20011421/p25/abs6/z2: Inhalt der Mannschaftsmeldung
    @nicht-modelliert 20011421/p25/abs6/z3: Inhalt der Mannschaftsmeldung
    @nicht-modelliert 20011421/p25/abs6/z4/satz1: Inhalt der Meldung für Abwesende -/
def adbgInkraft : Datum := ⟨2021, 1, 1⟩

/-- Die Tageszählung (`Datum.toTag`) gilt ab dem Jahr 2000. -/
def zaehlbar (d : Datum) : Bool := Datum.le ⟨2000, 1, 1⟩ d

/-! ## Meldung von Meisterschaften (§ 24 Abs 3 Z 1) -/

/-- @key 20011421/p24/abs3/satz1
    @key p24/abs3/z1
    Ausschreibungen von Staatsmeisterschaften und österreichischen Meisterschaften sind spätestens vier Wochen vor deren Beginn zu melden. Fällt der letzte Tag auf einen Sonntag oder Feiertag, ist der Zeitraum ab dem vorangehenden Werktag offen. -/
def meisterschaftMeldungRechtzeitig (beginn meldung : Datum) : Wertung :=
  if Datum.lt meldung adbgInkraft || Datum.lt beginn adbgInkraft || !zaehlbar beginn then offen
  else (Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender (beginn.toTag - 28)).rechtzeitig meldung.toTag

/-- @key p24/abs3/satz2
    Bei einer Terminverschiebung: unverzüglich nach Kenntnis, spätestens einen Tag vor Beginn des Wettkampfes. -/
def verschiebungMeldungRechtzeitig (beginn meldung : Datum) (unverzueglich : Wertung) : Wertung :=
  if Datum.lt meldung adbgInkraft || !zaehlbar beginn then offen
  else Wertung.und unverzueglich ((Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender (beginn.toTag - 1)).rechtzeitig meldung.toTag)

/-! ## Wer darf betreuen (§ 24 Abs 4) -/

/-- Eine Sperre aufgrund eines Anti-Doping-Verfahrens: erster und letzter Tag (`none`: lebenslang). -/
structure Sperre where
  beginn : Datum
  ende : Option Datum

/-- Ob die Sperre 24 Monate übersteigt. -/
def sperreUeber24Monate (s : Sperre) : Bool :=
  match s.ende with
  | none => true
  | some e => Datum.le (s.beginn.plusMonate 24) e

/-- Ob am Tag `tag` die Sperre läuft. -/
def sperreLaeuft (s : Sperre) (tag : Datum) : Bool :=
  Datum.le s.beginn tag &&
    match s.ende with
    | none => true
    | some e => Datum.le tag e

/-- @key p24/abs4/satz1
    @key p24/abs4/z1/satz1
    @key p24/abs4/z1/satz2
    Steht Z 1 dem Einsatz einer gesperrten Betreuungsperson oder sonstigen Person am Tag `tag` entgegen? `nein` (ausgeschlossen) während der Sperre; bei mehr als 24 Monaten auch bis sechs Jahre ab Beginn.
    `ja` heißt nur, dass Z 1 nicht entgegensteht; Z 2, Z 3 und § 24 Abs 2 Z 12 (laufende Sicherungs- oder Disziplinarmaßnahme) sind daneben zu prüfen. -/
def nachSperreNichtAusgeschlossen (s : Sperre) (tag : Datum) : Wertung :=
  if Datum.lt tag adbgInkraft then offen
  else if sperreLaeuft s tag then nein
  else if Datum.lt tag s.beginn then ja
  else if decide (s.ende = some (s.beginn.plusMonate 24)) && decide ((s.beginn.plusMonate 24).tag ≠ s.beginn.tag) then
    if Datum.lt tag (s.beginn.plusJahre 6) then offen else ja
  else if sperreUeber24Monate s then
    if Datum.lt tag (s.beginn.plusJahre 6) then nein
    else if tag = s.beginn.plusJahre 6 then offen
    else ja
  else ja

/-- @key p24/abs4/z2
    Z 2: nach einer straf- oder standesrechtlichen Sanktion für eine Handlung, die ein Verstoß gewesen wäre, nicht für die Dauer der Sanktion, mindestens sechs Jahre seit der Entscheidung.
    `ja` heißt nur, dass Z 2 nicht entgegensteht. `sanktionsende = none`: Die Sanktion hat kein Ende (unbefristet oder ohne Dauer, etwa eine Geldstrafe); nach sechs Jahren ist dann offen. -/
def nachSanktionNichtAusgeschlossen (entscheidung : Datum) (sanktionsende : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt tag adbgInkraft then offen
  else if Datum.lt tag entscheidung then offen
  else match sanktionsende with
    | none => if Datum.lt tag (entscheidung.plusJahre 6) then nein else offen
    | some e =>
      if Datum.le tag e then nein
      else if Datum.lt tag (entscheidung.plusJahre 6) then nein
      else if tag = entscheidung.plusJahre 6 then offen
      else ja

/-- @key p24/abs4/z3
    Z 3: die drei Teile der schriftlichen Verpflichtung. -/
def einsatzVerpflichtungAbgegeben (regeln fairness zustelladresse : Bool) : Bool := regeln && fairness && zustelladresse

/-! ## Entsendung und Training (§ 24 Abs 6 und 9) -/

/-- @key p24/abs6/satz1
    @key p24/abs8/satz1
    @key p24/abs9
    Entsenden nur, wenn Verpflichtungserklärung abgegeben und nicht wegen einer Sicherungs- oder Disziplinarmaßnahme ausgeschlossen: notwendig, nie allein `ja`. -/
def entsendungNichtAusgeschlossen (erklaerung ausgeschlossen : Bool) : Wertung :=
  if !erklaerung || ausgeschlossen then nein else offen

/-- Ob der Tag `tag` im letzten Viertel der Sperre liegt, sofern das Ende bekannt ist. -/
def imLetztenViertel (beginn ende tag : Datum) : Bool :=
  zaehlbar beginn && decide (4 * (ende.toTag + 1 - tag.toTag) ≤ ende.toTag + 1 - beginn.toTag)

/-- Ob der Tag `tag` in den letzten zwei Monaten vor Ablauf liegt (`ja`, `nein`, oder `offen` an ungleich langen Monatsenden). -/
def inLetztenZweiMonaten (ende tag : Datum) : Wertung :=
  let ablauf := ende.folgetag
  if Datum.le ablauf (tag.plusMonate 2) then ja
  else if tag.tag = Datum.tageImMonat tag.jahr tag.monat ∧ (tag.plusMonate 2).monat = ablauf.monat ∧
      (tag.plusMonate 2).tag < ablauf.tag then offen
  else nein

/-- @key p24/abs6/satz4
    @key p24/abs6/satz5
    Kann der Bundes-Sportfachverband am Tag `tag` das Training mit der Mannschaft gestatten? `verstoss`: Tag des Verstoßes. Nur in Mannschaftssportarten und während der Sperre. Bis 2026: in den letzten zwei Monaten, bei kürzerem letzten Viertel nur in diesem, und nur, wenn kein weiterer Verstoß zu erwarten ist. Ab 2027 (§ 23 Abs 5 ADBG 2027): ohne diese Prognose; für besonders schutzbedürftige Personen (`schutzbeduerftig`, Zeitpunkt des Verstoßes) in der zweiten Hälfte der Sperre. Ist der Verstoß vor 2027 und der Tag ab 2027, gilt nur, worin beide Rechte übereinstimmen.
    Ein `ja` ist eine Befugnis, keine Pflicht. -/
def trainingGestattungZulaessig (mannschaftssport : Bool) (verstoss beginn ende tag : Datum) (schutzbeduerftig : Bool) (keinVerstossZuErwarten : Wertung) : Wertung :=
  if !mannschaftssport then nein
  else if Datum.lt tag adbgInkraft || !zaehlbar beginn then offen
  else if Datum.lt tag beginn || Datum.lt ende tag then nein
  else
    let alt := if !imLetztenViertel beginn ende tag then nein else Wertung.und (inLetztenZweiMonaten ende tag) keinVerstossZuErwarten
    let neu :=
      if schutzbeduerftig then
        if 2 * (ende.toTag + 1 - tag.toTag) ≤ ende.toTag + 1 - beginn.toTag then ja else nein
      else if !imLetztenViertel beginn ende tag then nein else inLetztenZweiMonaten ende tag
    if !neuesRecht tag then alt
    else if neuesRecht verstoss then neu
    else if alt = neu then alt else offen

/-! ## Verpflichtungserklärung und Meldungen (§ 25) -/

/-- Die Segmente des Nationalen Testpools. -/
inductive Segment where
  | top
  | basis
  | mannschaft
  deriving DecidableEq, Repr

/-- @key p25/abs2/s1/satz1
    Die Verpflichtungserklärung ist binnen zwei Wochen nach Aufforderung zu übermitteln. -/
def erklaerungRechtzeitig (aufforderung uebermittlung : Datum) : Wertung :=
  if Datum.lt aufforderung adbgInkraft then offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung (aufforderung.plusTage 14) uebermittlung

/-- Die vier Quartalsangaben (die Nummern unterscheiden sich zwischen ADBG 2021 und 2027). -/
inductive Angabe where
  /-- Wohnort bzw. Übernachtungsort. -/
  | wohnort
  | training
  | wettkampfplan
  | zeitfenster
  deriving DecidableEq, Repr

/-- @key p25/abs3
    @key p25/abs4
    Ob die Angabe vierteljährlich zu melden ist (gleich in beiden Gesetzen): im Topsegment alle, im Basissegment alle außer dem Zeitfenster. -/
def quartalsangabeNoetig (s : Segment) (a : Angabe) : Bool :=
  match s with
  | .top => true
  | .basis => a != .zeitfenster
  | .mannschaft => false

/-- Rechtzeitigkeit der Quartalsmeldung im Top- und Basissegment (§ 25 Abs 3 ADBG 2027): bis 15. März, Juni, September, Dezember für das folgende Quartal. `quartalsbeginn` ist der erste Tag des Quartals; anderer Tag, ein Quartal vor April 2027 (bis 2026 legt die Dopingkontrolleinrichtung das Datum fest): offen. -/
def quartalsmeldungRechtzeitig (quartalsbeginn meldung : Datum) : Wertung :=
  if quartalsbeginn.tag ≠ 1 ∨ quartalsbeginn.monat % 3 ≠ 1 then offen
  else if Datum.lt quartalsbeginn ⟨2027, 4, 1⟩ then offen
  else
    let faellig : Datum :=
      if quartalsbeginn.monat = 1 then ⟨quartalsbeginn.jahr - 1, 12, 15⟩ else ⟨quartalsbeginn.jahr, quartalsbeginn.monat - 1, 15⟩
    Fristende.rechtzeitigMitOderOhneVerschiebung faellig meldung

/-- @key p25/abs3
    Zeitfenster von 60 Minuten ab `beginnMinute` (Minuten ab Mitternacht) ganz zwischen 5.00 und 23.00 Uhr. -/
def stundenfensterZulaessig (beginnMinute : Nat) : Bool := decide (300 ≤ beginnMinute ∧ beginnMinute + 60 ≤ 1380)

/-- @key p25/abs3
    Änderung des Zeitfensters: bis 2026 spätestens zwei Stunden vorher; ab 2027 unverzüglich nach Kenntnis, wenn die Änderung vor dem Zeitfenster liegt (`unverzueglich`; bis 2026 ohne Bedeutung). `tag`: Tag des Fensters; `aenderung`, alter und neuer Beginn in Minuten ab Mitternacht. -/
def fensterAenderungRechtzeitig (tag : Datum) (unverzueglich : Wertung) (aenderung alt neu : Nat) : Wertung :=
  if Datum.lt tag adbgInkraft then offen
  else if neuesRecht tag then
    if unverzueglich = nein then nein else if aenderung < min alt neu then unverzueglich else offen
  else if aenderung + 120 ≤ min alt neu then ja
  else if max alt neu < aenderung + 120 then nein
  else offen

/-- @key p25/abs6/satz1
    Mannschaften im Testpool melden die Daten für die folgende Woche spätestens bis Sonntag, 23:59 Uhr. `wochenbeginn` ist der Montag der Woche; anderes Datum: `offen`. -/
def mannschaftsMeldungRechtzeitig (wochenbeginn meldung : Datum) : Wertung :=
  if Datum.lt meldung adbgInkraft then offen else
  if wochenbeginn.wochentag ≠ 0 then offen
  else if Datum.lt meldung wochenbeginn then ja else nein

/-- @key p25/abs6/z4/satz2
    Das 60-Minuten-Fenster eines abwesenden Mannschaftsmitglieds: zwischen 5.00 und 23.00 Uhr und frühestens zwei Stunden nach der Benachrichtigung (`tag`: Tag des Fensters). Das ADBG 2027 kennt diese Meldung nicht (ab 2027 offen). Lesart: Benachrichtigung und Beginn liegen am selben Tag; über eine Benachrichtigung am Vortag sagt die Funktion nichts. -/
def abwesenheitsfensterZulaessig (tag : Datum) (beginnMinute benachrichtigtMinute : Nat) : Wertung :=
  if Datum.lt tag adbgInkraft || neuesRecht tag then offen
  else if stundenfensterZulaessig beginnMinute && decide (benachrichtigtMinute + 120 ≤ beginnMinute) then ja else nein

/-- @key 20011421/p1/abs2
    Kombination aus drei Kontroll- oder Meldepflichtversäumnissen in zwölf Monaten (Z 4): die Tage des ersten, zweiten und dritten Versäumnisses in zeitlicher Folge. Außerhalb des Topsegments (§ 25 Abs 3) gilt die Ziffer nicht. -/
def dreiVersaeumnisseVerstoss (s : Segment) (erstes drittes : Datum) : Wertung :=
  if s ≠ .top then nein
  else if Datum.lt erstes adbgInkraft then offen
  else if Datum.lt drittes erstes then offen
  else if Datum.lt drittes (erstes.plusMonate 12) then ja
  else if drittes = erstes.plusMonate 12 then offen
  else nein

/-! ## Rückkehr (§ 25 Abs 7 und 8; ab 2027 § 25 Abs 8 und 9) -/

/-- Ob eine Meldung am Tag `meldung` den Vorlauf von sechs Monaten vor dem Wettkampf wahrt. -/
def sechsMonateVorlauf (meldung wettkampf : Datum) : Wertung :=
  let letzter := Grundlagen.DatumZurueck.monateZurueck wettkampf 6
  let vorwaerts := Datum.le (meldung.plusMonate 6) wettkampf
  let zurueck := Datum.le meldung letzter
  if !zaehlbar meldung || !zaehlbar wettkampf then offen
  else if !vorwaerts && !zurueck then nein
  else if !vorwaerts || !zurueck then offen
  else (Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender letzter.toTag).rechtzeitig meldung.toTag

/-- Ob nach dem Laufbahnende vor der Rückkehr gemeldet werden muss. `segment`: Zugehörigkeit zum Nationalen Testpool beim Laufbahnende (`none`: keine, dann nicht geregelt). Wettkampf bis 2026: jedes Testpoolmitglied. Ab 2027 nur das Topsegment (§ 25 Abs 8 ADBG 2027); war die Laufbahn schon vor 2027 beendet und das Segment ein anderes, verlangte das alte Recht die Meldung: offen. -/
def rueckkehrMeldungNoetig (segment : Option Segment) (ausscheiden wettkampf : Datum) : Wertung :=
  if Datum.lt wettkampf adbgInkraft then offen else
  match segment with
  | none => offen
  | some s =>
    if !neuesRecht wettkampf then ja
    else if s = .top then ja
    else if neuesRecht ausscheiden then nein
    else offen

/-- @key p25/abs7
    Wer beim Laufbahnende dem Testpool (ab 2027: dem Topsegment) angehörte, meldet die Wiederaufnahme sechs Monate vor dem ersten Wettkampf, gibt die Verpflichtungserklärung neu ab und steht für Kontrollen zur Verfügung. Wo keine Meldung verlangt ist, sagt diese Funktion nichts (offen); bei offener Pflicht gilt nur ein erfülltes `ja`. -/
def rueckkehrNachLaufbahnende (segment : Option Segment) (ausscheiden meldung wettkampf : Datum) (schriftlichAnBeide erklaerung verfuegbar : Bool) : Wertung :=
  match rueckkehrMeldungNoetig segment ausscheiden wettkampf with
  | .nein => offen
  | pflicht =>
    let r :=
      if Datum.lt meldung adbgInkraft then offen
      else if !schriftlichAnBeide || !erklaerung || !verfuegbar then nein
      else sechsMonateVorlauf meldung wettkampf
    if pflicht = ja then r else if r = ja then ja else offen

/-- @key p25/abs8
    Karriereende während einer Sperre: Start erst nach einer Meldung mit sechs Monaten Vorlauf, oder, wenn länger, mit dem Vorlauf der beim Ausscheiden verbliebenen Sperre (`sperreEnde` letzter Sperrtag). `schriftlichAnBeide`: schriftliche Meldung an den internationalen Sportfachverband und die nationale Anti-Doping-Organisation; `verfuegbar`: steht für Kontrollen zur Verfügung.
    Ein Wettkampf während der Sperre gibt `nein`. Die Meldung des Karriereendes an die Stelle, die gesperrt hat, ist nicht Teil dieser Prüfung. -/
def startNachSperreVorlauf (ausscheiden sperreEnde meldung wettkampf : Datum) (schriftlichAnBeide verfuegbar : Bool) : Wertung :=
  if Datum.lt ausscheiden adbgInkraft || Datum.lt meldung adbgInkraft || Datum.lt wettkampf meldung || !zaehlbar ausscheiden then offen
  else if Datum.lt sperreEnde ausscheiden || Datum.lt meldung ausscheiden then offen
  else if !schriftlichAnBeide || !verfuegbar || Datum.le wettkampf sperreEnde then nein
  else
    let rest := sperreEnde.toTag + 1 - ausscheiden.toTag
    if Datum.lt (ausscheiden.plusMonate 6) sperreEnde.folgetag then
      Wertung.und ((Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender (wettkampf.toTag - rest)).rechtzeitig meldung.toTag)
        (sechsMonateVorlauf meldung wettkampf)
    else sechsMonateVorlauf meldung wettkampf

/-! ## Sätze -/

/-- Wer nach einer Sperre wiederkommt, hat nie weniger Vorlauf als sechs Monate: Ein `ja` setzt den Vorlauf von sechs Monaten voraus. -/
theorem rueckkehr_vorlauf_mindestens_sechs_monate (a e m w : Datum) (s v : Bool) (h : startNachSperreVorlauf a e m w s v = ja) :
    sechsMonateVorlauf m w = ja := by
  unfold startNachSperreVorlauf at h
  split at h
  · cases h
  split at h
  · cases h
  split at h
  · cases h
  dsimp only at h
  split at h
  · revert h
    cases ((Fristende.Fristfunktion.rueckwaerts.ende Fristende.argKalender
      (w.toTag - (e.toTag + 1 - a.toTag))).rechtzeitig m.toTag) <;> cases sechsMonateVorlauf m w <;> decide
  · exact h

/-- Sperre von 200 Tagen Rest beim Ausscheiden am 1. März 2027 (Sperre bis 16. September 2027): der Vorlauf ist 200 Tage, nicht nur sechs Monate. -/
example : startNachSperreVorlauf ⟨2027, 3, 1⟩ ⟨2027, 9, 16⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 17⟩ true true = nein ∧
    startNachSperreVorlauf ⟨2027, 3, 1⟩ ⟨2027, 9, 16⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 18⟩ true true = ja := by decide +kernel

/-- Rest von höchstens sechs Monaten: es bleibt bei sechs Monaten Vorlauf. -/
example : startNachSperreVorlauf ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ true true = nein ∧
    startNachSperreVorlauf ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ true true = ja := by decide +kernel

example : rueckkehrNachLaufbahnende (some .top) ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ true true true = ja ∧
    rueckkehrNachLaufbahnende (some .top) ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ true true true = nein ∧
    rueckkehrNachLaufbahnende (some .top) ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ true false true = nein ∧
    rueckkehrNachLaufbahnende none ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ true true true = ja ∧
    rueckkehrNachLaufbahnende (some .top) ⟨2027, 1, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 2, 29⟩ true true true = offen := by decide +kernel

/-- Basissegment: bis 2026 muss gemeldet werden, ab 2027 nicht; Laufbahnende vor 2027, Wettkampf danach: offen. -/
example : rueckkehrMeldungNoetig (some .basis) ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = ja ∧
    rueckkehrMeldungNoetig (some .basis) ⟨2027, 1, 1⟩ ⟨2027, 9, 1⟩ = nein ∧
    rueckkehrMeldungNoetig (some .basis) ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = offen ∧
    rueckkehrMeldungNoetig (some .top) ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = ja ∧
    rueckkehrNachLaufbahnende (some .basis) ⟨2027, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ true true true = offen ∧
    rueckkehrNachLaufbahnende (some .basis) ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 1⟩ true true true = offen ∧
    rueckkehrNachLaufbahnende (some .basis) ⟨2026, 12, 31⟩ ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ true true true = ja := by decide +kernel

/-- Die Angabe des Stundenfensters trifft nur das Topsegment. -/
theorem basis_ohne_stundenfenster : quartalsangabeNoetig .basis .zeitfenster = false ∧ quartalsangabeNoetig .top .zeitfenster = true ∧
    quartalsangabeNoetig .basis .wettkampfplan = true ∧ quartalsangabeNoetig .basis .wohnort = true ∧
    quartalsangabeNoetig .mannschaft .wohnort = false := by
  decide

/-- Quartal April 2027: bis 15. März; Juli bis 15. Juni; Jänner 2028 bis 15. Dezember 2027. -/
example : quartalsmeldungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 15⟩ = ja ∧
    quartalsmeldungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 16⟩ = nein ∧
    quartalsmeldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 15⟩ = ja ∧
    quartalsmeldungRechtzeitig ⟨2028, 1, 1⟩ ⟨2027, 12, 15⟩ = ja ∧
    quartalsmeldungRechtzeitig ⟨2028, 1, 1⟩ ⟨2027, 12, 16⟩ = nein ∧
    quartalsmeldungRechtzeitig ⟨2027, 1, 1⟩ ⟨2026, 12, 15⟩ = offen ∧
    quartalsmeldungRechtzeitig ⟨2027, 4, 2⟩ ⟨2027, 3, 15⟩ = offen ∧
    quartalsmeldungRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 3, 15⟩ = offen := by decide +kernel

/-- Fenster ab 5.00 und bis 23.00 sind zulässig, eine Minute früher oder später nicht. -/
example : stundenfensterZulaessig 300 = true ∧ stundenfensterZulaessig 299 = false ∧
    stundenfensterZulaessig 1320 = true ∧ stundenfensterZulaessig 1321 = false := by decide

example : fensterAenderungRechtzeitig ⟨2026, 12, 31⟩ offen 480 600 660 = ja ∧ fensterAenderungRechtzeitig ⟨2026, 12, 31⟩ offen 481 600 660 = offen ∧
    fensterAenderungRechtzeitig ⟨2026, 12, 31⟩ ja 541 600 660 = nein ∧ fensterAenderungRechtzeitig ⟨2027, 1, 1⟩ ja 599 600 660 = ja ∧
    fensterAenderungRechtzeitig ⟨2027, 1, 1⟩ ja 600 600 660 = offen ∧ fensterAenderungRechtzeitig ⟨2027, 1, 1⟩ ja 601 600 660 = offen ∧
    fensterAenderungRechtzeitig ⟨2027, 1, 1⟩ nein 300 600 660 = nein ∧ fensterAenderungRechtzeitig ⟨2027, 1, 1⟩ offen 300 600 660 = offen ∧
    abwesenheitsfensterZulaessig ⟨2026, 12, 31⟩ 720 600 = ja ∧ abwesenheitsfensterZulaessig ⟨2026, 12, 31⟩ 719 600 = nein ∧
    abwesenheitsfensterZulaessig ⟨2027, 1, 1⟩ 720 600 = offen := by decide

/-- 4. Jänner 2027 ist ein Montag. -/
example : mannschaftsMeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = ja ∧
    mannschaftsMeldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = nein ∧
    mannschaftsMeldungRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 3⟩ = offen := by decide +kernel

example : dreiVersaeumnisseVerstoss .top ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = ja ∧
    dreiVersaeumnisseVerstoss .top ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = offen ∧
    dreiVersaeumnisseVerstoss .top ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = nein ∧
    dreiVersaeumnisseVerstoss .basis ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = nein := by decide +kernel

/-- Staatsmeisterschaft ab 31. Mai 2027: vier Wochen davor ist Montag, der 3. Mai. -/
example : meisterschaftMeldungRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 3⟩ = ja ∧
    meisterschaftMeldungRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 4⟩ = nein := by decide +kernel

/-- Beginn am Sonntag, 30. Mai 2027: der letzte Tag ist Sonntag, der 2. Mai; davor liegen Staatsfeiertag (Samstag, 1. Mai) und
    Freitag, der 30. April. Bis 30. April rechtzeitig, am 1. und 2. Mai offen, am Montag zu spät. -/
example : meisterschaftMeldungRechtzeitig ⟨2027, 5, 30⟩ ⟨2027, 4, 30⟩ = ja ∧
    meisterschaftMeldungRechtzeitig ⟨2027, 5, 30⟩ ⟨2027, 5, 2⟩ = offen ∧
    meisterschaftMeldungRechtzeitig ⟨2027, 5, 30⟩ ⟨2027, 5, 3⟩ = nein := by decide +kernel

/-- Beginn Montag, 31. Mai 2027: der Tag davor ist Sonntag; bis Samstag rechtzeitig, am Sonntag offen, am Montag zu spät. -/
example : verschiebungMeldungRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 29⟩ ja = ja ∧
    verschiebungMeldungRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 30⟩ ja = offen ∧
    verschiebungMeldungRechtzeitig ⟨2027, 5, 31⟩ ⟨2027, 5, 31⟩ ja = nein := by decide +kernel

/-- Sperre vom 1. März 2027 bis 28. Februar 2029 (genau 24 Monate): nach ihrem Ende frei. -/
example : nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 2, 28⟩⟩ ⟨2029, 2, 28⟩ = nein ∧
    nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 2, 28⟩⟩ ⟨2029, 3, 1⟩ = ja := by decide +kernel

/-- Einen Tag länger: gesperrt bis zum sechsten Jahrestag (1. März 2033). -/
example : nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 3, 1⟩⟩ ⟨2029, 3, 2⟩ = nein ∧
    nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 3, 1⟩⟩ ⟨2033, 2, 28⟩ = nein ∧
    nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 3, 1⟩⟩ ⟨2033, 3, 1⟩ = offen ∧
    nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, some ⟨2029, 3, 1⟩⟩ ⟨2033, 3, 2⟩ = ja ∧
    nachSperreNichtAusgeschlossen ⟨⟨2027, 3, 1⟩, none⟩ ⟨2090, 1, 1⟩ = nein := by decide +kernel

example : nachSanktionNichtAusgeschlossen ⟨2027, 3, 1⟩ (some ⟨2028, 1, 1⟩) ⟨2030, 1, 1⟩ = nein ∧
    nachSanktionNichtAusgeschlossen ⟨2027, 3, 1⟩ (some ⟨2028, 1, 1⟩) ⟨2033, 3, 2⟩ = ja ∧
    nachSanktionNichtAusgeschlossen ⟨2027, 3, 1⟩ (some ⟨2040, 1, 1⟩) ⟨2035, 1, 1⟩ = nein ∧
    einsatzVerpflichtungAbgegeben true true false = false := by decide +kernel

/-- Sperre 1. Jänner bis 31. Dezember 2027 (365 Tage, Verstoß 2027): das letzte Viertel beginnt am 2. Oktober, die zwei Monate erst am 1. November; die Prognose zählt nicht. -/
example : trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false offen = ja ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 10, 31⟩ false ja = nein ∧
    trainingGestattungZulaessig false ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false ja = nein ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 7, 3⟩ true nein = ja ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 7, 2⟩ true ja = nein := by decide +kernel

/-- Verstoß und Tag 2026: die Prognose zählt. Verstoß 2026, Tag 2027: nur was beide Rechte gleich sagen. -/
example : trainingGestattungZulaessig true ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 11, 1⟩ false offen = offen ∧
    trainingGestattungZulaessig true ⟨2025, 12, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 11, 1⟩ false ja = ja ∧
    trainingGestattungZulaessig true ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false ja = ja ∧
    trainingGestattungZulaessig true ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false nein = offen ∧
    trainingGestattungZulaessig true ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 6, 1⟩ false ja = nein := by decide +kernel

/-- Kurze Sperre von 90 Tagen (1. März bis 29. Mai 2027): nur das letzte Viertel, ab 8. Mai. -/
example : trainingGestattungZulaessig true ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 29⟩ ⟨2027, 5, 8⟩ false ja = ja ∧
    trainingGestattungZulaessig true ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 29⟩ ⟨2027, 5, 7⟩ false ja = nein := by decide +kernel

example : erklaerungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = ja ∧ erklaerungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 18⟩ = nein ∧
    entsendungNichtAusgeschlossen true false = offen ∧
    entsendungNichtAusgeschlossen false false = nein ∧ entsendungNichtAusgeschlossen true true = nein := by decide +kernel

/-- Mannschaftstraining: vor 2021, außerhalb der Sperre, und die Grenze der zweiten Hälfte. -/
example : trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2028, 1, 1⟩ false offen = nein ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2026, 12, 31⟩ false offen = nein ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 1, 1⟩ true offen = nein ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ false offen = ja ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 10⟩ ⟨2027, 1, 5⟩ true offen = nein ∧
    trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 10⟩ ⟨2027, 1, 6⟩ true offen = ja ∧
    trainingGestattungZulaessig true ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ ⟨2021, 12, 31⟩ ⟨2020, 12, 31⟩ false ja = offen ∧
    trainingGestattungZulaessig true ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 12, 1⟩ false ja = ja ∧
    trainingGestattungZulaessig true ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 12, 1⟩ false nein = nein := by decide +kernel

/-- Quartalsmeldung: erst ab dem zweiten Quartal 2027 gerechnet. -/
example : quartalsmeldungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 3, 15⟩ = ja ∧
    quartalsmeldungRechtzeitig ⟨2027, 1, 1⟩ ⟨2026, 12, 15⟩ = offen := by decide +kernel

/-- Zeitfenster ändern: Randtag 2021, genau zwei Stunden vorher. -/
example : fensterAenderungRechtzeitig ⟨2021, 1, 1⟩ offen 480 600 600 = ja ∧
    fensterAenderungRechtzeitig ⟨2020, 12, 31⟩ offen 480 600 600 = offen ∧
    fensterAenderungRechtzeitig ⟨2026, 1, 1⟩ offen 481 600 600 = nein ∧
    abwesenheitsfensterZulaessig ⟨2021, 1, 1⟩ 600 480 = ja := by decide +kernel

/-- Rückkehr: Randtag 2021, Meldung vor 2021, kein Segment, unzählbare Tage. -/
example : rueckkehrMeldungNoetig (some .top) ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ = ja ∧
    rueckkehrMeldungNoetig (some .top) ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ = offen ∧
    rueckkehrMeldungNoetig none ⟨2027, 1, 1⟩ ⟨2027, 9, 1⟩ = offen ∧
    rueckkehrNachLaufbahnende (some .top) ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨2021, 9, 1⟩ true true true = offen ∧
    rueckkehrNachLaufbahnende (some .top) ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ ⟨2021, 9, 1⟩ true true true = ja := by decide +kernel

/-- Randtage 1. Jänner 2021 und erster Sperrtag; kurze Sperre: in den letzten zwei Monaten, aber nicht im letzten Viertel. -/
example : trainingGestattungZulaessig true ⟨2021, 1, 1⟩ ⟨2021, 1, 1⟩ ⟨2021, 1, 31⟩ ⟨2021, 1, 1⟩ false ja = nein ∧
    trainingGestattungZulaessig true ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 4, 30⟩ ⟨2025, 3, 15⟩ false ja = nein ∧
    fensterAenderungRechtzeitig ⟨2026, 1, 1⟩ offen 480 540 600 = offen := by decide +kernel

end AustrianLawLean.ADBG.Pflichten
