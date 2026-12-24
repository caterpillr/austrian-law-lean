import AustrianLawLean.AktG.EinberufungFristen

/-!
# Aktiengesellschaft: Geschäfte mit nahestehenden Unternehmen und Personen (§ 95a AktG)

Bei **börsennotierten** Gesellschaften braucht ein großes Geschäft mit einer **nahestehenden** Person oder Firma (etwa einem beherrschenden Aktionär oder einem
Angehörigen eines Organmitglieds; der Begriff folgt den internationalen Rechnungslegungsstandards) die Zustimmung des Aufsichtsrats und bei besonders großen
die öffentliche Bekanntmachung. Das Modul erfasst die Schwellen, das Zusammenrechnen kleinerer Geschäfte, die Ausnahmen und die Inhalte der Veröffentlichung.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 95a (`NOR40254306`). Die Funktionen antworten ab dem 1. August 2023, davor `none`. § 95a gilt seit 10. Juni 2019 und ist auf Geschäfte anzuwenden, die nach dem 31. Juli 2019 abgeschlossen werden (§ 262 Abs 41); § 95a Abs 7 in der heutigen Fassung trat erst am 1. August 2023 in Kraft (§ 262 Abs 45). Das Modul rechnet die heutige Fassung darum erst ab diesem Tag.

Zitate:
* **§ 95a AktG:**
  * § 95a Abs 1: „In einer börsenotierten Gesellschaft bedarf ein wesentliches Geschäft mit nahestehenden Unternehmen oder Personen (nahestehenden Rechtsträgern) der Zustimmung des Aufsichtsrats (Abs. 4) sowie gegebenenfalls der öffentlichen Bekanntmachung (Abs. 5), sofern es sich nicht um einen der nach Abs. 6 oder 7 ausgenommenen Fälle handelt.“
  * § 95a Abs 2: „Der Begriff … nahestehende Unternehmen und Personen (nahestehende Rechtsträger) … hat dieselbe Bedeutung wie nach den internationalen Rechnungslegungsstandards, die gemäß der Verordnung (EG) Nr. 1606/2002 betreffend die Anwendung internationaler Rechnungslegungsstandards, ABl. Nr. L 243 vom 11.9.2002 S. 1, übernommen wurden.“
  * § 95a Abs 3 Satz 1: „Ein Geschäft ist wesentlich, wenn sein Wert fünf Prozent der Bilanzsumme der Gesellschaft übersteigt.“
  * § 95a Abs 3 Satz 2: „Dabei ist für das jeweilige Geschäftsjahr die Bilanzsumme aus jenem Jahresabschluss maßgeblich, welcher der ordentlichen Hauptversammlung des vorangegangenen Geschäftsjahres vorzulegen war (§ 104 Abs. 1).“
  * § 95a Abs 3 Satz 3: „Bei einem Mutterunternehmen, das einen Konzernabschluss zu erstellen hat, tritt an die Stelle der Bilanzsumme die Summe der entsprechenden Vermögenswerte im Konzernabschluss.“
  * § 95a Abs 3 Satz 4: „Werden innerhalb eines Geschäftsjahres mit demselben nahestehenden Rechtsträger mehrere Geschäfte geschlossen, die bei isolierter Betrachtung nicht wesentlich wären, so sind ihre Werte zusammenzurechnen.“
  * § 95a Abs 4 Satz 1: „An der Abstimmung über die Erteilung der Zustimmung des Aufsichtsrats dürfen jene Mitglieder, die in Bezug auf das Geschäft als nahestehende Personen anzusehen sind, nicht teilnehmen.“
  * § 95a Abs 4 Satz 2: „Die Vorbereitung der Entscheidung des Aufsichtsrats und die Überwachung ihrer Ausführung können einem Ausschuss übertragen werden.“
  * § 95a Abs 5 Satz 1: „Übersteigt der Wert eines Geschäfts im Sinn des Abs. 1 zehn Prozent der Bilanzsumme gemäß Abs. 3, so hat es der Vorstand spätestens zum Zeitpunkt seines Abschlusses auf die in § 107 Abs. 3 vorgesehene Weise öffentlich bekannt zu machen.“
  * § 95a Abs 5 Satz 2: „Die Bekanntmachung muss jedenfalls die Namen der nahestehenden Rechtsträger, das Datum des Geschäfts sowie den Hinweis enthalten, dass nähere Informationen über das Geschäft auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft verfügbar sind.“
  * § 95a Abs 5 Satz 3: „Diese Informationen umfassen zumindest die Art des Verhältnisses zu den nahestehenden Rechtsträgern, deren Namen, das Datum und den Wert des Geschäfts sowie alle weiteren für die Beurteilung notwendigen Angaben, ob das Geschäft aus Sicht der Gesellschaft und aller Aktionäre, die keine nahestehenden Rechtsträger sind, angemessen und vernünftig ist.“
  * § 95a Abs 5 Satz 4: „Die Informationen müssen bis zum Ende des Geschäftsjahres, das nach dem Abschluss des betreffenden Geschäfts zu laufen beginnt, auf der Internetseite der Gesellschaft zugänglich sein.“
  * § 95a Abs 6 Satz 1: „Ein im gewöhnlichen Geschäftsbetrieb und zu marktüblichen Bedingungen geschlossenes Geschäft im Sinn des Abs. 1 bedarf weder der Zustimmung des Aufsichtsrats nach Abs. 4 noch der öffentlichen Bekanntmachung nach Abs. 5.“
  * § 95a Abs 6 Satz 2: „Der Aufsichtsrat hat ein internes Verfahren festzulegen, in dem regelmäßig zu bewerten ist, ob diese Voraussetzungen erfüllt sind.“
  * § 95a Abs 6 Satz 3: „An dieser Bewertung dürfen die nahestehenden Rechtsträger nicht teilnehmen.“
  * § 95a Abs 7 Satz 1: „Soweit die Satzung nichts Anderes bestimmt, bedürfen auch die folgenden Geschäfte im Sinn des Abs. 1 keiner Zustimmung des Aufsichtsrats nach Abs. 4 und keiner öffentlichen Bekanntmachung nach Abs. 5:“
  * § 95a Abs 7 Z 1 Satz 1: „Geschäfte zwischen der Gesellschaft“
  * § 95a Abs 7 Z 1 lit a: „und einem inländischen Tochterunternehmen;“
  * § 95a Abs 7 Z 1 lit b: „und einem ausländischen Tochterunternehmen, sofern es sich um ein hundertprozentiges Tochterunternehmen oder um ein Tochterunternehmen handelt, an dem kein anderer der Gesellschaft nahestehender Rechtsträger beteiligt ist;“
  * § 95a Abs 7 Z 1 lit c: „und einem ausländischen Tochterunternehmen, an dem ein anderer der Gesellschaft nahestehender Rechtsträger beteiligt ist, sofern im ausländischen Recht Vorschriften zum angemessenen Schutz der Interessen der Gesellschaft, des Tochterunternehmens und ihrer Aktionäre, die keine nahestehenden Rechtsträger sind, bei derartigen Geschäften vorgesehen sind;“
  * § 95a Abs 7 Z 2: „Geschäfte, die einer Zustimmung oder Ermächtigung der Hauptversammlung bedürfen, insbesondere nach diesem Bundesgesetz, nach dem EU-Umgründungsgesetz, nach dem Gesellschafterausschlussgesetz, nach dem SE-Gesetz, nach dem Spaltungsgesetz, nach dem Übernahmegesetz oder nach dem Umwandlungsgesetz;“
  * § 95a Abs 7 Z 3: „Geschäfte betreffend die Vergütung der Mitglieder des Vorstands oder des Aufsichtsrats, die entsprechend der Vergütungspolitik der Gesellschaft (§§ 78a, 78b und 98a) gewährt oder geschuldet werden;“
  * § 95a Abs 7 Z 4: „Geschäfte von CRR-Kreditinstituten gemäß § 1a Abs. 1 Z 1 BWG auf der Grundlage von Maßnahmen der zuständigen Aufsichts- oder Abwicklungsbehörde, welche dem Schutz der Stabilität des CRR-Kreditinstituts dienen;“
  * § 95a Abs 7 Z 5: „Geschäfte, die allen Aktionären unter den gleichen Bedingungen angeboten werden und bei denen die Gleichbehandlung aller Aktionäre und der Schutz der Interessen der Gesellschaft gewährleistet sind.“
  * § 95a Abs 8: „Die Gesellschaft muss auch wesentliche Geschäfte (Abs. 3) zwischen ihr nahestehenden Rechtsträgern und ihren Tochterunternehmen öffentlich bekannt machen (Abs. 5), sofern es sich nicht um einen der nach Abs. 6 oder 7 ausgenommenen Fälle handelt.“
  * § 95a Abs 9: „Sonstige gesetzliche Zustimmungspflichten des Aufsichtsrats bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: ‚AktG §95a‘ keine Rechtssätze; Suche ‚nahestehende Personen UND Aktiengesellschaft UND Zustimmung‘ ohne
Rechtssatz, elf Entscheidungstexte, keiner zu § 95a. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `tochterBekanntmachung95a`: Abs 8 nennt ‚wesentliche Geschäfte (Abs. 3)‘ (5 %) und zugleich die Bekanntmachung ‚(Abs. 5)‘, die erst über 10 % vorgesehen ist. Zwischen 5 % und 10 % bleibt das
  Ergebnis offen.
* `ersteUeberschreitung95a`: Das Gesetz sagt nur, dass die Werte zusammenzurechnen sind. Die Funktion nennt das Geschäft, mit dem die Summe 5 % übersteigt; ob danach neu gezählt wird, ist
  nicht geregelt. Ausgenommene Geschäfte (Abs 6, 7) lässt der Aufrufer weg.
* `bekanntmachungErforderlich95a`: Abs 3 Satz 4 rechnet für die Wesentlichkeit zusammen; Abs 5 spricht vom Wert ‚eines Geschäfts‘. Übersteigt nur die Summe 10 %, ist das Ergebnis offen.
* `zustimmungErforderlich95a`: Die Rechtsfolge eines ohne Zustimmung geschlossenen Geschäfts regelt § 95a nicht; die Funktion sagt nur, ob sie erforderlich ist.

## Befunde

* **Die Schwellen sind echte Überschreitungen (`schwellen_grenze95a`):** genau 5 % genügt noch nicht.
* **Die Bilanzsumme ist die des vorletzten Jahres (`basis_beispiele95a`).**
* **Viele kleine Geschäfte mit derselben Person zählen zusammen (`zusammenrechnung_beispiele95a`).**
* **Übliche und marktgerechte Geschäfte und eine lange Liste von Fällen sind ausgenommen (`ausnahmen_beispiele95a`).**
* **Wer veröffentlichen muss, braucht erst recht die Zustimmung (`bekanntmachung_nur_mit_zustimmung95a`).**

**Annahmen:** (1) Wert und Bilanzsumme sind in Cent gegeben. (2) Ob jemand nahestehend ist, ist eine Wertung. (3) Die Geschäftsjahre folgen lückenlos.

## Nicht modelliert

* Die Begriffsbestimmung nach den Rechnungslegungsstandards, die Bekanntmachung selbst (§ 107 Abs 3, `EinberufungFristen`), frühere Fassungen.
* @nicht-modelliert p95a/abs2: Verweist für den Begriff nahestehend auf internationale Rechnungslegungsstandards.
* @nicht-modelliert p95a/abs6/satz2: Pflicht des Aufsichtsrats, ein internes Bewertungsverfahren festzulegen.
* @nicht-modelliert p95a/abs9: Lässt andere Zustimmungspflichten unberührt; keine eigene Prüfung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 95a AktG | `schwellen_grenze95a`, `zusammenrechnung_beispiele95a`, `ausnahmen_beispiele95a`, `verfahren_beispiele95a`

namespace AustrianLawLean.AktG.NahestehendeGeschaefte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)

/-- Beginn der gelesenen Fassung des § 95a. -/
def fassung95a : Datum := ⟨2023, 8, 1⟩

/-! ## Wesentlichkeit (§ 95a Abs 3) -/

/-- **§ 95a Abs 3 Satz 2:** Aus welchem Geschäftsjahr stammt die maßgebliche Bilanzsumme für ein Geschäft im Geschäftsjahr `gj`? Aus dem Jahresabschluss, der der
    ordentlichen Hauptversammlung des vorangegangenen Geschäftsjahrs vorzulegen war: dieser betrifft wieder ein Jahr davor, also `gj - 2`.
    * @key p95a/abs3/satz2 -/
def massgeblichesGeschaeftsjahr95a (gj : Nat) : Nat := gj - 2

/-- **§ 95a Abs 3 Satz 3:** Bei einem Mutterunternehmen mit Konzernabschlusspflicht tritt die Summe der entsprechenden Vermögenswerte im Konzernabschluss an die
    Stelle der Bilanzsumme (Cent).
    * @key p95a/abs3/satz3 -/
def basis95a (bilanzsumme : Nat) (konzernVermoegenswerteBeiMutterMitKonzernabschlusspflicht : Option Nat) : Nat :=
  match konzernVermoegenswerteBeiMutterMitKonzernabschlusspflicht with
  | some k => k
  | none => bilanzsumme

/-- Übersteigt der Wert `p` Prozent der Basis? Genau `p` Prozent übersteigt nicht. -/
def uebersteigt (p wert basis : Nat) : Bool := decide (basis * p < wert * 100)

/-- **§ 95a Abs 3 Satz 4:** Summe der Werte, die bei isolierter Betrachtung nicht wesentlich wären (Geschäfte desselben Geschäftsjahrs mit demselben
    nahestehenden Rechtsträger; ausgenommene Geschäfte hat der Aufrufer schon weggelassen).
    * @key p95a/abs3/satz4 -/
def summeNichtWesentlicher95a (werte : List Nat) (basis : Nat) : Nat := (werte.filter (fun w => !uebersteigt 5 w basis)).sum

/-- Nummer (ab 0) des ersten nicht wesentlichen Geschäfts in zeitlicher Folge, mit dem die Summe 5 % übersteigt. -/
def ersteUeberschreitungAb (basis : Nat) : List Nat → Nat → Nat → Option Nat
  | [], _, _ => none
  | w :: rest, i, summe =>
    if uebersteigt 5 w basis then ersteUeberschreitungAb basis rest (i + 1) summe
    else if uebersteigt 5 (summe + w) basis then some i else ersteUeberschreitungAb basis rest (i + 1) (summe + w)

/-- **§ 95a Abs 3 Satz 4:** Mit welchem Geschäft wird die Zusammenrechnung wesentlich (`none`: nie)? Einzeln wesentliche Geschäfte zählen nicht mit.
    * @key p95a/abs3/satz4 -/
def ersteUeberschreitung95a (werte : List Nat) (basis : Nat) : Option Nat := ersteUeberschreitungAb basis werte 0 0

/-! ## Ausnahmen (§ 95a Abs 6 und 7) -/

/-- **§ 95a Abs 6 Satz 1:** Ausgenommen ist ein Geschäft im gewöhnlichen Geschäftsbetrieb **und** zu marktüblichen Bedingungen.
    * @key p95a/abs6/satz1 -/
def ausnahmeAbs6_95a (gewoehnlicherGeschaeftsbetrieb marktueblich : Wertung) : Wertung := Wertung.und gewoehnlicherGeschaeftsbetrieb marktueblich

/-- **§ 95a Abs 6 Satz 3:** Dürfen die nahestehenden Rechtsträger an der Bewertung teilnehmen? Nein.
    * @key p95a/abs6/satz3 -/
def bewertungsteilnahme95a (tag : Datum) (istNahestehend : Bool) : Option Ausgang :=
  seitTag fassung95a tag (if istNahestehend then .ausgeschlossen else .nichtGeregelt)

/-- Die Merkmale der Ausnahmen des Abs 7. -/
structure Lage7 where
  /-- Z 1 lit a: Geschäft mit einem inländischen Tochterunternehmen. -/
  inlandsTochter : Bool
  /-- Z 1 lit b und c: Geschäft mit einem ausländischen Tochterunternehmen. -/
  auslandsTochter : Bool
  /-- Ist es ein hundertprozentiges Tochterunternehmen? -/
  hundertprozentig : Bool
  /-- Ist ein anderer der Gesellschaft nahestehender Rechtsträger an der Tochter beteiligt? -/
  andererNahestehenderBeteiligt : Bool
  /-- Z 1 lit c: Sieht das ausländische Recht angemessenen Schutz vor? -/
  auslandsrechtSchuetzt : Wertung
  /-- Z 2: Braucht das Geschäft eine Zustimmung oder Ermächtigung der Hauptversammlung? -/
  hauptversammlungNoetig : Bool
  /-- Z 3: Vergütung von Vorstand oder Aufsichtsrat entsprechend der Vergütungspolitik. -/
  verguetungNachPolitik : Bool
  /-- Z 4: CRR-Kreditinstitut, Maßnahme der Aufsicht oder Abwicklungsbehörde zum Schutz seiner Stabilität. -/
  crrStabilitaetsmassnahme : Bool
  /-- Z 5: allen Aktionären zu gleichen Bedingungen angeboten. -/
  allenAktionaerenGleichAngeboten : Bool
  /-- Z 5: Sind Gleichbehandlung und Schutz der Gesellschaft gewährleistet? -/
  gleichbehandlungGewaehrleistet : Wertung

/-- **§ 95a Abs 7:** Ist das Geschäft ausgenommen? Bestimmt die Satzung anderes (‚Soweit die Satzung nichts Anderes bestimmt‘), ist das offen.
    * @key p95a/abs7/satz1
    * @key p95a/abs7/z1/satz1
    * @key p95a/abs7/z1/lita
    * @key p95a/abs7/z1/litb
    * @key p95a/abs7/z1/litc
    * @key p95a/abs7/z2
    * @key p95a/abs7/z3
    * @key p95a/abs7/z4
    * @key p95a/abs7/z5 -/
def ausnahmeAbs7_95a (satzungBestimmtAnderes : Bool) (l : Lage7) : Wertung :=
  if satzungBestimmtAnderes then .offen else
    Wertung.oder (if l.inlandsTochter then .ja else .nein)
      (Wertung.oder
        (if !l.auslandsTochter then .nein
         else if l.hundertprozentig || !l.andererNahestehenderBeteiligt then .ja else l.auslandsrechtSchuetzt)
        (Wertung.oder (if l.hauptversammlungNoetig || l.verguetungNachPolitik || l.crrStabilitaetsmassnahme then .ja else .nein)
          (if l.allenAktionaerenGleichAngeboten then l.gleichbehandlungGewaehrleistet else .nein)))

/-! ## Zustimmung und Bekanntmachung (§ 95a Abs 1, 5 und 8) -/

/-- Negation einer Wertung. -/
def nicht (w : Wertung) : Wertung :=
  match w with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- **§ 95a Abs 1 und 3:** Braucht das Geschäft die Zustimmung des Aufsichtsrats? Börsennotierte Gesellschaft, Wert über 5 % der Basis (bei Zusammenrechnung
    die Summe) und keine Ausnahme (`ausgenommen`: Abs 6 oder Abs 7, `Wertung.oder`).
    * @key p95a/abs1
    * @key p95a/abs3/satz1 -/
def zustimmungErforderlich95a (tag : Datum) (boersenotiert : Bool) (wert basis : Nat) (ausgenommen : Wertung) : Option Wertung :=
  seitTag fassung95a tag (if boersenotiert && uebersteigt 5 wert basis then nicht ausgenommen else .nein)

/-- **§ 95a Abs 5 Satz 1:** Muss öffentlich bekannt gemacht werden? Wie die Zustimmung, aber erst über 10 % der Basis. `einzelwert` ist der Wert des Geschäfts,
    `zusammengerechnet` die nach Abs 3 Satz 4 zusammengerechnete Summe mit diesem Geschäft. Übersteigt schon der Einzelwert 10 %, gilt er; übersteigt nur die
    Summe, ist offen, weil Abs 5 vom Wert ‚eines Geschäfts‘ spricht.
    * @key p95a/abs5/satz1 -/
def bekanntmachungErforderlich95a (tag : Datum) (boersenotiert : Bool) (einzelwert zusammengerechnet basis : Nat) (ausgenommen : Wertung) : Option Wertung :=
  seitTag fassung95a tag (
    if !boersenotiert then .nein
    else if uebersteigt 10 einzelwert basis then nicht ausgenommen
    else if uebersteigt 10 zusammengerechnet basis then (match ausgenommen with | .ja => .nein | _ => .offen)
    else .nein)

/-- **§ 95a Abs 5 Satz 1:** Rechtzeitig, wenn spätestens zum Zeitpunkt des Abschlusses (Zeitpunkte als laufende Zahlen).
    * @key p95a/abs5/satz1 -/
def bekanntmachungRechtzeitig95a (tag : Datum) (bekanntGemacht abgeschlossen : Nat) : Option Bool :=
  seitTag fassung95a tag (decide (bekanntGemacht ≤ abgeschlossen))

/-- **§ 95a Abs 8:** Geschäft zwischen einem nahestehenden Rechtsträger und einem Tochterunternehmen: Muss die Gesellschaft es bekannt machen? Der Absatz
    verweist für ‚wesentlich‘ auf Abs 3 (5 %), für die Bekanntmachung auf Abs 5 (10 %): über 10 % ja, bis 5 % nein, dazwischen offen.
    * @key p95a/abs8 -/
def tochterBekanntmachung95a (tag : Datum) (boersenotiert : Bool) (wert basis : Nat) (ausgenommen : Wertung) : Option Wertung :=
  seitTag fassung95a tag (
    if !(boersenotiert && uebersteigt 5 wert basis) then .nein
    else if uebersteigt 10 wert basis then nicht ausgenommen
    else match ausgenommen with
      | .ja => .nein
      | _ => .offen)

/-- Mindestangaben der Bekanntmachung (Abs 5 Satz 2). -/
inductive Meldung95a where
  | namenDerNahestehenden
  | datumDesGeschaefts
  | hinweisAufInternetseite
  deriving DecidableEq, Repr

/-- **§ 95a Abs 5 Satz 2:** Was fehlt in der Bekanntmachung?
    * @key p95a/abs5/satz2 -/
def fehlendeMeldungsangaben95a (tag : Datum) (enthalten : List Meldung95a) : Option (List Meldung95a) :=
  seitTag fassung95a tag (([.namenDerNahestehenden, .datumDesGeschaefts, .hinweisAufInternetseite] : List Meldung95a).filter
    (fun a => !enthalten.contains a))

/-- Informationen auf der Internetseite (Abs 5 Satz 3). -/
inductive Information95a where
  | artDesVerhaeltnisses
  | namen
  | datum
  | wert
  | angabenZurAngemessenheit
  deriving DecidableEq, Repr

/-- **§ 95a Abs 5 Satz 3:** Was fehlt auf der Internetseite?
    * @key p95a/abs5/satz3 -/
def fehlendeInformationen95a (tag : Datum) (enthalten : List Information95a) : Option (List Information95a) :=
  seitTag fassung95a tag (([.artDesVerhaeltnisses, .namen, .datum, .wert, .angabenZurAngemessenheit] : List Information95a).filter
    (fun a => !enthalten.contains a))

/-- **§ 95a Abs 5 Satz 4:** Bis zum Ende welchen Geschäftsjahrs muss die Information im Netz stehen? Bis zum Ende des Geschäftsjahrs, das nach dem Abschluss
    zu laufen beginnt, also dem auf das Geschäftsjahr des Abschlusses folgenden.
    * @key p95a/abs5/satz4 -/
def internetBisEndeGeschaeftsjahr95a (tag : Datum) (geschaeftsjahrDesAbschlusses : Nat) : Option Nat :=
  seitTag fassung95a tag (geschaeftsjahrDesAbschlusses + 1)

/-! ## Aufsichtsrat (§ 95a Abs 4) -/

/-- **§ 95a Abs 4 Satz 1:** Darf ein Aufsichtsratsmitglied über die Zustimmung mitstimmen? Nein, wenn es in Bezug auf das Geschäft nahestehend ist; sonst sagt
    der Satz nichts.
    * @key p95a/abs4/satz1 -/
def stimmverbotAufsichtsrat95a (tag : Datum) (mitgliedNahestehend : Wertung) : Option Ausgang :=
  seitTag fassung95a tag (match mitgliedNahestehend with | .ja => .ausgeschlossen | .nein => .nichtGeregelt | .offen => .offen)

/-- Aufgaben rund um die Entscheidung. -/
inductive Aufgabe95a where
  | vorbereitung
  | entscheidung
  | ueberwachung
  deriving DecidableEq, Repr

/-- **§ 95a Abs 4 Satz 2:** Kann die Aufgabe einem Ausschuss übertragen werden? Vorbereitung und Überwachung ja; für die Entscheidung sagt der Satz nichts.
    * @key p95a/abs4/satz2 -/
def ausschussUebertragung95a (tag : Datum) (a : Aufgabe95a) : Option Ausgang :=
  seitTag fassung95a tag (match a with | .entscheidung => .nichtGeregelt | _ => .besteht)

/-! ## Sätze -/

/-- **5 % und 10 % an der Grenze** (Basis 100 Mio €): genau 5 Mio braucht keine Zustimmung, ein Cent mehr schon; genau 10 Mio keine Bekanntmachung. -/
theorem schwellen_grenze95a :
    zustimmungErforderlich95a fassung95a true 500000000 10000000000 .nein = some .nein ∧
    zustimmungErforderlich95a fassung95a true 500000001 10000000000 .nein = some .ja ∧
    bekanntmachungErforderlich95a fassung95a true 1000000000 1000000000 10000000000 .nein = some .nein ∧
    bekanntmachungErforderlich95a fassung95a true 1000000001 1000000001 10000000000 .nein = some .ja ∧
    bekanntmachungErforderlich95a fassung95a true 600000000 1000000001 10000000000 .nein = some .offen ∧
    bekanntmachungErforderlich95a fassung95a true 600000000 1000000001 10000000000 .ja = some .nein ∧
    bekanntmachungErforderlich95a fassung95a true 600000000 1000000000 10000000000 .nein = some .nein ∧
    bekanntmachungErforderlich95a fassung95a false 1100000000 1100000000 10000000000 .nein = some .nein ∧
    bekanntmachungErforderlich95a fassung95a true 1100000000 1100000000 10000000000 .offen = some .offen ∧
    bekanntmachungErforderlich95a ⟨2023, 7, 31⟩ true 1100000000 1100000000 10000000000 .nein = none ∧
    zustimmungErforderlich95a fassung95a false 900000000 10000000000 .nein = some .nein ∧
    zustimmungErforderlich95a fassung95a true 900000000 10000000000 .ja = some .nein ∧
    zustimmungErforderlich95a fassung95a true 900000000 10000000000 .offen = some .offen ∧
    zustimmungErforderlich95a ⟨2023, 7, 31⟩ true 900000000 10000000000 .nein = none := by decide

/-- **Jahre und Konzern:** Ein Geschäft 2027 misst sich am Abschluss für 2025 (vorgelegt in der Hauptversammlung 2026); bei Konzernabschlusspflicht an den
    Konzernvermögenswerten. -/
theorem basis_beispiele95a :
    massgeblichesGeschaeftsjahr95a 2027 = 2025 ∧ basis95a 100 none = 100 ∧ basis95a 100 (some 300) = 300 := by decide

/-- **Zusammenrechnen** (Basis 100 Mio, Schwelle 5 Mio): 2, 2 und 2 Mio: mit dem dritten Geschäft (Nummer 2) wird es wesentlich; ein einzeln wesentliches zählt
    nicht mit. -/
theorem zusammenrechnung_beispiele95a :
    ersteUeberschreitung95a [200000000, 200000000, 200000000] 10000000000 = some 2 ∧
    ersteUeberschreitung95a [200000000, 900000000, 200000000] 10000000000 = none ∧
    ersteUeberschreitung95a [200000000, 900000000, 200000000, 200000000] 10000000000 = some 3 ∧
    ersteUeberschreitung95a [300000000, 200000000] 10000000000 = none ∧ ersteUeberschreitung95a [] 10000000000 = none ∧
    summeNichtWesentlicher95a [200000000, 900000000, 200000000] 10000000000 = 400000000 := by decide

/-- **Ausnahmen** (Abs 6 und 7). -/
theorem ausnahmen_beispiele95a :
    ausnahmeAbs6_95a .ja .ja = .ja ∧ ausnahmeAbs6_95a .ja .nein = .nein ∧ ausnahmeAbs6_95a .offen .ja = .offen ∧
    ausnahmeAbs7_95a false ⟨true, false, false, true, .nein, false, false, false, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, true, true, true, .nein, false, false, false, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, true, false, false, .nein, false, false, false, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, true, false, true, .nein, false, false, false, false, .nein⟩ = .nein ∧
    ausnahmeAbs7_95a false ⟨false, true, false, true, .ja, false, false, false, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, false, false, false, .nein, true, false, false, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, false, false, false, .nein, false, true, false, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, false, false, false, .nein, false, false, true, false, .nein⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, false, false, false, .nein, false, false, false, true, .ja⟩ = .ja ∧
    ausnahmeAbs7_95a false ⟨false, false, false, false, .nein, false, false, false, true, .offen⟩ = .offen ∧
    ausnahmeAbs7_95a false ⟨false, false, false, false, .nein, false, false, false, false, .ja⟩ = .nein ∧
    ausnahmeAbs7_95a true ⟨true, false, false, false, .nein, false, false, false, false, .nein⟩ = .offen := by decide

/-- **Tochter, Bekanntmachung, Informationen, Aufsichtsrat.** -/
theorem verfahren_beispiele95a :
    tochterBekanntmachung95a fassung95a true 700000000 10000000000 .nein = some .offen ∧
    tochterBekanntmachung95a fassung95a true 700000000 10000000000 .ja = some .nein ∧
    tochterBekanntmachung95a fassung95a true 1100000000 10000000000 .nein = some .ja ∧
    tochterBekanntmachung95a fassung95a true 500000000 10000000000 .nein = some .nein ∧
    tochterBekanntmachung95a fassung95a false 1100000000 10000000000 .nein = some .nein ∧
    bekanntmachungRechtzeitig95a fassung95a 3 3 = some true ∧ bekanntmachungRechtzeitig95a fassung95a 4 3 = some false ∧
    fehlendeMeldungsangaben95a fassung95a [.datumDesGeschaefts] = some [.namenDerNahestehenden, .hinweisAufInternetseite] ∧
    fehlendeInformationen95a fassung95a [.namen, .datum, .wert, .artDesVerhaeltnisses] = some [.angabenZurAngemessenheit] ∧
    internetBisEndeGeschaeftsjahr95a fassung95a 2027 = some 2028 ∧
    stimmverbotAufsichtsrat95a fassung95a .ja = some .ausgeschlossen ∧ stimmverbotAufsichtsrat95a fassung95a .nein = some .nichtGeregelt ∧
    stimmverbotAufsichtsrat95a fassung95a .offen = some .offen ∧ ausschussUebertragung95a fassung95a .vorbereitung = some .besteht ∧
    ausschussUebertragung95a fassung95a .ueberwachung = some .besteht ∧ ausschussUebertragung95a fassung95a .entscheidung = some .nichtGeregelt ∧
    bewertungsteilnahme95a fassung95a true = some .ausgeschlossen ∧ bewertungsteilnahme95a fassung95a false = some .nichtGeregelt := by decide

/-- **Bekanntmachung nach dem Einzelwert setzt auch die Zustimmung voraus:** Muss ein Geschäft wegen seines Einzelwerts bekannt gemacht werden, braucht es auch
    die Zustimmung (10 % liegt über 5 %). -/
theorem bekanntmachung_nur_mit_zustimmung95a (b : Bool) (w s g : Nat) (a : Wertung) (hw : uebersteigt 10 w g = true)
    (h : bekanntmachungErforderlich95a fassung95a b w s g a = some .ja) : zustimmungErforderlich95a fassung95a b w g a = some .ja := by
  have hd : Datum.lt fassung95a fassung95a = false := by decide
  have h5 : uebersteigt 5 w g = true := by
    simp only [uebersteigt, decide_eq_true_eq] at hw ⊢; omega
  cases b
  · simp [bekanntmachungErforderlich95a, seitTag, hd] at h
  · simp [bekanntmachungErforderlich95a, seitTag, hd, hw] at h
    simp [zustimmungErforderlich95a, seitTag, hd, h5, h]

/-- **Grenzen:** erster Tag der Fassung; Einzelgeschäfte knapp unter und über 5 %, Tochtergeschäfte zwischen 5 und 10 %. -/
theorem grenzen95a :
    zustimmungErforderlich95a ⟨2023, 8, 1⟩ true 900000000 10000000000 .nein = some .ja ∧
    ersteUeberschreitung95a [450000000, 100000000] 10000000000 = some 1 ∧ ersteUeberschreitung95a [550000000] 10000000000 = none ∧
    summeNichtWesentlicher95a [550000000, 450000000] 10000000000 = 450000000 ∧
    tochterBekanntmachung95a fassung95a true 550000000 10000000000 .nein = some .offen ∧
    tochterBekanntmachung95a fassung95a true 950000000 10000000000 .nein = some .offen ∧
    fehlendeInformationen95a fassung95a [] = some [.artDesVerhaeltnisses, .namen, .datum, .wert, .angabenZurAngemessenheit] := by decide

end AustrianLawLean.AktG.NahestehendeGeschaefte
