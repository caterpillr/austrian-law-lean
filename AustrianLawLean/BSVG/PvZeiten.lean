import AustrianLawLean.GSVG.PvZeiten
import AustrianLawLean.GSVG.UebergangLeistung

/-!
# BSVG: Versicherungszeiten in der Pensionsversicherung (§§ 105 bis 109)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 105 (`NOR40006136`), § 106 (`NOR40178521`), § 107 (`NOR40125271`), § 107a (`NOR40228044`),
§ 107b (`NOR40050059`), § 107c (`NOR40006141`), § 108 (`NOR40217521`), § 108a (`NOR40196071`),
§ 108b (`NOR40080820`), § 109 (`NOR40071180`). BGBl. I Nr. 146/2026 ändert diese Paragraphen nicht (§ 424 betrifft nur
§ 24 Abs 6).

Ergänzend gelesen: § 255 Abs 7 und § 287 Abs 4 bis 7 BSVG (Übergangsbestimmungen, keine eigene Fassung hier).

**Personenkreis:** Die Zeiten zählen für alle, auch für ab 1955 Geborene (dann rechnet die Höhe nach dem Pensionskonto des
APG). Ersatzzeiten der §§ 107 bis 107c gibt es nur für Zeiten vor dem 1. Jänner 2005.

**Verhältnis zu GSVG §§ 114 bis 118** (`GSVG.PvZeiten`): Wo der Wortlaut übereinstimmt, rechnet das Modell dieselbe
Funktion. Abweichungen des BSVG, am Text gelesen:
* § 107 Abs 1 Z 1: ab dem 15. (nicht 18.) Lebensjahr, auch Beschäftigung; bei Pflichtversicherten nach § 2 Abs 1 Z 1 nur,
  wenn der Lebensunterhalt überwiegend aus dem Ertrag kam.
* § 107 Abs 4: gesperrt sind Zeiten mit einer Pflichtversicherung nach dem LZVG oder BPVG ohne wirksame Beiträge (lit a) und
  Tätigkeiten, die nach § 4 Abs 1 LZVG keine Pflichtversicherung begründet hatten (lit b).
* § 107 Abs 4: Das BSVG begrenzt die Zeiten der Z 4 (politisch, religiös, Abstammung) bis 1. April 1959 ausdrücklich für
  die Z 4 und verlangt nicht, wie § 116 Abs 4 Satz 5 GSVG, dass die Tätigkeit schon drei Jahre ausgeübt worden war.
* § 107 hat keine Z für gewerberechtliche oder kriegswirtschaftliche Maßnahmen (§ 116 Abs 1 Z 5 GSVG) und keine
  Beschränkung wie § 273 Abs 9 GSVG.
* § 108 zieht die Grenze der Anhaltungszeiten bei einem festen Tag (1. Jänner 1957).
* § 109 Abs 1: unwirksam ist bei freiwilligen Beiträgen alles außer dem Monat vor dem Stichtag.

Zitate:
* **§ 106 Abs 1 Z 4 BSVG:** „wenn die Beiträge innerhalb von zwei Jahren nach Ablauf des Kalenderjahres, für das sie gelten
  sollen, wirksam entrichtet worden sind;“
* **§ 107 Abs 1 Z 1 BSVG:** „nach Vollendung des 15. Lebensjahres im Gebiet der Republik Österreich zurückgelegte Zeiten“.
* **§ 107 Abs 9 BSVG:** „ist ein Beitrag in der Höhe von 22,8 vH zu entrichten.“
* **§ 108 BSVG:** „die vor dem 1. Jänner 1957 gelegenen Anhaltungszeiten als Ersatzzeiten“.
* **§ 109 Abs 1 BSVG:** „für die Leistung aus dem eingetretenen Versicherungsfall unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, erste 10 Treffer je Paragraph): §§ 105, 106, 107b, 107c, 108, 108a, 108b je 0 Treffer;
§ 107 10 Treffer, § 107a 2, § 109 1, alle gelesen. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0085959** (`ECLI:AT:OGH0002:1988:RS0085959`): »Eine Tätigkeit, die Versicherungspflicht begründet, kann nicht als
  Ersatzzeit im Sinne des § 107 Abs 1 Z 1 BSVG anerkannt werden und zwar auch dann nicht, wenn mangels Zahlung von Beiträgen
  zur Pflichtversicherung keine Versicherungszeiten erworben wurden.« `ersatzzeit107` gibt für Beitragszeiten `.nein`.
* **OGH RS0110716** (`ECLI:AT:OGH0002:1998:RS0110716`): »Selbst wenn die in Betracht kommende Erwerbstätigkeit während des
  ganzen Kalenderjahres ausgeübt wurde, sind für die Bemessung der Leistung - je nach Alter des Versicherten - nur acht, sieben
  oder sechs Monate als Versicherungszeit zu berücksichtigen.« Siehe `GSVG.PvZeiten.ersatzZwoelftel`.
* **OGH RS0084716** (`ECLI:AT:OGH0002:1990:RS0084716`): »Zeiten der Mitarbeit im landwirtschaftlichen Betrieb der Eltern ohne
  Entgelt sind gemäß § 6 Abs 2 ARÜG in Verbindung mit § 107 Abs1 BSVG als Ersatzzeiten zu berücksichtigen.« Nach dem ARÜG,
  nicht gerechnet.
* **OGH RS0085843** (`ECLI:AT:OGH0002:1991:RS0085843`): »handelt es sich um eine Ausnahme von § 170 Abs 1 BSVG.« zu Abs 4
  lit b.
* **OGH RS0085854** (`ECLI:AT:OGH0002:1995:RS0085854`): »Bei den Kindererziehungszeiten nach § 107 a BSVG handelt es sich um
  Ersatzzeiten besonderer Art, die auch dann als Versicherungsmonate zu zählen sind, wenn sie sich mit Beitragsmonaten oder
  anderen Ersatzmonaten decken.« Siehe § 110 Z 4 (`BSVG.PvWartezeit`).
* **OGH RS0085863** (`ECLI:AT:OGH0002:1993:RS0085863`): »Daß für den Versicherten nach dem LZVG wirksam entrichtete Beiträge in
  der Folge vom Versicherungsträger an die Mutter des Versicherten teils zurückgezahlt, teils auf deren Beitragskonto umgebucht
  wurden, ändert nichts an der wirksamen Entrichtung dieser Beiträge.« Die Wirksamkeit ist hier Eingabe.

## Spannungen

Keine eigene. Der Verweis in § 111 Abs 7 auf eine aufgehobene Ziffer betrifft die Wartezeit (`BSVG.PvWartezeit`).

**Annahmen:** (1) `wirksam` meint die Entrichtung nach § 109; bei Zahlung nur mit der Quote eines Zahlungsplans ist die
Beitragszeit offen (Analogie zu OGH RS0125850, der zum GSVG ergangen ist). (2) Fristen mit Verschiebung vom Wochenende sind
offen. (3) Der Verordnungsfaktor nach § 107 Abs 9 ist Eingabe; eine Verordnung dazu wurde nicht gefunden (zwei
Titelsuchen im RIS am 1. 1. 2027). (4) Übergang: Bei Männern bis Jahrgang 1941 und Frauen bis 1946 bleiben Schul- und
Studienzeiten nach § 255 Abs 7 ganz oder teilweise ohne Beitrag anspruchswirksam; er ist mit `sechstel255` wortgleich zu
§ 266 Abs 7 GSVG gerechnet. Nicht gerechnet ist die spätere Regel des Schlussteils, dass nach 2004 gelegene Schulmonate für die
Wartezeit beim Tod weiter zählen.

## Nicht modelliert

@nicht-modelliert p106/abs2/satz2: Anmerkung des RIS zum aufgehobenen Abs 3, kein Normtext
@nicht-modelliert p107a/abs6/satz3: Anmerkung des RIS zum aufgehobenen Abs 7, kein Normtext
@nicht-modelliert p107b/abs3/satz4: Anmerkung des RIS zum aufgehobenen Abs 4, kein Normtext
@nicht-modelliert p107a/abs8/satz1: der Beitrag des Familienlastenausgleichsfonds für Wahl- und Pflegekinder ist eine Zahlung zwischen Kassen, die Höhe der Beitragsgrundlage steht im ASVG
@nicht-modelliert p107a/abs8/satz2: Beitragsgrundlage des § 227a Abs 8 ASVG, Finanzierung
@nicht-modelliert p108/s1/satz3: der Bund entrichtet die Beiträge nach, Finanzierung zwischen Bund und Träger
@nicht-modelliert p108/s1/satz4: Ermittlung der Beitragsgrundlage für die Nachentrichtung nach § 23 Abs 4, Finanzierung
@nicht-modelliert p108/s1/satz5: Beitragssatz der Nachentrichtung, Finanzierung

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`, ein Prozess). Verbliebene Überlebende sind gleichwertig: Vertauschen der Eingaben eines
Oder (`versicherungszeit`, `z1Gesperrt`), Arten mit demselben Rechenweg (Kriegsdienst und Wehrdienst bei der
Staatsbürgerschaft; Präsenzdienst und Übergangsgeld geben beide ja) der unerreichbare Zweig für Z 1 in `artErfuellt` und die Wertung zur Karfreitagsnotifikation in `argKalender`, die nur an
Karfreitagen wirkt. Die Definitionen ohne Killer oder ohne Mutanten reichen nur an die GSVG-Funktion weiter, die dort geprüft ist.
-/

-- Modultabelle: §§ 105 bis 109 BSVG, OGH RS0085959, RS0110716 | `bsvg_freiwillig_monat_des_stichtags_unwirksam`, `verfolgung_ohne_drei_jahre`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvZeiten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.GSVG.PvZeiten (Art115 Art116 Grund116 Zeit117 Schulmonat)
open AustrianLawLean.ASVG.Ersatzzeiten227 (Kindschaft Vermutung Leistungsfall Zweck)
open AustrianLawLean.ASVG.FreiwilligeVersicherung16 (Bildung)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 105 -/

/-- § 105: Versicherungszeiten sind die Beitragszeiten (§§ 106, 108) und die Ersatzzeiten (§§ 107 bis 108).
    @key p105/t1 -/
def versicherungszeit (beitragszeit ersatzzeit : Wertung) : Wertung :=
  GSVG.PvZeiten.versicherungszeit beitragszeit ersatzzeit

/-! ## § 106: Beitragszeiten -/

/-- § 106 Abs 1: die Arten der Beitragszeiten. -/
inductive Art106 where
  /-- Z 1 und 2: Tätigkeit, die die Pflichtversicherung nach dem BSVG, dem BPVG (Z 1) oder dem LZVG (Z 2) begründet. -/
  | erwerb (pflichtBegruendend : Bool) (wirksamEntrichtet : Wertung) (nurQuoteImZahlungsplan : Bool)
  /-- Z 2a: Pflichtversicherung nach § 4a, Beiträge zahlt der Bund, das Verteidigungsministerium oder ein Fonds. -/
  | paragraph4a (traegerZahlt : Bool)
  /-- Z 3: freiwillige Versicherung für den Monat `jahr`/`monat`, auch nachträglich nach § 10a. -/
  | freiwillig (jahr monat : Nat) (zahlung : Datum) (nachtraeglichNach10a : Bool) (verfahrenTage : Nat)
    (wirksam : Wertung)
  /-- Z 4: Weiterversicherung nach dem BPVG oder Weiter- und Selbstversicherung nach dem LZVG für das Jahr `jahr`. -/
  | altFreiwillig (jahr : Nat) (zahlung : Datum) (verfahrenTage : Nat) (wirksam : Wertung)
  /-- Z 5: erstattete oder überwiesene Beiträge zurückgezahlt. -/
  | zurueckgezahlt (damalsAlsBeitragszeitBeruecksichtigt : Bool)
  /-- Z 6: Anrechnungs- oder Überweisungsbetrag nach Bezügerecht geleistet. -/
  | bezuegeUeberweisung

/-- § 106 Abs 1 Z 4 und Abs 2: letzter Tag der Zweijahresfrist, verlängert um die Verfahrenstage. -/
def fristAltFreiwillig (jahr verfahrenTage : Nat) : Datum := (⟨jahr + 2, 12, 31⟩ : Datum).plusTage verfahrenTage

/-- § 106 Abs 1 und Abs 2: Ist die Zeit Beitragszeit? Bei Z 1 und 2 nur, wenn die Beiträge wirksam entrichtet sind.
    @key p106/abs1/satz1
    @key p106/abs1/z1
    @key p106/abs1/z2
    @key p106/abs1/z2a
    @key p106/abs1/z3
    @key p106/abs1/z4
    @key p106/abs1/z5
    @key p106/abs1/z6
    @key p106/abs2/satz1 -/
def beitragszeit : Art106 → Wertung
  | .erwerb p w q => GSVG.PvZeiten.beitragszeit p w q
  | .paragraph4a b => ofBool b
  | .freiwillig j m z n t w => GSVG.PvZeiten.beitragszeitSonst (.freiwillig j m z n t w)
  | .altFreiwillig j z t w => und w (inFristVerschiebungOffen (argKalender .offen) (fristAltFreiwillig j t) z)
  | .zurueckgezahlt b => ofBool b
  | .bezuegeUeberweisung => ja

/-- § 106 Abs 4 und 4a: Beiträge der Witwe, des Witwers oder der eingetragenen Partnerin, die den Betrieb während des
Verlassenschaftsverfahrens fortführen, binnen zwei Jahren nach dessen Ende. Wortgleich mit § 115 Abs 4 GSVG.
    @key p106/abs4/satz1
    @key p106/abs4/satz2
    @key p106/abs4a -/
def verlassenschaftsbeitraege (hinterbliebenerGatteOderPartner fuehrtBetriebFort schonPflichtversichert : Bool)
    (zahlung : Datum) (ende : Option Datum) : Wertung :=
  GSVG.PvZeiten.verlassenschaftsbeitraege hinterbliebenerGatteOderPartner fuehrtBetriebFort schonPflichtversichert zahlung ende

/-! ## § 107: Ersatzzeiten vor 2005 -/

/-- § 107 Abs 1 Z 1 bis 7: die Arten der Ersatzzeiten. -/
inductive Art107 where
  /-- Z 1: frühere selbständige Erwerbstätigkeit oder Beschäftigung. `nach15`: nach dem 15. Geburtstag;
  `paragraph2Z1`: Betriebsführer nach § 2 Abs 1 Z 1; `lebensunterhalt`: überwiegend aus dem Ertrag;
  `lzvgBpvgOhneBeitraege`: Abs 4 lit a; `lzvgNichtBegruendet`: Abs 4 lit b. -/
  | selbstaendig (nach15 inOesterreich : Bool) (haettePflichtversichert : Wertung) (paragraph2Z1 : Bool)
    (lebensunterhalt : Wertung) (lzvgBpvgOhneBeitraege lzvgNichtBegruendet : Bool)
  /-- Z 2 lit a: Kriegsdienst, Not- oder Luftschutzdienst oder Kriegsgefangenschaft. -/
  | kriegsdienst (staatsbuergerAmStichtag staatsbuergerAm1938 : Bool)
  /-- Z 2 lit b: Anstaltspflege danach mit Beschädigtenrente ab 70 %. -/
  | anstaltNachKrieg (staatsbuergerAmStichtag staatsbuergerAm1938 : Bool) (ursaechlich : Wertung) (renteProzent : Nat)
  /-- Z 2 lit c: sonst Wehr- oder Arbeitsdienstpflicht. -/
  | wehrOderArbeitsdienst (staatsbuergerAmStichtag staatsbuergerAm1938 : Bool)
  /-- Z 3: Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzOderZivildienst
  /-- Z 4: aus politischen, religiösen oder Abstammungsgründen gehindert. -/
  | verfolgung (letzteTaetigkeitHoechstensDreiJahre behinderungWeggefallen : Bool)
  /-- Z 5: Übergangsgeld. -/
  | uebergangsgeld
  /-- Z 6: unentgeltliche Ausbildung eines Kriegsbeschädigten vor 1973. -/
  | ausbildungKriegsbeschaedigt
  /-- Z 7: Anstaltspflege nach dem 9. Mai 1945 (Opferfürsorge). -/
  | anstaltOpferfuersorge (ursaechlich unmittelbar : Wertung) (renteProzent : Nat)

/-- § 107 Abs 1 Z 1 Satz 1: Erwerbstätigkeit als Ersatzzeit. Bei Betriebsführern nach § 2 Abs 1 Z 1 nur, wenn der
Lebensunterhalt überwiegend aus dem Ertrag kam.
    @key p107/abs1/z1/satz1 -/
def selbstaendigZeit (nach15 inOesterreich : Bool) (haettePflichtversichert : Wertung) (paragraph2Z1 : Bool)
    (lebensunterhalt : Wertung) : Wertung :=
  alle [ofBool (nach15 && inOesterreich), haettePflichtversichert, if paragraph2Z1 then lebensunterhalt else ja]

/-- § 107 Abs 4 lit a und b: Zeiten der Z 1 sind gesperrt.
    @key p107/abs4/satz1
    @key p107/abs4/lita
    @key p107/abs4/litb -/
def z1Gesperrt (lzvgBpvgOhneBeitraege lzvgNichtBegruendet : Bool) : Bool := lzvgBpvgOhneBeitraege || lzvgNichtBegruendet

private def alsGsvg : Art107 → Option Art116
  | .selbstaendig .. => none
  | .kriegsdienst a b => some (.kriegsdienst a b)
  | .anstaltNachKrieg a b u r => some (.anstaltNachKrieg a b u r)
  | .wehrOderArbeitsdienst a b => some (.wehrOderArbeitsdienst a b)
  | .praesenzOderZivildienst => some .praesenzOderZivildienst
  | .verfolgung n w => some (.verfolgung n true w)
  | .uebergangsgeld => some .uebergangsgeld
  | .ausbildungKriegsbeschaedigt => some .ausbildungKriegsbeschaedigt
  | .anstaltOpferfuersorge u um r => some (.anstaltOpferfuersorge u um r)

/-- § 107 Abs 1 Z 1 bis 7, Abs 2 und Abs 4 Schlussteil: Erfüllt die Zeit die Art? `zeit`: ein Tag der Zeit. Die Z 2 bis 7
rechnet `GSVG.PvZeiten.artErfuellt`; Z 4 endet hier spätestens am 1. April 1959.
    @key p107/abs1/z2/satz1
    @key p107/abs1/z2/lita
    @key p107/abs1/z2/litb
    @key p107/abs1/z2/litc
    @key p107/abs1/z3
    @key p107/abs1/z4
    @key p107/abs1/z5
    @key p107/abs1/z6
    @key p107/abs1/z7/satz1
    @key p107/abs1/z7/satz2
    @key p107/abs2/satz1
    @key p107/abs2/satz2
    @key p107/abs2/satz3
    @key p107/abs4/s1/satz2
    @key p107/abs4/s1/satz3 -/
def artErfuellt (zeit : Datum) (a : Art107) : Wertung :=
  match a with
  | .selbstaendig n i h z1 l a' b' => if z1Gesperrt a' b' then nein else selbstaendigZeit n i h z1 l
  | .verfolgung n w =>
    if (⟨1959, 4, 1⟩ : Datum).lt zeit then nein else GSVG.PvZeiten.artErfuellt zeit (.verfolgung n true w)
  | other => match alsGsvg other with
    | some g => GSVG.PvZeiten.artErfuellt zeit g
    | none => offen

/-- § 107 Abs 2 Satz 1 und 2: Zivilinternierung und rechtzeitige Heimkehr zählen als Kriegsgefangenschaft. -/
def kriegsgefangenschaft (gefangen zivilinterniert heimkehrInNoetigerZeit : Bool) : Bool :=
  GSVG.PvZeiten.kriegsgefangenschaft gefangen zivilinterniert heimkehrInNoetigerZeit

private def istZ2 : Art107 → Bool
  | .kriegsdienst .. => true
  | .anstaltNachKrieg .. => true
  | .wehrOderArbeitsdienst .. => true
  | _ => false

/-- § 107 Abs 1 Einleitung, Abs 3, Abs 4 Schlussteil Satz 1 und Abs 5: Zählt die Zeit als Ersatzzeit? `zeit`: ein Tag vor
2005; `beitragszeitSchon`, `anderswoGewirkt`, `ganzerMonat`; `davor`, `danach`: eine Beitrags- oder Ersatzzeit nach dem BSVG
geht voran oder folgt nach (für Z 2).
    @key p107/abs1/satz1
    @key p107/abs3
    @key p107/abs4/s1/satz1
    @key p107/abs5/satz1
    @key p107/abs5/satz2 -/
def ersatzzeit107 (zeit : Datum) (art : Art107) (beitragszeitSchon anderswoGewirkt ganzerMonat davor danach : Bool) : Wertung :=
  if !(zeit.lt ⟨2005, 1, 1⟩) || beitragszeitSchon || anderswoGewirkt || !ganzerMonat then nein
  else if istZ2 art then GSVG.PvZeiten.z2Angeschlossen davor danach (artErfuellt zeit art)
  else artErfuellt zeit art

/-- § 107 Abs 1 Z 1 Satz 1, letzter Halbsatz: Zwölftel an Ersatzmonaten für die Bemessung (8, 7 oder 6 Monate je vollem
Kalenderjahr nach Geburtsjahrgang). Für die Wartezeit zählt die volle Dauer.
    @key p107/abs1/z1/satz1 -/
def ersatzZwoelftel (geburtsjahr volleJahre restMonate : Nat) : Option Nat :=
  GSVG.PvZeiten.ersatzZwoelftel geburtsjahr volleJahre restMonate

/-- § 107 Abs 1 Z 1 Satz 2: Sind im Kalenderjahr auch Kindererziehungsmonate vorhanden, werden die Zeiten so gelagert, dass
sie sich mit diesen überdecken. `z1Monate` und `erziehungsMonate` im Jahr: Anzahl der Monate, die sich überdecken.
    @key p107/abs1/z1/satz2 -/
def ueberdeckteMonate (z1Monate erziehungsMonate : Nat) : Nat := min z1Monate erziehungsMonate

/-- § 107 Abs 6: Gleichstellung von Zeiten in der früheren Monarchie mit den Zeiten der Z 1. Notwendig: Wohnsitz in Österreich
am Stichtag und eine der Gruppen der lit a bis d.
    @key p107/abs6/satz1
    @key p107/abs6/lita
    @key p107/abs6/litb
    @key p107/abs6/litc
    @key p107/abs6/litd -/
def altoesterreichGleichgestellt (wohnsitzAmStichtag : Bool) (gruppe : Option GSVG.PvZeiten.Abs6)
    (zwischenstaatlichAnders : Bool) : Wertung :=
  GSVG.PvZeiten.altoesterreichGleichgestellt .nichtZ4 wohnsitzAmStichtag gruppe zwischenstaatlichAnders

/-! ## § 107 Abs 7 bis 10 und § 107c: Schul- und Studienzeiten -/

/-- § 107 Abs 7: Ersatzmonate aus Schule, Studium oder Ausbildung nach dem 15. Lebensjahr mit den Höchstmaßen.
    @key p107/abs7/satz1
    @key p107/abs7/satz2 -/
def schulzeitMonate (geburtsjahr beginnjahr : Nat) (b : Bildung) (einheiten : Nat) (anderswoGewirkt : Bool) : Nat :=
  GSVG.PvZeiten.schulzeitMonate geburtsjahr beginnjahr b einheiten anderswoGewirkt

/-- § 107 Abs 8: Ohne Beitragsentrichtung wirken die Zeiten nur für die Anspruchsvoraussetzungen beim Tod. Übergang: § 255
Abs 7 (`sechstel255`).
    @key p107/abs8/satz1
    @key p107/abs8/z1
    @key p107/abs8/z2
    @key p107/abs8/s1 -/
def schulzeitWirksam (fall : Leistungsfall) (zweck : Zweck) (beitraegeEntrichtet : Bool) : Bool :=
  GSVG.PvZeiten.schulzeitWirksam fall zweck beitraegeEntrichtet

/-- § 255 Abs 7 BSVG (Übergang): Sechstel, mit denen die Schulzeiten ohne Beitrag anspruchswirksam bleiben.
    @key p255/abs7/satz1
    @key p255/abs7/z1
    @key p255/abs7/z2 -/
def sechstel255 (maennlich : Bool) (jahrgang : Nat) : Option Nat :=
  GSVG.UebergangLeistung.sechstel266 maennlich jahrgang

/-- § 107 Abs 9: Beitrag in Cent je nachzukaufendem Ersatzmonat: 22,8 % des Dreißigfachen der Höchstbeitragsgrundlage nach
§ 45 Abs 1 ASVG, nach dem 40. Geburtstag mit dem Verordnungsfaktor. Nur 2026 und 2027 gerechnet.
    @key p107/abs9/satz1
    @key p107/abs9/satz2
    @key p107/abs9/satz3 -/
def nachkaufBeitrag (jahr : Nat) (nachVollendung40 : Bool) (faktorTausendstel : Option Nat) : Option Rat :=
  GSVG.PvZeiten.nachkaufBeitrag jahr nachVollendung40 faktorTausendstel

/-- § 107 Abs 10 Satz 1 und 2: Antrag bis zum Stichtag bei jedem Träger mit mindestens einem Versicherungsmonat.
    @key p107/abs10/satz1
    @key p107/abs10/satz2 -/
def nachkaufAntrag (antrag stichtag : Datum) (versicherungsmonateBeimTraeger : Nat) (vorDemStichtagEingeleitet : Bool) : Wertung :=
  GSVG.PvZeiten.nachkaufAntrag antrag stichtag versicherungsmonateBeimTraeger vorDemStichtagEingeleitet

/-- § 107 Abs 10 Satz 3: Teilbeträge höchstens das Dreifache der Ersatzmonate.
    @key p107/abs10/satz3 -/
def nachkaufRaten (teilbetraege ersatzmonate : Nat) : Wertung := GSVG.PvZeiten.nachkaufRaten teilbetraege ersatzmonate

/-- § 107 Abs 10 Satz 4: Neufestsetzung bei unterbrochenen Raten oder ohne Raten nicht binnen drei Monaten ab Verständigung.
    @key p107/abs10/satz4
    @key p107/abs10/z1
    @key p107/abs10/z2 -/
def nachkaufNeuFestsetzung (ratenVereinbart : Bool) (unterbrochenOhneGrund : Wertung) (verstaendigung : Datum)
    (zahlung : Option Datum) (heute : Datum) : Wertung :=
  GSVG.PvZeiten.nachkaufNeuFestsetzung ratenVereinbart unterbrochenOhneGrund verstaendigung zahlung heute

/-- § 107 Abs 10 Schlussteil: Die Monate wirken ab dem Einlangen der Zahlung.
    @key p107/abs10/s1 -/
def wirksamAb (eingelangt tag : Datum) : Bool := GSVG.PvZeiten.wirksamAb eingelangt tag

/-- § 107c: Nachgekaufte Schul- und Studienzeiten gelten als Beitragszeiten der freiwilligen Versicherung.
    @key p107c/t1 -/
def schulmonatArt (nachgekauft : Bool) : Schulmonat := GSVG.PvZeiten.schulmonatArt nachgekauft

/-! ## §§ 107a und 107b: Kindererziehung -/

/-- § 107a Abs 1, 2 und 4 Satz 1: Erziehungszeit 1956 bis 2004 als Ersatzzeit (Beitragszeit davor oder danach, Inland,
tatsächlich und überwiegend erzogen). Wortgleich mit § 116a GSVG.
    @key p107a/abs1/satz1
    @key p107a/abs2/satz1
    @key p107a/abs2/z1
    @key p107a/abs2/z4
    @key p107a/abs2/z5
    @key p107a/abs2/z6
    @key p107a/abs4/satz1 -/
def kindererziehungszeit (zeit : Datum) (beitragszeitDavorOderDanach tatsaechlichUndUeberwiegend imInland : Wertung)
    (k : Kindschaft) : Wertung :=
  GSVG.PvZeiten.kindererziehungszeit zeit beitragszeitDavorOderDanach tatsaechlichUndUeberwiegend imInland k

/-- § 107a Abs 1 Satz 2 und Abs 3: höchstens 48, bei Mehrlingen 60 Monate, bis zur nächsten Geburt.
    @key p107a/abs1/satz2
    @key p107a/abs3 -/
def monate107a (mehrling : Bool) (dauer : Nat) (naechstes : Option (Nat × Option Nat)) : Option Nat :=
  GSVG.PvZeiten.monate116a mehrling dauer naechstes

/-- § 107a Abs 4 Satz 2 bis Abs 6: Wer wird vermutet, das Kind erzogen zu haben?
    @key p107a/abs4/satz2
    @key p107a/abs5/satz1
    @key p107a/abs5/z1
    @key p107a/abs5/z2
    @key p107a/abs5/s1/satz1
    @key p107a/abs5/s1/satz2
    @key p107a/abs6/satz1
    @key p107a/abs6/satz2 -/
def erziehungsVermutung (geburt : Datum) (nurKbg : Bool) (mutter vater : ASVG.Ersatzzeiten227.Elterndaten) : Option Vermutung :=
  GSVG.PvZeiten.erziehungsVermutung geburt nurKbg mutter vater

/-- § 107b Abs 1 und 3 Satz 1: Erziehungszeit vor 1956 (Wohnsitz im Inland bei der Geburt, eigene Kinder).
    @key p107b/abs1/satz1
    @key p107b/abs1/z1
    @key p107b/abs1/z2
    @key p107b/abs1/s1
    @key p107b/abs3/satz1 -/
def kindererziehungVor1956 (zeit : Datum) (wohnsitzBeiGeburtImInland eigenesKind : Bool)
    (tatsaechlichUndUeberwiegend imInland : Wertung) : Wertung :=
  GSVG.PvZeiten.kindererziehungVor1956 zeit wohnsitzBeiGeburtImInland eigenesKind tatsaechlichUndUeberwiegend imInland

/-- § 107b Abs 2: höchstens 48 Monate, bis zur nächsten Geburt.
    @key p107b/abs2 -/
def monate107b (dauer : Nat) (naechstes : Option (Nat × Option Nat)) : Option Nat := GSVG.PvZeiten.monate116b dauer naechstes

/-- § 107b Abs 3 Satz 2 und 3: Vermutet wird die weibliche Versicherte, widerlegbar.
    @key p107b/abs3/satz2
    @key p107b/abs3/satz3 -/
def angerechnetVor1956 (weiblich : Bool) (widerlegt : Wertung) : Wertung := GSVG.PvZeiten.angerechnetVor1956 weiblich widerlegt

/-! ## § 108: entschädigte Anhaltung -/

/-- § 108: Anhaltungszeiten mit anerkanntem (Z 1) oder zuerkanntem (Z 2) Ersatzanspruch gelten als Versicherungszeiten, wenn
vorher Zeiten nach dem BSVG erworben wurden und sie noch keine sind: vor 1957 als Ersatzzeiten, danach als Beitragszeiten der
Pflichtversicherung.
    @key p108/t1/satz1
    @key p108/z1
    @key p108/z2
    @key p108/s1/satz1
    @key p108/s1/satz2 -/
def anhaltungszeit (anspruchAnerkannt gerichtlichZuerkannt schonVersicherungszeit zeitenVorher : Bool) (anhaltung : Datum) : Zeit117 :=
  GSVG.PvZeiten.anhaltungszeit anspruchAnerkannt gerichtlichZuerkannt schonVersicherungszeit zeitenVorher
    (anhaltung.lt ⟨1957, 1, 1⟩)

/-! ## §§ 108a und 108b: Feststellung -/

/-- § 108a Abs 1: Stichtag, zu dem die Zeiten auf Antrag festzustellen sind; `none` ohne Antrag.
    @key p108a/abs1/satz1
    @key p108a/abs1/satz2 -/
def feststellungStichtag (antrag : Option Datum) : Option Datum := GSVG.PvZeiten.feststellungStichtag antrag

/-- § 108a Abs 2: Schwerarbeitszeiten frühestens zehn Jahre vor dem Anfallsalter, wenn die Voraussetzungen vor dem
Regelpensionsalter zu erwarten sind.
    @key p108a/abs2 -/
def schwerarbeitFeststellen (antrag anfallsalterVollendet : Datum) (prognose : Wertung) : Wertung :=
  GSVG.PvZeiten.schwerarbeitFeststellen antrag anfallsalterVollendet prognose

/-- § 108b: Berichtigung einer zum Nachteil unrichtigen Feststellung bei wesentlichem Irrtum oder offenkundigem Versehen.
    @key p108b/t1 -/
def feststellungBerichtigen (bescheidFestgestellt : Bool) (irrtumWesentlich versehenOffenkundig : Wertung)
    (zumNachteil : Bool) : Wertung :=
  GSVG.PvZeiten.feststellungBerichtigen bescheidFestgestellt irrtumWesentlich versehenOffenkundig zumNachteil

/-! ## § 109: unwirksame Beiträge -/

/-- Wofür nach dem Stichtag gezahlt wird. -/
inductive Zeitraum109 where
  /-- Beitrag der Pflichtversicherung: `stichtagszeitraum`: der Vorschreibezeitraum, in den der Stichtag fällt; `letzterDavor`:
  der dem Stichtag unmittelbar vorangehende. -/
  | pflicht (stichtagszeitraum letzterDavor : Bool)
  /-- Beitrag der freiwilligen Versicherung: `monatDavor`: der dem Stichtag unmittelbar vorangehende Kalendermonat. -/
  | freiwillig (monatDavor : Bool)

/-- § 109 Abs 2: die Ausnahmen. -/
inductive Ausnahme109 where
  /-- lit a: Pflicht oder Berechtigung erst nach dem Stichtag in einem vorher eingeleiteten Verfahren festgestellt. -/
  | vorherEingeleitet (vorStichtag : Bool)
  /-- lit b: Beiträge nach § 39a, binnen drei Monaten ab der Vorschreibung. -/
  | nachentrichtung39a (vorschreibung : Datum)
  /-- lit c: Beiträge nach § 106 Abs 4. -/
  | verlassenschaft
  /-- lit d: Überweisungs- und Anrechnungsbeträge. -/
  | ueberweisung
  /-- lit e: Beiträge nach § 28 Abs 6, die der Bund trägt. -/
  | bundesmittel28
  /-- lit f: Nachzahlung wegen verletzter Meldepflicht, soweit § 32 Abs 3 nicht gilt und die Pflicht einer anderen Person
  oblag. -/
  | meldepflicht (anderePerson paragraph32Abs3 : Bool)
  /-- lit g: Fälle des § 33a, Meldepflicht nach dem ASVG, die einer anderen Person oblag. -/
  | paragraph33a (anderePerson : Bool)
  /-- lit h: Beiträge, die Leistungen nach § 134 erhöhen. -/
  | leistungserhoehung134
  /-- lit i: Beiträge nach § 24e, die der Bund oder ein öffentlicher Fonds zahlt. -/
  | paragraph24e

/-- § 109 Abs 2: Rettet die Ausnahme eine Zahlung am Tag `zahlung`?
    @key p109/abs2/satz1
    @key p109/abs2/lita
    @key p109/abs2/litb
    @key p109/abs2/litc
    @key p109/abs2/litd
    @key p109/abs2/lite
    @key p109/abs2/litf
    @key p109/abs2/litg
    @key p109/abs2/lith
    @key p109/abs2/liti -/
def ausnahmeGreift (zahlung : Datum) : Ausnahme109 → Wertung
  | .vorherEingeleitet b => ofBool b
  | .nachentrichtung39a v => inFristVerschiebungOffen (argKalender .offen) (v.plusMonate 3) zahlung
  | .verlassenschaft => ja
  | .ueberweisung => ja
  | .bundesmittel28 => ja
  | .meldepflicht andere p32 => ofBool (andere && !p32)
  | .paragraph33a andere => ofBool andere
  | .leistungserhoehung134 => ja
  | .paragraph24e => ja

private def imFreienZeitraum : Zeitraum109 → Bool
  | .pflicht s d => s || d
  | .freiwillig m => m

/-- § 109 Abs 1: Ist der nach dem Stichtag gezahlte Beitrag für den eingetretenen Versicherungsfall unwirksam? Bis zum
Stichtag gezahlte Beiträge erfasst die Regel nicht.
    @key p109/abs1/satz1
    @key p109/abs1/satz2 -/
def beitragUnwirksam (zahlung stichtag : Datum) (z : Zeitraum109) (ausnahme : Option Ausnahme109) : Wertung :=
  if zahlung.le stichtag || imFreienZeitraum z then nein
  else match ausnahme with
    | none => ja
    | some a => nicht (ausnahmeGreift zahlung a)

/-! ## Sätze -/

/-- Beitragszeiten nach § 106: ohne wirksame Beiträge keine; Z 4 mit Frist bis Ende des zweiten Folgejahres. -/
theorem beitragszeit_beispiele :
    beitragszeit (.erwerb true ja false) = ja ∧ beitragszeit (.erwerb true nein false) = nein ∧
    beitragszeit (.erwerb false ja false) = nein ∧ beitragszeit (.erwerb true ja true) = offen ∧
    beitragszeit (.paragraph4a true) = ja ∧ beitragszeit (.paragraph4a false) = nein ∧
    beitragszeit (.freiwillig 2025 3 ⟨2026, 3, 31⟩ false 0 ja) = ja ∧
    beitragszeit (.freiwillig 2025 3 ⟨2026, 4, 1⟩ false 0 ja) = nein ∧
    beitragszeit (.freiwillig 2025 3 ⟨2026, 4, 1⟩ true 0 ja) = ja ∧
    beitragszeit (.altFreiwillig 2024 ⟨2026, 12, 31⟩ 0 ja) = ja ∧
    beitragszeit (.altFreiwillig 2024 ⟨2027, 1, 1⟩ 0 ja) = nein ∧
    beitragszeit (.altFreiwillig 2024 ⟨2027, 1, 10⟩ 10 ja) = ja ∧
    beitragszeit (.altFreiwillig 2024 ⟨2026, 12, 31⟩ 0 nein) = nein ∧
    beitragszeit (.zurueckgezahlt true) = ja ∧ beitragszeit (.zurueckgezahlt false) = nein ∧
    beitragszeit .bezuegeUeberweisung = ja ∧ versicherungszeit nein ja = ja ∧ versicherungszeit nein nein = nein := by
  decide +kernel

theorem verlassenschaft_zwei_jahre_bsvg :
    verlassenschaftsbeitraege true true false ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = ja ∧
    verlassenschaftsbeitraege true true false ⟨2028, 5, 4⟩ (some ⟨2026, 5, 3⟩) = nein ∧
    verlassenschaftsbeitraege true true true ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = offen ∧
    verlassenschaftsbeitraege true false false ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = offen ∧
    verlassenschaftsbeitraege false true false ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = offen := by decide +kernel

/-- Z 1 ab 15: Bei Betriebsführern braucht es den Lebensunterhalt aus dem Ertrag; Abs 4 sperrt. -/
theorem bsvg_selbstaendig_beispiele :
    selbstaendigZeit true true ja true ja = ja ∧ selbstaendigZeit true true ja true nein = nein ∧
    selbstaendigZeit true true ja false nein = ja ∧ selbstaendigZeit false true ja true ja = nein ∧
    selbstaendigZeit true false ja true ja = nein ∧ selbstaendigZeit true true offen true ja = offen ∧
    z1Gesperrt true false = true ∧ z1Gesperrt false true = true ∧ z1Gesperrt false false = false := by decide

/-- Zeiten bis 1. April 1959 zählen bei Verfolgung, spätere nicht (Abs 4 Schlussteil Satz 2); anders als im GSVG braucht es keine drei Jahre Ausübung
davor. -/
theorem verfolgung_ohne_drei_jahre :
    artErfuellt ⟨1959, 4, 1⟩ (.verfolgung true false) = ja ∧ artErfuellt ⟨1959, 4, 2⟩ (.verfolgung true false) = nein ∧
    artErfuellt ⟨1950, 1, 1⟩ (.verfolgung false false) = nein ∧ artErfuellt ⟨1950, 1, 1⟩ (.verfolgung true true) = nein ∧
    GSVG.PvZeiten.artErfuellt ⟨1950, 1, 1⟩ (.verfolgung true false false) = nein := by decide

theorem bsvg_art_beispiele :
    artErfuellt ⟨1944, 1, 1⟩ (.kriegsdienst false true) = ja ∧ artErfuellt ⟨1944, 1, 1⟩ (.kriegsdienst false false) = nein ∧
    artErfuellt ⟨1944, 1, 1⟩ (.anstaltNachKrieg true false ja 70) = ja ∧
    artErfuellt ⟨1944, 1, 1⟩ (.anstaltNachKrieg true false ja 69) = nein ∧
    artErfuellt ⟨1990, 1, 1⟩ .praesenzOderZivildienst = ja ∧ artErfuellt ⟨1990, 1, 1⟩ .uebergangsgeld = ja ∧
    artErfuellt ⟨1972, 12, 31⟩ .ausbildungKriegsbeschaedigt = ja ∧ artErfuellt ⟨1973, 1, 1⟩ .ausbildungKriegsbeschaedigt = nein ∧
    artErfuellt ⟨1945, 6, 1⟩ (.anstaltOpferfuersorge ja ja 70) = ja ∧
    artErfuellt ⟨1945, 6, 1⟩ (.anstaltOpferfuersorge ja nein 70) = nein ∧
    artErfuellt ⟨1944, 1, 1⟩ (.wehrOderArbeitsdienst true false) = ja ∧
    artErfuellt ⟨1990, 1, 1⟩ (.selbstaendig true true ja true ja false false) = ja ∧
    artErfuellt ⟨1990, 1, 1⟩ (.selbstaendig true true ja true ja true false) = nein ∧
    artErfuellt ⟨1990, 1, 1⟩ (.selbstaendig true true ja true ja false true) = nein ∧
    kriegsgefangenschaft false true false = true ∧ kriegsgefangenschaft false false true = true ∧
    kriegsgefangenschaft false false false = false ∧ ueberdeckteMonate 8 5 = 5 ∧ ueberdeckteMonate 4 5 = 4 := by decide

theorem ersatzzeit_grenzen :
    ersatzzeit107 ⟨2004, 12, 31⟩ .praesenzOderZivildienst false false true false false = ja ∧
    ersatzzeit107 ⟨2005, 1, 1⟩ .praesenzOderZivildienst false false true false false = nein ∧
    ersatzzeit107 ⟨2000, 1, 1⟩ .praesenzOderZivildienst true false true false false = nein ∧
    ersatzzeit107 ⟨2000, 1, 1⟩ .praesenzOderZivildienst false true true false false = nein ∧
    ersatzzeit107 ⟨2000, 1, 1⟩ .praesenzOderZivildienst false false false false false = nein ∧
    ersatzzeit107 ⟨1944, 1, 1⟩ (.kriegsdienst true false) false false true false false = nein ∧
    ersatzzeit107 ⟨1944, 1, 1⟩ (.kriegsdienst true false) false false true false true = ja ∧
    ersatzzeit107 ⟨1944, 1, 1⟩ (.kriegsdienst true false) false false true true false = ja ∧
    altoesterreichGleichgestellt true (some (.aufenthalt1953 true)) false = ja ∧
    altoesterreichGleichgestellt false (some (.aufenthalt1953 true)) false = nein ∧
    altoesterreichGleichgestellt true none false = nein ∧ altoesterreichGleichgestellt true none true = offen := by
  decide +kernel

/-- Schulzeiten zählen für die Anspruchsvoraussetzungen beim Tod; sonst erst nach Beitragsentrichtung. -/
theorem bsvg_schulzeit_beispiele :
    schulzeitWirksam .tod .anspruch false = true ∧ schulzeitWirksam .alterOderMinderung .anspruch false = false ∧
    schulzeitWirksam .tod .bemessung false = false ∧ schulzeitWirksam .alterOderMinderung .bemessung true = true ∧
    sechstel255 true 1936 = some 6 ∧ sechstel255 true 1942 = none ∧ sechstel255 false 1946 = some 1 ∧
    schulmonatArt true = .freiwilligeBeitragszeit ∧ schulmonatArt false = .ersatzzeit ∧
    wirksamAb ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ wirksamAb ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false := by decide +kernel

/-- Anhaltung vor 1957: Ersatzzeit, ab 1957: Beitragszeit; ohne frühere BSVG-Zeiten keine. -/
theorem anhaltung_grenze :
    anhaltungszeit true false false true ⟨1956, 12, 31⟩ = .ersatzzeit ∧
    anhaltungszeit false true false true ⟨1957, 1, 1⟩ = .beitragszeitPflicht ∧
    anhaltungszeit false false false true ⟨1960, 1, 1⟩ = .keine ∧ anhaltungszeit true false true true ⟨1960, 1, 1⟩ = .keine ∧
    anhaltungszeit true false false false ⟨1960, 1, 1⟩ = .keine := by decide +kernel

/-- Nach dem Stichtag (1. März 2027) ist ein freiwilliger Beitrag nur für den Februar wirksam, auch nicht für den März;
Pflichtbeiträge für den Zeitraum des Stichtags und den davor. -/
theorem bsvg_freiwillig_monat_des_stichtags_unwirksam :
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.freiwillig true) none = nein ∧
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.freiwillig false) none = ja ∧
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.pflicht true false) none = nein ∧
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.pflicht false true) none = nein ∧
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.pflicht false false) none = ja ∧
    beitragUnwirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ (.pflicht false false) none = nein ∧
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.pflicht false false) (some .verlassenschaft) = nein ∧
    beitragUnwirksam ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ (.pflicht false false) (some (.paragraph33a false)) = ja := by
  decide +kernel

theorem bsvg_ausnahmen109_beispiele :
    ausnahmeGreift ⟨2027, 4, 1⟩ (.vorherEingeleitet true) = ja ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ (.vorherEingeleitet false) = nein ∧
    ausnahmeGreift ⟨2027, 5, 3⟩ (.nachentrichtung39a ⟨2027, 2, 3⟩) = ja ∧
    ausnahmeGreift ⟨2027, 5, 4⟩ (.nachentrichtung39a ⟨2027, 2, 3⟩) = nein ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ .ueberweisung = ja ∧ ausnahmeGreift ⟨2027, 4, 1⟩ .bundesmittel28 = ja ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ (.meldepflicht true false) = ja ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ (.meldepflicht true true) = nein ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ (.meldepflicht false false) = nein ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ (.paragraph33a true) = ja ∧ ausnahmeGreift ⟨2027, 4, 1⟩ .leistungserhoehung134 = ja ∧
    ausnahmeGreift ⟨2027, 4, 1⟩ .paragraph24e = ja := by decide +kernel

theorem kindererziehung_beispiele :
    kindererziehungszeit ⟨2000, 1, 1⟩ ja ja ja .eigenesKind = ja ∧
    kindererziehungszeit ⟨2005, 1, 1⟩ ja ja ja .eigenesKind = nein ∧
    kindererziehungszeit ⟨2000, 1, 1⟩ nein ja ja .eigenesKind = nein ∧
    kindererziehungszeit ⟨2000, 1, 1⟩ ja ja nein .eigenesKind = offen ∧
    monate107a false 100 none = some 48 ∧ monate107a true 100 none = some 60 ∧ monate107b 100 none = some 48 ∧
    kindererziehungVor1956 ⟨1955, 12, 31⟩ true true ja ja = ja ∧ kindererziehungVor1956 ⟨1956, 1, 1⟩ true true ja ja = nein ∧
    kindererziehungVor1956 ⟨1955, 1, 1⟩ false true ja ja = nein ∧ angerechnetVor1956 true nein = ja ∧
    angerechnetVor1956 false nein = nein := by decide +kernel

/-- Endet eine Frist an einem Wochenende, ist offen, ob eine Zahlung am folgenden Montag noch rechtzeitig ist. -/
theorem bsvg_frist_am_wochenende :
    beitragszeit (.altFreiwillig 2026 ⟨2029, 1, 2⟩ 0 ja) = offen ∧
    ausnahmeGreift ⟨2026, 11, 2⟩ (.nachentrichtung39a ⟨2026, 7, 31⟩) = offen := by decide +kernel

/-- Z 2 braucht eine BSVG-Zeit davor oder danach, auch für Anstaltspflege und Wehrdienst. -/
theorem z2_braucht_anschluss :
    ersatzzeit107 ⟨1944, 1, 1⟩ (.anstaltNachKrieg true false ja 70) false false true false false = nein ∧
    ersatzzeit107 ⟨1944, 1, 1⟩ (.wehrOderArbeitsdienst true false) false false true false false = nein := by decide

theorem wrapper_beispiele :
    ersatzZwoelftel 1917 2 3 = some 162 ∧ schulzeitMonate 1980 1996 .hoehereSchuleOderAkademie 3 false = 36 ∧
    schulzeitMonate 1980 1996 .hoehereSchuleOderAkademie 3 true = 0 ∧
    nachkaufAntrag ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ 1 false = nein ∧
    nachkaufNeuFestsetzung false nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = ja ∧
    nachkaufNeuFestsetzung true nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = nein ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ true ⟨true, false⟩ ⟨true, false⟩ = none ∧
    erziehungsVermutung ⟨2004, 5, 1⟩ false ⟨true, false⟩ ⟨true, false⟩ = some ⟨.mutter, true⟩ ∧
    feststellungBerichtigen true ja nein true = ja ∧ feststellungBerichtigen false ja nein true = nein ∧
    feststellungBerichtigen true ja nein false = nein := by decide +kernel

theorem nachkauf_2027 :
    nachkaufBeitrag 2027 false none = some (22800 * 24700 * 30 / 100000 : Rat) ∧ nachkaufBeitrag 2027 true none = none ∧
    nachkaufBeitrag 2025 false none = none ∧ nachkaufRaten 9 3 = offen ∧ nachkaufRaten 10 3 = nein := by
  decide +kernel

end AustrianLawLean.BSVG.PvZeiten
