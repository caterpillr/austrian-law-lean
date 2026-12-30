import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Genossenschaftsspaltung: Schlussbilanz, Mehrheiten, Fristen und Gläubigerschutz (GenSpaltG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Genossenschaftsspaltungsgesetz (Gesetzesnummer `20010364`), geltende Fassung am 30. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 2 (`NOR40263729`, seit 1. Jänner 2025), § 3 (`NOR40208730`), § 7 (`NOR40263730`, seit 1. Jänner 2025; Abs 1 Satz 1 schon in `NOR40208734`,
2019 bis 2024), § 8 (`NOR40263731`, seit 1. Jänner 2025; Abs 1 bis 3 unverändert seit `NOR40208735`), § 9 (`NOR40208736`), § 10 (`NOR40208737`),
§ 17 (`NOR40208744`), § 18 (`NOR40208745`). Das Gesetz gilt seit 1. Jänner 2019 (§ 25 Abs 1). Der Wortlaut der hier modellierten Sätze ist seit 2019
unverändert, nur § 2 Abs 2 Z 4 (Anm. ergänzt), § 7 Abs 1 Satz 2 und § 8 Abs 4 wurden 2025 geändert; sie sind nicht modelliert.

## Geltungsbeginn

* Vor dem 1. Jänner 2019 gilt das Gesetz nicht. Die Funktionen mit einem Datum geben dann `offen` oder (bei der Schlussbilanz) kein Ergebnis (`none`).

## Lesarten (nicht vom Gesetz angeordnet)

* **COVID-Hemmung 2020 (22. März bis 30. April 2020)**: Sie betrifft Verfahrensfristen vor Gerichten und Behörden. Die Gesellschaftsfristen (Kündigung, Befriedigung, Mitteilung, Meldung der Gläubiger nach § 18 Abs 2) werden hier nicht als gehemmt behandelt; ob die Hemmung auf sie wirkt, ist nicht im RIS nachgelesen (offen). Die Verjährung (§ 3 Abs 4) ist `offen`, sobald die Frist den Zeitraum berührt.

* **Fristen: der Verschiebungsrahmen ist ein Parameter** (Beispiele mit `Regel.zivilrecht`; ob § 903 ABGB, Art 5 EuFrÜb oder die Verfahrensregel § 126 Abs 2 ZPO gilt, ist nicht nachgelesen und offen). Das Gesetz nennt weder einen Rahmen für Verschiebungen noch
  eine Zählweise. Die Monatsfrist endet am gleichen Tag des letzten Monats, am Monatsende am letzten Tag des Monats. Fällt das Ende auf einen freien Tag,
  rückt es nach dem Rahmen, den der Aufrufer wählt (Beispiele: `Regel.zivilrecht`, § 903 ABGB). Das gilt auch für die Verjährung in § 3 Abs 4 und für die
  Fristen der Gläubiger: Keine Frist wird still verschoben oder still nicht verschoben.
* **„Einen Monat vor dem Tag der Beschlussfassung“** (§ 7 Abs 1): Gemeint ist der gleiche Tag im Vormonat. Fehlt er dort, ist der letzte Tag des
  Vormonats die Grenze (Monatsende wie § 902 Abs 2 ABGB, rückwärts gelesen). Einreichungen danach sind `nein`.
* **Zwei Generalversammlungen** (§ 8 Abs 2 Satz 3): Zwei Drittel der abgegebenen Stimmen in jeder der beiden Versammlungen; der Abstand ist ein Monat, mit dem Monatsende nach § 902 Abs 2 ABGB.

## Befunde

* **Die Schlussbilanz muss rechtzeitig sein** (`schlussbilanzRechtzeitig`): Ein Stichtag mehr als neun Monate vor der Anmeldung ist ein `nein`.
  Ein Stichtag nach der Anmeldung ist ebenfalls `nein`, denn er liegt nicht ‚vor‘ der Anmeldung.
* **Die Mehrheit ist eine Zahl** (`zweiDrittel`, `neunZehntel`): Bei 60 Ja-Stimmen von 90 abgegebenen reichen zwei Drittel. Bei der nicht
  verhältniswahrenden Spaltung braucht es zusätzlich neun Zehntel insgesamt und zwei Drittel je Gruppe (`nichtVerhaeltniswahrend`).
* **Das Veto des Revisors verlangt zwei Versammlungen** (`vetoBeschluss`): Ein zu kurzer Abstand ist `nein`, weil die Bedingung fehlt.
* **Die Auszahlung ist eine doppelte Bedingung** (`auszahlungZulaessig`): Gläubiger befriedigt oder sichergestellt und sechs Monate
  seit der Veröffentlichung. Ist eine Bedingung nicht erfüllt, ist es `nein`. Bei einer offenen Gläubiger-Frage bleibt es `offen`.
* **Kündigung, Befriedigung und Gläubigermeldung** sind Fristen mit Ende, die vom Ereignis aus gerechnet werden (`innerhalbMonate`).

## Rechtsprechung

Abfrage im RIS nach ‚Genossenschaftsspaltungsgesetz‘ und ‚Genossenschaftsspaltung‘ (Justiz: Rechtssätze und Entscheidungstexte; zusätzlich
‚Genossenschafter‘ mit ‚Nachschuss‘ für `GenInsG`). Ergebnis: keine Treffer. Zu den modellierten Sätzen gibt es keine Rechtsprechung im RIS, daher
steht keine Rechtsprechung im Modell. Die Lesarten oben sind Annahmen des Modells, keine Gerichtsentscheidung.

## Nicht modelliert

* @nicht-modelliert p1: Der Begriff der Spaltung, die Arten (Aufspaltung, Abspaltung, zur Neugründung oder Aufnahme) sind Begriffe, keine Rechtsfolge.
* @nicht-modelliert p2/abs1: Inhalt des Spaltungsplans (Z 1 bis 14) ist eine Liste von Angaben, keine Frage, die ein Ergebnis gibt.
* @nicht-modelliert p2/abs2: Umtauschverhältnis, Nominalwertspaltung und Unternehmensbewertung: Wertungen und Bewertungen, keine Zahl im Gesetz.
  Die Zuzahlung nach sechs Monaten ist in `barZuzahlungZulaessig` modelliert.
* @nicht-modelliert p3/abs1: Mindestkapital nach § 5a GenG: Das Modell nimmt die Summe als Zahl an (`mindestkapitalSteht`); ob ein angemessener Anteil je
  Genossenschaft vorliegt, ist Wertung und nicht modelliert.
* @nicht-modelliert p3/abs2: Herabsetzung der Geschäftsanteile ohne § 33a GenG: keine Frist, keine Zahl.
* @nicht-modelliert p3/abs4: Haftung der Organe (Gesamtschuld, Entlastung durch Gegenbeweis): Wertung und Tatsachen, keine Frist außer der Verjährung (`klageNichtVerjaehrt`).
* @nicht-modelliert p4: Spaltungsbericht des Vorstands: Erläuterung und Begründung, keine Frist und keine Zahl.
* @nicht-modelliert p5: Revisorengutachten: Wertungen (Lebensfähigkeit, Verkehrswert), keine Frist.
* @nicht-modelliert p6: Prüfung durch den Aufsichtsrat: Tatsache der Eingabe.
* @nicht-modelliert p7/abs2: Unterlagen zur Einsicht, mindestens einen Monat vor der Generalversammlung: Die Frist ist nicht als eigene Funktion modelliert.
* @nicht-modelliert p7/abs3: Zwischenbilanz und ihre Wertansätze: Bilanzierungsregeln, keine Frist.
* @nicht-modelliert p7/abs4: Abschrift auf Verlangen, unverzüglich und kostenlos: Pflicht ohne Zahl.
* @nicht-modelliert p7/abs5: Auflegung in der Generalversammlung und Unterrichtung der Mitglieder: Pflichten ohne Frist.
* @nicht-modelliert p8/abs4: Protokoll des Beschlusses: Formfrage.
* @nicht-modelliert p9: Kündigungsrecht und Wahlrecht bei nicht verhältniswahrender Spaltung (wer welche Erklärung abgibt, Z 1 und Z 2): Die Frist des Abs 3 ist modelliert (`kuendigungRechtzeitig`), die Berechtigung nicht.
* @nicht-modelliert p10: Rechtsfolgen der Kündigung (Auseinandersetzung, Fehlbetrag nach Kopfzahl): Berechnung mit Beträgen, nicht als Frist.
* @nicht-modelliert p11: Verhältniswahrende Spaltung und Nominalwertspaltung: Erleichterungen (Rechte der Berichte), keine Zahl.
* @nicht-modelliert p12: Besondere Zustimmungserfordernisse des Genossenschaftsvertrags: Eingabe der Mehrheit.
* @nicht-modelliert p13: Anmeldung der Spaltung zur Eintragung: Formfragen und Pflichten.
* @nicht-modelliert p14: Beilagen zur Anmeldung: Urkunden, keine Frist.
* @nicht-modelliert p15: Eintragung und Rechtswirkungen (Gesamtrechtsnachfolge, Erlöschen): Rechtsfolge ohne Zahl.
* @nicht-modelliert p3/abs3: Gründungsvorschriften des GenG für die neue Genossenschaft, die übertragende Genossenschaft gilt als Gründerin: Verweis ohne eigene Frist.
* @nicht-modelliert p17/abs2: Information der Mitglieder bei nicht verhältniswahrender Abspaltung über ihre Genossenschaft und ihr Wahlrecht: Pflicht ohne Frist (die Frist des Abs 1 ist modelliert).
* @nicht-modelliert p18/abs1: Haftung der beteiligten Genossenschaften bis zum Nettoaktivvermögen (Gesamtschuld): Rechtsfolge mit Eingabe-Zahlen, nicht modelliert.
* @nicht-modelliert p18/abs3: Gerichtlich verlangte Sicherheit: Haftung ohne Grenze ab diesem Zeitpunkt; die Verknüpfung mit dem Gerichtsverfahren ist nicht geprüft.
* @nicht-modelliert p18/abs4: Ausnahme für Gläubiger mit Deckungsmasse: Tatsachen der Eingabe.
* @nicht-modelliert p18/abs5: Inhaber von Schuldverschreibungen und Genussrechten: Wertung (gleichwertige Rechte), keine Frist.
* @nicht-modelliert p16: Mitgliederregister: Verwaltungspflicht ohne Frist (die Benachrichtigung hat eine: `mitteilungRechtzeitig` für § 17).
* @nicht-modelliert p19: Auskunftsanspruch: Gerichtsverfahren, keine Frist im Gesetz.
* @nicht-modelliert p20: Spaltung zur Aufnahme: Verweise auf das Verschmelzungsrecht (UGB, AktG), keine eigene Frist.
* @nicht-modelliert p21: Abspaltung zur Aufnahme durch eine Kapitalgesellschaft: Voraussetzungen und Mehrheit (zwei Drittel nach § 8 Abs 1, ohne Kündigungsrecht): Bereits der Mehrheitsbaustein `zweiDrittel` gilt; die Kreditgenossenschaft nach § 21 Abs 2 ist nicht modelliert.
* @nicht-modelliert p22: Unterbleiben der Anteilsgewährung: Tatsache (gleiche Beteiligung), keine Frist.
* @nicht-modelliert p23: Gerichtszuständigkeit: Zuständigkeit des Gerichts, keine Frist.
* @nicht-modelliert p24: Verweisungen auf andere Gesetze in ihrer jeweils geltenden Fassung: keine eigene Rechtsfolge.
* @nicht-modelliert p25: Inkrafttreten (Geltungsbeginn oben).
* @nicht-modelliert p26: Vollziehung: keine Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 3, 3 Abs 4, 7 Abs 1, 8 Abs 1 bis 3, 9 Abs 3, 10 Abs 2, 17 Abs 1, 18 Abs 2 Genossenschaftsspaltungsgesetz (Schlussbilanz, Mehrheiten, Fristen, Gläubigerschutz) | `schlussbilanzRechtzeitig`, `einreichungRechtzeitig`, `zweiDrittel`, `neunZehntel`, `nichtVerhaeltniswahrend`, `vetoBeschluss`, `kuendigungRechtzeitig`, `auszahlungZulaessig`, `mitteilungRechtzeitig`, `glaeubigerMeldungRechtzeitig`

namespace AustrianLawLean.GenSpaltG.Spaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender Fristfunktion)

/-- Tag, ab dem das Gesetz gilt (§ 25 Abs 1). -/
def inkrafttreten : Datum := ⟨2019, 1, 1⟩

/-- Die Frist ‚innerhalb von `n` Monaten seit `beginn`‘ mit dem Verschiebungsrahmen `r` (Parameter, siehe Kopf): Der Ereignistag zählt nicht mit, das
    rechnerische Ende ist der gleiche Tag im `n`-ten Folgemonat, am Monatsende der letzte Tag (`plusMonate`, § 902 Abs 2 ABGB). Fällt es auf einen
    freien Tag, rückt es nach `r`, und `ja`, `nein` oder `offen` richten sich nach dem Ende (`Ende.rechtzeitig`). Vor dem Inkrafttreten `offen`. -/
def innerhalbMonate (r : Regel) (beginn t : Datum) (n : Nat) : Wertung :=
  if Datum.lt beginn inkrafttreten then .offen
  else (r.ende (argKalender .offen) (beginn.plusMonate n).toTag).rechtzeitig t.toTag

/-- Der Monat vor `d` als Jahr und Monat. -/
def vormonat (d : Datum) : Nat × Nat :=
  if d.monat = 1 then (d.jahr - 1, 12) else (d.jahr, d.monat - 1)

/-- **§ 7 Abs 1 Satz 1 (Einreichung des Spaltungsplans):** Der Plan ist „mindestens einen Monat vor dem Tag der Beschlussfassung“ beim Gericht
    einzureichen. Lesart: Der Monat wird rückwärts mit dem Monatsende gerechnet (wie § 902 Abs 2 ABGB vorwärts): Fehlt der Tag im Vormonat, ist
    der letzte Tag dieses Monats die Grenze. Einreichung bis zur Grenze `ja`, danach `nein`, am Tag der Beschlussfassung oder später `nein`.
    Vor dem Inkrafttreten `offen`.
    * @key p7/abs1/satz1 -/
def einreichungRechtzeitig (einreichung beschluss : Datum) : Wertung :=
  let (j, m) := vormonat beschluss
  let grenze : Datum := ⟨j, m, min beschluss.tag (Datum.tageImMonat j m)⟩
  if Datum.lt beschluss inkrafttreten then .offen
  else if Datum.le beschluss einreichung then .nein
  else Wertung.ofBool (Datum.le einreichung grenze)

/-- **§ 8 Abs 1 und 2, § 8 Abs 3 Z 2 und 3 (zwei Drittel):** Mehrheit von mindestens zwei Dritteln der abgegebenen Stimmen, also `2 · abgegeben ≤ 3 · ja`.
    Ohne abgegebene Stimmen und bei mehr Ja- als abgegebenen Stimmen gibt es kein Ergebnis (`none`). Ob Enthaltungen zählen, regelt das Gesetz nicht:
    die Eingabe `abgegeben` ist die Zahl, die man ansetzt.
    * @key p8/abs1/satz2 -/
def zweiDrittel (ja abgegeben : Nat) : Option Wertung :=
  if abgegeben = 0 ∨ abgegeben < ja then none
  else some (Wertung.ofBool (decide (2 * abgegeben ≤ 3 * ja)))

/-- **§ 8 Abs 3 Z 1 (neun Zehntel insgesamt):** `10 · ja ≥ 9 · abgegeben`. Ohne Stimmen oder bei mehr Ja-Stimmen als abgegebenen gibt es kein Ergebnis.
    * @key p8/abs3/z1 -/
def neunZehntel (ja abgegeben : Nat) : Option Wertung :=
  if abgegeben = 0 ∨ abgegeben < ja then none
  else some (Wertung.ofBool (decide (9 * abgegeben ≤ 10 * ja)))

/-- Alle Teilergebnisse müssen gelten: `some ja` ohne Teile, sonst die Verknüpfung; ein fehlendes Teilergebnis macht das Ganze `none`. -/
def allesErfuellt : List (Option Wertung) → Option Wertung
  | [] => some .ja
  | x :: xs =>
    match x, allesErfuellt xs with
    | some a, some b => some (Wertung.und a b)
    | _, _ => none

/-- **§ 8 Abs 3 (nicht verhältniswahrende Spaltung):** Neun Zehntel der insgesamt abgegebenen Stimmen (`ja`, `abgegeben`); zwei Drittel der
    Mitglieder, die laut Plan der übertragenden Genossenschaft zugeordnet sind, sofern sie fortbesteht (`fortbestand`, Stimmen `uebertragend`);
    zwei Drittel je neue Genossenschaft (`neue`, Stimmen je Gruppe).
    * @key p8/abs3/satz1 -/
def nichtVerhaeltniswahrend (ja abgegeben : Nat) (fortbestand : Bool) (uebertragend : Nat × Nat) (neue : List (Nat × Nat)) : Option Wertung :=
  if neue.isEmpty then none else
  allesErfuellt ([neunZehntel ja abgegeben] ++ (if fortbestand then [zweiDrittel uebertragend.1 uebertragend.2] else [])
    ++ neue.map (fun g => zweiDrittel g.1 g.2))

/-- **§ 8 Abs 2 Satz 3 (Veto des Revisors):** Ein Beschluss mit zwei Dritteln in zwei Generalversammlungen, zwischen denen mindestens ein Monat liegt.
    Die zweite Versammlung muss mindestens auf den Tag `erste.plusMonate 1` fallen (§ 902 Abs 2 ABGB: fehlt der Tag, der letzte des Monats).
    Ein zu kurzer Abstand ist `nein`, denn die Bedingung fehlt. Ohne Stimmen oder mit mehr Ja-Stimmen als abgegebenen gibt es kein Ergebnis (`none`),
    das wird zuerst geprüft. Vor dem Inkrafttreten `offen`.
    * @key p8/abs2/satz3 -/
def vetoBeschluss (erste zweite : Datum) (ja1 abg1 ja2 abg2 : Nat) : Option Wertung :=
  match zweiDrittel ja1 abg1, zweiDrittel ja2 abg2 with
  | some a, some b =>
    if Datum.lt erste inkrafttreten then some .offen
    else if Datum.lt zweite (erste.plusMonate 1) then some .nein
    else some (Wertung.und a b)
  | _, _ => none

/-- „Neun Monate vor `a`“ mit demselben Tag; fehlt der Tag im Zielmonat, ist der letzte Tag dieses Monats die Grenze (Lesart wie beim Vormonat). -/
def neunMonateZurueckKlemme (a : Datum) : Datum :=
  let (j, m) := if 9 < a.monat then (a.jahr, a.monat - 9) else (a.jahr - 1, a.monat + 3)
  ⟨j, m, min a.tag (Datum.tageImMonat j m)⟩

/-- Die zurückgerechnete Grenze mit Verschiebung nach `Fristfunktion.rueckwaerts` (Werktag vorher), für den Fall ohne Monatsklemme. -/
def rueckwaertsRechtzeitig (e : Ende) (tag : Nat) : Wertung :=
  match e with
  | .am t => Wertung.ofBool (decide (t ≤ tag))
  | .offen f s => if s ≤ tag then .ja else if tag < f then .nein else .offen

/-- **§ 2 Abs 3 Satz 3 (Schlussbilanz):** Der Stichtag liegt „höchstens neun Monate vor der Anmeldung“. Die Grenze ist „neun Monate vor“ der
    Anmeldung; fehlt der Tag im Monat der Grenze, gilt der letzte Tag dieses Monats (Lesart, Kopf). Stichtag auf oder nach der Grenze und vor
    der Anmeldung `ja`, davor `nein`, nach der Anmeldung `nein`. Liegt der Tag der Grenze auf einem freien Tag, entscheidet der Werktag davor
    (`Fristfunktion.rueckwaerts`). Gilt die Anmeldung vor dem 1. Jänner 2019 nicht, gibt es kein Ergebnis (`none`); das Datum des Stichtags allein
    entscheidet nicht über das Inkrafttreten, denn das Gesetz regelt die Anmeldung.
    * @key p2/abs3/satz3 -/
def schlussbilanzRechtzeitig (stichtag anmeldung : Datum) : Option Wertung :=
  if Datum.lt anmeldung inkrafttreten then none
  else if Datum.lt anmeldung stichtag then some .nein
  else
    let g := neunMonateZurueckKlemme anmeldung
    let klemmt := anmeldung.tag > Datum.tageImMonat g.jahr g.monat
    if klemmt then some (Wertung.ofBool (Datum.le g stichtag))
    else some (rueckwaertsRechtzeitig (Fristfunktion.rueckwaerts.ende (argKalender .offen) g.toTag) stichtag.toTag)

/-- **§ 10 Abs 2 Satz 4 (Auszahlung) und § 2 Abs 2 Satz 3 (bare Zuzahlung, siehe `barZuzahlungZulaessig`):** Keine Auszahlung vor Ablauf von sechs Monaten seit der
    Veröffentlichung. Der Ablauftag selbst zählt noch zu den sechs Monaten: `nein`; am Tag danach `ja`. Nur wenn das Ende auf einen freien Tag fällt
    und der Verschiebungsrahmen nicht feststeht, ist es `offen` zwischen den beiden Enden. -/
def nichtVorSechsMonaten (r : Regel) (veroeffentlichung t : Datum) : Wertung :=
  Wertung.nicht (innerhalbMonate r veroeffentlichung t 6)

/-- **§ 10 Abs 2 Satz 2 (Auszahlung an ein kündigendes Mitglied):** Die Auszahlung ist nur zulässig, wenn die Gläubiger nach § 18 befriedigt oder
    sichergestellt sind (Eingabe `glaeubigerBefriedigt`) und nicht vor Ablauf von sechs Monaten seit der Veröffentlichung (§ 18 Abs 2).
    * @key p10/abs2/satz4 -/
def auszahlungZulaessig (r : Regel) (veroeffentlichung t : Datum) (glaeubigerBefriedigt : Wertung) : Wertung :=
  Wertung.und glaeubigerBefriedigt (nichtVorSechsMonaten r veroeffentlichung t)

/-- **§ 2 Abs 2 Satz 3 (bare Zuzahlung bei Nominalwertspaltung):** Dieselben Bedingungen wie bei der Auszahlung: frühestens sechs Monate nach der
    Veröffentlichung des Gläubigeraufrufs und nicht vor der Befriedigung oder Sicherstellung der Gläubiger.
    * @key p2/abs2/satz3 -/
def barZuzahlungZulaessig (r : Regel) (veroeffentlichung t : Datum) (glaeubigerBefriedigt : Wertung) : Wertung :=
  auszahlungZulaessig r veroeffentlichung t glaeubigerBefriedigt

/-- **§ 9 Abs 3 (Kündigung und Wahlrecht):** Innerhalb von sechs Monaten seit der Eintragung der Spaltung in das Firmenbuch.
    * @key p9/abs3 -/
def kuendigungRechtzeitig (r : Regel) (eintragung t : Datum) : Wertung :=
  innerhalbMonate r eintragung t 6

/-- **§ 10 Abs 2 Satz 4 (Befriedigung des kündigenden Mitglieds):** Die Ansprüche sind innerhalb von sechs Monaten ab der Kündigung zu befriedigen.
    * @key p10/abs2/satz4 -/
def befriedigungRechtzeitig (r : Regel) (kuendigung t : Datum) : Wertung :=
  innerhalbMonate r kuendigung t 6

/-- **§ 17 Abs 1 (Benachrichtigung der Mitglieder der neuen Genossenschaft):** Spätestens binnen drei Monaten seit der Eintragung.
    * @key p17/abs1 -/
def mitteilungRechtzeitig (r : Regel) (eintragung t : Datum) : Wertung :=
  innerhalbMonate r eintragung t 3

/-- **§ 18 Abs 2 (Meldung der Gläubiger für Sicherheit):** Innerhalb von sechs Monaten nach der Veröffentlichung der Eintragung.
    * @key p18/abs2 -/
def glaeubigerMeldungRechtzeitig (r : Regel) (veroeffentlichung t : Datum) : Wertung :=
  innerhalbMonate r veroeffentlichung t 6

/-- **§ 3 Abs 4 Satz 2 (Verjährung der Ersatzansprüche):** Die Ansprüche verjähren in fünf Jahren seit dem Tag, an dem die Eintragung als bekannt gemacht gilt.
    Der Rahmen `r` bestimmt, ob das Ende verschoben wird (Kopf): ohne Verschiebung ist das Ende fest, mit ihr gelten beide Enden.
    * @key p3/abs4 -/
def klageNichtVerjaehrt (r : Regel) (bekanntmachung t : Datum) : Wertung :=
  if Datum.le bekanntmachung ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ((bekanntmachung.plusJahre 5)) then .offen
  else innerhalbMonate r bekanntmachung t 60

/-- **§ 3 Abs 1 Satz 1 (Mindestgeschäftsanteilskapital):** Ist ein Mindestkapital festgesetzt (`mindestAlt`), muss die Summe der Kapitalien der
    beteiligten Genossenschaften (`summeNeu`) es erreichen. Ohne Mindestkapital steht die Vorschrift der Spaltung nicht entgegen (`ja`).
    * @key p3/abs1/satz1 -/
def mindestkapitalSteht (summeNeu : Nat) (mindestAlt : Option Nat) : Wertung :=
  match mindestAlt with
  | none => .ja
  | some m => Wertung.ofBool (decide (m ≤ summeNeu))

/-! ## Beispiele und Sätze -/

/-- Beispiele für die Schlussbilanz: neun Monate genau, einen Tag darüber, ein Stichtag nach der Anmeldung, eine Anmeldung vor dem Inkrafttreten,
    und eine Anmeldung am 30. November, deren Grenze (28. Februar) klemmt. -/
theorem schlussbilanz_neun_monate :
    schlussbilanzRechtzeitig ⟨2026, 3, 28⟩ ⟨2026, 12, 28⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 3, 27⟩ ⟨2026, 12, 28⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨2026, 12, 29⟩ ⟨2026, 12, 28⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨2018, 6, 1⟩ ⟨2018, 7, 1⟩ = none ∧
    schlussbilanzRechtzeitig ⟨2018, 12, 31⟩ ⟨2019, 3, 29⟩ = some .ja ∧
    schlussbilanzRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 11, 30⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨2026, 2, 27⟩ ⟨2026, 11, 30⟩ = some .nein ∧
    schlussbilanzRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 11, 30⟩ = some .ja := by
  decide

/-- Beispiele für die Einreichung: einen Monat vor dem 27. März ist der 27. Februar die letzte Grenze; einen Monat vor dem 31. März ist es der 28. Februar
    (Monatsende), und danach ist es `nein`. -/
theorem genspaltg_einreichung_beispiele :
    einreichungRechtzeitig ⟨2026, 2, 27⟩ ⟨2026, 3, 27⟩ = .ja ∧
    einreichungRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 3, 27⟩ = .nein ∧
    einreichungRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 3, 31⟩ = .ja ∧
    einreichungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein ∧
    einreichungRechtzeitig ⟨2026, 3, 30⟩ ⟨2026, 3, 31⟩ = .nein ∧
    einreichungRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide

/-- Beispiele für die Mehrheiten: genau zwei Drittel reichen, eins von zwei nicht; neun Zehntel verlangen mehr; ohne Gruppen gibt es keine
    Spaltung zur Neugründung (`none`). -/
theorem genspaltg_mehrheit_grenzen :
    zweiDrittel 2 3 = some .ja ∧ zweiDrittel 59 90 = some .nein ∧ zweiDrittel 0 0 = none ∧
    neunZehntel 9 10 = some .ja ∧ neunZehntel 8 9 = some .nein ∧
    nichtVerhaeltniswahrend 9 10 true (2, 3) [(2, 3)] = some .ja ∧
    nichtVerhaeltniswahrend 8 10 true (2, 3) [(2, 3)] = some .nein ∧
    nichtVerhaeltniswahrend 9 10 false (0, 0) [] = none := by
  decide

/-- Beispiele für das Veto: ein Monat genau reicht, einen Tag weniger nicht; das Monatsende zählt als Monat (31. Jänner, Grenze 28. Februar). -/
theorem veto_abstand :
    vetoBeschluss ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 2 3 2 3 = some .ja ∧
    vetoBeschluss ⟨2026, 3, 10⟩ ⟨2026, 4, 9⟩ 2 3 2 3 = some .nein ∧
    vetoBeschluss ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ 2 3 2 3 = some .ja ∧
    vetoBeschluss ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ 2 3 2 3 = some .nein ∧
    vetoBeschluss ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ 0 0 0 0 = none := by
  decide

/-- Beispiele für die Sechs-Monate-Frist: am gleichen Tag im sechsten Monat noch rechtzeitig, am Tag darauf nicht. Fällt das rechnerische Ende
    (28. Februar 2027, ein Sonntag) auf einen freien Tag und rückt nach `Regel.zivilrecht` auf Montag, den 1. März 2027, ist dieser Montag das letzte Tag:
    er ist `ja`, danach `nein`. -/
theorem genspaltg_sechs_monate_beispiel :
    kuendigungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    kuendigungRechtzeitig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein ∧
    kuendigungRechtzeitig Regel.zivilrecht ⟨2026, 8, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧
    kuendigungRechtzeitig Regel.zivilrecht ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    kuendigungRechtzeitig Regel.zivilrecht ⟨2026, 8, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    innerhalbMonate Regel.zivilrecht ⟨2018, 6, 1⟩ ⟨2018, 7, 1⟩ 3 = .offen := by
  decide

/-- Ein Beispiel für die Auszahlung: Die Gläubiger sind befriedigt, aber die sechs Monate laufen noch; ist der Monat um, ist es zulässig. -/
theorem auszahlung_beispiel :
    auszahlungZulaessig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 8, 31⟩ .ja = .nein ∧
    auszahlungZulaessig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .ja = .ja ∧
    auszahlungZulaessig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .nein = .nein ∧
    auszahlungZulaessig Regel.zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .offen = .offen := by
  decide

/-- Ein Beschluss mit `ja` nach `zweiDrittel` hat mindestens zwei Drittel der abgegebenen Stimmen: `2 · abgegeben ≤ 3 · ja`. (Nur diese
    Richtung; die Umkehrung ist das Beispiel `genspaltg_mehrheit_grenzen`.) -/
theorem zweiDrittel_ja_impliziert (ja abgegeben : Nat) :
    zweiDrittel ja abgegeben = some .ja → 2 * abgegeben ≤ 3 * ja := by
  intro h
  unfold zweiDrittel at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    cases hc : decide (2 * abgegeben ≤ 3 * ja) with
    | true => exact of_decide_eq_true hc
    | false => simp [Wertung.ofBool, hc] at h

end AustrianLawLean.GenSpaltG.Spaltung
