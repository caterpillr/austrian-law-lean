import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.SchiffsglaeubigerRang
import AustrianLawLean.UGB.SchiffsglaeubigerForderungen

/-!
# Seehandel: Erlöschen des Pfandrechts, Ersatzgegenstände und persönliche Haftung des Reeders (§§ 764, 765, 771 bis 775 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 764 (`NOR12022301`), § 765 (`NOR12022302`), § 771 (`NOR12022308`), § 772 (`NOR12022309`), § 773 (`NOR12022310`), § 774 (`NOR12022311`), § 775 (`NOR12022312`).

Fünftes Buch ‚Seehandel‘, Neunter Abschnitt ‚Schiffsgläubiger‘. Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘. Die Verteilung richtet sich nach den §§ 766 bis 770 (`SchiffsglaeubigerRang.verteile`), die in dieser Fassung seit 15. April 1981 stehen.

Zitate:
* **§ 764 UGB:**
  * § 764 Abs 1: „Das Pfandrecht der Schiffsgläubiger am Schiffe erlischt außer dem Falle der im Inland erfolgten Zwangsversteigerung des Schiffes auch durch den von dem Schiffer im Falle zwingender Notwendigkeit auf Grund seiner gesetzlichen Befugnisse bewirkten Verkauf des Schiffes (§ 530); an die Stelle des Schiffes tritt für die Schiffsgläubiger das Kaufgeld, solange es bei dem Käufer aussteht oder noch in den Händen des Schiffers ist.“
  * § 764 Abs 2: „Diese Vorschriften finden auch auf sonstige Pfandrechte am Schiffe Anwendung.“
* **§ 765 UGB:**
  * § 765: „Wird außer den im § 764 bezeichneten Fällen das Schiff veräußert, so ist der Erwerber berechtigt, die Ausschließung der unbekannten Schiffsgläubiger mit ihren Pfandrechten im Wege des Aufgebotsverfahrens zu beantragen.“
* **§ 771 UGB:**
  * § 771 Abs 1: „Das Pfandrecht der Schiffsgläubiger an der Fracht (§ 756) ist nur so lange wirksam, als die Fracht noch aussteht oder die Frachtgelder in den Händen des Schiffers sind.“
  * § 771 Abs 2: „Auch auf dieses Pfandrecht finden die Vorschriften der §§ 766 bis 770 über die Rangordnung Anwendung.“
  * § 771 Abs 3: „Im Falle der Abtretung der Fracht kann das Pfandrecht der Schiffsgläubiger, solange die Fracht noch aussteht oder die Frachtgelder in den Händen des Schiffers sind, auch dem neuen Gläubiger gegenüber geltend gemacht werden.“
  * § 771 Abs 4: „Soweit der Reeder die Fracht einzieht, haftet er den Schiffsgläubigern, welchen das Pfandrecht dadurch ganz oder zu einem Teile entgeht, persönlich, und zwar einem jeden in Höhe desjenigen Betrags, welcher sich für ihn bei einer Verteilung des eingezogenen Betrags nach der gesetzlichen Rangordnung ergibt.“
  * § 771 Abs 5: „Dieselbe persönliche Haftung des Reeders tritt ein in Ansehung der am Abladungsorte zur Abladungszeit üblichen Fracht für die Güter, welche für seine Rechnung abgeladen sind.“
* **§ 772 UGB:**
  * § 772: „Verwendet der Reeder die Fracht zur Befriedigung eines oder mehrerer Gläubiger, denen ein Pfandrecht an der Fracht zusteht, so ist er den Gläubigern, welchen der Vorzug gebührt hätte, nur insoweit verantwortlich, als er sie wissentlich verkürzt hat.“
* **§ 773 UGB:**
  * § 773: „Soweit der Reeder in den Fällen der §§ 764, 765 das Kaufgeld einzieht, haftet er den Schiffsgläubigern, deren Pfandrechte infolge der Zwangsversteigerung, des Verkaufs oder des Aufgebotsverfahrens erloschen sind, in gleicher Weise persönlich wie den Gläubigern einer Reise im Falle der Einziehung der Fracht (§§ 771, 772).“
* **§ 774 UGB:**
  * § 774 Abs 1: „Sendet der Reeder, nachdem er von der Forderung eines Schiffsgläubigers, für die er nur mit Schiff und Fracht haftet, Kenntnis erhalten hat, das Schiff zu einer neuen Reise (§ 757) in See, ohne daß das Interesse des Schiffsgläubigers es gebietet, so wird er für die Forderung in Höhe desjenigen Betrags zugleich persönlich verpflichtet, welcher sich für den Gläubiger ergeben haben würde, falls der Wert, den das Schiff bei dem Antritte der Reise hatte, unter die Schiffsgläubiger nach der gesetzlichen Rangordnung verteilt worden wäre.“
  * § 774 Abs 2: „Es wird vermutet, daß der Gläubiger bei dieser Verteilung seine vollständige Befriedigung erlangt haben würde.“
  * § 774 Abs 3: „Die persönliche Verpflichtung des Reeders, welche aus der Einziehung der dem Gläubiger haftenden Fracht entsteht (§ 771), wird durch diese Vorschriften nicht berührt.“
* **§ 775 UGB:**
  * § 775 Abs 1: „Die Vergütung für Aufopferung oder Beschädigung in Fällen der großen Haverei tritt für die Schiffsgläubiger an die Stelle desjenigen, wofür die Vergütung bestimmt ist.“
  * § 775 Abs 2: „Dasselbe gilt von der Entschädigung, die im Falle des Verlustes oder der Beschädigung des Schiffes oder wegen entzogener Fracht im Falle des Verlustes oder der Beschädigung von Gütern dem Reeder von demjenigen zu zahlen ist, welcher den Schaden durch eine rechtswidrige Handlung verursacht hat.“
  * § 775 Abs 3: „Ist die Vergütung oder Entschädigung von dem Reeder eingezogen, so haftet er in Höhe des eingezogenen Betrags den Schiffsgläubigern in gleicher Weise persönlich wie den Gläubigern einer Reise im Falle der Einziehung der Fracht (§§ 771, 772).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. Zu 8Ob16/85 (ECLI:AT:OGH0002:1985:0080OB00016.850.0619.000): Entschieden zum Binnenschifffahrtsgesetz (§ 114, neue Reise), nicht zu § 774 UGB; nicht auf das Seerecht übertragen. ‚Schiffsgläubiger‘ (auch 2Ob230/12f) nur Binnenschifffahrt.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 764 Abs 1 spricht ‚auch‘ von weiteren Erlöschensfällen neben der Zwangsversteigerung; über andere Veräußerungen sagt er nichts. Ob das Kaufgeld auch bei der Zwangsversteigerung an die Stelle tritt, ist nicht gesagt.
* § 765: Ob es ein Aufgebotsverfahren für Schiffsgläubiger heute gibt, ist am RIS nicht gefunden (Suche ‚Aufgebot Schiffsgläubiger‘ in BrKons ohne Treffer).
* § 772 schränkt die Haftung nur für die Befriedigung pfandberechtigter Gläubiger ein.
* § 774 Abs 2 sagt ‚es wird vermutet‘: Die Vermutung ist widerlegbar (Lesart). Abs 3 lässt die Haftung aus der Einziehung der Fracht unberührt.

## Befunde

* **Wann das Pfandrecht am Schiff erlischt (`pfandrecht_erloeschen_beispiele`):** Zwangsversteigerung im Inland und Notverkauf; ein gewöhnlicher Verkauf lässt es bestehen.
* **Wer die Fracht oder das Kaufgeld einzieht, haftet persönlich (`reeder_einziehung_beispiel`, `reeder_fracht_beispiele`):** Jeder Gläubiger bekommt, was er bei der Verteilung nach der Rangordnung bekommen hätte, an der Fracht aber nur die Forderungen der Reise (und die Besatzung für spätere Reisen).
* **Neue Reise ohne Befriedigung (`neue_reise_gedeckelt`, `neue_reise_beispiele`):** Der Reeder haftet persönlich, bis zur vollen Forderung, solange die Vermutung nicht widerlegt ist.
* **Was an die Stelle von Schiff und Fracht tritt (`frachtpfand_beispiele`, `pfandrecht_ersatz_beispiele`).**

**Annahmen:** Eingezogene Beträge und Werte sind Eingaben in Cent.

## Nicht modelliert

* @nicht-modelliert p774/abs3: Vorbehalt, dass die Haftung aus der Einziehung der Fracht (§ 771) unberührt bleibt; beide Haftungen rechnet das Modell getrennt.
* Das Aufgebotsverfahren und die Zwangsversteigerung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 764, 765, 771 bis 775 UGB (Erlöschen, Kaufgeld, Aufgebot, Frachtpfand, Haftung des Reeders nach Einziehung und neuer Reise, Vergütung und Entschädigung) | `pfandrecht_erloeschen_beispiele`, `reeder_einziehung_beispiel`, `reeder_fracht_beispiele`, `neue_reise_gedeckelt`, `pfandrecht_ersatz_beispiele`

namespace AustrianLawLean.UGB.SchiffsglaeubigerErsatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SchiffsglaeubigerRang (Forderung Nr10Lesart Abs3Lesart NotfallZeit Verteilungsergebnis verteile beispielForderung)
open AustrianLawLean.UGB.SchiffsglaeubigerForderungen (Frachtpfand frachtpfandrecht)

/-! ## §§ 764, 765: Erlöschen des Pfandrechts am Schiff, Aufgebot -/

/-- Der Grund der Veräußerung. -/
inductive Veraeusserung where
  | inlaendischeZwangsversteigerung
  /-- Verkauf durch den Schiffer im Falle zwingender Notwendigkeit auf Grund seiner gesetzlichen Befugnisse (§ 530). -/
  | notverkaufDesSchiffers
  /-- Verkauf oder sonstige Übereignung durch Rechtsgeschäft. -/
  | rechtsgeschaeftlich
  | andere
  deriving DecidableEq, Repr

/-- § 764 Abs 1 und 2 mit §§ 755 Abs 2, 765: Ob das Pfandrecht am Schiff durch die Veräußerung erlischt. Bei der rechtsgeschäftlichen Veräußerung bleibt es (es ist gegen jeden dritten Besitzer verfolgbar, und § 765 setzt für den Erwerber ein Aufgebot voraus); das gilt für die Schiffsgläubiger, für sonstige Pfandrechte (Abs 2) sagt der Text dazu nichts. Für andere Veräußerungen, etwa eine ausländische Versteigerung, sagt Abs 1 nichts.
    @key 10001702/p764/abs1, 10001702/p764/abs2 -/
def pfandrechtErlischt (grund : Veraeusserung) : Wertung :=
  match grund with
  | .inlaendischeZwangsversteigerung | .notverkaufDesSchiffers => .ja
  | .rechtsgeschaeftlich => .nein
  | .andere => .offen

/-- § 764 Abs 1 zweiter Halbsatz: Beim Verkauf durch den Schiffer tritt für die Schiffsgläubiger das Kaufgeld an die Stelle des Schiffes, solange es beim Käufer aussteht oder in den Händen des Schiffers ist. Ob das auch bei der Zwangsversteigerung gilt, sagt der Halbsatz nicht.
    @key 10001702/p764/abs1 -/
def kaufgeldAnDerStelleDesSchiffes (grund : Veraeusserung) (beimKaeuferAusstehend inHaendenDesSchiffers : Wertung) : Wertung :=
  match grund with
  | .notverkaufDesSchiffers => Wertung.oder beimKaeuferAusstehend inHaendenDesSchiffers
  | .inlaendischeZwangsversteigerung | .rechtsgeschaeftlich | .andere => .offen

/-- § 765: Außer den Fällen des § 764 kann der Erwerber die Ausschließung der unbekannten Schiffsgläubiger im Aufgebotsverfahren beantragen. Ob ein solches Verfahren heute besteht, ist am RIS nicht gefunden.
    @key 10001702/p765/t1 -/
def aufgebotsantrag (grund : Veraeusserung) (antragstellerIstErwerber : Bool) : Wertung :=
  match grund with
  | .rechtsgeschaeftlich | .andere => if antragstellerIstErwerber then .ja else .offen
  | _ => .nein

/-! ## §§ 771, 772: Die Fracht -/

/-- § 771 Abs 1: Das Pfandrecht an der Fracht ist nur so lange wirksam, als die Fracht aussteht oder die Frachtgelder in den Händen des Schiffers sind.
    @key 10001702/p771/abs1 -/
def frachtpfandWirksam (frachtAusstehend gelderInHaendenDesSchiffers : Wertung) : Wertung :=
  Wertung.oder frachtAusstehend gelderInHaendenDesSchiffers

/-- § 771 Abs 3: Bei Abtretung der Fracht kann das Pfandrecht, solange es wirksam ist, auch dem neuen Gläubiger gegenüber geltend gemacht werden; ohne Abtretung stellt sich die Frage nicht.
    @key 10001702/p771/abs3 -/
def gegenNeuenGlaeubiger (abgetreten : Bool) (frachtAusstehend gelderInHaendenDesSchiffers : Wertung) : Wertung :=
  if abgetreten then frachtpfandWirksam frachtAusstehend gelderInHaendenDesSchiffers else .offen

/-- § 771 Abs 4, § 773, § 775 Abs 3: Zieht der Reeder ein, was an die Stelle der Sicherheit getreten ist (Kaufgeld, Vergütung oder Entschädigung), haftet er jedem Gläubiger, dem das Pfandrecht dadurch ganz oder teilweise entgeht, persönlich in Höhe dessen, was sich für ihn bei einer Verteilung des eingezogenen Betrags nach der gesetzlichen Rangordnung ergibt. Für die Fracht siehe `reederHaftungFracht`.
    @key 10001702/p775/abs3 -/
def reederHaftung (tag : Datum) (l : Option Nr10Lesart) (a : Option Abs3Lesart) (nz : Option NotfallZeit) (letzteReise eingezogenCent : Nat)
    (glaeubiger : List Forderung) : Verteilungsergebnis :=
  verteile tag l a nz letzteReise eingezogenCent glaeubiger

/-- Ob die Forderung an der Fracht der betreffenden Reise ein Pfandrecht hat (§§ 756, 758); `none`, wenn für die Besatzung offen ist, ob ein Vertrag beide Reisen umfasst. Übergeben werden auch die Dienst- und Heuerverträge der Frachtreise. -/
def anDerFrachtBerechtigt (reiseDerFracht : Nat) (vertraege : Option (List Nat)) (f : Forderung) : Option Bool :=
  let ergebnis (selber : Bool) : Bool := decide (frachtpfandrecht f.nummer f.reise reiseDerFracht selber ≠ .nichtNach756und758)
  if ergebnis false = ergebnis true then some (ergebnis false)
  else
    match vertraege, f.dienstvertrag with
    | some vs, some v => some (ergebnis (vs.contains v))
    | _, _ => none

/-- § 771 Abs 4 und 5: Zieht der Reeder die Fracht einer Reise ein (oder, für eigene Güter, die übliche Fracht), haftet er den Gläubigern, die an dieser Fracht ein Pfandrecht haben (§§ 756, 758); die übrigen erhalten nichts.
    @key 10001702/p771/abs4, 10001702/p771/abs5 -/
def reederHaftungFracht (tag : Datum) (l : Option Nr10Lesart) (a : Option Abs3Lesart) (nz : Option NotfallZeit)
    (letzteReise eingezogenCent reiseDerFracht : Nat) (vertraegeDerFrachtreise : Option (List Nat))
    (glaeubiger : List Forderung) : Verteilungsergebnis :=
  let berechtigt := glaeubiger.map (anDerFrachtBerechtigt reiseDerFracht vertraegeDerFrachtreise)
  if berechtigt.any (· == none) then .angabeOffen
  else
    let beteiligte := glaeubiger.filter fun f => anDerFrachtBerechtigt reiseDerFracht vertraegeDerFrachtreise f == some true
    match verteile tag l a nz letzteReise eingezogenCent beteiligte with
    | .verteilt betraege =>
      .verteilt ((glaeubiger.foldl (fun (r : List Nat × List Nat) f =>
        if anDerFrachtBerechtigt reiseDerFracht vertraegeDerFrachtreise f == some true then (r.1 ++ [r.2.headD 0], r.2.tail)
        else (r.1 ++ [0], r.2)) ([], betraege)).1)
    | e => e

/-- § 772: Verwendet der Reeder die Fracht zur Befriedigung pfandberechtigter Gläubiger, ist er den vorgehenden nur insoweit verantwortlich, als er sie wissentlich verkürzt hat.
    @key 10001702/p772/t1 -/
def haftungNachBefriedigungCent (verkuerzungCent : Nat) (wissentlich : Wertung) : Option Nat :=
  match wissentlich with
  | .ja => some verkuerzungCent
  | .nein => some 0
  | .offen => none

/-- § 773: Zieht der Reeder in den Fällen der §§ 764, 765 das Kaufgeld ein, haftet er den Gläubigern, deren Pfandrechte durch Zwangsversteigerung, Verkauf oder Aufgebot erloschen sind, wie bei der Fracht.
    @key 10001702/p773/t1 -/
def reederHaftungKaufgeld (tag : Datum) (l : Option Nr10Lesart) (a : Option Abs3Lesart) (nz : Option NotfallZeit)
    (letzteReise eingezogenCent : Nat) (erloschen : List Forderung) (grundErfasst : Wertung) : Verteilungsergebnis :=
  match grundErfasst with
  | .ja => reederHaftung tag l a nz letzteReise eingezogenCent erloschen
  | .nein => .verteilt (erloschen.map fun _ => 0)
  | .offen => .angabeOffen

/-! ## § 774: Neue Reise ohne Befriedigung -/

/-- § 774 Abs 1 und 2: Sendet der Reeder, nachdem er von einer Forderung wusste, für die er nur mit Schiff und Fracht haftet, das Schiff auf eine neue Reise, ohne dass das Interesse des Gläubigers es gebietet, wird er persönlich verpflichtet, und zwar in Höhe dessen, was sich bei einer Verteilung des Schiffswerts beim Antritt ergeben hätte; vermutet wird volle Befriedigung, solange die Vermutung nicht widerlegt ist. Ist sie widerlegt, gilt der Verteilungsbetrag, gedeckelt mit der Forderung. Ohne Tatbestand haftet er nach § 774 nicht (`some 0`); ist etwas ungewiss, gibt es keinen Betrag.
    @key 10001702/p774/abs1, 10001702/p774/abs2 -/
def haftungNeueReiseCent (kenntnisVorDerReise neueReiseAngetreten nurMitSchiffUndFracht interesseGebietetReise vermutungWiderlegt : Wertung)
    (forderungCent : Nat) (verteilungsbetragCent : Option Nat) : Option Nat :=
  match Wertung.und (Wertung.und kenntnisVorDerReise neueReiseAngetreten) (Wertung.und nurMitSchiffUndFracht (Wertung.nicht interesseGebietetReise)) with
  | .nein => some 0
  | .offen => none
  | .ja =>
    match vermutungWiderlegt with
    | .nein | .offen => some forderungCent
    | .ja => verteilungsbetragCent.map (min forderungCent)

/-- § 774 Abs 1: Der Verteilungsbetrag der Forderung an Stelle `i` aus dem Wert des Schiffes beim Antritt der Reise.
    @key 10001702/p774/abs1 -/
def anteilAmSchiffswertCent (tag : Datum) (l : Option Nr10Lesart) (a : Option Abs3Lesart) (nz : Option NotfallZeit)
    (letzteReise wertCent : Nat) (glaeubiger : List Forderung) (i : Nat) : Option Nat :=
  (verteile tag l a nz letzteReise wertCent glaeubiger).betraege.bind fun r => r[i]?

/-! ## § 775: Was an die Stelle tritt -/

/-- Was an die Stelle des Verlorenen treten kann. -/
inductive Ersatzforderung where
  /-- Vergütung für Aufopferung oder Beschädigung in der großen Haverei (Abs 1). -/
  | havereiVerguetung
  /-- Entschädigung für Verlust oder Beschädigung des Schiffes oder entzogene Fracht durch eine rechtswidrige Handlung (Abs 2). -/
  | entschaedigungWegenRechtswidrigerHandlung
  | versicherungsleistung
  deriving DecidableEq, Repr

/-- § 775 Abs 1 und 2: Ob die Forderung für die Schiffsgläubiger an die Stelle tritt. Über Versicherungsleistungen sagt § 775 nichts.
    @key 10001702/p775/abs1, 10001702/p775/abs2 -/
def trittAnDieStelle (e : Ersatzforderung) (demReederVomSchaedigerZuZahlen : Wertung) : Wertung :=
  match e with
  | .havereiVerguetung => .ja
  | .entschaedigungWegenRechtswidrigerHandlung => demReederVomSchaedigerZuZahlen
  | .versicherungsleistung => .offen

/-! ## Sätze -/

/-- **Befund (§§ 764, 765):** Zwangsversteigerung im Inland und Notverkauf lassen das Pfandrecht erlöschen, auch für sonstige Pfandrechte; das Aufgebot steht dem Erwerber nur außerhalb dieser Fälle zu. -/
theorem pfandrecht_erloeschen_beispiele :
    pfandrechtErlischt .inlaendischeZwangsversteigerung = .ja ∧ pfandrechtErlischt .notverkaufDesSchiffers = .ja ∧
    pfandrechtErlischt .rechtsgeschaeftlich = .nein ∧ pfandrechtErlischt .andere = .offen ∧
    aufgebotsantrag .rechtsgeschaeftlich true = .ja ∧ aufgebotsantrag .andere true = .ja ∧ aufgebotsantrag .andere false = .offen ∧
    aufgebotsantrag .notverkaufDesSchiffers true = .nein ∧ aufgebotsantrag .inlaendischeZwangsversteigerung true = .nein ∧
    kaufgeldAnDerStelleDesSchiffes .notverkaufDesSchiffers .ja .nein = .ja ∧
    kaufgeldAnDerStelleDesSchiffes .notverkaufDesSchiffers .nein .ja = .ja ∧
    kaufgeldAnDerStelleDesSchiffes .notverkaufDesSchiffers .nein .nein = .nein ∧
    kaufgeldAnDerStelleDesSchiffes .inlaendischeZwangsversteigerung .ja .ja = .offen ∧
    kaufgeldAnDerStelleDesSchiffes .rechtsgeschaeftlich .ja .ja = .offen := by decide

theorem frachtpfand_beispiele :
    frachtpfandWirksam .ja .nein = .ja ∧ frachtpfandWirksam .nein .ja = .ja ∧ frachtpfandWirksam .nein .nein = .nein ∧
    gegenNeuenGlaeubiger true .nein .nein = .nein ∧ gegenNeuenGlaeubiger true .ja .nein = .ja ∧
    gegenNeuenGlaeubiger false .ja .nein = .offen ∧ haftungNachBefriedigungCent 500 .nein = some 0 ∧
    haftungNachBefriedigungCent 500 .ja = some 500 ∧ haftungNachBefriedigungCent 500 .offen = none := by decide

/-- **Befund (§ 773, § 775 Abs 3):** Aus dem eingezogenen Betrag ergibt sich die persönliche Haftung je Gläubiger nach der Rangordnung. -/
theorem reeder_einziehung_beispiel :
    reederHaftung ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 8000 1 1, beispielForderung 9 8000 1 1] = .verteilt [8000, 2000] ∧
    reederHaftungKaufgeld ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 8000 1 1] .ja = .verteilt [8000] ∧
    reederHaftungKaufgeld ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 8000 1 1] .nein = .verteilt [0] ∧
    reederHaftungKaufgeld ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 8000 1 1] .offen = .angabeOffen ∧
    reederHaftung ⟨2026, 1, 1⟩ none none none 1 4000 [beispielForderung 7 8000 1 1] = .verteilt [4000] := by decide +kernel

/-- **Befund (§ 771 Abs 4, 5 mit §§ 756, 758):** An der Fracht der ersten Reise haften die Forderungen dieser Reise und die Heuer der zweiten Reise unter demselben Vertrag, andere Forderungen späterer Reisen nicht; ist für die Besatzung offen, ob der Vertrag beide Reisen umfasst, gibt es keine Beträge. -/
theorem reeder_fracht_beispiele :
    let heuer2 := { beispielForderung 3 4000 2 5 with dienstvertrag := some 1 }
    let alle := [beispielForderung 7 8000 2 2, beispielForderung 4 8000 1 1, heuer2]
    reederHaftungFracht ⟨2026, 1, 1⟩ none none none 2 10000 1 (some [1]) alle = .verteilt [0, 6000, 4000] ∧
    reederHaftungFracht ⟨2026, 1, 1⟩ none none none 2 10000 1 (some [2]) alle = .verteilt [0, 8000, 0] ∧
    reederHaftungFracht ⟨2026, 1, 1⟩ none none none 2 10000 1 none alle = .angabeOffen ∧
    reederHaftungFracht ⟨2026, 1, 1⟩ none none none 2 10000 1 (some []) [beispielForderung 3 100 2 1] = .angabeOffen ∧
    reederHaftungFracht ⟨2026, 1, 1⟩ none none none 2 10000 2 none [beispielForderung 4 100 1 1, beispielForderung 4 100 2 1] =
      .verteilt [0, 100] ∧
    reederHaftungFracht ⟨1981, 4, 14⟩ none none none 1 10000 1 none [beispielForderung 4 100 1 1] = .keineFassung := by decide +kernel

/-- **Befund (§ 774 Abs 1, 2):** Die Haftung nach § 774 übersteigt die Forderung nicht; ohne Gebot des Gläubigerinteresses und mit Kenntnis gilt bis zum Gegenbeweis die volle Forderung. -/
theorem neue_reise_gedeckelt (k n s i v : Wertung) (f : Nat) (w : Option Nat) (x : Nat)
    (h : haftungNeueReiseCent k n s i v f w = some x) : x ≤ f := by
  unfold haftungNeueReiseCent at h
  split at h
  · injection h with h; omega
  · cases h
  · cases v with
    | ja =>
      cases w <;> simp at h
      omega
    | nein => simp at h; omega
    | offen => simp at h; omega

theorem neue_reise_beispiele :
    haftungNeueReiseCent .ja .ja .ja .nein .nein 1000 (some 400) = some 1000 ∧
    haftungNeueReiseCent .ja .ja .ja .nein .ja 1000 (some 400) = some 400 ∧
    haftungNeueReiseCent .ja .ja .ja .nein .ja 1000 (some 4000) = some 1000 ∧
    haftungNeueReiseCent .ja .ja .ja .nein .ja 1000 none = none ∧
    haftungNeueReiseCent .ja .ja .ja .nein .offen 1000 (some 400) = some 1000 ∧
    haftungNeueReiseCent .ja .ja .ja .nein .offen 1000 (some 1000) = some 1000 ∧
    haftungNeueReiseCent .ja .ja .ja .ja .nein 1000 none = some 0 ∧
    haftungNeueReiseCent .nein .ja .ja .nein .nein 1000 none = some 0 ∧
    haftungNeueReiseCent .ja .nein .ja .nein .nein 1000 none = some 0 ∧
    haftungNeueReiseCent .ja .ja .nein .nein .nein 1000 none = some 0 ∧
    haftungNeueReiseCent .ja .ja .ja .offen .nein 1000 none = none ∧
    anteilAmSchiffswertCent ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 8000 1 1, beispielForderung 9 8000 1 1] 1 = some 2000 ∧
    anteilAmSchiffswertCent ⟨2026, 1, 1⟩ none none none 1 10000 [beispielForderung 4 8000 1 1] 1 = none := by decide +kernel

theorem pfandrecht_ersatz_beispiele :
    trittAnDieStelle .havereiVerguetung .nein = .ja ∧ trittAnDieStelle .entschaedigungWegenRechtswidrigerHandlung .ja = .ja ∧
    trittAnDieStelle .entschaedigungWegenRechtswidrigerHandlung .nein = .nein ∧
    trittAnDieStelle .versicherungsleistung .ja = .offen := by decide

end AustrianLawLean.UGB.SchiffsglaeubigerErsatz
