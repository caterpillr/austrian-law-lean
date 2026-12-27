import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.AngG.AbfertigungAlt
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Wechsel von der alten in die neue Abfertigung (§§ 47, 48 BMSVG), Strafen (§ 45)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 45 (`NOR40195791`), § 45a (`NOR40153744`), § 47 (`NOR40144759`), § 48 (`NOR40033064`). § 47 Abs 5 und 6 gelten in dieser Fassung seit 1. Jänner 2013 (§ 73 Abs 18); inhaltlich standen sie vorher als Abs 6 und 7. Neu war damals der Wegfall des alten Abs 5, der Übertragungen nach Abs 3 nur bis 31. Dezember 2012 zuließ. §§ 45 und 45a treten mit 1. Jänner 2028 außer Kraft (§ 73 Abs 43, BGBl. I Nr. 88/2026).

Wer sein Arbeitsverhältnis am 31. Dezember 2002 schon hatte, kann mit dem Arbeitgeber schriftlich in die Abfertigung neu wechseln, niemand muss das. Entweder bleibt die alte Anwartschaft ‚eingefroren‘ (§ 47 Abs 2) oder sie wird mit einem vereinbarten Betrag in die Vorsorgekasse übertragen (Abs 3).

Zitate:
* **§ 45 BMSVG** (`NOR40195791`):
  * § 45 Abs 1: „Wer den Bestimmungen der §§ 22 und 23 zuwiderhandelt, begeht eine Verwaltungsübertretung und ist von der FMA bei vorsätzlicher Begehung mit einer Geldstrafe bis zu 60 000 Euro, bei fahrlässiger Begehung mit einer Geldstrafe bis zu 30 000 Euro zu bestrafen.“
* **§ 47 BMSVG** (`NOR40144759`):
  * § 47 Abs 1: „Für zum 31. Dezember 2002 bestehende Arbeitsverhältnisse kann ab 1. Jänner 2003 in einer schriftlichen Vereinbarung zwischen Arbeitgeber und Arbeitnehmer ab einem zu vereinbarenden Stichtag für die weitere Dauer des Arbeitsverhältnisses die Geltung dieses Bundesgesetzes anstelle der Abfertigungsregelungen nach dem Angestelltengesetz, dem Arbeiter-Abfertigungsgesetz, dem Gutsangestelltengesetz, dem ORF-Gesetz, den allgemeinen Vertragsbedingungen für Dienstverträge bei den Österreichischen Bundesbahnen (AVB) und dem Hausgehilfen- und Hausangestelltengesetz festgelegt werden.“
  * § 47 Abs 2 Satz 1: „Falls in der Vereinbarung nach Abs. 1 keine Übertragung der Altabfertigungsanwartschaft nach Abs. 3 festgelegt wird, finden auf die Altabfertigungsanwartschaft bis zum Stichtag weiterhin die Abfertigungsbestimmungen nach dem Angestelltengesetz, dem Arbeiter-Abfertigungsgesetz und dem Gutsangestelltengesetz, dem ORF-Gesetz, den allgemeinen Vertragsbedingungen für Dienstverträge bei den Österreichischen Bundesbahnen (AVB), die Bestimmungen über das außerordentliche Entgelt nach dem Hausgehilfen- und Hausangestelltengesetz sowie nach Kollektivverträgen mit der Maßgabe Anwendung, dass sich das Ausmaß der Abfertigung aus der Anzahl der zum Zeitpunkt des Stichtags fiktiv erworbenen Monatsentgelte ergibt.“
  * § 47 Abs 2 Satz 2: „Der Berechnung der Abfertigung ist das für den letzten Monat des Arbeitsverhältnisses gebührende Entgelt zu Grunde zu legen.“
  * § 47 Abs 3 Einleitung: „Die Übertragung von Altabfertigungsanwartschaften auf Grund von zum 31. Dezember 2002 bestehenden Arbeitsverhältnissen auf eine BV-Kasse im Sinne dieses Bundesgesetzes ist unter folgenden Voraussetzungen zulässig:“
  * § 47 Abs 3 Z 1: „Die Übertragung von Altabfertigungsanwartschaften bedarf einer schriftlichen Einzelvereinbarung zwischen Arbeitgeber und Arbeitnehmer, die von den Abfertigungsbestimmungen nach dem Angestelltengesetz, dem Arbeiter-Abfertigungsgesetz, dem Gutsangestelltengesetz, dem ORF-Gesetz, den allgemeinen Vertragsbedingungen für Dienstverträge bei den Österreichischen Bundesbahnen (AVB), dem Hausgehilfen- und Hausangestelltengesetz sowie nach Kollektivverträgen abweichen kann.“
  * § 47 Abs 3 Z 2: „Die Überweisung des vereinbarten Übertragungsbetrages an die BV-Kasse hat ab dem Zeitpunkt der Übertragung binnen längstens fünf Jahren zu erfolgen.“
  * § 47 Abs 3 Z 3: „Die Überweisung des vereinbarten Übertragungsbetrages hat jährlich mindestens mit je einem Fünftel zuzüglich der Rechnungszinsen von 6 vH per anno des noch aushaftenden Übertragungsbetrages zu erfolgen, vorzeitige Überweisungen sind zulässig.“
  * § 47 Abs 3 Z 4: „Im Falle der Beendigung des Arbeitsverhältnisses, ausgenommen die in § 14 Abs. 2 genannten Fälle, hat der Arbeitgeber den aushaftenden Teil des vereinbarten Übertragungsbetrages vorzeitig an die BV-Kasse zu überweisen.“
  * § 47 Abs 4: „Auf in die BV-Kasse übertragene Altabfertigungsanwartschaften finden die Bestimmungen des 1. Teiles, 4. Abschnitt (Leistungsrecht), Anwendung.“
  * § 47 Abs 5: „Soweit die in Abs. 1 genannten gesetzlichen Abfertigungsregelungen für den Anspruch auf Abfertigung das Erfordernis einer mindestens zehnjährigen ununterbrochenen Dienstzeit vorsehen, sind auch Dienstzeiten im selben Arbeitsverhältnis nach dem Übertritt nach Abs. 1 auf dieses Erfordernis anzurechnen.“
  * § 47 Abs 6: „Im Falle eines Übertritts nach Abs. 1 und 3 sind bei der Berechnung der Einzahlungsjahre nach § 14 Abs. 2 Z 4 die bisher in diesem Arbeitsverhältnis zurückgelegten Dienstzeiten zu berücksichtigen.“
* **§ 48 BMSVG** (`NOR40033064`):
  * § 48 Abs 1: „Die Rechte, die dem Arbeitnehmer auf Grund dieses Bundesgesetzes zustehen, können durch Arbeitsvertrag oder Normen der kollektiven Rechtsgestaltung weder aufgehoben noch beschränkt werden. Regelungen im Sinne des Abs. 2 werden dadurch nicht berührt.“
  * § 48 Abs 2 Satz 1: „Im Zeitpunkt des In-Kraft-Tretens dieses Bundesgesetzes bestehende Normen der kollektiven Rechtsgestaltung oder Einzelvereinbarungen, die Abfertigungsansprüche über dem gesetzlich festgelegten Ausmaß vorsehen, werden durch die Regelungen dieses Bundesgesetzes nicht berührt.“
  * § 48 Abs 2 Satz 2: „Solche Regelungen treten für Arbeitsverhältnisse, deren vertraglich vereinbarter Beginn nach dem 31. Dezember 2002, unbeschadet § 46, liegt, oder für Arbeitsverhältnisse, bei denen eine Vereinbarung gemäß § 47 Abs. 1 geschlossen wird, ab dem Zeitpunkt der Wirksamkeit dieser Vereinbarung insoweit außer Kraft, als sie nicht einen die Höhe des gesetzlichen Abfertigungsanspruches unter Anwendung der bis zu diesem Zeitpunkt geltenden gesetzlichen Abfertigungsbestimmungen übersteigenden Anspruch bezogen auf die Anzahl der zustehenden Monatsentgelte vorsehen.“
  * § 48 Abs 2 Satz 3: „Wird bei einer Vereinbarung gemäß § 47 Abs. 1 und 2 dieser übersteigende Anspruch in ausdrücklicher Form berücksichtigt, treten insoweit die vorangeführten Regelungen außer Kraft.“
  * § 48 Abs 2 Satz 4: „Bei Beendigung von Arbeitsverhältnissen, in denen eine Übertrittsvereinbarung gemäß § 47 Abs. 1 abgeschlossen wurde, gebührt ein solcher Mehranspruch nur in jenem Anteil, der über das zum Übertrittszeitpunkt (Stichtag) zu berücksichtigende Ausmaß (§ 47 Abs. 3) hinausgeht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 (OGH, VwGH, VfGH). Normsuche in Rechtssätzen: zu ‚BMSVG § 47‘ 1 Rechtssatz, zu ‚BMVG § 47‘, ‚BMSVG § 48‘ und ‚BMVG § 48‘ je 0. Textsuche in Entscheidungstexten: ‚§ 47 BMSVG‘ 3 Treffer, ‚§ 48 BMSVG‘ 1 Treffer.

* **RS0123581** (OGH 8ObA31/08d, 9ObA10/16k; `ECLI:AT:OGH0002:2008:RS0123581`): »Die Auffassung, dass vor dem 1.1.2003 geschlossene Vereinbarungen allein deswegen als (absolut) nichtig zu qualifizieren seien, entbehrt damit einer vom Gesetzeswortlaut des § 47 Abs 1 BMSVG getragenen Grundlage.«
* **9ObA83/13s** (OGH, 27. September 2013; `ECLI:AT:OGH0002:2013:009OBA00083.13S.0927.000`), Zurückweisungsbeschluss: Die Revision stellte die Anfechtung einer Übertragungsvereinbarung wegen List nicht in Frage; der OGH hielt fest, »dass die Vereinbarung nach § 47 BMSVG der Schriftform bedarf«.
* **10Ra66/12t** (OLG Wien, 28. November 2012; `ECLI:AT:OLG0009:2012:0100RA00066.12T.1128.000`): Ein subsidiärer kollektivvertraglicher Abfertigungsanspruch blieb neben dem BMSVG, die Kassenleistung wurde aber nach der Anrechnungsklausel des Kollektivvertrags angerechnet: »Auf den kollektivvertraglichen Abfertigungsanspruch war daher der Anspruch des Klägers gegenüber der Mitarbeitervorsorgekasse«. Es ging um Weitergeltung nach § 46 Abs 3 Z 1, nicht um die Rechnung des § 48 Abs 2; die Revision wurde zugelassen, ob sie erhoben wurde, ist nicht geprüft.
* **9ObA10/16k** (OGH, 18. März 2016; `ECLI:AT:OGH0002:2016:009OBA00010.16K.0318.000`), Zurückweisungsbeschluss: Auch eine Klausel in einem vor 2003 neu abgeschlossenen Vertrag kann den Wechsel ab 1. Jänner 2003 festlegen; eine Regelung über die alte Anwartschaft braucht sie nicht, weil Abs 2 von selbst gilt.

Ob es eine Untergrenze für den Übertragungsbetrag gibt, haben die Suchen nicht ergeben: ‚Altabfertigung Übertragung‘ (Rechtssätze) 0 Treffer, ‚Übertragungsbetrag sittenwidrig BV-Kasse Abfertigung‘ und ‚§ 47 BMSVG Übertragungsbetrag‘ (Entscheidungstexte) je 0; ‚Altabfertigungsanwartschaft‘ (Entscheidungstexte) 3 Treffer (8ObA96/21g zur Haftung der Kasse, 3Ob192/14b zum Mindestanspruch nach § 24, 9ObA10/16k oben). Der VfGH (E2536/2016) befasst sich mit der Steuer auf freiwillige Abfertigungen, nicht mit diesen Fragen.

## Befunde

* **Niemand muss wechseln (`bmsvg_uebertritt_nur_mit_beiden`):** Ohne schriftliche Zustimmung von beiden Seiten bleibt die alte Abfertigung.
* **Beim Einfrieren zählt das letzte Gehalt (`bmsvg_eingefroren_nach_letztem_entgelt`):** Die Zahl der Monatsgehälter steht am Stichtag fest, die Höhe steigt mit dem Gehalt am Ende.
* **Raten sind mindestens ein Fünftel plus 6 Prozent (`bmsvg_ratenplan_beispiel`):** Die Zinsen rechnet der noch offene Betrag.
* **Die alte Zeit zählt nur beim vollen Wechsel (`bmsvg_einzahlungsjahre_nur_beim_vollen_wechsel`):** Für die drei Einzahlungsjahre zählt die Dienstzeit vor dem Wechsel nur, wenn auch die alte Anwartschaft übertragen wurde.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 3 Z 3 verlangt ‚jährlich mindestens‘ ein Fünftel und erlaubt zugleich vorzeitige Überweisungen. Ob eine frühere größere Rate spätere Fünftel ersetzt, sagt der Text nicht; das Modell antwortet dann `offen`.
* Vor 2008 sprach Z 3 von 6 vH ‚des jährlichen Übertragungsbetrages‘; was das bedeutet, ist nicht geprüft. Für solche Vereinbarungen gibt der Ratenplan keine Antwort.

## Annahmen

Beträge in Cent. Die Raten werden auf ganze Cent aufgerundet, die Zinsen ebenso. Jede Rate wird am Ende ihres Jahres gezahlt, die Zinsen laufen auf den Stand zu Jahresbeginn. Die Grenzen des § 47 Abs 3 Z 4 beim Tod mit weniger als 36 Monaten sind offen (§ 14 Abs 5 gibt die Abfertigung unabhängig von Abs 2). Die eingefrorene Abfertigung rechnet Angestellte (§ 23 AngG, `AngG.AbfertigungAlt`); andere Gesetze sind nicht gerechnet. Die Monatsgehälter der günstigeren Vereinbarung nach § 48 sind Eingaben.

## Nicht modelliert

Die Untergrenze des Übertragungsbetrags (Gesetz schweigt), die Strafverjährung, die Höhe der FMA-Kosten (§ 45a) und die Fassungen vor den genannten Tagen.

* @nicht-modelliert p45/abs2/satz1: Der Auftrag, die Handlung einzustellen, folgt jeder Zuwiderhandlung; es gibt nichts zu prüfen.
* @nicht-modelliert p45/abs2/satz2: Vermerk des RIS zur Aufhebung des früheren Abs 3, kein Normtext.
* @nicht-modelliert p45a/abs1/satz2: Auftrag an die FMA, einen Rechnungskreis zu bilden.
* @nicht-modelliert p45a/abs2/satz1: Vorschreibung mit Bescheid; die Höhe regelt die Verordnung.
* @nicht-modelliert p45a/abs2/satz2: Verordnungsermächtigung.
* @nicht-modelliert p45a/abs2/satz3: Einleitung der Aufzählung zur Verordnung.
* @nicht-modelliert p45a/abs2/z1: Inhalt der Verordnung (Bemessungsgrundlagen), ohne Zahl im Gesetz.
* @nicht-modelliert p45a/abs2/z2: Inhalt der Verordnung (Termine und Fristen), ohne Zahl im Gesetz.
* @nicht-modelliert p45a/abs2/s1: Auskunftspflicht der Kassen ohne eigene Frist oder Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 45, 47, 48 BMSVG, OGH RS0123581 | `bmsvg_uebertritt_nur_mit_beiden`, `bmsvg_eingefroren_nach_letztem_entgelt`, `bmsvg_ratenplan_beispiel`, `bmsvg_einzahlungsjahre_nur_beim_vollen_wechsel`

namespace AustrianLawLean.BMSVG.Uebertritt47

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BMSVG.Abfertigung (Beendigung Lage Ergebnis)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-! ## § 45: Strafen -/

/-- § 45 Abs 1: Höchste Geldstrafe in Euro für eine Tat gegen §§ 22 und 23 am Tag `tat`. `vorsaetzlich`
    wählt zwischen Vorsatz und Fahrlässigkeit; eine Tat ohne Verschulden bildet die Funktion nicht ab
    (`false` heißt fahrlässig). Ohne eine solche Tat sagt die Stelle nichts (`none`); ebenso vor dem 3. Jänner 2018 (§ 73 Abs 32) und ab
    2028 (§ 45 ist dann aufgehoben).
    @key p45/abs1 -/
def hoechstStrafeEuro (tat : Datum) (gegenParagraph22oder23 vorsaetzlich : Bool) : Option Nat :=
  if Datum.lt tat ⟨2018, 1, 3⟩ || Datum.le ⟨2028, 1, 1⟩ tat || !gegenParagraph22oder23 then none
  else some (if vorsaetzlich then 60000 else 30000)

/-- § 45a Abs 1 Satz 1: Tragen BV-Kassen die Kosten der FMA aus dem Rechnungskreis Wertpapieraufsicht?
    Für Kassen nach § 18 ja; für andere sagt der Satz nichts (`offen`). Die Höhe folgt aus dem
    verwiesenen § 19 FMABG und ist nicht gerechnet. Gilt vom 1. Jänner 2014 bis 31. Dezember 2027.
    @key p45a/abs1/satz1 -/
def fmaKostenTragen (tag : Datum) (bvKasseNach18 : Bool) : Wertung :=
  if Datum.lt tag ⟨2014, 1, 1⟩ || Datum.le ⟨2028, 1, 1⟩ tag then .offen
  else if bvKasseNach18 then .ja else .offen

/-! ## § 47: Übertritt -/

/-- § 47 Abs 1 und 3 Z 1: Die Vereinbarung. `uebertragungCent`: vereinbarter Betrag für die alte
    Anwartschaft, `none` heißt Einfrieren (Abs 2). -/
structure Vereinbarung where
  stichtag : Datum
  schriftlich : Bool
  arbeitgeberStimmtZu : Bool
  arbeitnehmerStimmtZu : Bool
  uebertragungCent : Option Nat
  deriving DecidableEq, Repr

/-- § 47 Abs 1 und Abs 3 Z 1: Kann so gewechselt werden? Nur, wenn das Arbeitsverhältnis am 31.
    Dezember 2002 bestanden hat, beide schriftlich zustimmen (eine Einzelvereinbarung, bei
    Übertragung auch nach Abs 3 Z 1) und der Stichtag ab dem 1. Jänner 2003 liegt. Die Höhe des
    Betrags ist frei (`bmsvg_uebertritt_betrag_egal`).
    @key p47/abs1
    @key p47/abs3/satz1
    @key p47/abs3/z1 -/
def uebertrittMoeglich (bestandEnde2002 : Bool) (v : Vereinbarung) : Wertung :=
  Wertung.ofBool (bestandEnde2002 && v.schriftlich && v.arbeitgeberStimmtZu && v.arbeitnehmerStimmtZu
    && !Datum.lt v.stichtag ⟨2003, 1, 1⟩)

/-- § 47 Abs 2: Die eingefrorene Anwartschaft am Ende: die Zahl der Monatsgehälter nach den
    Dienstjahren am Stichtag, gerechnet mit dem letzten Monatsgehalt. Ob überhaupt ein Anspruch
    besteht, richtet sich nach dem alten Recht (hier § 23 AngG, etwa nicht bei Selbstkündigung,
    vorbehaltlich § 23a).
    @key p47/abs2/satz1
    @key p47/abs2/satz2 -/
def eingefroren (dienstjahreAmStichtag letztesMonatsentgeltCent : Nat) (b : Beendigung) :
    AngG.AbfertigungAlt.Anspruch × Nat :=
  (AngG.AbfertigungAlt.anspruch b,
    AngG.AbfertigungAlt.monatsentgelte dienstjahreAmStichtag * letztesMonatsentgeltCent)

/-- § 47 Abs 3 Z 3: die Mindestrate eines Jahres, ein Fünftel des Betrags (aufgerundet), höchstens
    der noch offene Rest.
    @key p47/abs3/z3 -/
def rateCent (betrag rest : Nat) : Nat := min rest ((betrag + 4) / 5)

/-- § 47 Abs 3 Z 3: 6 vH Rechnungszinsen eines Jahres vom noch offenen Betrag (aufgerundet).
    @key p47/abs3/z3 -/
def zinsenCent (rest : Nat) : Nat := (rest * 6 + 99) / 100

/-- § 47 Abs 3 Z 2 und 3: Zahlungsplan mit den Mindestraten: je Jahr (Rate, Zinsen). `none`: die
    Vereinbarung ist vor 2008 geschlossen (andere Zinsregel, § 73 Abs 7).
    @key p47/abs3/z2
    @key p47/abs3/z3 -/
def ratenplan (vereinbartAm : Datum) (betrag : Nat) : Option (List (Nat × Nat)) :=
  let jahre := (List.range 5).foldl
    (fun (s : Nat × List (Nat × Nat)) _ =>
      let r := rateCent betrag s.1
      if s.1 = 0 then s else (s.1 - r, s.2 ++ [(r, zinsenCent s.1)])) (betrag, [])
  abStichtag ⟨2008, 1, 1⟩ vereinbartAm jahre.2

/-- § 47 Abs 3 Z 2 und 3: Ist eine Folge von Zahlungen (Kapital je Jahr, ohne Zinsen) zulässig?
    Höchstens fünf Jahre und der ganze Betrag. Jedes Jahr mindestens die Mindestrate: `ja`. Fällt ein
    Jahr darunter, holt aber eine frühere Zahlung alle Fünftel auf: `offen` (vorzeitige Zahlungen sind
    zulässig, ob sie spätere Raten ersetzen, sagt der Text nicht). Sonst `nein`.
    @key p47/abs3/z2
    @key p47/abs3/z3 -/
def planZulaessig (betrag : Nat) (zahlungen : List Nat) : Wertung :=
  if 5 < zahlungen.length || zahlungen.sum < betrag then .nein
  else
    let jedesJahr := (zahlungen.foldl (fun (s : Nat × Bool) z => (s.1 - z, s.2 && decide (rateCent betrag s.1 ≤ z)))
      (betrag, true)).2
    let kumuliert := (zahlungen.foldl (fun (s : Nat × Nat × Bool) z =>
      (s.1 + z, s.2.1 + 1, s.2.2 && decide (min betrag ((s.2.1 + 1) * ((betrag + 4) / 5)) ≤ s.1 + z)))
      (0, 0, true)).2.2
    if jedesJahr then .ja else if kumuliert then .offen else .nein

/-- § 47 Abs 3 Z 4: Wird der offene Rest mit dem Ende des Arbeitsverhältnisses sofort fällig? Ja, außer
    in den Fällen des § 14 Abs 2 (`BMSVG.Abfertigung.ausschluss`: Selbstkündigung, verschuldete Entlassung,
    unberechtigter Austritt oder weniger als 36 Beitragsmonate). Bei den 36 Monaten zählt die Dienstzeit
    vor dem Wechsel mit (Abs 6; der Plan setzt eine Übertragung voraus). Tod mit weniger als 36 Monaten:
    `offen`, weil § 14 Abs 5 die Abfertigung ohne die Voraussetzungen des Abs 2 gibt.
    @key p47/abs3/z4
    @key p47/abs6 -/
def restSofortFaellig (b : Beendigung) (monateVorUebertritt monateSeit : Nat) : Wertung :=
  if b = .tod ∧ monateVorUebertritt + monateSeit < 36 then .offen
  else Wertung.ofBool (!Abfertigung.ausschluss
    { beendigung := b, beitragsmonate := monateVorUebertritt + monateSeit, pensionsfall := .keiner })

/-- § 47 Abs 4 und 6: Die übertragene Anwartschaft folgt dem Leistungsrecht (§ 14). Für die 36
    Beitragsmonate zählt die Dienstzeit vor dem Wechsel nur beim vollen Übertritt (Abs 1 und 3).
    @key p47/abs4/satz1
    @key p47/abs4/satz2
    @key p47/abs6 -/
def nachUebertritt (vollerUebertritt : Bool) (monateVorUebertritt : Nat) (seit : Lage) : Ergebnis :=
  Abfertigung.ergebnis { seit with
    beitragsmonate := seit.beitragsmonate + (if vollerUebertritt then monateVorUebertritt else 0) }

/-- § 47 Abs 5: Für die alten Regeln, die zehn Jahre ununterbrochene Dienstzeit verlangen, zählt die
    Zeit nach dem Wechsel mit. Andere Voraussetzungen prüft die Funktion nicht.
    @key p47/abs5 -/
def zehnJahreDienstzeit (monateVorUebertritt monateDanach : Nat) : Bool :=
  decide (120 ≤ monateVorUebertritt + monateDanach)

/-! ## § 48: Unabdingbarkeit -/

/-- § 48 Abs 1: Eine Abweichung im Arbeitsvertrag oder Kollektivvertrag zu Lasten des Arbeitnehmers
    ist unwirksam (`nein`). Zu Vorteilen sagt der Satz nichts (`offen`).
    @key p48/abs1/satz1
    @key p48/abs1/satz2 -/
def abweichungWirksam (beschraenktRechte : Bool) : Wertung :=
  if beschraenktRechte then .nein else .offen

/-- Das Verhältnis einer alten, günstigeren Regelung zum Arbeitsverhältnis. -/
inductive Lage48 where
  | altesSystem
  | neuBegonnen
  | uebergetreten (beimUebertrittBeruecksichtigt : Nat)
  deriving DecidableEq, Repr

/-- § 48 Abs 2: Wie viele Monatsgehälter aus einer am 1. Juli 2002 bestehenden günstigeren Regelung
    bleiben? Im alten System alle (Satz 1). Sonst nur das Mehr über dem Gesetz (Satz 2). Beim Übertritt
    fällt davon weg, was beim Übertritt berücksichtigt wird (`beimUebertrittBeruecksichtigt`, in
    Monatsgehältern): ausdrücklich beim Einfrieren (Satz 3, ‚insoweit‘) oder als zum Stichtag zu
    berücksichtigendes Ausmaß (Satz 4). Beide Sätze rechnen gleich, darum kein eigener Schalter. `none`: die Regelung bestand damals nicht.
    @key p48/abs2/satz1
    @key p48/abs2/satz2
    @key p48/abs2/satz3
    @key p48/abs2/satz4 -/
def bleibendeMonatsentgelte (bestand2002 : Bool) (l : Lage48) (vereinbart gesetzlich : Nat) : Option Nat :=
  if !bestand2002 then none else
    let mehr := vereinbart - gesetzlich
    some (match l with
      | .altesSystem => vereinbart
      | .neuBegonnen => mehr
      | .uebergetreten ber => mehr - ber)

/-! ## Sätze und Beispiele -/

/-- Ohne die Zustimmung beider in Schriftform gibt es keinen Wechsel. -/
theorem bmsvg_uebertritt_nur_mit_beiden (b : Bool) (v : Vereinbarung)
    (h : uebertrittMoeglich b v = .ja) :
    b = true ∧ v.schriftlich = true ∧ v.arbeitgeberStimmtZu = true ∧ v.arbeitnehmerStimmtZu = true := by
  revert h
  unfold uebertrittMoeglich Wertung.ofBool
  cases b <;> cases v.schriftlich <;> cases v.arbeitgeberStimmtZu <;> cases v.arbeitnehmerStimmtZu <;> simp

/-- Die Höhe des Übertragungsbetrags ändert nichts daran, ob gewechselt werden kann. -/
theorem bmsvg_uebertritt_betrag_egal (b : Bool) (v : Vereinbarung) (x y : Option Nat) :
    uebertrittMoeglich b { v with uebertragungCent := x } =
      uebertrittMoeglich b { v with uebertragungCent := y } := rfl

/-- Am Stichtag acht Jahre: drei Monatsgehälter; steigt das Gehalt bis zum Ende von 3 000 auf
    3 500 Euro, steigt die eingefrorene Abfertigung von 9 000 auf 10 500 Euro. -/
theorem bmsvg_eingefroren_nach_letztem_entgelt :
    (eingefroren 8 300000 .kuendigungDurchArbeitgeber).2 = 900000 ∧
    (eingefroren 8 350000 .kuendigungDurchArbeitgeber).2 = 1050000 ∧
    (eingefroren 8 350000 .kuendigungDurchArbeitgeber).1 = .gebuehrt ∧
    (eingefroren 8 350000 .kuendigungDurchArbeitnehmer).1 = .ausgeschlossenVorbehalt23a ∧
    (eingefroren 2 350000 .kuendigungDurchArbeitgeber).2 = 0 := by decide

/-- 10 000 Euro über fünf Jahre: 2 000 Euro je Jahr, Zinsen 600, 480, 360, 240 und 120 Euro. -/
theorem bmsvg_ratenplan_beispiel :
    ratenplan ⟨2008, 1, 1⟩ 1000000 =
      some [(200000, 60000), (200000, 48000), (200000, 36000), (200000, 24000), (200000, 12000)] ∧
    ratenplan ⟨2007, 12, 31⟩ 1000000 = none := by decide +kernel

/-- Jahr für Jahr ein Fünftel ist zulässig; weniger in einem Jahr bei früherer Vorauszahlung ist
    offen; zu wenig, zu lange oder zu kurz ist unzulässig. -/
theorem bmsvg_plan_zulaessig_faelle :
    planZulaessig 1000 [200, 200, 200, 200, 200] = .ja ∧
    planZulaessig 1000 [1000] = .ja ∧
    planZulaessig 1000 [400, 0, 200, 200, 200] = .offen ∧
    planZulaessig 1000 [199, 200, 200, 200, 201] = .nein ∧
    planZulaessig 1000 [200, 200, 200, 200, 100] = .nein ∧
    planZulaessig 1000 [200, 200, 200, 200, 100, 100] = .nein ∧
    planZulaessig 1001 [201, 201, 201, 201, 197] = .ja ∧
    planZulaessig 1001 [200, 201, 201, 201, 198] = .nein := by decide

/-- Selbstkündigung oder weniger als drei Jahre (samt der Zeit vor dem Wechsel) lassen den Plan
    weiterlaufen, sonst wird der Rest sofort fällig; beim Tod mit weniger als drei Jahren ist es offen. -/
theorem bmsvg_rest_bei_ende :
    restSofortFaellig .kuendigungDurchArbeitgeber 0 36 = .ja ∧
    restSofortFaellig .kuendigungDurchArbeitgeber 35 1 = .ja ∧
    restSofortFaellig .kuendigungDurchArbeitgeber 0 35 = .nein ∧
    restSofortFaellig .kuendigungDurchArbeitnehmer 50 50 = .nein ∧
    restSofortFaellig .entlassungVerschuldet 0 100 = .nein ∧
    restSofortFaellig .austrittUnberechtigt 0 100 = .nein ∧
    restSofortFaellig .tod 0 100 = .ja ∧ restSofortFaellig .tod 0 35 = .offen ∧
    restSofortFaellig .tod 1 35 = .ja := by decide

/-- Mit zwölf alten Dienstmonaten und 24 Monaten danach sind die 36 nur beim vollen Wechsel voll. -/
theorem bmsvg_einzahlungsjahre_nur_beim_vollen_wechsel :
    let seit : Lage := { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 24, pensionsfall := .keiner }
    nachUebertritt true 12 seit = .verfuegungMoeglich ∧ nachUebertritt false 12 seit = .nurWeiterveranlagung ∧
    nachUebertritt true 11 seit = .nurWeiterveranlagung ∧
    nachUebertritt true 60 { seit with beendigung := .kuendigungDurchArbeitnehmer } = .nurWeiterveranlagung := by
  decide

/-- Zehn Jahre aus Zeit davor und danach. -/
theorem bmsvg_zehnjahre_mit_zeit_danach :
    zehnJahreDienstzeit 60 60 = true ∧ zehnJahreDienstzeit 60 59 = false := by decide

/-- Eine günstigere Vereinbarung von zwölf statt neun Monatsgehältern: im alten System zwölf, nach
    einem neuen Beginn drei; nach einem Wechsel mit einem berücksichtigten Monatsgehalt zwei. -/
theorem bmsvg_guenstigere_regelung :
    bleibendeMonatsentgelte true .altesSystem 12 9 = some 12 ∧
    bleibendeMonatsentgelte true .neuBegonnen 12 9 = some 3 ∧
    bleibendeMonatsentgelte true (.uebergetreten 1) 12 9 = some 2 ∧
    bleibendeMonatsentgelte true (.uebergetreten 3) 12 9 = some 0 ∧
    bleibendeMonatsentgelte true .neuBegonnen 6 9 = some 0 ∧
    bleibendeMonatsentgelte false .altesSystem 12 9 = none := by decide

example :
    hoechstStrafeEuro ⟨2018, 1, 3⟩ true true = some 60000 ∧ hoechstStrafeEuro ⟨2027, 12, 31⟩ true false = some 30000 ∧
    hoechstStrafeEuro ⟨2018, 1, 2⟩ true true = none ∧ hoechstStrafeEuro ⟨2028, 1, 1⟩ true true = none ∧
    hoechstStrafeEuro ⟨2026, 1, 1⟩ false true = none ∧
    uebertrittMoeglich true ⟨⟨2003, 1, 1⟩, true, true, true, none⟩ = .ja ∧
    uebertrittMoeglich true ⟨⟨2002, 12, 31⟩, true, true, true, none⟩ = .nein ∧
    uebertrittMoeglich false ⟨⟨2003, 1, 1⟩, true, true, true, none⟩ = .nein ∧
    uebertrittMoeglich true ⟨⟨2003, 1, 1⟩, false, true, true, none⟩ = .nein ∧
    uebertrittMoeglich true ⟨⟨2003, 1, 1⟩, true, false, true, none⟩ = .nein ∧
    uebertrittMoeglich true ⟨⟨2003, 1, 1⟩, true, true, false, none⟩ = .nein ∧
    fmaKostenTragen ⟨2014, 1, 1⟩ true = .ja ∧ fmaKostenTragen ⟨2027, 12, 31⟩ true = .ja ∧
    fmaKostenTragen ⟨2013, 12, 31⟩ true = .offen ∧ fmaKostenTragen ⟨2028, 1, 1⟩ true = .offen ∧
    fmaKostenTragen ⟨2026, 1, 1⟩ false = .offen ∧
    ratenplan ⟨2026, 1, 1⟩ 0 = some [] ∧ rateCent 1001 1001 = 201 ∧ zinsenCent 1 = 1 ∧
    abweichungWirksam true = .nein ∧ abweichungWirksam false = .offen := by decide +kernel

/-- Randfälle: sechstes Jahr, zu kleine Summe, Vorauszahlung, ausgelassenes Jahr, 35 Monate ohne alte
    Zeit. -/
example :
    planZulaessig 1000 [200, 200, 200, 200, 200, 0] = .nein ∧ planZulaessig 1000 [200, 200, 200, 200] = .nein ∧
    planZulaessig 1000 [500, 100, 200, 200] = .offen ∧ planZulaessig 1000 [200, 0, 800] = .nein ∧
    nachUebertritt false 12 { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 35, pensionsfall := .keiner }
      = .nurWeiterveranlagung := by decide

end AustrianLawLean.BMSVG.Uebertritt47
