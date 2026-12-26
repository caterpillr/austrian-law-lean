import AustrianLawLean.URG.Verfahren
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Wer für die versäumte Reorganisation haftet und wer nicht (§§ 22, 25 bis 28 URG)

Fassung: RIS, Unternehmensreorganisationsgesetz (Gesetzesnummer `10003479`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 22 (`NOR40119981`), § 25 (`NOR40045395`), § 26 (`NOR12039452`), § 27 (`NOR12039453`), § 28 (`NOR40119982`).

Warnt der Abschlussprüfer vor schlechten Kennzahlen, soll die Geschäftsführung rasch ein Reorganisationsverfahren beantragen. Tut sie es nicht und wird die Gesellschaft in den nächsten zwei Jahren insolvent, haftet jede Person mit bis zu 100 000 Euro. Die Kennzahlen und die Haftung nach § 22 Abs 1 rechnet `URG.Reorganisation`. Hier geht es darum, wen es trifft und was davor schützt:

* **Wer überstimmt wird, haftet nicht.** Hat der Aufsichtsrat oder die Gesellschafterversammlung die nötige Zustimmung verweigert, haften die, die dagegen gestimmt haben.
* **Ein Gutachten schützt,** wenn es sofort eingeholt wird und keinen Bedarf an einer Reorganisation findet.
* **Der nächste Abschluss schützt,** wenn der Prüfer nicht mehr warnt.
* **Der Gegenbeweis schützt:** Die Firma wurde aus anderen Gründen insolvent.
* **Klagen kann nur der Insolvenzverwalter.**
* **Banken, Versicherungen und Leasinggesellschaften sind ausgenommen** (§ 2): Für ihre Organe gibt es diese Haftung nicht. Alle Funktionen unten setzen voraus, dass das Gesetz gilt; `wessenOrgan` und `haftetStattdessen` fragen danach.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 1 bis 31 URG (Justiz, VwGH, VfGH):
* **OGH RS0120441** (ECLI:AT:OGH0002:2005:RS0120441, 6 Ob 269/05k): Der Beweis nach § 27 gelingt »sowohl durch den Nachweis, dass die Insolvenz auch bei rechtzeitiger Antragstellung nicht vermieden hätte werden können als auch durch den Nachweis, dass betriebswirtschaftlich sinnvolle außergerichtliche Reorganisationsmaßnahmen - wenn auch letztlich erfolglos - vorgenommen wurden«. In diesem Fall fehlten Jahresabschluss und Prüfauftrag (§ 22 Abs 1 Z 2); der Beweis stand trotzdem offen.
* **OGH RS0120442** (ECLI:AT:OGH0002:2005:RS0120442, 6 Ob 269/05k): Auf Verschulden kommt es nicht an, siehe `URG.Reorganisation`.
* **OLG Wien RW0000581** (ECLI:AT:OLG0009:2003:RW0000581, 3 R 49/03b) betrifft nur, welches Gericht bei einem Geschäftsführer im Ausland zuständig ist.

**Materialien** (734 BlgNR XX. GP, Erläuterungen zu §§ 22 und 25 bis 28; Bericht des Justizausschusses, 813 BlgNR XX. GP): Haften zwei Geschäftsführer zusammen für zwei Millionen Schilling, dann haften auch die ablehnenden Mitglieder des Aufsichtsrats zusammen nur für zwei Millionen, ‚unabhängig davon, wie viele diese sind‘. Das Gutachten darf auch der Prüfer des Jahresabschlusses schreiben. § 26 Abs 3 hilft nur, wenn wirklich ein Prüfer beauftragt wurde.

## Befunde

* **Mehr Neinstimmen, nicht mehr Haftung** (`urg_gesamtumfang`): Was alle Ablehnenden zusammen zahlen, hängt an der Zahl der Geschäftsführer.
* **Wer sich der Stimme enthält, haftet nicht** (`urg_ablehnende`), auch wenn der Vorschlag daran scheitert.
* **Einen Prüfer nicht zu beauftragen hilft nie** (`urg_weiterer_abschluss`).
* **Der Verzicht der Gesellschaft ist wirkungslos** (`urg_geltendmachung`), ebenso die Aufrechnung mit offenem Gehalt.

## Spannungen

### Ein ernster Rettungsversuch ohne Gericht genügt als Gegenbeweis

**Art:** Höchstgericht

**Wortlaut:** § 27: „Die Haftung entfällt, wenn bewiesen wird, daß die Insolvenz aus anderen Gründen als wegen der Unterlassung der Reorganisation eingetreten ist.“ (`NOR12039453`)

**Materialien:** 734 BlgNR XX. GP zu § 27 dachten enger: nur wenn die Insolvenz ‚auf außergewöhnliche, nicht zu erwartende Umstände zurückzuführen war‘ und die Kennzahlen zu Unrecht warnten.

**Rechtsprechung:** Der OGH hält das für zu eng (6 Ob 269/05k, RS0120441): Es genügt, dass die Insolvenz auch mit einem Verfahren gekommen wäre oder dass jemand sinnvolle Schritte außerhalb des Gerichts versucht hat.

**Modell:** `entlastet` nimmt die Sicht als Eingabe; `urg_gegenbeweis` zeigt den Fall, in dem sich die beiden unterscheiden.

## Auslegung

* **§ 22 Abs 1, zwei Jahre:** Gerechnet wird vom Antrag auf Eröffnung zurück. Der gleich bezeichnete Tag zwei Jahre davor zählt mit. Kam der Bericht am Tag des Antrags, ist es `offen`: Das Gesetz sagt „vor dem Antrag“, und Zeit zum Handeln war kaum.
* **§ 22 Abs 2:** „unternehmerisch tätige eingetragene Personengesellschaften“ sind die OG und die KG. Haben sie mehrere vertretungsbefugte Gesellschafter und ist keiner davon ein Mensch, haften die Organe aller. Ein Mensch, der nicht vertreten darf, ändert daran nichts.
* **§ 25 Satz 1:** Befreit wird nur, wer selbst vorgeschlagen hat, oder wer eine wirksame Weisung bekam. An einen Vorstand einer AG gibt es keine solche Weisung (§ 70 Abs 1 AktG); ob sie wirksam war, ist Eingabe. Fehlte der Jahresabschluss (§ 22 Abs 1 Z 2), passt der Zweck nicht, weil der Vorschlag daran nichts ändert; der Wortlaut „so haftet es nicht“ unterscheidet aber nicht: `offen`.
* **§ 25 Satz 2, „in dem sich aus dieser Bestimmung ergebenden Gesamtumfang“:** Verwiesen wird auf § 22 Abs 1, nicht auf Abs 3. Es zählen daher alle Mitglieder des Vertretungsorgans, so auch das Beispiel der Materialien.
* **§ 26 Abs 1 und 3** setzen den Bericht des Prüfers voraus. Sie helfen nur gegen Z 1, nicht gegen den fehlenden Abschluss (Z 2).
* **§ 26 Abs 2:** Geht das Gutachten auf einen der fünf Punkte nicht ein, sagt das Gesetz keine Folge: `offen`.
* **§ 26 Abs 3:** Warnt der Prüfer nicht, obwohl die Kennzahlen wieder schlecht sind, hilft der Wortlaut. Die Materialien gehen davon aus, dass sie besser wurden: `offen`. Läuft die Prüfung noch, ebenso.
* **§ 27, Beweislast:** Beweisen muss, wer haften soll („wenn bewiesen wird“). Gelingt der Beweis nicht, ist das in `Beweis` ein `nein`, und die Haftung bleibt. `offen` heißt nur, dass noch nicht entschieden ist, ob er gelingt.
* **§ 28 Abs 2** nennt nur die juristische Person. Für die Personengesellschaft des § 22 Abs 2 ist es `offen`, ebenso die Aufrechnung mit Forderungen, die erst gegen die Insolvenzmasse entstanden sind.

## Zeitlicher Bereich

Fassung ab 1. August 2010 (§§ 22, 28; davor war vom Konkurs und Ausgleich die Rede, `NOR40070519`, `NOR12039454`). Die 100 000 Euro stehen seit 1. Jänner 2002 in § 22 (`NOR40022160`) und seit 1. Jänner 2004 in § 25; davor eine Million Schilling (`NOR12039448`, `NOR12039451`). `inZweiJahren` gibt für Anträge vor dem 1. August 2010 kein Ergebnis, die übrigen Funktionen haben kein Datum. Auf ältere Fälle sind sie nicht anzuwenden, vor allem nicht `zusammen` mit seinen 100 000 Euro. Die Grenze von 100 000 Euro in § 22 gilt für Verhalten der Mitglieder des Organs nach dem 31. Dezember 2001 (Art. 96 Z 28 BGBl. I Nr. 98/2001, `NOR40022161`).

## Nicht modelliert

* Welche Gesellschaft prüfpflichtig ist (§§ 221, 268 UGB) und wann die Verjährung eintritt; das URG sagt dazu nichts.
* @nicht-modelliert p22/abs4: Andere Ansprüche, etwa wegen eines verspäteten Insolvenzantrags (§ 69 IO), bleiben daneben bestehen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 25 bis 28 URG (Haftung der Organe: Zweijahresfrist, Personengesellschaft, Aufsichtsrat und Gesellschafter, Gutachten, Gegenbeweis, Geltendmachung), OGH RS0120441 | `urg_zwei_jahre`, `urg_wessen_organ`, `urg_ausgenommen_haftung`, `urg_befreit`, `urg_ablehnende`, `urg_gesamtumfang`, `urg_gutachten`, `urg_weiterer_abschluss`, `urg_gegenbeweis`, `urg_haftung_bleibt`, `urg_geltendmachung`

namespace AustrianLawLean.URG.Haftung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.URG.Reorganisation (hoechstbetragCent)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zeitraum und betroffene Organe (§ 22) -/

/-- Die beiden Gründe der Haftung nach § 22 Abs 1. -/
inductive Grund where
  /-- Z 1: Der Prüfer hat gewarnt, und niemand hat das Verfahren rechtzeitig beantragt oder gehörig fortgesetzt. -/
  | warnung
  /-- Z 2: Der Jahresabschluss oder der Auftrag an den Prüfer fehlte oder kam zu spät. -/
  | abschluss
  deriving DecidableEq, Repr

/-- **§ 22 Abs 1:** Liegt das Ereignis in den letzten zwei Jahren vor dem Antrag auf Eröffnung eines Insolvenzverfahrens? Antrag vor August 2010: kein Ergebnis.
    * @key p22/abs1 -/
def inZweiJahren (antrag ereignis : Datum) : Option Wertung :=
  if Datum.lt antrag ⟨2010, 8, 1⟩ then none
  else if ereignis = antrag then some .offen
  else some (Wertung.ofBool (Datum.lt ereignis antrag && Datum.le (monateZurueck antrag 24) ereignis))

/-- Ein persönlich haftender Gesellschafter. -/
structure Komplementaer where
  /-- Ein Mensch, keine Gesellschaft. -/
  mensch : Bool
  /-- Darf die Gesellschaft vertreten. -/
  vertritt : Bool
  deriving DecidableEq, Repr

/-- Wer insolvent geworden ist. -/
inductive Rechtstraeger where
  /-- Juristische Person, etwa GmbH oder AG. -/
  | juristischePerson
  /-- Offene Gesellschaft oder Kommanditgesellschaft, mit ihren persönlich haftenden Gesellschaftern. -/
  | personengesellschaft (komplementaere : List Komplementaer)
  /-- Ein Einzelunternehmer oder sonst jemand. -/
  | andere
  deriving DecidableEq, Repr

/-- Wessen Organmitglieder haften können. -/
inductive Betroffen where
  /-- Die der insolventen Gesellschaft selbst. -/
  | eigenesOrgan
  /-- Die der Gesellschaft, die persönlich haftet und vertritt, etwa der GmbH in der GmbH & Co KG. -/
  | organDesKomplementaers
  /-- Niemand nach § 22. -/
  | niemand
  /-- Hängt davon ab, ob das Unternehmen nach § 2 ausgenommen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 22 Abs 1, 2:** Wessen Organ kann haften? `ausgenommen`: Ist das Unternehmen nach § 2 ausgenommen (`URG.Verfahren.ausgenommen`)? Dann niemand. `none`: eine Personengesellschaft ohne persönlich haftenden Gesellschafter oder ohne einen, der vertreten darf.
    * @key p22/abs1
    * @key p22/abs2/satz1
    * @key p22/abs2/satz2 -/
def wessenOrgan (ausgenommen : Wertung) (pruefpflichtig betreibtUnternehmen : Bool) (r : Rechtstraeger) : Option Betroffen :=
  let nachParagraph22 : Option Betroffen := match r with
  | .personengesellschaft ks =>
    if !ks.any (·.vertritt) then none
    else if ks.any fun k => k.vertritt && k.mensch then some .niemand
    else some (if pruefpflichtig && betreibtUnternehmen then .organDesKomplementaers else .niemand)
  | .juristischePerson => some (if pruefpflichtig && betreibtUnternehmen then .eigenesOrgan else .niemand)
  | .andere => some .niemand
  nachParagraph22.map fun b => match ausgenommen with
    | .ja => .niemand
    | .nein => b
    | .offen => if b = .niemand then .niemand else .offen

/-! ## Aufsichtsrat und Gesellschafter (§ 25) -/

/-- Was jemand aus der Geschäftsführung versucht hat. -/
structure Versuch where
  /-- Hat die Einleitung des Verfahrens vorgeschlagen. -/
  vorgeschlagen : Bool
  /-- `none`: Aufsichtsrat und Gesellschafter mussten nicht zustimmen. Sonst, ob sie es taten. -/
  zustimmung : Option Bool
  /-- Bekam wirksam die Weisung, das Verfahren nicht einzuleiten. -/
  wirksameWeisung : Bool
  deriving DecidableEq, Repr

/-- **§ 25 Satz 1:** Ist das Mitglied der Geschäftsführung befreit? Bei fehlendem Abschluss höchstens `offen`.
    * @key p25/t1/satz1 -/
def befreit (g : Grund) (v : Versuch) : Wertung :=
  if (v.vorgeschlagen && v.zustimmung == some false) || v.wirksameWeisung then
    match g with
    | .warnung => .ja
    | .abschluss => .offen
  else .nein

/-- Wie sich jemand im Aufsichtsrat oder in der Gesellschafterversammlung verhalten hat. -/
inductive Stimme where
  /-- Für das Verfahren. -/
  | dafuer
  /-- Enthalten oder nicht abgestimmt. -/
  | enthalten
  /-- Gegen das Verfahren. -/
  | dagegen
  /-- Hat die Weisung mit erteilt, es nicht einzuleiten. -/
  | weisung
  deriving DecidableEq, Repr

/-- **§ 25 Satz 2:** Haftet diese Person anstelle der Geschäftsführung? Nur wenn die Geschäftsführung nach Satz 1 befreit ist und sonst nach § 22 Abs 1 haften würde (`haftungNach22`): Das Gesetz gilt (§ 2), die Gesellschaft ist prüfpflichtig und insolvent, der Prüfer hatte in den zwei Jahren davor gewarnt oder der Abschluss fehlte, und weder Gutachten noch Gegenbeweis helfen (§§ 26, 27).
    * @key p25/t1/satz2 -/
def haftetStattdessen (haftungNach22 geschaeftsfuehrungBefreit : Wertung) : Stimme → Wertung
  | .dafuer | .enthalten => .nein
  | .dagegen | .weisung => haftungNach22.und geschaeftsfuehrungBefreit

/-- **§ 25 Satz 2 mit § 22 Abs 1:** Wie viel die Ablehnenden zusammen höchstens zahlen, in Cent: nicht mehr als die ungedeckten Schulden, nicht mehr als 100 000 Euro je Mitglied der Geschäftsführung und nicht mehr als 100 000 Euro je Ablehnendem.
    * @key p25/t1/satz2 -/
def zusammen (ungedeckt geschaeftsfuehrer ablehnende : Nat) : Nat :=
  min ungedeckt (min (geschaeftsfuehrer * hoechstbetragCent) (ablehnende * hoechstbetragCent))

/-! ## Gutachten und weiterer Abschluss (§ 26) -/

/-- Worauf das Gutachten eingehen muss (§ 26 Abs 2). -/
inductive Punkt where
  /-- Z 1: ob das Unternehmen voraussichtlich fortbesteht. -/
  | fortbestand
  /-- Z 2: ob der Bestand gefährdet ist. -/
  | gefaehrdung
  /-- Z 3: warum trotz der Kennzahlen kein Bedarf besteht. -/
  | gruende
  /-- Z 4: ob es stille Reserven gibt. -/
  | stilleReserven
  /-- Z 5: ob Beschlüsse wie eine Kapitalerhöhung gefasst oder ein Vertrag zur Abdeckung der Verluste geschlossen wurde. -/
  | beschluesse
  deriving DecidableEq, Repr

/-- Alle fünf Punkte. -/
def allePunkte : List Punkt := [.fortbestand, .gefaehrdung, .gruende, .stilleReserven, .beschluesse]

/-- **§ 26 Abs 1, 2:** Schützt das Gutachten vor der Haftung nach Z 1? `sofort`: unverzüglich nach dem Bericht des Prüfers eingeholt. `befugt`: Wer es schrieb, darf den Jahresabschluss dieser Gesellschaft prüfen.
    * @key p26/abs1
    * @key p26/abs2 -/
def gutachtenSchuetzt (sofort : Wertung) (befugt verneintBedarf : Bool) (behandelt : List Punkt) : Wertung :=
  (sofort.und (Wertung.ofBool (befugt && verneintBedarf))).und (if allePunkte.all behandelt.contains then .ja else .offen)

/-- Was mit dem nächsten Jahresabschluss in den zwei Jahren geschah. -/
inductive Weiterer where
  /-- Kein Prüfer wurde beauftragt. -/
  | nichtBeauftragt
  /-- Die Prüfung läuft noch. -/
  | laeuft
  /-- Der Prüfer hat wieder gewarnt. -/
  | warnung
  /-- Der Prüfer hat nicht gewarnt, die Kennzahlen sind besser. -/
  | keineWarnung
  /-- Der Prüfer hat nicht gewarnt, obwohl die Kennzahlen wieder schlecht sind. -/
  | warnungUnterblieben
  deriving DecidableEq, Repr

/-- **§ 26 Abs 3:** Schützt der weitere Abschluss vor der Haftung nach Z 1?
    * @key p26/abs3 -/
def weitererSchuetzt : Weiterer → Wertung
  | .nichtBeauftragt | .warnung => .nein
  | .keineWarnung => .ja
  | .laeuft | .warnungUnterblieben => .offen

/-! ## Gegenbeweis (§ 27) -/

/-- Was bewiesen ist. Beweisen muss es, wer haften soll: Gelingt es nicht, ist es `nein`. -/
structure Beweis where
  /-- Die Insolvenz wäre auch gekommen, wenn das Verfahren rechtzeitig beantragt worden wäre. -/
  auchMitVerfahren : Wertung
  /-- Es gab betriebswirtschaftlich sinnvolle Schritte zur Rettung ohne Gericht, wenn auch ohne Erfolg. -/
  rettungsversuch : Wertung
  /-- Außergewöhnliche, unerwartete Umstände waren die Ursache, und die Kennzahlen hatten zu Unrecht gewarnt. -/
  aussergewoehnlich : Wertung
  deriving DecidableEq, Repr

/-- Welcher Ansicht man folgt. -/
inductive Sicht where
  /-- OGH 6 Ob 269/05k. -/
  | rechtsprechung
  /-- Die Erläuterungen zur Regierungsvorlage. -/
  | materialien
  deriving DecidableEq, Repr

/-- **§ 27:** Entfällt die Haftung, weil die Insolvenz andere Gründe hatte?
    * @key p27/t1 -/
def entlastet (s : Sicht) (b : Beweis) : Wertung :=
  match s with
  | .materialien => b.aussergewoehnlich
  | .rechtsprechung => b.aussergewoehnlich.oder (b.auchMitVerfahren.oder b.rettungsversuch)

/-- **§§ 25 bis 27:** Bleibt die Haftung eines Mitglieds der Geschäftsführung bestehen, wenn ein Grund nach § 22 Abs 1 vorliegt? Gutachten und weiterer Abschluss zählen nur gegen Z 1. Vertreten mehrere die Gesellschaft gemeinsam, muss dieses Mitglied das Verfahren außerdem abgelehnt haben (§ 22 Abs 3, `URG.Reorganisation.haftetPerson`).
    * @key p26/abs1
    * @key p27/t1 -/
def bleibt (g : Grund) (befreiung gutachten weiterer gegenbeweis : Wertung) : Wertung :=
  let kennzahlen := match g with
    | .warnung => gutachten.oder weiterer
    | .abschluss => .nein
  (befreiung.oder (kennzahlen.oder gegenbeweis)).nicht

/-! ## Geltendmachung (§ 28) -/

/-- Wer klagen will. -/
inductive Klaeger where
  /-- Masseverwalter im Konkursverfahren. -/
  | masseverwalter
  /-- Sanierungsverwalter im Sanierungsverfahren mit Eigenverwaltung. -/
  | sanierungsverwalter
  /-- Die Gesellschaft selbst. -/
  | gesellschaft
  /-- Ein Gläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- **§ 28 Abs 1:** Darf diese Person die Haftung geltend machen?
    * @key p28/abs1 -/
def klagen : Klaeger → Ausgang
  | .masseverwalter | .sanierungsverwalter => .besteht
  | .gesellschaft | .glaeubiger => .ausgeschlossen

/-- **§ 28 Abs 2 Satz 1:** Kann die Gesellschaft auf den Anspruch verzichten?
    * @key p28/abs2/satz1 -/
def verzicht (juristischePerson : Bool) : Ausgang := if juristischePerson then .ausgeschlossen else .offen

/-- **§ 28 Abs 2 Satz 2:** Darf, wer haftet, eine eigene Forderung aufrechnen? `gegenMasse`: Sie richtet sich nicht gegen die Gesellschaft aus der Zeit davor, sondern entstand erst gegen die Insolvenzmasse.
    * @key p28/abs2/satz2 -/
def aufrechnen (juristischePerson gegenMasse : Bool) : Ausgang := if juristischePerson && !gegenMasse then .ausgeschlossen else .offen

/-! ## Beispiele und Sätze -/

/-- **§ 22 Abs 1:** Insolvenzantrag am 2. März 2026: Eine Warnung ab 2. März 2024 zählt, eine vom 1. März 2024 nicht mehr. -/
theorem urg_zwei_jahre :
    let z := inZweiJahren ⟨2026, 3, 2⟩
    z ⟨2024, 3, 1⟩ = some .nein ∧ z ⟨2024, 3, 2⟩ = some .ja ∧ z ⟨2026, 3, 1⟩ = some .ja ∧ z ⟨2026, 3, 2⟩ = some .offen ∧ z ⟨2026, 3, 3⟩ = some .nein ∧
    inZweiJahren ⟨2010, 7, 31⟩ ⟨2010, 3, 1⟩ = none ∧ inZweiJahren ⟨2010, 8, 1⟩ ⟨2010, 3, 1⟩ = some .ja := by
  decide

/-- **§ 22 Abs 2:** Bei der GmbH & Co KG haften die Geschäftsführer der GmbH. Vertritt auch ein Mensch, der persönlich haftet, haftet nach § 22 niemand. -/
theorem urg_wessen_organ :
    let w := wessenOrgan .nein true true
    w .juristischePerson = some .eigenesOrgan ∧ w (.personengesellschaft [⟨false, true⟩]) = some .organDesKomplementaers ∧ w (.personengesellschaft [⟨false, true⟩, ⟨true, true⟩]) = some .niemand ∧
    w (.personengesellschaft [⟨false, true⟩, ⟨true, false⟩]) = some .organDesKomplementaers ∧ w (.personengesellschaft []) = none ∧ w (.personengesellschaft [⟨true, false⟩]) = none ∧ w .andere = some .niemand ∧
    wessenOrgan .nein false true .juristischePerson = some .niemand ∧ wessenOrgan .nein true false .juristischePerson = some .niemand ∧ wessenOrgan .nein false true (.personengesellschaft [⟨false, true⟩]) = some .niemand ∧ wessenOrgan .nein true false (.personengesellschaft [⟨false, true⟩]) = some .niemand := by
  decide

/-- **§ 2 mit § 22:** Für die Geschäftsführer einer Leasing-GmbH gibt es diese Haftung nicht. Ist nicht geklärt, ob das Unternehmen ausgenommen ist, bleibt es offen. -/
theorem urg_ausgenommen_haftung :
    (Verfahren.ausgenommen .finanzinstitut ⟨2026, 12, 26⟩).map (wessenOrgan · true true .juristischePerson) = some (some .niemand) ∧
    (Verfahren.ausgenommen .anderes ⟨2026, 12, 26⟩).map (wessenOrgan · true true .juristischePerson) = some (some .eigenesOrgan) ∧
    wessenOrgan .offen true true .juristischePerson = some .offen ∧ wessenOrgan .offen false true .juristischePerson = some .niemand ∧ wessenOrgan .ja true true (.personengesellschaft []) = none := by
  decide

/-- **§ 25 Satz 1:** Der Vorschlag allein genügt nicht: Die Zustimmung muss nötig gewesen und verweigert worden sein. Eine wirksame Weisung befreit immer. -/
theorem urg_befreit :
    let b := befreit .warnung
    b ⟨true, some false, false⟩ = .ja ∧ b ⟨true, none, false⟩ = .nein ∧ b ⟨true, some true, false⟩ = .nein ∧ b ⟨false, some false, false⟩ = .nein ∧ b ⟨false, none, true⟩ = .ja ∧
    befreit .abschluss ⟨true, some false, false⟩ = .offen ∧ befreit .abschluss ⟨true, some true, false⟩ = .nein := by
  decide

/-- **§ 25 Satz 2:** Es haften nur Neinstimmen und wer die Weisung erteilt hat, und nur, wenn die Geschäftsführung befreit ist und sonst haften würde. -/
theorem urg_ablehnende :
    haftetStattdessen .ja .ja .dagegen = .ja ∧ haftetStattdessen .ja .ja .weisung = .ja ∧ haftetStattdessen .ja .nein .dagegen = .nein ∧ haftetStattdessen .ja .offen .dagegen = .offen ∧ haftetStattdessen .nein .ja .dagegen = .nein ∧
    (∀ h b, haftetStattdessen h b .enthalten = .nein ∧ haftetStattdessen h b .dafuer = .nein) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, fun _ _ => ⟨rfl, rfl⟩⟩

/-- **§ 25 Satz 2:** Stimmen mindestens so viele dagegen, wie es Geschäftsführer gibt, ändert jede weitere Neinstimme nichts am Gesamtbetrag. Bei zwei Geschäftsführern und einer Million Euro ungedeckter Schulden sind es zusammen 200 000 Euro, ob zwei oder fünf dagegen waren. -/
theorem urg_gesamtumfang :
    (∀ u g a, g ≤ a → zusammen u g a = zusammen u g g) ∧ zusammen 100000000 2 2 = 20000000 ∧ zusammen 100000000 2 5 = 20000000 ∧ zusammen 100000000 2 1 = 10000000 ∧ zusammen 5000000 2 5 = 5000000 := by
  refine ⟨fun u g a h => ?_, by decide, by decide, by decide, by decide⟩
  simp only [zusammen, hoechstbetragCent]
  omega

/-- **§ 26 Abs 1, 2:** Das Gutachten schützt nur, wenn es sofort eingeholt wurde, von einem befugten Prüfer stammt und den Bedarf verneint. Fehlt einer der fünf Punkte, ist es `offen`. -/
theorem urg_gutachten :
    gutachtenSchuetzt .ja true true allePunkte = .ja ∧ gutachtenSchuetzt .nein true true allePunkte = .nein ∧ gutachtenSchuetzt .offen true true allePunkte = .offen ∧ gutachtenSchuetzt .ja false true allePunkte = .nein ∧ gutachtenSchuetzt .ja true false allePunkte = .nein ∧
    (∀ p ∈ allePunkte, gutachtenSchuetzt .ja true true (allePunkte.erase p) = .offen) ∧ gutachtenSchuetzt .ja true true [.gefaehrdung, .gruende, .stilleReserven, .beschluesse] = .offen ∧ gutachtenSchuetzt .ja true true [.fortbestand, .gefaehrdung, .gruende, .stilleReserven] = .offen ∧ gutachtenSchuetzt .nein true true [] = .nein := by
  decide

/-- **§ 26 Abs 3:** Ohne Auftrag an einen Prüfer bleibt es bei der Haftung, ebenso wenn er wieder warnt. -/
theorem urg_weiterer_abschluss :
    weitererSchuetzt .nichtBeauftragt = .nein ∧ weitererSchuetzt .warnung = .nein ∧ weitererSchuetzt .keineWarnung = .ja ∧ weitererSchuetzt .laeuft = .offen ∧ weitererSchuetzt .warnungUnterblieben = .offen := by
  decide

/-- **§ 27:** Die Geschäftsführerin hat mit der Bank ernsthaft umgeschuldet, vergeblich. Nach dem OGH haftet sie nicht, nach den Materialien schon. -/
theorem urg_gegenbeweis :
    let umgeschuldet : Beweis := ⟨.nein, .ja, .nein⟩
    entlastet .rechtsprechung umgeschuldet = .ja ∧ entlastet .materialien umgeschuldet = .nein ∧ entlastet .rechtsprechung ⟨.ja, .nein, .nein⟩ = .ja ∧ entlastet .materialien ⟨.ja, .nein, .nein⟩ = .nein ∧
    entlastet .rechtsprechung ⟨.nein, .nein, .nein⟩ = .nein ∧ entlastet .rechtsprechung ⟨.nein, .nein, .ja⟩ = .ja ∧ entlastet .materialien ⟨.nein, .nein, .ja⟩ = .ja := by
  decide

/-- **§§ 25 bis 27:** Gegen den fehlenden Jahresabschluss hilft kein Gutachten, wohl aber der Gegenbeweis. -/
theorem urg_haftung_bleibt :
    bleibt .warnung .nein .nein .nein .nein = .ja ∧ bleibt .warnung .nein .ja .nein .nein = .nein ∧ bleibt .warnung .nein .nein .ja .nein = .nein ∧ bleibt .warnung .ja .nein .nein .nein = .nein ∧ bleibt .warnung .nein .offen .nein .nein = .offen ∧
    bleibt .abschluss .nein .ja .ja .nein = .ja ∧ bleibt .abschluss .nein .nein .nein .ja = .nein ∧ bleibt .abschluss (befreit .abschluss ⟨true, some false, false⟩) .nein .nein .nein = .offen := by
  decide

/-- **§ 28:** Nur der Verwalter klagt. Ein Verzicht der GmbH wirkt nicht, und der Geschäftsführer kann sein offenes Gehalt nicht gegenrechnen. -/
theorem urg_geltendmachung :
    klagen .masseverwalter = .besteht ∧ klagen .sanierungsverwalter = .besteht ∧ klagen .gesellschaft = .ausgeschlossen ∧ klagen .glaeubiger = .ausgeschlossen ∧
    verzicht true = .ausgeschlossen ∧ verzicht false = .offen ∧ aufrechnen true false = .ausgeschlossen ∧ aufrechnen true true = .offen ∧ aufrechnen false false = .offen := by
  decide

end AustrianLawLean.URG.Haftung
