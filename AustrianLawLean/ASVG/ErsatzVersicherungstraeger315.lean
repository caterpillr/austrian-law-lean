import AustrianLawLean.Grundlagen.Fristende

/-!
# Ersatzansprüche und Zusammenarbeit der Versicherungsträger (§§ 315 bis 323 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`):
§ 315 (`NOR40211085`), § 316 (`NOR12093848`), § 317 (`NOR12093849`), § 318 (`NOR40211086`), § 319 (`NOR12093851`),
§ 319a (`NOR40245134`), § 320 (`NOR12093855`), § 320b (`NOR12093857`), § 321 (`NOR40276445`), § 322 (`NOR40211089`),
§ 322a (`NOR40211675`), § 322b (`NOR40211090`), § 323 (`NOR12093861`).

Wer in der Kranken- und der Unfallversicherung die Kosten eines Arbeitsunfalls am Ende trägt (§§ 315 bis 319), der Pauschbetrag
zwischen ÖGK und AUVA (§ 319a), die allgemeine Frist zwischen Versicherungsträgern (§ 320b), Verwaltungshilfe (§ 321),
Verpflegskosten (§ 322) und zwei Ausgleichskonten der Krankenversicherung (§§ 322a, 322b). § 319a: Eine Abfrage zum 1. Juli 2027
liefert dieselbe Dokumentnummer.

Zitate:
* **§ 315 ASVG:** „ab dem ersten Tag der fünften Woche nach dem Arbeitsunfall beziehungsweise nach dem Beginn der Berufskrankheit“.
* **§ 316 Abs 1 ASVG:** „in den ersten vier Wochen nach dem Arbeitsunfall beziehungsweise nach dem Beginn der Berufskrankheit“.
* **§ 317 Abs 2 ASVG:** „so entfällt jede Ersatzpflicht zwischen dem Träger der Krankenversicherung und dem Träger der Unfallversicherung
  für die Aufwendungen der Kranken(Heil)behandlung.“
* **§ 319 Abs 2 ASVG:** „Der Ersatzanspruch ist ausgeschlossen, wenn er nicht spätestens sechs Monate nach Beendigung der Leistungen
  bei dem zum Ersatz Verpflichteten geltend gemacht wird.“
* **§ 319a Abs 1 ASVG:** „zwischen diesen Versicherungsträgern sind die §§ 315 bis 319 nicht anzuwenden.“
* **§ 320b ASVG:** „bei sonstigem Verlust des Anspruches binnen sechs Jahren von dem Tag an, an dem der Versicherungsträger die letzte
  Leistung erbracht hat, geltend zu machen.“
* **§ 321 Abs 1 Satz 2 ASVG:** „Die Versicherungsträger haben Anträge und Meldungen, die bei ihnen für andere Versicherungsträger
  einlangen, fristwahrend weiterzuleiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. 12. 2026, Justiz, je Paragraph §§ 315 bis 322b: je 0 Treffer (nur Rechtssätze unter der Norm; Volltext nicht durchsucht).
Zu § 323 (2 Treffer): RS0072870 (Subsidiarität der Sozialhilfe) und RS0126283 (Regresskonkurrenz zwischen Sozialversicherungs- und
Sozialhilfeträger gegenüber Dritten); beide liegen außerhalb der hier gerechneten Bestimmungen. VwGH und VfGH nicht abgefragt.

## Spannungen

Keine belegte Spannung festgestellt.

## Befunde

Keine.

## Annahmen

1. Tag 1 ist der Tag nach dem Unfall oder nach dem Beginn der Berufskrankheit; die ersten vier Wochen sind die Tage 1 bis 28,
   die fünfte Woche beginnt mit Tag 29. Der Unfalltag selbst (Tag 0) zählt zu den ersten vier Wochen.
2. Fristenden an Samstag, Sonntag oder Feiertag sind offen (ob sie rücken, sagt der Text nicht).
3. §§ 317 Abs 3 und 318 (Vereinbarungen über Pauschbeträge) gelten nur zwischen Trägern, für die § 319a Abs 1 die §§ 315 bis 319
   nicht ausschließt; die Funktionen dazu fragen das nicht noch einmal.
4. § 322a Abs 2 Satz 1 sagt nicht, wie gerundet wird; das Modell rundet kaufmännisch (halbe Hundertstel auf), siehe
   `erhoehungHundertstel`. ‚Produkt der Erhöhungsprozentsätze‘ liest es als Produkt der Faktoren 1 + Prozentsatz.

Überlebende Mutanten (`tools/mutiere.py`), alle ohne Unterschied auf gültigen Eingaben: in `saldo`, `zuweisung`,
`einzahlung` und `ausgleich` ergeben die Zweige bei Gleichheit denselben Betrag (nur bei Summe 0 mit positivem Einzelbetrag,
was nicht vorkommt, wichen sie ab).

## Nicht modelliert

* Fristverlängerungen und Hemmungen des Frühjahrs 2020 (COVID-19). Ob sie §§ 319, 320b erfassen, ist nicht geprüft; bei § 320b
  (sechs Jahre ab der letzten Leistung) können sie heute noch erheblich sein.
* § 317 Abs 4 (Verweis auf § 193 ohne eigene Rechtsfolge), § 323 (Vorbehalt), § 320 (aufgehoben).
* § 319a Abs 2 Sätze 3 und 4 (Kriterien und Kundmachung der Festsetzung durch den Dachverband).
* § 322a Abs 2 Sätze 4 bis 6 (Berechnung der Jahressätze nach KAKuG alter Fassung und § 447f; die Prozentsätze sind hier Eingaben),
  § 322a Abs 1.
* § 322b Abs 2 Satz 4 (getrennte Verwaltung der Mittel beim Dachverband).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 315 bis 323 ASVG | `kv_traegt_bis_tag_28`, `ersatz_ohne_unfall_gedeckelt`, `oegk_auva_nicht_verrechnet`

namespace AustrianLawLean.ASVG.ErsatzVersicherungstraeger315

open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Kranken- und Unfallversicherung (§§ 315 bis 317) -/

/-- Die beiden Träger. -/
inductive Traeger where
  | krankenversicherung
  | unfallversicherung
  deriving DecidableEq, Repr

/-- §§ 315, 316 Abs 1: Wer die Aufwendungen für Krankenbehandlung und wiederkehrende Geldleistungen am Ende trägt. Zwischen ÖGK
    und AUVA gelten die §§ 315 bis 319 nicht (§ 319a Abs 1): keine Antwort. `tag` zählt
    ab dem Arbeitsunfall oder dem Beginn der Berufskrankheit: bis Tag 28 die Krankenversicherung (§ 316 Abs 1), ab Tag 29 die
    Unfallversicherung (§ 315).
    @key 10008147/p315/t1
    @key 10008147/p316/abs1 -/
def traegtAmEnde (oegkUndAuva : Bool) (tag : Nat) : Option Traeger :=
  if oegkUndAuva then none else some (if tag ≤ 28 then .krankenversicherung else .unfallversicherung)

/-- Wer in der Sache ersetzt: die Unfallversicherung an die Krankenversicherung ab Tag 29, umgekehrt davor. -/
def ersetzt (oegkUndAuva : Bool) (zahltZunaechst : Traeger) (tag : Nat) : Option Traeger :=
  (traegtAmEnde oegkUndAuva tag).filter (· ≠ zahltZunaechst)

/-- § 316 Abs 2: Stellt sich nachträglich heraus, dass die Krankheit nicht Folge eines Arbeitsunfalles ist, ersetzt die
    Krankenversicherung die Aufwendungen der Unfallversicherung, höchstens die Aufwendungen für die entsprechenden Leistungen der
    Krankenversicherung (Cent). `none`: zwischen ÖGK und AUVA (§ 319a Abs 1).
    @key 10008147/p316/abs2 -/
def ersatzOhneArbeitsunfall (oegkUndAuva : Bool) (aufwandUV entsprechendKV : Nat) : Option Nat :=
  if oegkUndAuva then none else some (min aufwandUV entsprechendKV)

/-- Was in einem Kalendertag der Behandlung geleistet wurde (§ 317 Abs 1). -/
inductive Tagesleistung where
  /-- Weder Krankengeld noch Anstaltspflege (lit a). -/
  | keine
  /-- Krankengeld (lit b). -/
  | krankengeld
  /-- Anstaltspflege (lit c); `krankengeldAnspruch`: es besteht ein Anspruch auf Krankengeld, das sonst gebührte. -/
  | anstaltspflege (krankengeldAnspruch : Bool) (aufwandCent : Nat)
  deriving DecidableEq, Repr

/-- § 317 Abs 1 und 2: Ersatz je Kalendertag der Behandlung (Cent, mit Bruchteilen): halbes, anderthalbfaches oder
    eindreiviertelfaches Krankengeld (`kg`, § 141 Abs 1); Anstaltspflege ohne Krankengeldanspruch: die Aufwendungen dafür. Tritt
    während der Behandlung überhaupt keine Arbeitsunfähigkeit ein, entfällt die Ersatzpflicht (Abs 2). `none`: zwischen ÖGK und
    AUVA (§ 319a Abs 1) oder unmögliche Eingabe (Krankengeld oder Anspruch darauf ohne Arbeitsunfähigkeit).
    @key 10008147/p317/abs1/satz1
    @key 10008147/p317/abs1/lita
    @key 10008147/p317/abs1/litb
    @key 10008147/p317/abs1/litc
    @key 10008147/p317/abs2 -/
def ersatzJeTag (oegkUndAuva arbeitsunfaehigkeitEingetreten : Bool) (kg : Nat) (t : Tagesleistung) : Option Rat :=
  if oegkUndAuva then none
  else match arbeitsunfaehigkeitEingetreten, t with
    | false, .keine => some 0
    | false, .anstaltspflege false _ => some 0
    | false, _ => none
    | true, .keine => some ((kg : Rat) / 2)
    | true, .krankengeld => some ((kg : Rat) * 3 / 2)
    | true, .anstaltspflege true _ => some ((kg : Rat) * 7 / 4)
    | true, .anstaltspflege false a => some (a : Rat)

/-- § 317 Abs 3: Einzelabrechnung nur, wenn das Ministerium sie wegen geringer Fallzahl zulässt (`none`: dann wird einzeln
    abgerechnet). Sonst vereinbaren die Träger vierteljährliche (4 je Jahr) Pauschbeträge der Unfall- an die
    Krankenversicherung, samt Fälligkeit, Geltungsdauer und Auflösungsgründen.
    @key 10008147/p317/abs3/satz1
    @key 10008147/p317/abs3/satz2
    @key 10008147/p317/abs3/satz3 -/
def vereinbarungUeberPauschbetraege (zugelassen : Bool) : Option (Traeger × Nat) :=
  if zugelassen then none else some (.unfallversicherung, 4)

/-- § 317 Abs 5: Bei der Krankenversicherung nach § 472 Abs 1 und 2 (§§ 315 bis 319 entsprechend) tritt ein Sechzigstel des
    Monatsentgelts an die Stelle des Krankengeldes.
    @key 10008147/p317/abs5 -/
def bemessungKrankengeld (versichertNach472 : Bool) (krankengeld monatsentgelt : Nat) : Rat :=
  if versichertNach472 then (monatsentgelt : Rat) / 60 else krankengeld

/-! ## Vereinbarung durch das Ministerium (§ 318) -/

/-- § 318 Abs 1: Frist in Monaten: sechs ab Wirksamkeitsbeginn des ASVG (Z 1), drei nach Ablauf einer Vereinbarung (Z 2).
    @key 10008147/p318/abs1/z1
    @key 10008147/p318/abs1/z2 -/
def abschlussfristMonate (nachAblauf : Bool) : Nat := if nachAblauf then 3 else 6

/-- § 318 Abs 1: Das Ministerium bestimmt den Inhalt, wenn die Vereinbarung nicht binnen der Frist zustande kommt. `abschluss`:
    Tag der Vereinbarung oder keiner bis `heute`. Am Wochenende rückt das Ende nicht sicher (offen).
    @key 10008147/p318/abs1/satz1 -/
def ministeriumBestimmt (nachAblauf : Bool) (beginn : Datum) (abschluss : Option Datum) (heute : Datum) : Wertung :=
  let ende := beginn.plusMonate (abschlussfristMonate nachAblauf)
  match abschluss with
  | some d => (rechtzeitigMitOderOhneVerschiebung ende d).nicht
  | none => (rechtzeitigMitOderOhneVerschiebung ende heute).nicht

/-- § 318 Abs 2: Der vom Ministerium bestimmte Inhalt gilt nicht mehr, sobald eine Vereinbarung der Träger nach § 317 Abs 3 in Kraft ist.
    @key 10008147/p318/abs2 -/
def bestimmterInhaltGilt (eigeneVereinbarungInKraft : Bool) : Bool := !eigeneVereinbarungInKraft

/-! ## Geltendmachung (§ 319) -/

/-- § 319 Abs 1 und 2: Bei zugelassener Einzelabrechnung verfällt der Ersatzanspruch, wenn er nicht spätestens sechs Monate nach
    Beendigung der Leistungen geltend gemacht wird. Hat der Ersatzberechtigte ohne Verschulden erst nach Ablauf dieser Zeit von den
    Voraussetzungen erfahren (`kenntnis`), so noch binnen zwei Wochen ab dem Tag der Kenntnis. `none`: keine Einzelabrechnung
    oder zwischen ÖGK und AUVA (§ 319a Abs 1).
    @key 10008147/p319/abs1
    @key 10008147/p319/abs2/satz1
    @key 10008147/p319/abs2/satz2 -/
def geltendmachungRechtzeitig (oegkUndAuva einzelabrechnungZugelassen : Bool) (leistungsende geltend : Datum)
    (kenntnis : Option Datum) (ohneVerschulden : Wertung) : Option Wertung :=
  if oegkUndAuva || !einzelabrechnungZugelassen then none
  else
    let ende := leistungsende.plusMonate 6
    let regulaer := rechtzeitigMitOderOhneVerschiebung ende geltend
    match kenntnis with
    | some k =>
      if ende.toTag < k.toTag then
        some (regulaer.oder (ohneVerschulden.und (rechtzeitigMitOderOhneVerschiebung (k.plusTage 14) geltend)))
      else some regulaer
    | none => some regulaer

/-! ## ÖGK und AUVA (§ 319a) -/

/-- § 319a Abs 1: Zwischen ÖGK und AUVA gelten die §§ 315 bis 319 nicht; die Ansprüche sind mit dem Pauschbetrag abgegolten.
    @key 10008147/p319a/abs1 -/
def einzelnZuVerrechnen (oegkUndAuva : Bool) : Bool := !oegkUndAuva

/-- § 319a Abs 2: Pauschbetrag (Cent) 140 Millionen Euro für 2023 bis 2025; ab 2026 der vom Dachverband festgesetzte Betrag, sonst
    unbekannt; für Jahre vor 2023 wurde keine Fassung gelesen.
    @key 10008147/p319a/abs2/satz1
    @key 10008147/p319a/abs2/satz2
    @nicht-modelliert p319a/abs2/satz3: Kriterien für die Festsetzung durch den Dachverband; die Summe ist Eingabe
    @nicht-modelliert p319a/abs2/satz4: Kundmachung im Internet ohne Rechtsfolge für die Rechnung -/
def pauschbetrag319a (jahr : Nat) (festsetzungDachverband : Option Nat) : Option Nat :=
  if jahr < 2023 then none else if jahr ≤ 2025 then some 14000000000 else festsetzungDachverband

/-- § 319a Abs 3: monatlich im Vorhinein ein Zwölftel an die ÖGK.
    @key 10008147/p319a/abs3 -/
def monatsrate319a (jahresbetrag : Nat) : Rat := (jahresbetrag : Rat) / 12

/-! ## Sonstige Ansprüche, Verwaltungshilfe, Verpflegskosten (§§ 320b bis 322) -/

/-- § 320b: Ansprüche der Versicherungsträger untereinander verfallen, wenn sie nicht binnen sechs Jahren ab der letzten Leistung
    geltend gemacht werden, soweit nichts anderes bestimmt ist (`sonderregel`, etwa § 319 Abs 2): dann keine Antwort.
    @key 10008147/p320b/t1
    @nicht-modelliert p320/t1: aufgehoben durch BGBl. Nr. 704/1976 -/
def rechtzeitig320b (sonderregel : Bool) (letzteLeistung geltend : Datum) : Option Wertung :=
  if sonderregel then none else some (rechtzeitigMitOderOhneVerschiebung (letzteLeistung.plusJahre 6) geltend)

/-- § 321 Abs 1 Satz 1: Pflicht zur Unterstützung, auch Ersuchen im Rahmen der Zuständigkeit zu entsprechen. Außerhalb: offen.
    @key 10008147/p321/abs1/satz1 -/
def ersuchenZuEntsprechen (zurAufgabenerfuellung inZustaendigkeit : Bool) : Wertung :=
  if zurAufgabenerfuellung && inZustaendigkeit then ja else offen

/-- § 321 Abs 1 Satz 2: Ein beim unzuständigen Versicherungsträger eingelangter Antrag ist fristwahrend weiterzuleiten. Für die
    Frist zählt dann der Eingang dort (Tagesnummern); war es kein Versicherungsträger, regelt die Bestimmung nichts.
    @key 10008147/p321/abs1/satz2 -/
def fristGewahrt (bei_versicherungstraeger : Bool) (eingang fristende : Datum) : Wertung :=
  if !bei_versicherungstraeger then offen else ofBool (eingang.toTag ≤ fristende.toTag)

/-- Wozu Daten nach § 321 Abs 1 Satz 3 übermittelt werden. -/
inductive Zweck where
  | meldeUndBeitragsverfahren
  | leistungserbringung
  | ersatzansprueche
  | sonstiges
  deriving DecidableEq, Repr

/-- § 321 Abs 1 Satz 3: Die Hilfepflicht umfasst die automationsunterstützte Datenübermittlung für Melde- und Beitragsverfahren,
    Leistungen und Ersatzansprüche; andere Zwecke sind hier nicht geregelt.
    @key 10008147/p321/abs1/satz3 -/
def datenuebermittlungUmfasst : Zweck → Wertung
  | .sonstiges => offen
  | _ => ja

/-- Gegenüber wem § 321 Abs 1 gilt. -/
inductive Gegenueber where
  | versicherungstraeger
  | dachverband
  | sozialversicherungsanstaltSelbstaendige
  | sonstige
  deriving DecidableEq, Repr

/-- § 321 Abs 2: Abs 1 gilt entsprechend gegenüber dem Dachverband und der SVS.
    @key 10008147/p321/abs2 -/
def hilfeGilt : Gegenueber → Wertung
  | .sonstige => offen
  | _ => ja

/-- § 321 Abs 3: Die Pensionsversicherung ist unverzüglich zu benachrichtigen, wenn die Unfallversicherung einem
    Pensionsbezieher Rente oder Anstaltspflege gewährt oder sich daran etwas ändert.
    @key 10008147/p321/abs3 -/
def pvZuBenachrichtigen (beziehtPension renteOderAnstaltspflege aenderung : Bool) : Bool :=
  beziehtPension && (renteOderAnstaltspflege || aenderung)

/-- § 322: Verpflegskosten: Zwischen den Trägern soll eine Vereinbarung getroffen werden (kein Zwang); ohne Vereinbarung setzt der
    Dachverband sie verbindlich fest (Cent). `none`: noch nichts festgesetzt.
    @key 10008147/p322/abs1
    @key 10008147/p322/abs2 -/
def verpflegskosten (vereinbart dachverband : Option Nat) : Option Nat :=
  match vereinbart with
  | some v => some v
  | none => dachverband

/-! ## Belastungsausgleich Anstaltspflege (§ 322a) -/

/-- § 322a Abs 2 Satz 1: Erhöhung der Beitragseinnahmen gegenüber 1994 in Hundertstel Prozent, kaufmännisch auf zwei
    Dezimalstellen gerundet (Lesart; der Text nennt keine Rundungsart). Cent.
    @key 10008147/p322a/abs2/satz1 -/
def erhoehungHundertstel (einnahmen einnahmen1994 : Nat) : Nat :=
  ((einnahmen - einnahmen1994) * 10000 * 2 + einnahmen1994) / (2 * einnahmen1994)

/-- § 322a Abs 2 Sätze 2 und 3: Gesamtfaktor ab 1994 als Produkt der Jahresfaktoren (Prozentsätze in Hundertstel Prozent).
    @key 10008147/p322a/abs2/satz2
    @key 10008147/p322a/abs2/satz3
    @nicht-modelliert p322a/abs2/satz4: Jahressätze bis 1997 nach KAKuG alter Fassung, hier Eingabe
    @nicht-modelliert p322a/abs2/satz5: Jahressätze ab 1998 nach § 447f Abs 1, hier Eingabe
    @nicht-modelliert p322a/abs2/satz6: Sondervorschrift für 2001 zur Versicherungsanstalt der Bauern, Jahr vergangen
    @nicht-modelliert p322a/abs1: allgemeine Ankündigung des Verrechnungskontos -/
def gesamtfaktor (saetze : List Nat) : Rat := saetze.foldl (fun (f : Rat) (p : Nat) => f * (1 + (p : Rat) / 10000)) 1

/-- § 322a Abs 3 und 4 Sätze 1 und 2: der Betrag 1994 für Anstaltspflege, erhöht um die Faktoren (`saetze`: nach Abs 3 die der
    Beitragseinnahmen, nach Abs 4 die der Pauschalbeiträge nach § 447f Abs 1). Cent.
    @key 10008147/p322a/abs3
    @key 10008147/p322a/abs4/satz1
    @key 10008147/p322a/abs4/satz2 -/
def hochgerechnet (anstaltspflege1994 : Nat) (saetze : List Nat) : Rat := (anstaltspflege1994 : Rat) * gesamtfaktor saetze

/-- § 322a Abs 4 Satz 3, Abs 5 und 6: Vergleich mit dem Sollbetrag: darüber Anspruch auf Zuweisung, darunter Differenz zu melden.
    @key 10008147/p322a/abs4/satz3
    @key 10008147/p322a/abs5
    @key 10008147/p322a/abs6 -/
def saldo (ermittelt soll : Rat) : Rat × Rat :=
  (if soll < ermittelt then ermittelt - soll else 0, if ermittelt < soll then soll - ermittelt else 0)

/-- § 322a Abs 7 und 8: Ansprüche werden aus den Differenzbeträgen befriedigt: reichen sie nicht, anteilig; übersteigen die
    Differenzen die Ansprüche, voll. Cent mit Bruchteilen.
    @key 10008147/p322a/abs7 -/
def zuweisung (anspruch summeAnsprueche summeDifferenzen : Nat) : Rat :=
  if summeDifferenzen < summeAnsprueche then (anspruch : Rat) * summeDifferenzen / summeAnsprueche else anspruch

/-- § 322a Abs 8: Die Differenzen sind nur so weit einzuzahlen, wie es für die Ansprüche nötig ist.
    @key 10008147/p322a/abs8 -/
def einzahlung (differenz summeAnsprueche summeDifferenzen : Nat) : Rat :=
  if summeAnsprueche < summeDifferenzen then (differenz : Rat) * summeAnsprueche / summeDifferenzen else differenz

/-! ## Ausgleich für die Rezeptgebührenobergrenze (§ 322b) -/

/-- § 322b Abs 1 Satz 1: erstmals zum 31. Oktober 2009 für das Vorjahr, dann jährlich; davor keine Ermittlung.
    @key 10008147/p322b/abs1/satz1 -/
def ermittlungBis (kalenderjahr : Nat) : Option Datum :=
  if kalenderjahr < 2008 then none else some ⟨kalenderjahr + 1, 10, 31⟩

/-- § 322b Abs 1 Satz 2: kaufmännisch auf volle tausend Euro (Cent).
    @key 10008147/p322b/abs1/satz2 -/
def rundeTausend (cent : Nat) : Nat := (cent + 50000) / 100000 * 100000

/-- § 322b Abs 2 Satz 1: Ausgleich im Verhältnis der Ausfälle nach Maßgabe der vorhandenen Mittel (Cent mit Bruchteilen).
    @key 10008147/p322b/abs2/satz1 -/
def ausgleich (ausfall summeAusfaelle mittel : Nat) : Rat :=
  if mittel < summeAusfaelle then (ausfall : Rat) * mittel / summeAusfaelle else ausfall

/-- § 322b Abs 2 Satz 2: Mittel aus 0,15 Prozentpunkten der Beiträge zur Krankenversicherung der Pensionisten (Cent).
    @key 10008147/p322b/abs2/satz2 -/
def ausgleichsmittel (beitragsgrundlageCent : Nat) : Nat := beitragsgrundlageCent * 15 / 10000

/-- § 322b Abs 2 Sätze 3 und 5: An den Dachverband fließt nur, was zum Ausgleich nötig ist; der Rest bleibt beim Träger.
    @key 10008147/p322b/abs2/satz3
    @key 10008147/p322b/abs2/satz5
    @nicht-modelliert p322b/abs2/satz4: getrennte Vermögensverwaltung beim Dachverband -/
def ueberweisung (mittelDesTraegers benoetigt : Nat) : Nat × Nat :=
  (min mittelDesTraegers benoetigt, mittelDesTraegers - min mittelDesTraegers benoetigt)

/-! ## Vorbehalte

§ 317 Abs 4 und § 323 haben keine eigene Rechtsfolge:

@nicht-modelliert p317/abs4: Verweis, dass die Kostenersatzpflicht nach § 193 unberührt bleibt
@nicht-modelliert p323/t1: Vorbehalt, dass die Sozialhilfepflichten unberührt bleiben -/

/-! ## Sätze -/

/-- § 316 Abs 1 und § 315: Bis Tag 28 trägt die Krankenversicherung, ab Tag 29 die Unfallversicherung. -/
theorem kv_traegt_bis_tag_28 (tag : Nat) :
    (tag ≤ 28 → traegtAmEnde false tag = some .krankenversicherung) ∧
    (28 < tag → traegtAmEnde false tag = some .unfallversicherung) := by
  constructor <;> intro h <;> simp [traegtAmEnde, Nat.not_le.mpr, h]

/-- § 317 Abs 2: Ohne Arbeitsunfähigkeit kein Ersatz, weder ein halbes Krankengeld noch Aufwendungen einer Anstaltspflege. -/
theorem ohne_arbeitsunfaehigkeit_kein_ersatz (kg a : Nat) :
    ersatzJeTag false false kg .keine = some 0 ∧ ersatzJeTag false false kg (.anstaltspflege false a) = some 0 := ⟨rfl, rfl⟩

/-- § 319a Abs 1: Zwischen ÖGK und AUVA wird nichts einzeln verrechnet, zwischen anderen Trägern schon. -/
theorem oegk_auva_nicht_verrechnet : einzelnZuVerrechnen true = false ∧ einzelnZuVerrechnen false = true := by decide

/-- § 316 Abs 2: Die Krankenversicherung ersetzt nie mehr als die eigenen entsprechenden Leistungen. -/
theorem ersatz_ohne_unfall_gedeckelt (a b : Nat) :
    ∀ x, ersatzOhneArbeitsunfall false a b = some x → x ≤ a ∧ x ≤ b := by
  intro x h
  simp [ersatzOhneArbeitsunfall] at h
  omega

/-! ## Beispiele -/

/-- Tag 28 trägt die Krankenversicherung, Tag 29 die Unfallversicherung; zahlt die Krankenversicherung am Tag 29, ersetzt die
    Unfallversicherung. -/
example : traegtAmEnde false 28 = some .krankenversicherung ∧ traegtAmEnde false 29 = some .unfallversicherung ∧
    ersetzt false .krankenversicherung 29 = some .unfallversicherung ∧ ersetzt false .krankenversicherung 28 = none ∧
    ersetzt false .unfallversicherung 28 = some .krankenversicherung := by decide

/-- § 319a Abs 1: Zwischen ÖGK und AUVA trägt kein Tag eine Einzelverrechnung; bei anderen Trägern am Tag 29 schon. -/
example : traegtAmEnde true 29 = none ∧ ersetzt true .krankenversicherung 29 = none ∧
    ersatzOhneArbeitsunfall true 9000 7000 = none ∧ ersatzJeTag true true 4000 .krankengeld = none ∧
    geltendmachungRechtzeitig true true ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none offen = none := by decide +kernel

/-- Ohne Arbeitsunfall (§ 316 Abs 2): gedeckelt auf die Leistungen der Krankenversicherung. Behandlung ohne und mit
    Arbeitsunfähigkeit (§ 317 Abs 2). -/
example : ersatzOhneArbeitsunfall false 9000 7000 = some 7000 ∧ ersatzOhneArbeitsunfall false 5000 7000 = some 5000 := by decide

/-- Tagessätze bei Krankengeld 4 000 Cent: ½, 1½, 1¾ und die Anstaltspflege selbst. -/
example : ersatzJeTag false true 4000 .keine = some 2000 ∧ ersatzJeTag false true 4000 .krankengeld = some 6000 ∧
    ersatzJeTag false true 4000 (.anstaltspflege true 9999) = some 7000 ∧
    ersatzJeTag false true 4000 (.anstaltspflege false 9999) = some 9999 ∧
    ersatzJeTag false false 4000 .keine = some 0 ∧ ersatzJeTag false false 4000 (.anstaltspflege false 9999) = some 0 ∧
    ersatzJeTag false false 4000 .krankengeld = none ∧ ersatzJeTag false false 4000 (.anstaltspflege true 1) = none := by
  decide +kernel

/-- Einzelabrechnung nur mit Zulassung; sonst vierteljährliche Pauschbeträge der Unfallversicherung. -/
example : vereinbarungUeberPauschbetraege true = none ∧
    vereinbarungUeberPauschbetraege false = some (.unfallversicherung, 4) := by decide

/-- § 317 Abs 5: ein Sechzigstel des Monatsentgelts statt des Krankengelds. -/
example : bemessungKrankengeld true 4000 300000 = 5000 ∧ bemessungKrankengeld false 4000 300000 = 4000 := by decide +kernel

/-- § 318: sechs Monate, nach Ablauf drei; eine Vereinbarung am letzten Tag genügt, einen Tag später nicht. -/
example : abschlussfristMonate false = 6 ∧ abschlussfristMonate true = 3 ∧
    ministeriumBestimmt false ⟨2026, 1, 1⟩ (some ⟨2026, 7, 1⟩) ⟨2026, 9, 1⟩ = nein ∧
    ministeriumBestimmt false ⟨2026, 1, 1⟩ (some ⟨2026, 7, 2⟩) ⟨2026, 9, 1⟩ = ja ∧
    ministeriumBestimmt true ⟨2026, 3, 1⟩ none ⟨2026, 6, 2⟩ = ja ∧
    ministeriumBestimmt true ⟨2026, 3, 1⟩ none ⟨2026, 6, 1⟩ = nein ∧
    bestimmterInhaltGilt true = false ∧ bestimmterInhaltGilt false = true := by decide +kernel

/-- § 319: sechs Monate ab Leistungsende; bei späterer Kenntnis ohne Verschulden noch zwei Wochen, bei offenem Verschulden
    offen; ohne Einzelabrechnung keine Frist. -/
example : geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none nein = some ja ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none nein = some nein ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ (some ⟨2026, 9, 1⟩) ja = some ja ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 9, 16⟩ (some ⟨2026, 9, 1⟩) ja = some nein ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ (some ⟨2026, 9, 1⟩) nein = some nein ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ (some ⟨2026, 9, 1⟩) offen = some offen ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 9, 15⟩ (some ⟨2026, 7, 1⟩) ja = some nein ∧
    geltendmachungRechtzeitig false false ⟨2026, 1, 15⟩ ⟨2028, 1, 1⟩ none nein = none ∧
    geltendmachungRechtzeitig false true ⟨2026, 1, 15⟩ ⟨2026, 7, 20⟩ (some ⟨2026, 7, 15⟩) ja = some nein := by decide +kernel

/-- § 319a: 140 Millionen Euro 2023 bis 2025, ab 2026 die Festsetzung, davor keine Angabe; monatlich ein Zwölftel. -/
example : pauschbetrag319a 2022 none = none ∧ pauschbetrag319a 2023 none = some 14000000000 ∧
    pauschbetrag319a 2025 (some 1) = some 14000000000 ∧ pauschbetrag319a 2026 (some 1) = some 1 ∧
    pauschbetrag319a 2026 none = none ∧ monatsrate319a 1200 = 100 := by decide +kernel

/-- § 320b: sechs Jahre ab der letzten Leistung; mit Sonderregel keine Antwort. -/
example : rechtzeitig320b false ⟨2020, 5, 4⟩ ⟨2026, 5, 4⟩ = some ja ∧
    rechtzeitig320b false ⟨2020, 5, 4⟩ ⟨2026, 5, 5⟩ = some nein ∧ rechtzeitig320b true ⟨2020, 5, 4⟩ ⟨2026, 5, 4⟩ = none := by
  decide +kernel

/-- § 321: Verwaltungshilfe, fristwahrender Eingang, Datenübermittlung, Benachrichtigung der Pensionsversicherung. -/
example : ersuchenZuEntsprechen true true = ja ∧ ersuchenZuEntsprechen true false = offen ∧
    fristGewahrt true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = ja ∧ fristGewahrt true ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = nein ∧
    fristGewahrt false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = offen ∧
    datenuebermittlungUmfasst .ersatzansprueche = ja ∧ datenuebermittlungUmfasst .sonstiges = offen ∧
    hilfeGilt .dachverband = ja ∧ hilfeGilt .sonstige = offen ∧
    pvZuBenachrichtigen true true false = true ∧ pvZuBenachrichtigen true false true = true ∧
    pvZuBenachrichtigen false true true = false := by decide +kernel

/-- § 322: die Vereinbarung geht vor, sonst setzt der Dachverband fest. -/
example : verpflegskosten (some 100) (some 200) = some 100 ∧ verpflegskosten none (some 200) = some 200 ∧
    verpflegskosten none none = none := by decide

/-- § 322a: Erhöhung 10 Prozent (1000 Hundertstel); ein halbes Hundertstel wird aufgerundet; zweimal 10 Prozent ergibt 121 Prozent. -/
example : erhoehungHundertstel 110 100 = 1000 ∧ erhoehungHundertstel 200 100 = 10000 ∧ erhoehungHundertstel 20001 20000 = 1 ∧
    hochgerechnet 1000 [1000, 1000] = 1210 ∧ saldo 1210 1000 = (210, 0) ∧ saldo 900 1000 = (0, 100) := by decide +kernel

/-- § 322a Abs 7 und 8: 600 Ansprüche, 300 Differenzen: anteilig die Hälfte; umgekehrt voll und nur die halbe Einzahlung. -/
example : zuweisung 200 600 300 = 100 ∧ zuweisung 200 300 600 = 200 ∧ einzahlung 200 300 600 = 100 ∧
    einzahlung 200 600 300 = 200 := by decide +kernel

/-- § 322b: Ermittlung, Rundung, anteiliger Ausgleich, Mittelsatz und Rest beim Träger. -/
example : ermittlungBis 2008 = some ⟨2009, 10, 31⟩ ∧ ermittlungBis 2007 = none ∧
    rundeTausend 150000 = 200000 ∧ rundeTausend 149999 = 100000 ∧
    ausgleich 400 800 400 = 200 ∧ ausgleich 400 800 1000 = 400 ∧ ausgleichsmittel 1000000 = 1500 ∧ ausgleichsmittel 100000000 = 150000 ∧
    ueberweisung 1500 1000 = (1000, 500) ∧ ueberweisung 1500 2000 = (1500, 0) := by decide +kernel

end AustrianLawLean.ASVG.ErsatzVersicherungstraeger315
