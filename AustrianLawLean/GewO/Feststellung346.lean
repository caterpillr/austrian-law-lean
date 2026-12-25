import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Gutachten der Kammern und Feststellungen (§§ 346 bis 349 GewO 1994)

Ist unklar, ob etwas überhaupt unter die Gewerbeordnung fällt, wie weit eine Berechtigung reicht oder ob sie noch aufrecht ist, gibt es eigene Feststellungsverfahren. Vorher holt die Behörde Gutachten der
Kammern ein. Widerspricht der Bescheid einem rechtzeitig abgegebenen Gutachten, oder wurde die Kammer nicht gehört, kann sie Beschwerde erheben. Eine ‚Gliederung‘ der Wirtschaftskammer ist eine Fachgruppe oder
Sektion für eine Branche.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 346 (`NOR40263420`), § 347 (`NOR40263421`), § 348 (`NOR40263422`), § 349 (`NOR40263423`),
alle seit 1. Jänner 2026 (§ 382 Abs 115; geändert wurden nur die Überschriften). Das Modul gibt vor dem Beginn keine Antwort.

Zitate:
* **§ 346 GewO 1994:**
  * § 346 Abs 1 Satz 1: „Im Nachsichtsverfahren gemäß §§ 26 und 27 kann die Behörde, wenn es zur Ermittlung des Sachverhaltes zweckentsprechend ist, die zuständige Gliederung der Landeskammer der gewerblichen Wirtschaft unter Anschluß der vorgelegten Belege auffordern, innerhalb einer Frist von vier Wochen ein Gutachten abzugeben; eine solche Aufforderung hat zu entfallen, wenn das Gutachten bereits vorliegt.“
  * § 346 Abs 1 Satz 2: „Handelt es sich um ein Gewerbe, das die Mitgliedschaft zu einem Gremium der Sektion Handel der Kammer der gewerblichen Wirtschaft begründet, so ist die Sektion Handel die zuständige Gliederung der Landeskammer der gewerblichen Wirtschaft.“
  * § 346 Abs 2: „Der Bescheid ist binnen vier Monaten zu erlassen.“
* **§ 347 GewO 1994:**
  * § 347 Abs 1: „Wird die Ausübung eines Gewerbes in der Form eines Industriebetriebes (§ 7) angemeldet ist es aber offenkundig, daß eine Ausübung des Gewerbes in dieser Form gar nicht beabsichtigt oder vorläufig überhaupt nicht möglich ist, so hat die Behörde die Ausübung des Gewerbes zu untersagen.“
  * § 347 Abs 2 Satz 1: „Ist auf Grund der Anmeldung der Ausübung des Gewerbes in der Form eines Industriebetriebes eine Eintragung in das GISA erfolgt, ein Bescheid erlassen oder ein Gewerbeschein ausgefertigt worden, bestehen jedoch in der Folge Zweifel, ob das Gewerbe tatsächlich in dieser Form ausgeübt wird, so hat die Behörde über diese Frage zu entscheiden.“
  * § 347 Abs 2 Satz 2: „Vor der Entscheidung hat sie die beteiligten Fachgruppen, die als zuständige Gliederungen der Landeskammer der gewerblichen Wirtschaft in Betracht kommen könnten, den beteiligten Fachverband der Industrie sowie die Landeskammer der gewerblichen Wirtschaft und die Kammer für Arbeiter und Angestellte zu hören, die ihre Gutachten binnen sechs Wochen abzugeben haben.“
  * § 347 Abs 2 Satz 3: „Kommen von einer Sektion der Landeskammer der gewerblichen Wirtschaft mehrere Fachgruppen als zuständige Gliederungen in Betracht, dann tritt die betreffende Sektion der Landeskammer der gewerblichen Wirtschaft als zuständige Gliederung an die Stelle ihrer beteiligten Fachgruppen.“
  * § 347 Abs 3: „Gegen den Bescheid steht den beteiligten Gliederungen der Landeskammer der gewerblichen Wirtschaft und dem beteiligten Fachverband der Industrie das Recht der Beschwerde zu, wenn die Entscheidung ihren fristgerecht abgegebenen Gutachten widerspricht oder wenn sie nicht gehört worden sind.“
* **§ 348 GewO 1994:**
  * § 348 Abs 1 Satz 1: „Wird eine Gewerbeanmeldung erstattet oder um die Genehmigung einer gewerblichen Betriebsanlage angesucht oder bei der Behörde die Feststellung beantragt, ob die Genehmigungspflicht einer Anlage im Sinne des § 74 gegeben ist, bestehen aber Zweifel, ob auf die betreffende Tätigkeit die Bestimmungen dieses Bundesgesetzes anzuwenden sind, so hat die Behörde über diese Frage zu entscheiden.“
  * § 348 Abs 1 Satz 2: „Dies gilt auch für den Fall, wenn in einem Verwaltungsstrafverfahren gemäß § 366 Zweifel bestehen, ob auf die betreffende Tätigkeit die Bestimmungen dieses Bundesgesetzes anwendbar sind.“
  * § 348 Abs 2 Satz 1: „Vor der Entscheidung hat die Behörde die Landeskammer der gewerblichen Wirtschaft und die nach der Sachlage in Betracht kommenden gesetzlichen beruflichen Interessenvertretungen zu hören, die ihre Gutachten binnen sechs Wochen abzugeben haben.“
  * § 348 Abs 2 Satz 2: „Diesen steht gegen den Bescheid das Recht der Beschwerde zu, falls die Entscheidung ihren fristgerecht abgegebenen Gutachten widerspricht oder sie nicht gehört worden sind.“
  * § 348 Abs 2 Satz 3: „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 85/2013)“
  * § 348 Abs 4: „Die Behörde hat von Amts wegen oder auf Antrag einer Person, die ein rechtliches Interesse an der Feststellung hat, mit Bescheid festzustellen, ob eine Gewerbeberechtigung aufrecht ist und verneinendenfalls, in welchem Zeitpunkt sie geendet hat.“
* **§ 349 GewO 1994:**
  * § 349 Abs 1 Satz 1: „Zur Entscheidung“
  * § 349 Abs 1 Z 1: „über den Umfang einer Gewerbeberechtigung (§ 29) im Verhältnis zu einer anderen Gewerbeberechtigung und“
  * § 349 Abs 1 Z 2: „über die Frage, ob eine gewerbliche Tätigkeit, die Gegenstand einer Gewerbeanmeldung ist, ein freies Gewerbe sein kann oder in den Berechtigungsumfang eines Teilgewerbes fällt oder einem reglementierten Gewerbe vorbehalten ist, ist der Bundesminister für Wirtschaft und Arbeit berufen.“
  * § 349 Abs 2 Satz 1: „Der Antrag auf Entscheidung gemäß Abs. 1 kann“
  * § 349 Abs 2 Z 1: „vom Gewerbeinhaber oder einer Person, die eine Gewerbeanmeldung erstattet, und“
  * § 349 Abs 2 Z 2: „von einer berührten Gliederung der Landeskammer der gewerblichen Wirtschaft“
  * § 349 Abs 2 Schlussteil Satz 1: „gestellt werden.“
  * § 349 Abs 2 Schlussteil Satz 2: „Der Antrag ist schriftlich zu stellen und zu begründen.“
  * § 349 Abs 3 Satz 1: „Der Antrag auf Entscheidung gemäß Abs. 1 ist von Amts wegen zu stellen, wenn die betreffende Frage eine Vorfrage in einem nicht beim Bundesminister für wirtschaftliche Angelegenheiten anhängigen Verwaltungsverfahren ist und nicht ohne Bedachtnahme auf die im § 29 zweiter Satz enthaltenen Gesichtspunkte beurteilt werden kann, es sei denn, daß die Voraussetzung für die Zurückweisung des Antrages gemäß Abs. 4 vorliegt.“
  * § 349 Abs 3 Satz 2: „Ist eine Vorfrage im Sinne des ersten Satzes in einem beim Bundesminister für wirtschaftliche Angelegenheiten anhängigen Verwaltungsverfahren zu beurteilen, so ist das Verfahren gemäß Abs. 1 von Amts wegen einzuleiten, wenn hievon nicht gemäß Abs. 4 abgesehen wird.“
  * § 349 Abs 4: „Der Bundesminister für Wirtschaft, Familie und Jugend kann den Antrag zurückweisen oder von der Einleitung eines Verfahrens gemäß Abs. 1 von Amts wegen absehen, wenn ein ernst zu nehmender Zweifel über die zur Entscheidung gestellte Frage nicht besteht oder wenn über die Frage in den letzten fünf Jahren vom Bundesminister für Wirtschaft, Familie und Jugend rechtskräftig entschieden oder vom Verwaltungsgericht des Landes erkannt oder vom Verwaltungsgerichtshof in der Sache selbst entschieden worden ist.“
  * § 349 Abs 5: „Andernfalls hat der Bundesminister für wirtschaftliche Angelegenheiten schriftliche Stellungnahmen der im Abs. 2 genannten Parteien und der sonst sachlich beteiligten Gliederungen der Landeskammer der gewerblichen Wirtschaft einzuholen.“
  * § 349 Abs 6: „Im Verfahren sind die im Abs. 2 Z 1 genannten Personen und die im Abs. 2 Z 2 und Abs. 5 genannten Gliederungen der Landeskammer der gewerblichen Wirtschaft Parteien und es steht ihnen das Recht der Beschwerde an das Verwaltungsgericht des Landes und der Revision wegen Rechtswidrigkeit an den Verwaltungsgerichtshof zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Das Verfahren nach § 348 Abs 1 läuft von Amts wegen, ein Antragsrecht Beteiligter gibt es nicht.** VwGH Ra 2018/04/0162 (ECLI:AT:VWGH:2018:RA2018040162.L01) und 2013/04/0118 (ECLI:AT:VWGH:2015:2013040118.X02, ältere Fassung).
* **Gegenstand des § 348 ist die abstrakte Frage, ob die Gewerbeordnung gilt.** VwGH Ro 2016/04/0002 (ECLI:AT:VWGH:2018:RO2016040002.J04, ältere Fassung).
* **Gegenstand des § 349 Abs 1 Z 1 ist die abstrakte Frage nach dem Umfang.** VwGH Ra 2019/04/0051 (ECLI:AT:VWGH:2022:RA2019040051.L01, ältere Fassung).
* **Im Verwaltungsstrafverfahren darf die Umfangsfrage nicht selbst gelöst werden, wenn § 349 Abs 3 greift.** VwGH Ra 2024/04/0418 (ECLI:AT:VWGH:2025:RA2024040418.L03).

## Spannungen

Keine belegte.

## Befunde

* § 349 nennt den zuständigen Bundesminister in verschiedenen Absätzen mit unterschiedlichen Ressortbezeichnungen; gemeint ist jeweils der für die Gewerbeordnung zuständige Bundesminister.

## Annahmen

* Fristbeginn der vier Wochen ist die Aufforderung, der vier Monate das Einlangen des Antrags auf Nachsicht; fällt das Ende auf einen arbeitsfreien Tag, bleibt die Rechtzeitigkeit offen.
* Genau am fünften Jahrestag der letzten Entscheidung bleibt offen, ob sie noch in die letzten fünf Jahre fällt.
* Die Landeskammer und die Arbeiterkammer haben in § 347 Abs 3 kein Beschwerderecht; das Modul lässt ihre Rechte aus anderen Vorschriften offen.
* „Gutachten binnen sechs Wochen“ ist der Fristlauf ab der Einladung.

## Nicht modelliert

@nicht-modelliert 10007517/p348/abs2/satz3: Nur der Hinweis auf die Aufhebung des früheren Abs 3, kein Rechtssatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 346 bis 349 GewO 1994 | `beschwerderecht347`, `zuEntscheiden348`, `ministerZustaendig`, `antragVonAmtsWegen`, `zurueckweisungMoeglich`

namespace AustrianLawLean.GewO.Feststellung346

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 346 bis 349. -/
def fassung346 : Datum := ⟨2026, 1, 1⟩

/-! ## § 346: Gutachten im Nachsichtsverfahren -/

/-- Darf die Behörde die Kammergliederung zum Gutachten auffordern? Im Nachsichtsverfahren (§§ 26, 27), wenn es zweckentsprechend ist und noch kein Gutachten vorliegt.
    @key 10007517/p346/abs1/satz1 -/
def gutachtenAufforderbar (tag : Datum) (nachsichtsverfahren : Bool) (zweckentsprechend : Wertung) (liegtBereitsVor : Bool) : Option (Aussage Wertung) :=
  seit fassung346 tag <|
    if nachsichtsverfahren then .gilt (if liegtBereitsVor then .nein else zweckentsprechend) else .nichtGeregelt

/-- Die zuständige Gliederung. -/
inductive Gliederung where
  | sektionHandel
  deriving DecidableEq, Repr

/-- @key 10007517/p346/abs1/satz2 -/
def gutachtenGliederung (tag : Datum) (gremiumDerSektionHandel : Bool) : Option (Aussage Gliederung) :=
  seit fassung346 tag <| if gremiumDerSektionHandel then .gilt .sektionHandel else .nichtGeregelt

/-- Rechnerisches Ende der Vier-Wochen-Frist für das Gutachten.
    @key 10007517/p346/abs1/satz1 -/
def gutachtenFristEnde (aufgefordert : Datum) : Datum := aufgefordert.plusTage 28

/-- Rechnerisches Ende der vier Monate für den Bescheid. -/
def bescheidFristEnde (eingelangt : Datum) : Datum := eingelangt.plusMonate 4

/-- Ergeht der Bescheid binnen vier Monaten?
    @key 10007517/p346/abs2 -/
def bescheidRechtzeitig (tag eingelangt erlassen : Datum) : Option Wertung :=
  seit fassung346 tag (rechtzeitigMitOderOhneVerschiebung (bescheidFristEnde eingelangt) erlassen)

/-- Wurde das Gutachten rechtzeitig abgegeben (binnen vier Wochen)? Am arbeitsfreien Fristende offen. -/
def gutachtenRechtzeitig (tag aufgefordert abgegeben : Datum) : Option Wertung :=
  seit fassung346 tag (rechtzeitigMitOderOhneVerschiebung (gutachtenFristEnde aufgefordert) abgegeben)

/-! ## § 347: Industriebetriebe -/

/-- Muss die Anmeldung als Industriebetrieb untersagt werden? Wenn offenkundig ist, dass diese Form gar nicht beabsichtigt oder vorläufig überhaupt nicht möglich ist.
    @key 10007517/p347/abs1 -/
def industrieAnmeldungUntersagen (tag : Datum) (offenkundigNichtBeabsichtigt offenkundigNichtMoeglich : Wertung) : Option Wertung :=
  seit fassung346 tag (offenkundigNichtBeabsichtigt.oder offenkundigNichtMoeglich)

/-- Muss die Behörde entscheiden, ob das Gewerbe tatsächlich als Industriebetrieb ausgeübt wird? Nach Eintragung, Bescheid oder Gewerbeschein, wenn Zweifel entstehen.
    @key 10007517/p347/abs2/satz1 -/
def industrieFeststellung (tag : Datum) (nachEintragungBescheidOderGewerbeschein : Bool) (zweifel : Wertung) : Option (Aussage Wertung) :=
  seit fassung346 tag <| if nachEintragungBescheidOderGewerbeschein then .gilt zweifel else .nichtGeregelt

/-- Die vor einer Feststellung zu hörenden Stellen. -/
inductive Stelle where
  | beteiligteFachgruppen | sektionAnStelleDerFachgruppen | fachverbandIndustrie | landeskammer | arbeiterkammer
  /-- Die nach der Sachlage in Betracht kommenden gesetzlichen beruflichen Interessenvertretungen. -/
  | interessenvertretungen
  deriving DecidableEq, Repr

/-- Die vor der Entscheidung nach § 347 Abs 2 zu hörenden Stellen. Kommen mehrere Fachgruppen einer Sektion in Betracht, tritt die Sektion an ihre Stelle.
    @key 10007517/p347/abs2/satz2
    @key 10007517/p347/abs2/satz3 -/
def zuHoeren347 (tag : Datum) (mehrereFachgruppenEinerSektion : Bool) : Option (List Stelle) :=
  seit fassung346 tag <|
    [if mehrereFachgruppenEinerSektion then .sektionAnStelleDerFachgruppen else .beteiligteFachgruppen, .fachverbandIndustrie, .landeskammer, .arbeiterkammer]

/-- Rechnerisches Ende der Sechs-Wochen-Frist für ein Gutachten (§§ 347, 348). -/
def sechsWochenEnde (eingeladen : Datum) : Datum := eingeladen.plusTage 42

/-- Gehört oder widerspricht: Besteht gegen einen Bescheid die Beschwerde, weil er einem fristgerecht abgegebenen Gutachten widerspricht oder die Stelle nicht gehört wurde? -/
def beschwerdeGrund (gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht : Bool) : Bool :=
  !gehoert || (gutachtenFristgerechtAbgegeben && bescheidWiderspricht)

/-- § 347 Abs 3: beschwerdeberechtigt sind nur Gliederungen der Landeskammer und der Fachverband der Industrie.
    @key 10007517/p347/abs3 -/
def beschwerderecht347 (tag : Datum) (wer : Stelle) (gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht : Bool) : Option (Aussage Bool) :=
  seit fassung346 tag <|
    match wer with
    | .beteiligteFachgruppen | .sektionAnStelleDerFachgruppen | .fachverbandIndustrie => .gilt (beschwerdeGrund gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht)
    | .landeskammer | .arbeiterkammer | .interessenvertretungen => .nichtGeregelt

/-! ## § 348: Gilt die Gewerbeordnung? Besteht die Berechtigung noch? -/

/-- Der Anlass, bei dem Zweifel auftreten können. -/
inductive Anlass where
  | gewerbeanmeldung | anlagengenehmigungsansuchen | feststellungsantragNach74 | strafverfahrenNach366
  | anderer
  deriving DecidableEq, Repr

/-- Muss die Behörde entscheiden, ob die Gewerbeordnung auf die Tätigkeit anzuwenden ist?
    @key 10007517/p348/abs1/satz1
    @key 10007517/p348/abs1/satz2 -/
def zuEntscheiden348 (tag : Datum) (a : Anlass) (zweifel : Wertung) : Option (Aussage Wertung) :=
  seit fassung346 tag <| if a == .anderer then .nichtGeregelt else .gilt zweifel

/-- Die vor einer Entscheidung nach Abs 1 zu hörenden Stellen (Gutachten binnen sechs Wochen). Steht keine solche Entscheidung an, regelt der Absatz nichts.
    @key 10007517/p348/abs2/satz1 -/
def zuHoeren348 (tag : Datum) (entscheidungNachAbs1Steht : Bool) : Option (Aussage (List Stelle)) :=
  seit fassung346 tag <| if entscheidungNachAbs1Steht then .gilt [.landeskammer, .interessenvertretungen] else .nichtGeregelt

/-- @key 10007517/p348/abs2/satz2 -/
def beschwerderecht348 (tag : Datum) (wer : Stelle) (gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht : Bool) : Option (Aussage Bool) :=
  seit fassung346 tag <|
    match wer with
    | .landeskammer | .interessenvertretungen => .gilt (beschwerdeGrund gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht)
    | _ => .nichtGeregelt

/-- Muss die Behörde auf einen Antrag hin mit Bescheid feststellen, ob die Gewerbeberechtigung aufrecht ist? Wer den Antrag stellt, braucht ein rechtliches Interesse an der Feststellung. Von Amts wegen trifft die Behörde
    die Feststellung ohne weitere Voraussetzung; dafür ist nichts zu rechnen.
    @key 10007517/p348/abs4 -/
def feststellungAufAntrag (tag : Datum) (antragGestellt : Bool) (rechtlichesInteresse : Wertung) : Option (Aussage Wertung) :=
  seit fassung346 tag <| if antragGestellt then .gilt rechtlichesInteresse else .nichtGeregelt

/-- Der Inhalt der Feststellung. -/
inductive Inhalt where
  | aufrecht | nichtAufrecht | zeitpunktDerEndigung
  deriving DecidableEq, Repr

/-- Verneint der Bescheid die Berechtigung, nennt er auch, wann sie endete.
    @key 10007517/p348/abs4 -/
def feststellungsinhalt (tag : Datum) (aufrecht : Bool) : Option (List Inhalt) :=
  seit fassung346 tag (if aufrecht then [.aufrecht] else [.nichtAufrecht, .zeitpunktDerEndigung])

/-! ## § 349: Umfang der Berechtigung, frei oder reglementiert -/

/-- Die Frage. -/
inductive Frage where
  /-- Umfang einer Berechtigung im Verhältnis zu einer anderen. -/
  | umfang
  /-- Freies Gewerbe, Teilgewerbe oder reglementiertes Gewerbe. -/
  | einordnungDerTaetigkeit
  | andere
  deriving DecidableEq, Repr

/-- Entscheidet der für das Gewerbe zuständige Bundesminister? Über die Einordnung als freies Gewerbe, Teilgewerbe oder reglementiertes Gewerbe nur, wenn die Tätigkeit Gegenstand einer Gewerbeanmeldung ist.
    @key 10007517/p349/abs1/satz1
    @key 10007517/p349/abs1/z1
    @key 10007517/p349/abs1/z2 -/
def ministerZustaendig (tag : Datum) (f : Frage) (gegenstandEinerGewerbeanmeldung : Bool) : Option (Aussage Bool) :=
  seit fassung346 tag <|
    match f with
    | .umfang => .gilt true
    | .einordnungDerTaetigkeit => if gegenstandEinerGewerbeanmeldung then .gilt true else .nichtGeregelt
    | .andere => .nichtGeregelt

/-- Wer am Verfahren beteiligt ist oder einen Antrag stellt. -/
inductive Beteiligter where
  | gewerbeinhaber | anmelder | beruehrteKammergliederung | sonstSachlichBeteiligteKammergliederung | anderer
  deriving DecidableEq, Repr

/-- Kann der Beteiligte den Antrag stellen?
    @key 10007517/p349/abs2/satz1
    @key 10007517/p349/abs2/z1
    @key 10007517/p349/abs2/z2
    @key 10007517/p349/abs2/s1/satz1 -/
def antragsberechtigt (tag : Datum) (wer : Beteiligter) : Option (Aussage Bool) :=
  seit fassung346 tag <|
    match wer with
    | .gewerbeinhaber | .anmelder | .beruehrteKammergliederung => .gilt true
    | .sonstSachlichBeteiligteKammergliederung | .anderer => .nichtGeregelt

/-- Entspricht der Antrag der Form (schriftlich und begründet)?
    @key 10007517/p349/abs2/s1/satz2 -/
def antragFormgerecht (tag : Datum) (schriftlich begruendet : Bool) : Option Bool :=
  seit fassung346 tag (schriftlich && begruendet)

/-- Darf der Minister den Antrag zurückweisen oder von der Einleitung absehen? Wenn kein ernst zu nehmender Zweifel besteht oder über die Frage in den letzten fünf Jahren entschieden wurde.
    @key 10007517/p349/abs4 -/
def zurueckweisungMoeglich (tag : Datum) (ernstZuNehmenderZweifel : Wertung) (letzteEntscheidung : Option Datum) (heute : Datum) : Option Wertung :=
  seit fassung346 tag <|
    let innerhalbFuenfJahre : Wertung :=
      match letzteEntscheidung with
      | none => .nein
      | some e => if Datum.lt heute (e.plusJahre 5) then .ja else if heute == e.plusJahre 5 then .offen else .nein
    ernstZuNehmenderZweifel.nicht.oder innerhalbFuenfJahre

/-- Was von Amts wegen geschieht. -/
inductive Amtswegig where
  /-- Eine Behörde außerhalb des Ministeriums muss den Antrag stellen. -/
  | antragStellen
  /-- Der Minister muss das Verfahren einleiten. -/
  | verfahrenEinleiten
  /-- Nichts davon. -/
  | nichts
  | offen
  deriving DecidableEq, Repr

/-- Die Frage ist Vorfrage eines Verwaltungsverfahrens und braucht die Gesichtspunkte des § 29 Satz 2. `vomZurueckweisenGebrauch`: Außerhalb des Ministeriums, ob ein Grund nach Abs 4 vorliegt; beim Minister, ob er von
    der Einleitung absieht.
    @key 10007517/p349/abs3/satz1
    @key 10007517/p349/abs3/satz2 -/
def antragVonAmtsWegen (tag : Datum) (vorfrage beimMinisterAnhaengig : Bool) (ohneParagraf29NichtBeurteilbar abs4Grund : Wertung) : Option (Aussage Amtswegig) :=
  seit fassung346 tag <|
    if !vorfrage then .nichtGeregelt else
    .gilt (match ohneParagraf29NichtBeurteilbar, abs4Grund with
      | .nein, _ | _, .ja => .nichts
      | .ja, .nein => if beimMinisterAnhaengig then .verfahrenEinleiten else .antragStellen
      | _, _ => .offen)

/-- Die einzuholenden schriftlichen Stellungnahmen, wenn nicht zurückgewiesen oder abgesehen wird.
    @key 10007517/p349/abs5 -/
def stellungnahmen (tag : Datum) (zurueckgewiesenOderAbgesehen : Bool) : Option (Aussage (List Beteiligter)) :=
  seit fassung346 tag <|
    if zurueckgewiesenOderAbgesehen then .nichtGeregelt
    else .gilt [.gewerbeinhaber, .anmelder, .beruehrteKammergliederung, .sonstSachlichBeteiligteKammergliederung]

/-- Ist der Beteiligte Partei mit Beschwerde an das Landesverwaltungsgericht und Revision an den Verwaltungsgerichtshof?
    @key 10007517/p349/abs6 -/
def parteiMitRechtsmittel (tag : Datum) (wer : Beteiligter) : Option (Aussage Bool) :=
  seit fassung346 tag <| if wer == .anderer then .nichtGeregelt else .gilt true

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem gewerbefeststellung_vor_fassung_ohne_antwort :
    gutachtenAufforderbar ⟨2025, 12, 31⟩ true .ja false = none ∧ zuHoeren348 ⟨2025, 12, 31⟩ true = none ∧
    antragsberechtigt ⟨2025, 12, 31⟩ .anmelder = none := by decide

/-- **Satz (Gutachten im Nachsichtsverfahren):** Auffordern, außer es liegt vor; Handel an die Sektion Handel. -/
theorem gutachten_faelle :
    gutachtenAufforderbar heute true .ja false = some (.gilt .ja) ∧ gutachtenAufforderbar heute true .ja true = some (.gilt .nein) ∧
    gutachtenAufforderbar heute false .ja false = some .nichtGeregelt ∧
    gutachtenGliederung heute true = some (.gilt .sektionHandel) ∧ gutachtenGliederung heute false = some .nichtGeregelt := by decide

/-- **Satz (Industriebetrieb):** Offenkundigkeit führt zur Untersagung; Zweifel zur Feststellung. -/
theorem industrie_faelle :
    industrieAnmeldungUntersagen heute .ja .nein = some .ja ∧ industrieAnmeldungUntersagen heute .nein .ja = some .ja ∧
    industrieAnmeldungUntersagen heute .nein .nein = some .nein ∧
    industrieFeststellung heute true .ja = some (.gilt .ja) ∧ industrieFeststellung heute false .ja = some .nichtGeregelt ∧
    zuHoeren347 heute true = some [.sektionAnStelleDerFachgruppen, .fachverbandIndustrie, .landeskammer, .arbeiterkammer] ∧
    zuHoeren347 heute false = some [.beteiligteFachgruppen, .fachverbandIndustrie, .landeskammer, .arbeiterkammer] := by decide

/-- **Satz (Beschwerde der Kammern):** Nicht gehört oder einem rechtzeitigen Gutachten widersprochen; ein verspätetes Gutachten zählt nicht. -/
theorem beschwerde_faelle :
    beschwerderecht347 heute .fachverbandIndustrie false false false = some (.gilt true) ∧
    beschwerderecht347 heute .beteiligteFachgruppen true true true = some (.gilt true) ∧
    beschwerderecht347 heute .sektionAnStelleDerFachgruppen true false true = some (.gilt false) ∧
    beschwerderecht347 heute .arbeiterkammer false false false = some .nichtGeregelt ∧
    beschwerderecht348 heute .interessenvertretungen true true true = some (.gilt true) ∧
    beschwerderecht348 heute .landeskammer true true false = some (.gilt false) ∧
    beschwerderecht348 heute .arbeiterkammer false false false = some .nichtGeregelt := by decide

/-- **Satz (§ 348):** Die vier Anlässe, sonst nichts; Antrag mit Interesse; der Zeitpunkt bei Verneinung. -/
theorem anwendbarkeit_faelle :
    zuEntscheiden348 heute .gewerbeanmeldung .ja = some (.gilt .ja) ∧ zuEntscheiden348 heute .strafverfahrenNach366 .offen = some (.gilt .offen) ∧
    zuEntscheiden348 heute .feststellungsantragNach74 .nein = some (.gilt .nein) ∧ zuEntscheiden348 heute .anlagengenehmigungsansuchen .ja = some (.gilt .ja) ∧
    zuEntscheiden348 heute .anderer .ja = some .nichtGeregelt ∧ zuHoeren348 heute true = some (.gilt [.landeskammer, .interessenvertretungen]) ∧ zuHoeren348 heute false = some .nichtGeregelt ∧
    feststellungAufAntrag heute true .ja = some (.gilt .ja) ∧ feststellungAufAntrag heute true .nein = some (.gilt .nein) ∧
    feststellungAufAntrag heute false .ja = some .nichtGeregelt ∧
    feststellungsinhalt heute false = some [.nichtAufrecht, .zeitpunktDerEndigung] ∧ feststellungsinhalt heute true = some [.aufrecht] := by decide

/-- **Satz (§ 349, Antrag und Rechte):** Zuständigkeit, Antragsrecht, Form, Parteistellung. -/
theorem umfang_faelle :
    ministerZustaendig heute .umfang false = some (.gilt true) ∧ ministerZustaendig heute .einordnungDerTaetigkeit true = some (.gilt true) ∧
    ministerZustaendig heute .einordnungDerTaetigkeit false = some .nichtGeregelt ∧ ministerZustaendig heute .andere true = some .nichtGeregelt ∧
    antragsberechtigt heute .anmelder = some (.gilt true) ∧ antragsberechtigt heute .anderer = some .nichtGeregelt ∧
    antragFormgerecht heute true false = some false ∧ parteiMitRechtsmittel heute .beruehrteKammergliederung = some (.gilt true) ∧
    parteiMitRechtsmittel heute .anderer = some .nichtGeregelt ∧
    stellungnahmen heute true = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Zurückweisung und Vorfrage):** Kein ernster Zweifel oder eine Entscheidung vor weniger als fünf Jahren; bei der Vorfrage Antrag oder Einleitung. -/
theorem zurueckweisung_faelle :
    zurueckweisungMoeglich heute .ja none heute = some .nein ∧ zurueckweisungMoeglich heute .nein none heute = some .ja ∧
    zurueckweisungMoeglich heute .ja (some ⟨2022, 1, 1⟩) heute = some .ja ∧
    zurueckweisungMoeglich heute .ja (some ⟨2021, 12, 25⟩) heute = some .offen ∧
    zurueckweisungMoeglich heute .ja (some ⟨2021, 12, 24⟩) heute = some .nein ∧
    antragVonAmtsWegen heute true false .ja .nein = some (.gilt .antragStellen) ∧
    antragVonAmtsWegen heute true true .ja .nein = some (.gilt .verfahrenEinleiten) ∧
    antragVonAmtsWegen heute true false .ja .ja = some (.gilt .nichts) ∧ antragVonAmtsWegen heute true false .nein .nein = some (.gilt .nichts) ∧
    antragVonAmtsWegen heute true false .offen .nein = some (.gilt .offen) ∧
    antragVonAmtsWegen heute false false .ja .nein = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Fristen):** Vier Wochen ab 2. März enden am 30. März, sechs Wochen am 13. April, vier Monate am 2. Juli. -/
theorem fristen_faelle :
    gutachtenFristEnde ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ ∧ sechsWochenEnde ⟨2026, 3, 2⟩ = ⟨2026, 4, 13⟩ ∧ bescheidFristEnde ⟨2026, 3, 2⟩ = ⟨2026, 7, 2⟩ ∧
    gutachtenRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧ gutachtenRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    bescheidRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja ∧ bescheidRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = some .nein := by decide

/-- **Satz (Stellungnahmen):** Genau diese vier Stellen. -/
theorem stellungnahmen_liste :
    stellungnahmen ⟨2026, 12, 25⟩ false = some (.gilt [.gewerbeinhaber, .anmelder, .beruehrteKammergliederung, .sonstSachlichBeteiligteKammergliederung]) := by decide

/-- **Satz (Form):** Schriftlich und begründet. -/
theorem form_faelle : antragFormgerecht ⟨2026, 12, 25⟩ true true = some true ∧ antragFormgerecht ⟨2026, 12, 25⟩ false true = some false := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem gewerbefeststellung_beginn_je_funktion :
    (∀ (nachsichtsverfahren : Bool) (zweckentsprechend : Wertung) (liegtBereitsVor : Bool), (gutachtenAufforderbar ⟨2026, 1, 1⟩ nachsichtsverfahren zweckentsprechend liegtBereitsVor).isSome = true ∧ gutachtenAufforderbar ⟨2025, 12, 31⟩ nachsichtsverfahren zweckentsprechend liegtBereitsVor = none) ∧
    (∀ (gremiumDerSektionHandel : Bool), (gutachtenGliederung ⟨2026, 1, 1⟩ gremiumDerSektionHandel).isSome = true ∧ gutachtenGliederung ⟨2025, 12, 31⟩ gremiumDerSektionHandel = none) ∧
    (∀ (eingelangt erlassen : Datum), (bescheidRechtzeitig ⟨2026, 1, 1⟩ eingelangt erlassen).isSome = true ∧ bescheidRechtzeitig ⟨2025, 12, 31⟩ eingelangt erlassen = none) ∧
    (∀ (aufgefordert abgegeben : Datum), (gutachtenRechtzeitig ⟨2026, 1, 1⟩ aufgefordert abgegeben).isSome = true ∧ gutachtenRechtzeitig ⟨2025, 12, 31⟩ aufgefordert abgegeben = none) ∧
    (∀ (offenkundigNichtBeabsichtigt offenkundigNichtMoeglich : Wertung), (industrieAnmeldungUntersagen ⟨2026, 1, 1⟩ offenkundigNichtBeabsichtigt offenkundigNichtMoeglich).isSome = true ∧ industrieAnmeldungUntersagen ⟨2025, 12, 31⟩ offenkundigNichtBeabsichtigt offenkundigNichtMoeglich = none) ∧
    (∀ (nachEintragungBescheidOderGewerbeschein : Bool) (zweifel : Wertung), (industrieFeststellung ⟨2026, 1, 1⟩ nachEintragungBescheidOderGewerbeschein zweifel).isSome = true ∧ industrieFeststellung ⟨2025, 12, 31⟩ nachEintragungBescheidOderGewerbeschein zweifel = none) ∧
    (∀ (mehrereFachgruppenEinerSektion : Bool), (zuHoeren347 ⟨2026, 1, 1⟩ mehrereFachgruppenEinerSektion).isSome = true ∧ zuHoeren347 ⟨2025, 12, 31⟩ mehrereFachgruppenEinerSektion = none) ∧
    (∀ (wer : Stelle) (gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht : Bool), (beschwerderecht347 ⟨2026, 1, 1⟩ wer gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht).isSome = true ∧ beschwerderecht347 ⟨2025, 12, 31⟩ wer gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht = none) ∧
    (∀ (a : Anlass) (zweifel : Wertung), (zuEntscheiden348 ⟨2026, 1, 1⟩ a zweifel).isSome = true ∧ zuEntscheiden348 ⟨2025, 12, 31⟩ a zweifel = none) ∧
    (∀ (e : Bool), (zuHoeren348 ⟨2026, 1, 1⟩ e).isSome = true ∧ zuHoeren348 ⟨2025, 12, 31⟩ e = none) ∧
    (∀ (wer : Stelle) (gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht : Bool), (beschwerderecht348 ⟨2026, 1, 1⟩ wer gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht).isSome = true ∧ beschwerderecht348 ⟨2025, 12, 31⟩ wer gehoert gutachtenFristgerechtAbgegeben bescheidWiderspricht = none) ∧
    (∀ (antragGestellt : Bool) (rechtlichesInteresse : Wertung), (feststellungAufAntrag ⟨2026, 1, 1⟩ antragGestellt rechtlichesInteresse).isSome = true ∧ feststellungAufAntrag ⟨2025, 12, 31⟩ antragGestellt rechtlichesInteresse = none) ∧
    (∀ (aufrecht : Bool), (feststellungsinhalt ⟨2026, 1, 1⟩ aufrecht).isSome = true ∧ feststellungsinhalt ⟨2025, 12, 31⟩ aufrecht = none) ∧
    (∀ (f : Frage) (g : Bool), (ministerZustaendig ⟨2026, 1, 1⟩ f g).isSome = true ∧ ministerZustaendig ⟨2025, 12, 31⟩ f g = none) ∧
    (∀ (wer : Beteiligter), (antragsberechtigt ⟨2026, 1, 1⟩ wer).isSome = true ∧ antragsberechtigt ⟨2025, 12, 31⟩ wer = none) ∧
    (∀ (schriftlich begruendet : Bool), (antragFormgerecht ⟨2026, 1, 1⟩ schriftlich begruendet).isSome = true ∧ antragFormgerecht ⟨2025, 12, 31⟩ schriftlich begruendet = none) ∧
    (∀ (ernstZuNehmenderZweifel : Wertung) (letzteEntscheidung : Option Datum) (heute : Datum), (zurueckweisungMoeglich ⟨2026, 1, 1⟩ ernstZuNehmenderZweifel letzteEntscheidung heute).isSome = true ∧ zurueckweisungMoeglich ⟨2025, 12, 31⟩ ernstZuNehmenderZweifel letzteEntscheidung heute = none) ∧
    (∀ (vorfrage beimMinisterAnhaengig : Bool) (ohneParagraf29NichtBeurteilbar abs4Grund : Wertung), (antragVonAmtsWegen ⟨2026, 1, 1⟩ vorfrage beimMinisterAnhaengig ohneParagraf29NichtBeurteilbar abs4Grund).isSome = true ∧ antragVonAmtsWegen ⟨2025, 12, 31⟩ vorfrage beimMinisterAnhaengig ohneParagraf29NichtBeurteilbar abs4Grund = none) ∧
    (∀ (zurueckgewiesenOderAbgesehen : Bool), (stellungnahmen ⟨2026, 1, 1⟩ zurueckgewiesenOderAbgesehen).isSome = true ∧ stellungnahmen ⟨2025, 12, 31⟩ zurueckgewiesenOderAbgesehen = none) ∧
    (∀ (wer : Beteiligter), (parteiMitRechtsmittel ⟨2026, 1, 1⟩ wer).isSome = true ∧ parteiMitRechtsmittel ⟨2025, 12, 31⟩ wer = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Feststellung346
