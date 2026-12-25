import AustrianLawLean.PSG.Entstehung
import AustrianLawLean.PSG.Aenderung
import AustrianLawLean.GenG.Genossenschaft

/-!
# Genossenschaft gründen: Vertrag, Beitritt, Firmenbuch und Mitgliederregister (§§ 1 bis 14 GenG)

Fassung: RIS, Genossenschaftsgesetz (Gesetzesnummer `10001680`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 1 (`NOR40098041`), § 3 (`NOR12019862`), § 4 (`NOR40070225`), § 5 (`NOR40263646`), § 5a (`NOR40078737`),
§ 5b (`NOR12019959`), § 6 (`NOR40263647`), § 7 (`NOR12019867`), § 8 (`NOR12019868`), § 9 (`NOR12019869`), § 11 (`NOR12019871`), § 12 (`NOR12019872`), § 14 (`NOR12019874`), § 77 (`NOR12019939`), § 79 (`NOR12019941`), § 94c (`NOR40070231`), § 94n (`NOR40263656`).

* **Was im Vertrag stehen muss:** zehn Punkte immer, drei nur in bestimmten Fällen. Seit 2025 muss etwas zur Haftung nur noch hinein, wenn sie vom Gesetz abweicht.
* **Mitglied wird, wer schriftlich beitritt.** Eine mündliche Zusage reicht nicht.
* **Geschäfte mit Nichtmitgliedern und Beteiligungen** an anderen Unternehmen sind nur erlaubt, wenn der Vertrag sie zulässt.
* **Wer austritt,** bekommt sein Geld frühestens ein Jahr nach dem Ende des Geschäftsjahrs, in dem er ausgeschieden ist. Austreten kann man nur zum Ende eines Geschäftsjahrs.
* **Sockelbetrag:** Der Vertrag kann festlegen, dass das Kapital nicht unter eine Grenze fällt. Dann bekommt man auch nach diesem Jahr vielleicht nur einen Teil.
* **Vor der Eintragung** gibt es die Genossenschaft nicht. Wer trotzdem für sie handelt, haftet selbst.
* **Das Register der Mitglieder darf jeder ansehen.**

Zum Vergleich mit früher dienen § 5 (`NOR12019864`) und § 6 (`NOR12019866`), beide bis Ende 2024. Begriff, Gründung und Firma stehen auch in `GenG.Genossenschaft`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 14 (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0059279, RS0059284 und RS0059249:** Ohne schriftliche Beitrittserklärung keine Mitgliedschaft. Mit der Annahme wirkt sie, auch wenn sie nicht ganz der Satzung entspricht. Sonderbedingungen sind erlaubt, wenn der Vertrag nichts dagegen sagt (`mitglied`).
* **OGH RS0119828:** Mitglied zu sein und mehrere Anteile zu haben, ist zweierlei.
* **OGH RS0059293, RS0111881 und RS0111882:** § 5 ist zwingend. Der Vertrag darf mehr enthalten, etwa Pflichten, an die Genossenschaft zu liefern oder bei ihr zu kaufen (`klauselZulaessig`).
* **OGH RS0059402:** Der Vertrag darf Geldbußen für Mitglieder vorsehen. Gerichte können sie voll überprüfen (RS0045595).
* **OGH RS0059296, RS0059301 und RS0045598:** Die Gründe für einen Ausschluss legt der Vertrag fest. Eine Kündigung durch die Genossenschaft kennt das Gesetz nicht. Vor der Klage gegen den Ausschluss muss man in der Regel den Weg gehen, den die Satzung vorsieht.
* **OGH RS0059315 und RS0059318** (6 Ob 31/92): Ein Dritter darf bei der Bestellung des Geschäftsleiters einer Kreditgenossenschaft kein Vetorecht haben. Eine unwirksame Klausel wird auch durch die Eintragung nicht wirksam (`klauselGilt`).
* **OGH RS0059165, RS0059173 und RS0059188:** Beteiligungen sind erlaubt, soweit sie den Mitgliedern dienen. Die Entscheidungen von 1966 bis 1973 sind älter als § 1 Abs 2 und sagen im Kern dasselbe.
* **OGH RS0059224 und RS0010879:** Wem ein Anteil gehört, entscheidet der gültige Erwerb und nicht das Anteilbuch. Übertragen wird er wie eine Forderung (`anteilGehoert`).
* **OGH RS0059444:** Wer den Schlüssel ändert, nach dem Mitglieder Anteile übernehmen müssen, ändert den Vertrag.
* **OGH RS0017082:** Die Genossenschaft ist eine eigene Rechtsperson, verschieden von ihren Mitgliedern.
* **OGH RS0059134 und RS0059143** (5 Ob 29/86): Benachteiligte Mitglieder können verlangen, so gestellt zu werden wie die bevorzugten. Auch bei Geschäften mit ihren Mitgliedern muss die Genossenschaft ihnen gegenüber loyal sein. Das Modell rechnet beides nicht.

**Materialien** (Auslegungshilfe): ErläutRV 467 BlgNR XXIII. GP zu § 1 (URÄG 2008).

## Befunde

* **Seit 2025 muss der Vertrag zur Haftung nichts mehr sagen, wenn es beim Gesetz bleibt** (`geng_vertrag_haftung`). Bis Ende 2024 gehörte die Angabe in jeden Vertrag und in jeden Auszug.
* **Das Register der Mitglieder ist öffentlich** (`geng_register`): Jeder darf es ansehen, ohne Grund und ohne Mitglied zu sein, samt Zahl der Anteile.
* **Wer austritt, wartet mindestens ein Jahr auf sein Geld** (`geng_auszahlungssperre`): Endet das Geschäftsjahr am 31. Dezember 2026, darf die Genossenschaft erst ab 1. Jänner 2028 auszahlen.
* **Mit einem Sockelbetrag kann es noch länger dauern** (`geng_sockelbetrag`): Läge das Kapital nach dem Austritt unter dieser Grenze, wird nur ein Teil ausgezahlt, bei mehreren Ausgetretenen im gleichen Verhältnis.

## Auslegung

* **§ 3 Abs 2:** Das Gesetz nennt nur die Erklärung des Beitretenden. Ob sie ohne Annahme wirkt, sagt es nicht; das Modell antwortet `offen`.
* **§ 5a Abs 1 Z 1:** Erlaubt der Vertrag Geschäfte mit Nichtmitgliedern, ohne die Beschränkung auf den Förderzweck zu nennen, sagt das Gesetz keine Folge: `offen`.
* **§ 5a Abs 2 Z 1:** Ohne Klausel im Vertrag ist offen, ob rein investierende Mitglieder beitreten können.
* **§ 5a Abs 2 Z 2:** Verglichen wird der Nennbetrag der Anteile, ausgezahlt wird das Guthaben. Beides kann verschieden sein, und dann sagt das Gesetz nicht, wie viel zurückbleibt. Gerechnet ist der Fall, dass jedes Guthaben dem Nennbetrag entspricht. Bruchteile eines Cents fallen weg.
* **§ 77 Abs 1:** Die vier Wochen sind als 28 Tage gerechnet, die vor dem Ende des Geschäftsjahrs voll abgelaufen sein müssen. Der Vertrag kann mehr verlangen.
* **§ 79 Abs 1:** Ausgezahlt werden darf ab dem Tag, an dem das ganze Folgejahr vorbei ist. Ob die Sperre auch gilt, wenn jemand nur einzelne Anteile kündigt und Mitglied bleibt, sagt § 79 nicht.
* **OGH RS0059318:** Der Rechtssatz sagt nur, dass die Eintragung eine unzulässige Klausel nicht wirksam macht. Ob eine zulässige Klausel gilt, die nicht eingetragen ist, bleibt `offen`.
* **§ 8 und § 9 Abs 3:** Am Tag der Eintragung selbst ist offen, ob vorher oder nachher gehandelt wurde.
* **§ 9 Abs 1:** Ist eine nicht schriftliche Änderung doch eingetragen, sagt das Gesetz keine Folge: `offen`.
* **§ 14 Abs 2:** Das Modell gibt den Text des GenG wieder. Ob der Datenschutz die Einsicht heute begrenzt, ist nicht geprüft.

## Zeitlicher Bereich

§ 1 gilt so seit 8. Mai 2008, §§ 4 und 5a seit 1. Jänner 2007, § 5 Z 12 und § 6 Abs 2 Z 6 seit 1. Jänner 2025 (`Vertragspunkt`, `Auszugspunkt`), §§ 77 und 79 seit August 1989, alles andere seit 1991 oder länger. Die Pflichtinhalte sind ab 1. Jänner 1991 gerechnet, davor kein Ergebnis.
Ohne Datum rechnen `firmenzusatzZulaessig`, `beteiligungErlaubt`, `geschaeftMitNichtmitgliedern`, `investierendesMitglied` und die Funktionen zum Sockelbetrag: Sie geben nur den heutigen Text wieder und sagen nichts über die Zeit vor 2007.
§ 10 ist seit 1991 aufgehoben, § 13, ein Verweis auf das Handelsgesetzbuch, seit Ende 2006. § 0 enthält nur den Titel und die Liste der Novellen.

## Nicht modelliert

* @nicht-modelliert p1/abs3: Auch die Zwecke der Europäischen Genossenschaft sind erlaubt; die Verordnung 2003/1435/EG ist nicht gelesen.
* @nicht-modelliert p11/t1/satz1: Zwischen den Mitgliedern gilt zuerst der Vertrag; keine Bedingung.
* @nicht-modelliert p12/abs2: Der Gerichtsstand ist am Sitz (siehe `JN.Firmenbuchgericht`).
* @nicht-modelliert p94n/t1/satz3: Aufhebung der §§ 53 bis 60.
* @nicht-modelliert p94n/t1/satz4: Aufhebung der §§ 53 bis 60 und des § 86a (siehe `GenG.Nachschuss`).
* @nicht-modelliert p77/abs3: Jede Kündigung kommt sofort ins Register; was dort steht, zeigt `Registerangabe`.
* Die Zustimmung des Revisionsverbands, wenn der Vertrag künftig Beteiligungen erlauben soll (OGH RS0059230), und die Pflicht, einem Verband anzugehören (GenRevG).
* § 9 nennt noch das Handelsgericht. Welches Gericht das Firmenbuch führt, steht in der JN.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3 bis 9, 11, 12, 14, 77, 79, 94c und 94n GenG, OGH RS0059279, RS0059284, RS0111881, RS0059402, RS0059296, RS0059301, RS0059315, RS0059318, RS0059224, RS0059165 (Pflichtinhalt, Beitritt, Beteiligungen, Sockelbetrag, Austritt und Auszahlung, Auszug, Eintragung, Vertragsänderung, Mitgliederregister) | `geng_vertrag_pflichtinhalt`, `geng_vertrag_haftung`, `geng_auszug`, `geng_beitritt`, `geng_beteiligung`, `geng_sockelbetrag`, `geng_sockelbetrag_schranke`, `geng_auszahlungssperre`, `geng_klauseln`, `geng_eintragung`, `geng_aenderung`, `geng_register`

namespace AustrianLawLean.GenG.Errichtung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Aenderung (erlaubtWenn)

/-! ## Was im Vertrag stehen muss (§ 5) -/

/-- Die Punkte des Genossenschaftsvertrags nach § 5. -/
inductive Vertragspunkt where
  /-- @key p5/z1 -/
  | firmaUndSitz
  /-- @key p5/z2 -/
  | gegenstand
  /-- Nur bei einer Genossenschaft auf bestimmte Zeit. @key p5/z3 -/
  | zeitdauer
  /-- Bedingungen des Eintritts, dazu allfällige Regeln über das Ausscheiden. @key p5/z4 -/
  | eintritt
  /-- @key p5/z5 -/
  | geschaeftsanteile
  /-- Bilanz, Gewinn, Prüfung und Verteilung. @key p5/z6 -/
  | bilanzUndGewinn
  /-- Wahl, Zusammensetzung und Legitimation des Vorstands. @key p5/z7 -/
  | vorstand
  /-- @key p5/z8 -/
  | einberufung
  /-- @key p5/z9 -/
  | stimmrecht
  /-- Beschlüsse, für die eine einfache Mehrheit nicht genügt. @key p5/z10 -/
  | besondereMehrheiten
  /-- @key p5/z11 -/
  | bekanntmachungen
  /-- Umfang der Haftung; seit 2025 nur bei Abweichung von § 76. @key p5/z12 -/
  | haftung
  /-- Erster Vorstand oder die Personen, die die Eintragung betreiben. @key p5/z13 -/
  | ersterVorstandOderBetreiber
  deriving DecidableEq, Repr

/-- Alle Punkte in der Reihenfolge des Gesetzes. -/
def alleVertragspunkte : List Vertragspunkt :=
  [.firmaUndSitz, .gegenstand, .zeitdauer, .eintritt, .geschaeftsanteile, .bilanzUndGewinn, .vorstand, .einberufung, .stimmrecht, .besondereMehrheiten, .bekanntmachungen, .haftung, .ersterVorstandOderBetreiber]

/-- Ist eine Angabe zur Haftung nötig? Seit 1. Jänner 2025 nur, wenn die Haftung von § 76 abweicht, vorher immer.
    * @key p94n/t1/satz1
    * @key p94n/t1/satz2 -/
def haftungsangabeNoetig (tag : KalenderTag) (haftungAbweichend : Bool) : Bool := Datum.lt tag.1 ⟨2025, 1, 1⟩ || haftungAbweichend

/-- Braucht der Vertrag diesen Punkt?
    * @key p5/t1/satz1 -/
def Vertragspunkt.noetig (p : Vertragspunkt) (tag : KalenderTag) (befristet haftungAbweichend : Bool) : Bool :=
  match p with
  | .zeitdauer => befristet
  | .haftung => haftungsangabeNoetig tag haftungAbweichend
  | _ => true

/-- **§ 5:** Welche Pflichtangaben fehlen in einem Vertrag mit den Punkten `enthalten`? Vor 1991 kein Ergebnis. -/
def fehlendeVertragspunkte (tag : KalenderTag) (enthalten : List Vertragspunkt) (befristet haftungAbweichend : Bool) : Option (List Vertragspunkt) :=
  if Datum.lt tag.1 ⟨1991, 1, 1⟩ then none
  else some (alleVertragspunkte.filter fun p => p.noetig tag befristet haftungAbweichend && !enthalten.contains p)

/-! ## Der veröffentlichte Auszug (§ 6) -/

/-- Was der veröffentlichte Auszug aus dem Vertrag enthalten kann. -/
inductive Auszugspunkt where
  /-- @key p6/abs2/z1 -/
  | datum
  /-- @key p6/abs2/z2 -/
  | firmaSitzAnschrift
  /-- @key p6/abs2/z3 -/
  | zeitdauer
  /-- Namen und Geburtsdaten, wenn der Vorstand schon im Vertrag bestellt ist. @key p6/abs2/z4 -/
  | vorstandsmitglieder
  /-- @key p6/abs2/z5 -/
  | bekanntmachungen
  /-- @key p6/abs2/z6 -/
  | haftung
  /-- Die Form, in der der Vorstand zeichnet, wenn der Vertrag eine bestimmt. @key p6/abs3 -/
  | zeichnungsform
  deriving DecidableEq, Repr

/-- **§ 6:** Was muss der veröffentlichte Auszug enthalten? Vor 1991 kein Ergebnis.
    * @key p6/abs1
    * @key p6/abs2/satz1 -/
def auszug (tag : KalenderTag) (befristet vorstandImVertrag haftungAbweichend zeichnungsformImVertrag : Bool) : Option (List Auszugspunkt) :=
  if Datum.lt tag.1 ⟨1991, 1, 1⟩ then none
  else some ([.datum, .firmaSitzAnschrift] ++ (if befristet then [.zeitdauer] else []) ++ (if vorstandImVertrag then [.vorstandsmitglieder] else []) ++ [.bekanntmachungen] ++
    (if haftungsangabeNoetig tag haftungAbweichend then [.haftung] else []) ++ (if zeichnungsformImVertrag then [.zeichnungsform] else []))

/-! ## Firma (§§ 4, 94c) -/

/-- Der Zusatz in der Firma; eine Abkürzung zählt wie das volle Wort. -/
inductive Firmenzusatz where
  | eingetrageneGenossenschaft
  | registrierteGenossenschaft
  | keiner
  deriving DecidableEq, Repr

/-- **§ 4 mit § 94c:** Darf die Genossenschaft diesen Zusatz führen? Den alten Zusatz dürfen nur Genossenschaften behalten, die es am 1. Jänner 2007 schon gab.
    * @key p4/t1
    * @key p94c/t1/satz1
    * @key p94c/t1/satz2
    * @key p94c/t1/satz3 -/
def firmenzusatzZulaessig (z : Firmenzusatz) (bestandSchonAnfang2007 : Bool) : Ausgang :=
  match z with
  | .eingetrageneGenossenschaft => .besteht
  | .registrierteGenossenschaft => if bestandSchonAnfang2007 then .besteht else .ausgeschlossen
  | .keiner => .ausgeschlossen

/-! ## Beitritt (§ 3 Abs 2) -/

/-- **§ 3 Abs 2, OGH RS0059279 und RS0059284:** Ist jemand Mitglied geworden? Ohne schriftliche Erklärung nicht, mit Erklärung und Annahme schon.
    * @key p3/abs2 -/
def mitglied (schriftlicheErklaerung angenommen : Bool) : Ausgang :=
  if !schriftlicheErklaerung then .ausgeschlossen else if angenommen then .besteht else .offen

/-! ## Was nur mit einer Klausel im Vertrag geht (§ 1 Abs 2, § 5a) -/

/-- Woran sich die Genossenschaft beteiligen will. -/
inductive Beteiligungsziel where
  /-- Eine juristische Person des Unternehmens-, Genossenschafts- oder Vereinsrechts, etwa eine GmbH. -/
  | juristischePerson
  /-- Eine eingetragene Personengesellschaft (OG, KG), `unternehmerisch`: Sie ist unternehmerisch tätig. -/
  | personengesellschaft (unternehmerisch : Bool)
  /-- Etwas anderes, etwa eine Gesellschaft bürgerlichen Rechts. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 1 Abs 2 mit § 5a Abs 1 Z 2:** Darf sich die Genossenschaft beteiligen? Der Vertrag muss es zulassen, die Beteiligung muss dem Zweck der Genossenschaft dienen, und es darf nicht vor allem um den Ertrag gehen.
    * @key p1/abs2
    * @key p5a/abs1/satz1
    * @key p5a/abs1/z2 -/
def beteiligungErlaubt (ziel : Beteiligungsziel) (imVertragZugelassen : Bool) (dientDemZweck vorAllemErtrag : Wertung) : Ausgang :=
  let geprueft := if imVertragZugelassen then erlaubtWenn (und dientDemZweck vorAllemErtrag.nicht) else .ausgeschlossen
  match ziel with
  | .juristischePerson => geprueft
  | .personengesellschaft true => geprueft
  | .personengesellschaft false => .nichtGeregelt
  | .anderes => .nichtGeregelt

/-- **§ 5a Abs 1 Z 1:** Darf die Genossenschaft ihr Zweckgeschäft auch mit Nichtmitgliedern machen?
    * @key p5a/abs1/satz1
    * @key p5a/abs1/z1 -/
def geschaeftMitNichtmitgliedern (imVertragZugelassen beschraenkungGenannt : Bool) : Ausgang :=
  if !imVertragZugelassen then .ausgeschlossen else if beschraenkungGenannt then .besteht else .offen

/-- **§ 5a Abs 2 Z 1:** Kann jemand als rein investierendes Mitglied zugelassen werden? Nur, wer die Leistungen der Genossenschaft nicht nutzen oder erbringen kann.
    * @key p5a/abs2/satz1
    * @key p5a/abs2/z1 -/
def investierendesMitglied (imVertragVorgesehen : Bool) (kommtFuerNutzungInFrage : Wertung) : Ausgang :=
  if imVertragVorgesehen then folgeWenn kommtFuerNutzungInFrage.nicht else .offen

/-! ## Sockelbetrag (§ 5a Abs 2 Z 2) -/

/-- **§ 5a Abs 2 Z 2 Satz 1:** Darf der Vertrag einen Sockelbetrag festlegen? Nicht, wenn er zugleich verbietet, Anteile und Guthaben zu übertragen.
    * @key p5a/abs2/z2/satz1 -/
def sockelbetragZulaessig (uebertragungAusgeschlossen : Bool) : Ausgang := if uebertragungAusgeschlossen then .ausgeschlossen else .besteht

/-- Wie viel alle Ausgeschiedenen zusammen gerade bekommen können (Cent): was vom Kapital vor dem Ausscheiden über dem Sockelbetrag liegt.
    * @key p5a/abs2/z2/satz2 -/
def auszahlbarGesamt (kapitalVorher sockelbetrag guthabenGesamt : Nat) : Nat := min guthabenGesamt (kapitalVorher - sockelbetrag)

/-- Der Anteil eines Guthabens an dem, was frei ist, abgerundet auf ganze Cent. -/
def freierAnteil (kapitalVorher sockelbetrag guthabenGesamt guthaben : Nat) : Nat :=
  guthaben * auszahlbarGesamt kapitalVorher sockelbetrag guthabenGesamt / guthabenGesamt

/-- **§ 5a Abs 2 Z 2 Satz 2 und 3:** Welchen Teil des Guthabens `guthaben` hält der Sockelbetrag nicht zurück (Cent), wenn zum selben Zeitpunkt Mitglieder mit zusammen `guthabenGesamt` ausscheiden? Ausgezahlt werden darf auch dieser Teil erst nach der Sperre des § 79 (`auszahlungErlaubt`).
    Ist das Guthaben größer als alle zusammen: kein Ergebnis.
    * @key p5a/abs2/z2/satz2
    * @key p5a/abs2/z2/satz3 -/
def auszahlbarerTeil (kapitalVorher sockelbetrag guthabenGesamt guthaben : Nat) : Option Nat :=
  if guthabenGesamt < guthaben then none else some (freierAnteil kapitalVorher sockelbetrag guthabenGesamt guthaben)

/-! ## Austritt und Auszahlung (§§ 77, 79) -/

/-- **§ 77 Abs 1 und 2:** Kann jemand zum letzten Tag `ende` des Geschäftsjahrs austreten oder einzelne Anteile zurücklegen? Die Kündigung muss mindestens vier Wochen vorher erfolgt sein.
    * @key p77/abs1
    * @key p77/abs2 -/
def kuendigungRechtzeitig (ende kuendigung : KalenderTag) : Bool := Datum.le (kuendigung.1.plusTage 28) ende.1

/-- **§ 79 Abs 1:** Ab wann darf die Genossenschaft auszahlen? `ende` ist der letzte Tag des Geschäftsjahrs, in dem das Mitglied ausgeschieden ist. Danach muss noch ein ganzes Jahr vergehen.
    * @key p79/abs1 -/
def auszahlungAb (ende : KalenderTag) : Datum := ende.1.folgetag.plusJahre 1

/-- **§ 79 Abs 1:** Darf am Tag `tag` ausgezahlt werden, soweit es auf dieses Jahr ankommt? Vor August 1989 kein Ergebnis.
    * @key p79/abs1 -/
def auszahlungErlaubt (ende tag : KalenderTag) : Option Ausgang :=
  if Datum.lt ende.1 ⟨1989, 8, 1⟩ then none else some (if Datum.lt tag.1 (auszahlungAb ende) then .ausgeschlossen else .nichtGeregelt)

/-- **§ 79 Abs 2:** Bekommt das ausgeschiedene Mitglied auch einen Anteil an den Reserven und am übrigen Vermögen? Nur, wenn der Vertrag es sagt.
    * @key p79/abs2 -/
def anteilAnReserven (imVertragVorgesehen : Bool) : Ausgang := if imVertragVorgesehen then .besteht else .ausgeschlossen

/-! ## Was der Vertrag regeln darf (§ 11) -/

/-- Eine Klausel im Genossenschaftsvertrag. -/
inductive Klausel where
  /-- Nebenpflichten, etwa Liefer- oder Abnahmepflichten (OGH RS0111881). -/
  | nebenpflichten
  /-- Geldbußen für Mitglieder (OGH RS0059402). -/
  | geldbussen
  /-- Eigene Gründe und ein eigenes Verfahren für den Ausschluss (OGH RS0059296). -/
  | ausschlussgruende
  /-- Bei einer Kreditgenossenschaft braucht die Bestellung eines Geschäftsleiters die Zustimmung eines Außenstehenden (OGH RS0059315). -/
  | zustimmungEinesDrittenZumGeschaeftsleiter
  /-- Sonst eine Abweichung vom Gesetz, `erlaubt`: Das Gesetz erklärt sie ausdrücklich für zulässig. -/
  | abweichungVomGesetz (erlaubt : Bool)
  deriving DecidableEq, Repr

/-- **§ 11 Satz 2:** Darf der Vertrag das regeln? Vom Gesetz abweichen darf er nur, wo es das ausdrücklich erlaubt.
    * @key p11/t1/satz2 -/
def klauselZulaessig : Klausel → Ausgang
  | .nebenpflichten => .besteht
  | .geldbussen => .besteht
  | .ausschlussgruende => .besteht
  | .zustimmungEinesDrittenZumGeschaeftsleiter => .ausgeschlossen
  | .abweichungVomGesetz erlaubt => if erlaubt then .besteht else .ausgeschlossen

/-- **OGH RS0059318:** Gilt die Klausel? Eine unzulässige nie, auch wenn sie eingetragen ist. Eine zulässige gilt mit der Eintragung; davor ist es offen. -/
def klauselGilt (k : Klausel) (eingetragen : Bool) : Ausgang := if klauselZulaessig k = .besteht ∧ eingetragen = false then .offen else klauselZulaessig k

/-! ## Anmeldung, Eintragung und Änderung (§§ 5b, 7 bis 9, 12) -/

/-- **§ 5b:** Muss der Anmeldung ein Verzeichnis der Aufsichtsratsmitglieder mit Namen und Geburtsdatum beiliegen?
    * @key p5b/t1 -/
def aufsichtsratsverzeichnisNoetig (aufsichtsratBestellt : Bool) : Ausgang := folgeWenn (ofBool aufsichtsratBestellt)

/-- **§ 7 Abs 1:** Darf die Beglaubigung bei einer Anmeldung zum Firmenbuch entfallen? Dafür muss die Genossenschaft firmenmäßig gezeichnet haben, und beglaubigte Unterschriften müssen schon bei Gericht liegen.
    * @key p7/abs1 -/
def beglaubigungEntfaellt (firmenmaessigGezeichnet unterschriftenBeiGericht : Bool) : Ausgang := erlaubtWenn (ofBool (firmenmaessigGezeichnet && unterschriftenBeiGericht))

/-- **§ 7 Abs 2:** Genügt eine von der Genossenschaft selbst bestätigte Abschrift des Protokolls, um einen Beschluss nachzuweisen? Bestimmt der Vertrag etwas anderes, gilt der Vertrag.
    * @key p7/abs2 -/
def protokollabschriftGenuegt (vertragBestimmtAnderes firmenmaessigGezeichnet unterschriftenBeiGericht : Bool) : Ausgang :=
  if vertragBestimmtAnderes then .nichtGeregelt else beglaubigungEntfaellt firmenmaessigGezeichnet unterschriftenBeiGericht

/-- **§ 7 Abs 3:** Muss das Gericht die Unterschriften mit seinen Akten vergleichen? Ja, wenn sie nicht beglaubigt sind.
    * @key p7/abs3 -/
def gerichtVergleichtUnterschriften (beglaubigt : Bool) : Ausgang := folgeWenn (ofBool (!beglaubigt))

/-- **§ 8 Satz 1, § 12 Abs 1, OGH RS0017082:** Gibt es die Genossenschaft am Tag `tag` als eigene Rechtsperson, die Verträge schließen, Eigentum erwerben, klagen und geklagt werden kann?
    * @key p8/t1/satz1
    * @key p12/abs1 -/
def rechtsperson (tag : KalenderTag) (eingetragenAm : Option KalenderTag) : Ausgang :=
  match eingetragenAm with
  | none => .ausgeschlossen
  | some e => if Datum.lt tag.1 e.1 then .ausgeschlossen else if tag.1 = e.1 then .offen else .besteht

/-- **§ 8 Satz 2:** Haftet persönlich, wer vor der Eintragung im Namen der Genossenschaft handelt? Mehrere haften zusammen für alles. Gerechnet wie bei der Privatstiftung.
    * @key p8/t1/satz2 -/
def handelnderHaftet (imNamenDerGenossenschaft : Bool) (handlung : KalenderTag) (eingetragenAm : Option KalenderTag) : Ausgang :=
  PSG.Entstehung.handelndenhaftung imNamenDerGenossenschaft handlung eingetragenAm

/-- **§ 9 Abs 1 und 3:** Wirkt eine Änderung des Vertrags am Tag `tag`? Erst, wenn sie im Firmenbuch steht.
    * @key p9/abs1
    * @key p9/abs3 -/
def aenderungWirkt (schriftlich : Bool) (tag : KalenderTag) (eingetragenAm : Option KalenderTag) : Ausgang :=
  match rechtsperson tag eingetragenAm with
  | .besteht => if schriftlich then .besteht else .offen
  | a => a

/-- **§ 9 Abs 2:** Muss die Änderung veröffentlicht werden? Nur, soweit sie etwas betrifft, das schon früher bekannt gemacht wurde.
    * @key p9/abs2/satz1
    * @key p9/abs2/satz2 -/
def aenderungVeroeffentlichen (betrifftFruehereBekanntmachung : Bool) : Ausgang := erlaubtWenn (ofBool betrifftFruehereBekanntmachung)

/-! ## Register der Mitglieder (§ 14) -/

/-- Was für jedes Mitglied im Register steht. -/
inductive Registerangabe where
  | name
  | stand
  | eintritt
  | ausscheiden
  | zahlDerAnteile
  | kuendigungVonAnteilen
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1:** Welche Angaben fehlen im Register zu einem Mitglied? Der Tag des Ausscheidens und die Kündigung von Anteilen kommen erst dazu, wenn es so weit ist.
    * @key p14/abs1 -/
def fehlendeRegisterangaben (eingetragen : List Registerangabe) (ausgeschieden anteileGekuendigt : Bool) : List Registerangabe :=
  ([Registerangabe.name, .stand, .eintritt, .zahlDerAnteile] ++ (if ausgeschieden then [Registerangabe.ausscheiden] else []) ++ (if anteileGekuendigt then [Registerangabe.kuendigungVonAnteilen] else [])).filter fun a => !eingetragen.contains a

/-- Wer das Register sehen will. -/
inductive Einsichtswerber where
  | mitglied
  | glaeubiger
  | irgendjemand
  deriving DecidableEq, Repr

/-- **§ 14 Abs 2:** Wer darf Register und Genossenschaftsvertrag einsehen? Jeder.
    * @key p14/abs2 -/
def einsicht : Einsichtswerber → Ausgang
  | .mitglied => .besteht
  | .glaeubiger => .besteht
  | .irgendjemand => .besteht

/-- **OGH RS0059224:** Gehört der Anteil dem Erwerber? Es zählt nur, ob er ihn gültig erworben hat. Die Eintragung im Register ändert daran nichts. -/
def anteilGehoert (gueltigErworben : Wertung) (_eingetragen : Bool) : Ausgang := erlaubtWenn gueltigErworben

/-! ## Sätze -/

/-- **§ 1 Abs 1 und § 3 Abs 1:** Eine Genossenschaft hat eine offene Zahl von Mitgliedern und fördert vor allem deren Erwerb oder Wirtschaft. Gegründet ist sie mit Firma, schriftlichem Vertrag und Eintragung; keines davon darf fehlen.
    * @key p1/abs1
    * @key p3/abs1/satz1
    * @key p3/abs1/z1
    * @key p3/abs1/z2
    * @key p3/abs1/z3 -/
theorem geng_begriff_gruendung (a b c : Bool) :
    (Genossenschaft.istGenossenschaft a b c = true ↔ a = true ∧ b = true ∧ c = true) ∧ (Genossenschaft.gegruendet a b c = true ↔ a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> decide

/-- Die Liste enthält jeden Punkt des § 5 genau einmal. -/
theorem geng_vertragspunkte_vollstaendig : (∀ p : Vertragspunkt, p ∈ alleVertragspunkte) ∧ alleVertragspunkte.length = 13 := by
  refine ⟨?_, by decide⟩
  intro p
  cases p <;> decide

/-- **§ 5:** Ein leerer Vertrag einer unbefristeten Genossenschaft mit der gesetzlichen Haftung lässt elf Punkte offen, einer befristeten mit abweichender Haftung alle dreizehn. -/
theorem geng_vertrag_pflichtinhalt :
    (fehlendeVertragspunkte (kt 2026 3 2) [] false false).map List.length = some 11 ∧ fehlendeVertragspunkte (kt 2026 3 2) [] true true = some alleVertragspunkte ∧
    fehlendeVertragspunkte (kt 2026 3 2) (alleVertragspunkte.erase .stimmrecht) false false = some [.stimmrecht] ∧
    fehlendeVertragspunkte (kt 2026 3 2) (alleVertragspunkte.erase .zeitdauer) false true = some [] ∧ fehlendeVertragspunkte (kt 2026 3 2) (alleVertragspunkte.erase .zeitdauer) true true = some [.zeitdauer] ∧
    fehlendeVertragspunkte (kt 1990 12 31) [] false false = none ∧ fehlendeVertragspunkte (kt 1991 1 1) alleVertragspunkte true true = some [] := by
  decide

/-- **§ 5 Z 12 und § 94n:** Bleibt es bei der gesetzlichen Haftung, brauchte der Vertrag am 31. Dezember 2024 noch eine Angabe dazu, am 1. Jänner 2025 nicht mehr. -/
theorem geng_vertrag_haftung :
    fehlendeVertragspunkte (kt 2024 12 31) (alleVertragspunkte.erase .haftung) false false = some [.haftung] ∧ fehlendeVertragspunkte (kt 2025 1 1) (alleVertragspunkte.erase .haftung) false false = some [] ∧
    fehlendeVertragspunkte (kt 2025 1 1) (alleVertragspunkte.erase .haftung) false true = some [.haftung] := by
  decide

/-- **§ 6:** Drei Angaben stehen immer im veröffentlichten Auszug, vier je nach Vertrag. -/
theorem geng_auszug :
    auszug (kt 2026 3 2) false false false false = some [.datum, .firmaSitzAnschrift, .bekanntmachungen] ∧
    auszug (kt 2026 3 2) true true true true = some [.datum, .firmaSitzAnschrift, .zeitdauer, .vorstandsmitglieder, .bekanntmachungen, .haftung, .zeichnungsform] ∧
    auszug (kt 2024 12 31) false false false false = some [.datum, .firmaSitzAnschrift, .bekanntmachungen, .haftung] ∧ auszug (kt 1990 12 31) false false false false = none ∧
    auszug (kt 1991 1 1) false false true false = some [.datum, .firmaSitzAnschrift, .bekanntmachungen, .haftung] := by
  decide

/-- **§§ 4, 94c:** Neue Genossenschaften heißen „eingetragene Genossenschaft“; die alte Bezeichnung dürfen nur ältere behalten. -/
theorem geng_firma :
    firmenzusatzZulaessig .eingetrageneGenossenschaft false = .besteht ∧ firmenzusatzZulaessig .registrierteGenossenschaft true = .besteht ∧
    firmenzusatzZulaessig .registrierteGenossenschaft false = .ausgeschlossen ∧ firmenzusatzZulaessig .keiner true = .ausgeschlossen := by
  decide

/-- **§ 3 Abs 2:** Ohne schriftliche Erklärung wird niemand Mitglied. -/
theorem geng_beitritt :
    mitglied false true = .ausgeschlossen ∧ mitglied true true = .besteht ∧ mitglied true false = .offen := by
  decide

/-- **§§ 1, 5a:** Eine Beteiligung an einer GmbH braucht eine Klausel im Vertrag und muss dem Zweck dienen. Geht es vor allem um den Ertrag, ist sie nicht erlaubt. -/
theorem geng_beteiligung :
    beteiligungErlaubt .juristischePerson true .ja .nein = .besteht ∧ beteiligungErlaubt .juristischePerson false .ja .nein = .ausgeschlossen ∧
    beteiligungErlaubt .juristischePerson true .ja .ja = .ausgeschlossen ∧ beteiligungErlaubt .juristischePerson true .nein .nein = .ausgeschlossen ∧
    beteiligungErlaubt .juristischePerson true .offen .nein = .offen ∧ beteiligungErlaubt (.personengesellschaft true) true .ja .nein = .besteht ∧
    beteiligungErlaubt (.personengesellschaft false) true .ja .nein = .nichtGeregelt ∧ beteiligungErlaubt .anderes true .ja .nein = .nichtGeregelt ∧
    geschaeftMitNichtmitgliedern false true = .ausgeschlossen ∧ geschaeftMitNichtmitgliedern true true = .besteht ∧ geschaeftMitNichtmitgliedern true false = .offen ∧
    investierendesMitglied true .nein = .besteht ∧ investierendesMitglied true .ja = .nichtGeregelt ∧ investierendesMitglied false .nein = .offen := by
  decide

/-- **§ 5a Abs 2 Z 2:** Kapital 100 000 Euro, Sockelbetrag 90 000 Euro. Treten Mitglieder mit zusammen 40 000 Euro aus, sind 10 000 Euro frei: Auf jeden entfällt ein Viertel, auf 8 000 Euro also 2 000 Euro.
    Bei zusammen 10 000 Euro ist alles frei. Ist das Kapital schon am Sockelbetrag, bekommt vorerst niemand etwas. Bruchteile eines Cents fallen weg. Wann ausgezahlt wird, sagt § 79. -/
theorem geng_sockelbetrag :
    auszahlbarerTeil 10000000 9000000 4000000 800000 = some 200000 ∧ auszahlbarerTeil 10000000 9000000 1000000 800000 = some 800000 ∧ auszahlbarerTeil 9000000 9000000 1000000 800000 = some 0 ∧
    auszahlbarerTeil 10000000 0 4000000 800000 = some 800000 ∧ auszahlbarerTeil 8000000 9000000 1000000 800000 = some 0 ∧ auszahlbarerTeil 10000000 9000000 1000001 800000 = some 799999 ∧
    auszahlbarerTeil 10000000 9000000 800000 4000000 = none ∧ auszahlbarerTeil 10000000 9000000 800000 800000 = some 800000 ∧
    sockelbetragZulaessig true = .ausgeschlossen ∧ sockelbetragZulaessig false = .besteht := by
  decide

/-- **§§ 77 und 79:** Wer zum 31. Dezember 2026 austreten will, muss bis 3. Dezember kündigen. Das Geld darf er erst ab 1. Jänner 2028 bekommen. Ein Anteil an den Reserven steht ihm nur zu, wenn der Vertrag es sagt. -/
theorem geng_auszahlungssperre :
    kuendigungRechtzeitig (kt 2026 12 31) (kt 2026 12 3) = true ∧ kuendigungRechtzeitig (kt 2026 12 31) (kt 2026 12 4) = false ∧
    auszahlungAb (kt 2026 12 31) = ⟨2028, 1, 1⟩ ∧ auszahlungAb (kt 2027 2 28) = ⟨2028, 3, 1⟩ ∧ auszahlungErlaubt (kt 2026 12 31) (kt 2027 12 31) = some .ausgeschlossen ∧ auszahlungErlaubt (kt 2026 12 31) (kt 2028 1 1) = some .nichtGeregelt ∧
    auszahlungErlaubt (kt 1989 7 31) (kt 1991 1 1) = none ∧ auszahlungErlaubt (kt 1989 8 1) (kt 1991 1 1) = some .nichtGeregelt ∧ anteilAnReserven false = .ausgeschlossen ∧ anteilAnReserven true = .besteht := by
  decide +kernel

/-- **§ 5a Abs 2 Z 2, für alle Beträge:** Niemand bekommt mehr als sein Guthaben, und alle zusammen bekommen nie mehr, als über dem Sockelbetrag frei ist. -/
theorem geng_sockelbetrag_schranke (kapital sockel gesamt : Nat) :
    (∀ g, freierAnteil kapital sockel gesamt g ≤ g) ∧
    ∀ gs : List Nat, gs.sum = gesamt → (gs.map (freierAnteil kapital sockel gesamt)).sum ≤ kapital - sockel := by
  have frei : auszahlbarGesamt kapital sockel gesamt ≤ gesamt := Nat.min_le_left _ _
  constructor
  · intro g
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm gesamt g]; exact Nat.mul_le_mul_left g frei)
  · intro gs h
    have teile : ∀ x y : Nat, x / gesamt + y / gesamt ≤ (x + y) / gesamt := by
      intro x y
      rcases Nat.eq_zero_or_pos gesamt with h0 | h0
      · simp [h0]
      · rw [Nat.le_div_iff_mul_le h0, Nat.add_mul]
        exact Nat.add_le_add (Nat.div_mul_le_self _ _) (Nat.div_mul_le_self _ _)
    have summe : ∀ l : List Nat, (l.map (freierAnteil kapital sockel gesamt)).sum ≤ l.sum * auszahlbarGesamt kapital sockel gesamt / gesamt := by
      intro l
      induction l with
      | nil => simp
      | cons a t ih =>
        simp only [List.map_cons, List.sum_cons, Nat.add_mul]
        exact Nat.le_trans (Nat.add_le_add_left ih _) (teile _ _)
    refine Nat.le_trans (summe gs) ?_
    rw [h]
    refine Nat.le_trans (Nat.div_le_of_le_mul (Nat.le_refl _)) ?_
    exact Nat.min_le_right _ _

/-- **§ 11 mit der Rechtsprechung:** Lieferpflichten, Geldbußen und eigene Ausschlussgründe darf der Vertrag vorsehen. Eine unzulässige Klausel gilt auch dann nicht, wenn sie im Firmenbuch steht. -/
theorem geng_klauseln :
    klauselGilt .nebenpflichten true = .besteht ∧ klauselGilt .geldbussen true = .besteht ∧ klauselGilt .ausschlussgruende true = .besteht ∧
    klauselGilt .zustimmungEinesDrittenZumGeschaeftsleiter true = .ausgeschlossen ∧ klauselGilt (.abweichungVomGesetz false) true = .ausgeschlossen ∧
    klauselGilt (.abweichungVomGesetz true) true = .besteht ∧ klauselGilt (.abweichungVomGesetz true) false = .offen ∧ klauselGilt (.abweichungVomGesetz false) false = .ausgeschlossen := by
  decide

/-- **§ 8:** Vor der Eintragung gibt es die Genossenschaft nicht, und wer für sie handelt, haftet selbst. -/
theorem geng_eintragung :
    rechtsperson (kt 2026 3 2) none = .ausgeschlossen ∧ rechtsperson (kt 2026 3 2) (some (kt 2026 3 3)) = .ausgeschlossen ∧ rechtsperson (kt 2026 3 3) (some (kt 2026 3 3)) = .offen ∧
    rechtsperson (kt 2026 3 4) (some (kt 2026 3 3)) = .besteht ∧ handelnderHaftet true (kt 2026 3 2) (some (kt 2026 3 3)) = .besteht ∧
    handelnderHaftet true (kt 2026 3 4) (some (kt 2026 3 3)) = .nichtGeregelt ∧ handelnderHaftet false (kt 2026 3 2) none = .nichtGeregelt := by
  decide

/-- **§ 9:** Eine Änderung des Vertrags wirkt erst nach der Eintragung. -/
theorem geng_aenderung :
    aenderungWirkt true (kt 2026 3 2) (some (kt 2026 3 3)) = .ausgeschlossen ∧ aenderungWirkt true (kt 2026 3 3) (some (kt 2026 3 3)) = .offen ∧ aenderungWirkt true (kt 2026 3 4) (some (kt 2026 3 3)) = .besteht ∧
    aenderungWirkt false (kt 2026 3 4) (some (kt 2026 3 3)) = .offen ∧ aenderungWirkt true (kt 2026 3 4) none = .ausgeschlossen ∧
    aenderungVeroeffentlichen true = .besteht ∧ aenderungVeroeffentlichen false = .ausgeschlossen := by
  decide

/-- **§§ 5b, 7:** Liegen beglaubigte Unterschriften schon bei Gericht, genügt die firmenmäßige Zeichnung. Das Gericht vergleicht dann die Unterschriften. -/
theorem geng_anmeldung :
    beglaubigungEntfaellt true true = .besteht ∧ beglaubigungEntfaellt true false = .ausgeschlossen ∧ beglaubigungEntfaellt false true = .ausgeschlossen ∧
    protokollabschriftGenuegt false true true = .besteht ∧ protokollabschriftGenuegt true true true = .nichtGeregelt ∧ protokollabschriftGenuegt false true false = .ausgeschlossen ∧ protokollabschriftGenuegt false false true = .ausgeschlossen ∧
    gerichtVergleichtUnterschriften false = .besteht ∧ gerichtVergleichtUnterschriften true = .nichtGeregelt ∧
    aufsichtsratsverzeichnisNoetig true = .besteht ∧ aufsichtsratsverzeichnisNoetig false = .nichtGeregelt := by
  decide

/-- **§ 14:** Im Register stehen Name, Stand, Eintritt und Anteile, später auch Kündigung und Ausscheiden. Jeder darf es einsehen. Wem ein Anteil gehört, entscheidet es nicht. -/
theorem geng_register :
    einsicht .irgendjemand = .besteht ∧ einsicht .mitglied = .besteht ∧ einsicht .glaeubiger = .besteht ∧
    fehlendeRegisterangaben [] false false = [.name, .stand, .eintritt, .zahlDerAnteile] ∧ fehlendeRegisterangaben [.name, .stand, .eintritt] true true = [.zahlDerAnteile, .ausscheiden, .kuendigungVonAnteilen] ∧
    anteilGehoert .nein true = .ausgeschlossen ∧ anteilGehoert .ja false = .besteht ∧ anteilGehoert .offen true = .offen := by
  decide

end AustrianLawLean.GenG.Errichtung
