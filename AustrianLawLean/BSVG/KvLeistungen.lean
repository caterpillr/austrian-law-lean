import AustrianLawLean.GSVG.KvAnstalt
import AustrianLawLean.GSVG.KvBehandlung
import AustrianLawLean.GSVG.KvGeld
import AustrianLawLean.GSVG.KvVorsorge
import AustrianLawLean.BSVG.KvKostenanteil

/-!
# BSVG: Früherkennung, Krankenbehandlung, ärztliche Hilfe, Anstalts- und Hauskrankenpflege (§§ 81 bis 85, 89 bis 94)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 81 (`NOR40176673`),
§ 82 (`NOR40211472`), § 82a (`NOR40006107`), § 83 (`NOR40006108`), § 85 (`NOR40265306`), § 89 (`NOR40178518`), § 90
(`NOR40062094`), § 91 (`NOR40061354`), § 92 (`NOR40174418`), § 93 (`NOR40022606`), § 93a (`NOR40006120`), § 94
(`NOR40006121`).

Ergänzend gelesen: SVS-Satzung 2027 (AVSV Nr. 83/2026) §§ 12, 19 (Reisekosten).

Zitate:
* **§ 82 Abs 1 BSVG:** „haben Anspruch auf jährlich eine Vorsorge(Gesunden)untersuchung.“
* **§ 85 Abs 3 BSVG:** „die innerhalb des ELSY als Krankenscheinersatz zu verwendende Chipkarte vorzulegen.“
* **§ 89 Abs 1 BSVG:** „wenn und solange es die Art der Krankheit erfordert.“
* **§ 93 Abs 3 BSVG:** „der 10%ige Kostenbeitrag vom Pflegekostenzuschuss nach Abs. 2 zweiter Satz zu berechnen“.
* **§ 94 Abs 5 BSVG:** „längstens vier Wochen gewährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Abweichungen vom GSVG

Der Pflegekostenzuschuss setzt Anstaltspflege ohne Einweisung in eine Anstalt ohne Vertrag voraus (nicht schon die
Nichtinanspruchnahme einer Sachleistung), und vom Zuschuss geht der Kostenbeitrag von 10 Prozent ab. Die Anzeige der
Aufnahme ohne Einweisung trifft die Anstalt.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: Justiz `BSVG §89` 6 Treffer, alle gelesen. §§ 81 bis 85 und 90 bis 94 nicht abgefragt.

* OGH RS0085804 (`ECLI:AT:OGH0002:1990:RS0085804`): Die Anstaltspflege kann »erst beansprucht werden«, wenn eine
  ambulante Krankenbehandlung »nicht mehr erfolgversprechend erscheint«.
* OGH RS0085800 (`ECLI:AT:OGH0002:1990:RS0085800`): Die Anstaltspflege ist »eine einheitliche und unteilbare
  Gesamtleistung«.

## Spannungen

**Ambulante Behandlung vor der Anstalt.** Der Wortlaut des § 89 Abs 1 verlangt nur, dass die Art der Krankheit
Anstaltspflege erfordert; nach RS0085804 tritt sie hinter eine noch erfolgversprechende ambulante Behandlung zurück.
**Art:** Einschränkung. **Modell:** Die Eingabe `artErfordert` umfasst das Merkmal.

## Befunde

* Eine Vorsorgeuntersuchung im Jahr steht Versicherten und Angehörigen zu (`bsvg_vorsorge_jaehrlich`).

## Annahmen

* Die Richtlinien nach § 132b Abs 2 ASVG, § 132c ASVG und die Regeln der ärztlichen Gleichstellung sind aus den
  GSVG-Modellen übernommen; der Wortlaut entspricht ihnen.
* Beträge in Cent.

## Nicht modelliert

@nicht-modelliert p81/abs1/satz2: Wer die Untersuchungen durchführt (‚insbesondere‘)
@nicht-modelliert p81/abs3/satz2: Aufhebungsanmerkung
@nicht-modelliert p82/abs1/satz2: Durchführung nach Richtlinien des Dachverbands, keine eigene Voraussetzung
@nicht-modelliert p83/abs1/satz1: Einleitung der Aufzählung; die Ziffern rechnet `umfang`
@nicht-modelliert p83/abs2/satz2: Ziel der Behandlung, ohne eigene Rechtsfolge
@nicht-modelliert p85/abs1/satz2: Ermächtigung der Satzung zur Kostenerstattung statt Sachleistung; eine Festsetzung wurde nicht geprüft
@nicht-modelliert p85/abs2/satz1: Ordnungsvorschrift zur Wahl zwischen zwei Ärzten (‚soll‘)
@nicht-modelliert p85/abs2/satz2: Organisationspflicht zur Wahl zwischen Einrichtung und Vertragsarzt
@nicht-modelliert p85/abs2/satz3: Gleiche Höhe der Zuzahlungen in Einrichtungen und bei Vertragsärzten
@nicht-modelliert p85/abs4/satz2: Maßstäbe für die Satzung, darunter der billigste öffentliche Verkehrsweg; die Sätze der Satzung rechnet `fahrtkosten`
@nicht-modelliert p85/abs4/satz3: Ermächtigung zur Kostenübernahme für Begleitpersonen; `begleitperson` rechnet die Satzung
@nicht-modelliert p85/abs4/satz4: Nachweis der Inanspruchnahme; Eingabe `nachgewiesen` bei `fahrtkosten`
@nicht-modelliert p91/t1: Grundsatzbestimmung; für die Beziehungen zu den Fondskrankenanstalten gilt § 148 ASVG
@nicht-modelliert p92/abs1/satz3: Verweis auf § 89 Abs 3 bis 5 und § 149 Abs 3 bis 6 ASVG für die andere Anstalt
@nicht-modelliert p92/abs2/satz1: Grundsatzbestimmung über Form und Inhalt der Verträge mit Anstalten
@nicht-modelliert p92/abs2/satz3: Pflicht der Anstalt zur Verwendung der e-card
@nicht-modelliert p93/abs2/satz1: Zuschuss in der Fondsanstalt ohne Vertrag nach § 149 Abs 3 ASVG; Höhe nicht gerechnet, die Funktion gibt dort `none`
@nicht-modelliert p93a/t1/satz2: Zahlung an den, der die Kosten getragen hat
@nicht-modelliert p94/abs2: Leistungserbringer der Hauskrankenpflege; Voraussetzung der Vertragsbeziehung steht in der Gewährung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 81 bis 85, 89 bis 94 BSVG, SVS-Satzung §§ 12, 19, OGH RS0085804 | `bsvg_vorsorge_jaehrlich`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.KvLeistungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 81 bis 82a: Früherkennung -/

/-- § 81 Abs 1 und 2: Pflichtversicherte Jugendliche werden jährlich mindestens einmal untersucht: ab 15 (wer 15 vor Ende
    der Schulpflicht wird: nach dem letzten Schuljahr) bis zur Vollendung des 18. Lebensjahres. Wie im GSVG.
    @key p81/abs1/satz1
    @key p81/abs2 -/
def jugendlichenuntersuchung (pflichtversichert : Bool) (geb tag : Datum) (schulende : Option Datum) : Bool :=
  GSVG.KvVorsorge.jugendlichenuntersuchung pflichtversichert geb tag schulende

/-- § 82 Abs 1 Satz 1: Versicherte und Angehörige haben Anspruch auf eine Vorsorge(Gesunden)untersuchung im Jahr.
    @key p82/abs1/satz1 -/
def vorsorgeuntersuchung (versichertOderAngehoerig : Wertung) (imJahrSchonGemacht : Nat) : Wertung :=
  GSVG.KvVorsorge.vorsorgeuntersuchung versichertOderAngehoerig imJahrSchonGemacht

/-- § 82a Abs 1 Satz 1 und 2: sonstige Maßnahmen zur Volksgesundheit nach § 132c ASVG.
    @key p82a/abs1/satz1
    @key p82a/abs1/satz2 -/
def volksgesundheit (m : ASVG.Vorsorge132.Volksgesundheit) (whoPandemie : Wertung) : Wertung :=
  GSVG.KvVorsorge.massnahmeVerfuegbar m whoPandemie

/-- § 81 Abs 3 Satz 1, § 82 Abs 2 und § 82a Abs 2: Fahrtkosten zu diesen Untersuchungen nach § 85 Abs 4 (Satzung § 19 Abs 1
    Z 6 bis 8).
    @key p81/abs3/satz1
    @key p82/abs2
    @key p82a/abs2 -/
def untersuchungsfahrtNachAbs4 : Bool := true

theorem bsvg_vorsorge_jaehrlich :
    vorsorgeuntersuchung ja 0 = ja ∧ vorsorgeuntersuchung ja 1 = nein ∧ vorsorgeuntersuchung nein 0 = nein ∧
    jugendlichenuntersuchung true ⟨2010, 6, 1⟩ ⟨2027, 1, 1⟩ none = true ∧
    jugendlichenuntersuchung false ⟨2010, 6, 1⟩ ⟨2027, 1, 1⟩ none = false ∧
    jugendlichenuntersuchung true ⟨2009, 1, 1⟩ ⟨2027, 1, 1⟩ none = false ∧
    volksgesundheit .fsmeImpfung nein = ja ∧ volksgesundheit .pandemieImpfung nein = nein ∧ untersuchungsfahrtNachAbs4 = true := by
  decide +kernel

/-! ## §§ 83, 85: Krankenbehandlung und ärztliche Hilfe -/

/-- § 83 Abs 1: ärztliche Hilfe, Heilmittel, Heilbehelfe (und nach Abs 3 Satz 3 die Organbankkosten).
    @key p83/abs1/z1
    @key p83/abs1/z2
    @key p83/abs1/z3
    @key p83/abs3/satz3 -/
def umfang : List ASVG.Krankenbehandlung133.Teil := ASVG.Krankenbehandlung133.umfang

/-- § 83 Abs 2 Satz 1: ausreichend und zweckmäßig, nicht über das Maß des Notwendigen.
    @key p83/abs2/satz1 -/
def geschuldet (ausreichend zweckmaessig ueberschreitetNotwendiges : Wertung) : Wertung :=
  GSVG.KvBehandlung.geschuldet ausreichend zweckmaessig ueberschreitetNotwendiges

/-- § 83 Abs 2 Satz 3: Sachleistung, soweit nichts anderes bestimmt ist.
    @key p83/abs2/satz3 -/
def erbringung (gesetzBestimmtAnderes : Bool) : ASVG.Krankenbehandlung133.Erbringung :=
  ASVG.Krankenbehandlung133.erbringung gesetzBestimmtAnderes

/-- § 83 Abs 3 Satz 1 und 2: kosmetische Behandlung.
    @key p83/abs3/satz1
    @key p83/abs3/satz2 -/
def kosmetik (beseitigtKrankheitszustand arbeitsfaehigkeit berufsgruende : Wertung) : ASVG.Krankenbehandlung133.Kosmetik :=
  GSVG.KvBehandlung.kosmetik beseitigtKrankheitszustand arbeitsfaehigkeit berufsgruende

/-- § 83 Abs 4: Angehörige mit anderem gesetzlichem Anspruch auf Krankenbehandlung haben nach dem BSVG keinen.
    @key p83/abs4 -/
def angehoerigeOhneAnspruch (istAngehoerig andererGesetzlicherAnspruch : Bool) : Bool :=
  GSVG.KvBehandlung.angehoerigeOhneAnspruch istAngehoerig andererGesetzlicherAnspruch

/-- § 85 Abs 1 Satz 1: ärztliche Hilfe durch Vertrags- und Wahlärzte, Gruppenpraxen und Einrichtungen.
    @key p85/abs1/satz1 -/
def aerztlicheHilfe (krankheitDauert erbringerZugelassen : Wertung) : Wertung :=
  GSVG.KvBehandlung.aerztlicheHilfe krankheitDauert erbringerZugelassen

/-- § 85 Abs 1 Satz 3 Z 1 bis 4: der ärztlichen Hilfe gleichgestellt: Physio-, Logo-, Ergotherapie und Heilmasseur auf
    ärztliche Verschreibung; Diagnostik auf Verschreibung oder Zuweisung; klinisch-psychologische Behandlung und
    Psychotherapie mit ärztlicher Untersuchung vor der zweiten Behandlung. Wie § 91 Abs 1 GSVG.
    @key p85/abs1/satz3
    @key p85/abs1/z1/satz1
    @key p85/abs1/z1/lita
    @key p85/abs1/z1/litb
    @key p85/abs1/z1/litc
    @key p85/abs1/z1/s1
    @key p85/abs1/z2/satz1
    @key p85/abs1/z2/lita
    @key p85/abs1/z2/litb
    @key p85/abs1/z2/s1
    @key p85/abs1/z3
    @key p85/abs1/z4 -/
def gleichgestellt (b : ASVG.Krankenbehandlung133.Behandlung) (n : ASVG.Krankenbehandlung133.Nachweise) (tag : Datum) :
    Option Wertung :=
  GSVG.KvBehandlung.gleichgestellt b n tag

/-- § 85 Abs 3: Bei Vertragsarzt, Gruppenpraxis oder eigenen Einrichtungen die e-card vorlegen.
    @key p85/abs3 -/
def chipkarteVorzulegen (vertragspartner eigeneEinrichtung : Bool) : Bool := vertragspartner || eigeneEinrichtung

/-- § 85 Abs 4 Satz 1: Reisekosten ‚können‘ nach der Satzung ersetzt werden. Satzung § 19 Abs 2, 5 und 6: ersetzt wird bei
    Voraussetzungen der Rezeptgebührenbefreiung, außerhalb des Ortsgebiets und bei mehr als 40 km, ohne die Befreiung bei
    Dialyse, Chemo- und Strahlentherapie oder Reha. Bei 40 bis 60 km pauschal 7 € (10 € mit Begleitung), darüber nach
    Kilometern (`none`). `none` auch, soweit Abs 6 die 40-km-Grenze nicht erwähnt.
    @key p85/abs4/satz1 -/
def fahrtkosten (befreitVonRezeptgebuehr ausserhalbOrtsgebiet dialyseTherapieReha begleitung : Bool) (km : Nat) : Option Nat :=
  if !befreitVonRezeptgebuehr && !dialyseTherapieReha then some 0
  else if !dialyseTherapieReha && (!ausserhalbOrtsgebiet || decide (km ≤ 40)) then some 0
  else if decide (40 < km ∧ km ≤ 60) then some (if begleitung then 1000 else 700)
  else none

/-- Satzung § 19 Abs 3: Fahrtkosten für eine Begleitperson bei Kindern unter 15 oder wenn der Zustand es ärztlich bestätigt
    erfordert. -/
def begleitperson (unter15 zustandErfordertAerztlichBestaetigt : Wertung) : Wertung :=
  oder unter15 zustandErfordertAerztlichBestaetigt

/-- § 85 Abs 5 Satz 1 und 2: Krankentransport für gehunfähige Versicherte und Angehörige, medizinische Notwendigkeit ärztlich
    bescheinigt.
    @key p85/abs5/satz1
    @key p85/abs5/satz2 -/
def krankentransport (gehunfaehig notwendig aerztlichBescheinigt : Wertung) : Wertung :=
  GSVG.KvGeld.gehunfaehigTransportZulaessig gehunfaehig notwendig aerztlichBescheinigt

theorem bsvg_krankenbehandlung :
    geschuldet ja ja nein = ja ∧ geschuldet ja ja ja = nein ∧ umfang.length = 4 ∧ erbringung false = .sachleistung ∧
    erbringung true = .nachSonderregel ∧ kosmetik ja nein nein = .krankenbehandlung ∧ kosmetik nein ja nein = .freiwillig ∧
    angehoerigeOhneAnspruch true true = true ∧ angehoerigeOhneAnspruch true false = false ∧ aerztlicheHilfe ja ja = ja ∧
    aerztlicheHilfe ja nein = nein ∧ chipkarteVorzulegen true false = true ∧ chipkarteVorzulegen false true = true ∧ chipkarteVorzulegen false false = false ∧
    gleichgestellt .physiotherapie ⟨true, true, false, 1, false⟩ ⟨2027, 1, 1⟩ = some ja ∧
    gleichgestellt .physiotherapie ⟨true, false, false, 1, false⟩ ⟨2027, 1, 1⟩ = some nein ∧
    krankentransport ja ja ja = ja ∧ krankentransport ja ja nein = nein ∧ begleitperson ja nein = ja ∧
    begleitperson nein nein = nein := by decide +kernel

theorem bsvg_fahrtkosten :
    fahrtkosten false true false false 100 = some 0 ∧ fahrtkosten true true false false 40 = some 0 ∧
    fahrtkosten true true false false 41 = some 700 ∧ fahrtkosten true true false true 60 = some 1000 ∧
    fahrtkosten true true false false 61 = none ∧ fahrtkosten true false false false 100 = some 0 ∧
    fahrtkosten false false true false 50 = some 700 ∧ fahrtkosten false false true false 30 = none := by decide

/-! ## §§ 89 bis 93: Anstaltspflege -/

/-- § 89 Abs 1 Satz 1, Abs 3 und 4: Pflege in der allgemeinen Gebührenklasse, wenn und solange die Art der Krankheit sie
    erfordert und ärztliche Behandlung nötig ist, in einer Fondskrankenanstalt im Sprengel, wenn dort eine besteht und die
    versicherte Person nicht mit Zustimmung anderswo untergebracht ist (sonst `offen`); chronische Pflegeanstalt oder
    Rehabilitations-Sonderkrankenanstalt ist keine Anstaltspflege.
    @key p89/abs1/satz1
    @key p89/abs3
    @key p89/abs4 -/
def anstaltspflege (behandlungNoetig artErfordert : Wertung) (fondsKaImSprengel mitZustimmungAnderswo : Bool)
    (pflegeanstaltChronisch rehaSonderkrankenanstalt : Bool) : Wertung :=
  if ASVG.Anstaltspflege144.giltAlsAnstaltspflege pflegeanstaltChronisch rehaSonderkrankenanstalt then
    ASVG.Anstaltspflege144.spitalspflege behandlungNoetig artErfordert fondsKaImSprengel mitZustimmungAnderswo
  else nein

/-- § 89 Abs 1 Satz 3 und 4: Hauskrankenpflege statt Anstaltspflege, wenn die Krankheit es zulässt; ist sie nicht möglich,
    ‚kann‘ Anstaltspflege gewährt werden.
    @key p89/abs1/satz3
    @key p89/abs1/satz4 -/
def form (hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich : Bool) : ASVG.Anstaltspflege144.Form :=
  GSVG.KvAnstalt.form hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich

/-- § 89 Abs 2 lit a bis d: Pflicht, sich der Anstaltspflege zu unterziehen.
    @key p89/abs2/satz1
    @key p89/abs2/lita
    @key p89/abs2/litb
    @key p89/abs2/litc
    @key p89/abs2/litd -/
def pflichtZurAnstaltspflege (nichtBeiHaeuslicherPflege beobachtungNoetig wiederholtZuwidergehandelt ansteckend : Wertung) :
    Wertung :=
  ASVG.Anstaltspflege144.pflichtZurAnstaltspflege nichtBeiHaeuslicherPflege beobachtungNoetig wiederholtZuwidergehandelt
    ansteckend

/-- § 89 Abs 5: notwendige Beförderung in die oder aus der Anstalt, wenn Körperzustand oder Entfernung sie erfordern.
    @key p89/abs5 -/
def befoerderung (zustandErfordert entfernungErfordert : Wertung) : Wertung :=
  ASVG.Anstaltspflege144.befoerderung zustandErfordert entfernungErfordert

/-- § 90 Abs 1 Satz 1 und 2: Einweisung in eine Fondsanstalt; Wünsche zählen, wenn die Krankheit es zulässt und kein
    Mehraufwand entsteht.
    @key p90/abs1/satz1
    @key p90/abs1/satz2 -/
def wunschZuBeruecksichtigen (artLaesstZu : Wertung) (mehraufwand : Bool) : Wertung :=
  ASVG.Anstaltspflege144.wunschZuBeruecksichtigen artLaesstZu mehraufwand

/-- § 90 Abs 2 Satz 1: Aufnahme ohne Einweisung steht der Einweisung gleich, wenn nicht ohne Gefahr gewartet werden konnte und
    die übrigen Voraussetzungen vorliegen.
    @key p90/abs2/satz1 -/
def aufnahmeGleichgestellt (zuwartenOhneGefahr uebrigeVoraussetzungen : Wertung) : Wertung :=
  ASVG.Anstaltspflege144.aufnahmeGleichgestellt .fonds true false zuwartenOhneGefahr uebrigeVoraussetzungen

/-- § 90 Abs 2 Satz 2: Die Anstalt zeigt die Aufnahme binnen acht Tagen an. `none`, wenn der Tag nach der Frist liegt und
    nicht geprüft ist, ob das Fristende an einem freien Tag rückt.
    @key p90/abs2/satz2 -/
def aufnahmeAnzeigeBis (aufnahme : Datum) : Datum := aufnahme.plusTage 8

/-- § 92 Abs 1 Satz 1: in eine eigene oder Vertragsanstalt, die keine Fondsanstalt ist, wenn im Sprengel keine Fondsanstalt
    besteht oder die erkrankte Person zustimmt (‚kann‘).
    @key p92/abs1/satz1 -/
def einweisungAndereAnstalt (eigeneOderVertragsanstalt fondsKaImSprengel zustimmt : Bool) : Wertung :=
  ASVG.Anstaltspflege144.einweisungAndereAnstalt eigeneOderVertragsanstalt fondsKaImSprengel zustimmt

/-- § 92 Abs 1 Satz 2: Aufnahme ohne Einweisung in einer solchen Anstalt steht nach § 90 Abs 2 gleich.
    @key p92/abs1/satz2 -/
def aufnahmeAndereGleichgestellt (fondsKaImSprengel zustimmt : Bool) (zuwartenOhneGefahr uebrige : Wertung) : Wertung :=
  ASVG.Anstaltspflege144.aufnahmeGleichgestellt .eigeneOderVertrag fondsKaImSprengel zustimmt zuwartenOhneGefahr uebrige

/-- § 92 Abs 2 Satz 2: Identität bis zum vollendeten 14. Lebensjahr nur im Zweifel prüfen.
    @key p92/abs2/satz2 -/
def identitaetPruefen (alter : Nat) (zweifelsfall : Bool) : Bool := GSVG.KvAnstalt.identitaetPruefen alter zweifelsfall

/-- § 93 Abs 1: War die Anstaltspflege notwendig und ohne Einweisung in einer Anstalt ohne Vertrag nach § 92, gebührt ein
    Pflegekostenzuschuss.
    @key p93/abs1 -/
def pflegekostenzuschussGebuehrt (notwendig : Wertung) (ohneVertrag ohneEinweisung : Bool) : Wertung :=
  ASVG.Anstaltspflege144.pflegekostenzuschuss notwendig false (ohneVertrag && ohneEinweisung)

/-- § 93 Abs 2 Satz 2 und Abs 3 mit Satzung § 12 Abs 1 und 2: Auszahlung des Zuschusses (Cent) in anderen Anstalten: der
    Pauschalbetrag je Tag (2027 458,73 €, tages- oder nachtklinisch 80 Prozent), höchstens die Kosten, weniger 10 Prozent
    Kostenbeitrag für die beitragspflichtigen Tage nach § 447f Abs 7 ASVG (`ausgenommen`: ambulant, Mutterschaft,
    Organspende oder § 80 Abs 3 lit b, d, g; Alter; 28 Tage je Jahr). Liegen die Kosten unter dem Pauschalbetrag, ist die
    Bemessung des Beitrags offen (`none`); in der Fondsanstalt nach § 149 Abs 3 ASVG ist der Betrag nicht gerechnet.
    @key p93/abs2/satz2
    @key p93/abs3 -/
def pflegekostenzuschussAuszahlung (fondsAnstalt149 : Bool) (jahr tage kosten : Nat) (tagesklinisch ausgenommen : Bool)
    (alter schonTage : Nat) : Option Nat :=
  if fondsAnstalt149 then none
  else (GSVG.KvAnstalt.pauschaleJeTag jahr).bind (fun p =>
    let satz := if tagesklinisch then p * 80 / 100 else p
    if kosten < satz * tage then none
    else some (satz * tage - satz * ASVG.Beitraege31c73.beitragstage ⟨true, ausgenommen, false, false, alter⟩ schonTage tage / 10))

theorem bsvg_anstaltspflege :
    anstaltspflege ja ja true false false false = ja ∧ anstaltspflege ja nein true false false false = nein ∧
    anstaltspflege ja ja true true false false = offen ∧ anstaltspflege ja ja true false true false = nein ∧
    anstaltspflege ja ja true false false true = nein ∧ form true true = .hauskrankenpflege ∧
    form true false = .anstaltspflegeKann ∧ form false false = .anstaltspflege ∧
    pflichtZurAnstaltspflege nein nein nein ja = ja ∧ pflichtZurAnstaltspflege nein nein nein nein = nein ∧
    befoerderung nein ja = ja ∧ wunschZuBeruecksichtigen ja false = ja ∧ wunschZuBeruecksichtigen ja true = nein ∧
    aufnahmeGleichgestellt nein ja = ja ∧ aufnahmeGleichgestellt ja ja = nein ∧
    aufnahmeAnzeigeBis ⟨2027, 1, 1⟩ = ⟨2027, 1, 9⟩ ∧ einweisungAndereAnstalt true false false = offen ∧
    einweisungAndereAnstalt true true false = nein ∧ aufnahmeAndereGleichgestellt false false nein ja = ja ∧
    aufnahmeAndereGleichgestellt true false nein ja = offen ∧ identitaetPruefen 13 false = false ∧
    identitaetPruefen 14 false = true ∧ pflegekostenzuschussGebuehrt ja true true = ja ∧
    pflegekostenzuschussGebuehrt ja true false = nein ∧ pflegekostenzuschussGebuehrt ja false true = nein ∧
    pflegekostenzuschussGebuehrt nein true true = nein := by decide +kernel

theorem bsvg_pflegekostenzuschuss_abzug :
    pflegekostenzuschussAuszahlung false 2027 2 91746 false false 40 0 = some 82572 ∧
    pflegekostenzuschussAuszahlung false 2027 2 91745 false false 40 0 = none ∧
    pflegekostenzuschussAuszahlung false 2027 2 100000 false true 40 0 = some 91746 ∧
    pflegekostenzuschussAuszahlung false 2027 2 100000 false false 17 0 = some 91746 ∧
    pflegekostenzuschussAuszahlung false 2027 2 100000 false false 40 28 = some 91746 ∧
    pflegekostenzuschussAuszahlung false 2027 1 36698 true false 40 0 = some 33029 ∧
    pflegekostenzuschussAuszahlung true 2027 1 99999 false false 40 0 = none ∧
    pflegekostenzuschussAuszahlung false 2028 1 99999 false false 40 0 = none := by decide

/-! ## §§ 93a, 94: Organbank und Hauskrankenpflege -/

/-- § 93a Satz 1 und 3: notwendige Anmelde- und Registrierungskosten für eine Organtransplantation; die SVS setzt keine
    Obergrenze.
    @key p93a/t1/satz1
    @key p93a/t1/satz3 -/
def registrierung (notwendig : Wertung) (kosten : Nat) (obergrenze : Option Nat) : Option Nat :=
  GSVG.KvAnstalt.registrierung notwendig kosten obergrenze

/-- § 94 Abs 1, Abs 3 Satz 1, Abs 5 und 6: Medizinische Hauskrankenpflege, wenn und solange die Art der Krankheit sie
    erfordert: auf ärztliche Anordnung, nicht in einer Einrichtung nach § 89 Abs 4, bis 28 Tage desselben Falls, danach mit
    chef- oder kontrollärztlicher Bewilligung.
    @key p94/abs1
    @key p94/abs3/satz1
    @key p94/abs5/satz1
    @key p94/abs5/satz2
    @key p94/abs6 -/
def hauskrankenpflege (artErfordert behandlungNoetig : Wertung) (aerztlicheAnordnung inEinrichtungNach89Abs4 : Bool)
    (leistung : ASVG.Anstaltspflege144.Leistung) (tageGewaehrt : Nat) (bewilligung : Bool) : Wertung :=
  GSVG.KvAnstalt.hauskrankenpflege artErfordert behandlungNoetig aerztlicheAnordnung inEinrichtungNach89Abs4 leistung
    tageGewaehrt bewilligung

/-- § 94 Abs 3 Satz 2 und 3: medizinische und qualifizierte Pflege, nicht Grundpflege und Haushalt.
    @key p94/abs3/satz2
    @key p94/abs3/satz3 -/
def gehoertDazu (l : ASVG.Anstaltspflege144.Leistung) : Bool := GSVG.KvAnstalt.gehoertDazu l

/-- § 94 Abs 4: ohne Vertragspartner oder eigene Einrichtung Kostenzuschuss nach § 88.
    @key p94/abs4 -/
def hkpKostenzuschuss (vertragspartnerOderEigene : Bool) (anspruch : Wertung) : Wertung :=
  GSVG.KvAnstalt.hkpKostenersatz vertragspartnerOderEigene anspruch

theorem bsvg_hauskrankenpflege :
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 28 false = ja ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 false = nein ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 true = ja ∧
    hauskrankenpflege ja ja false false .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja ja true true .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja ja true false .grundpflege 1 false = nein ∧ gehoertDazu .haushalt = false ∧
    gehoertDazu .medizinischOderQualifiziert = true ∧ hkpKostenzuschuss false ja = ja ∧ hkpKostenzuschuss true ja = nein ∧
    registrierung ja 500 none = some 500 ∧ registrierung nein 500 none = some 0 := by decide

theorem bsvg_fahrtkosten_untergrenze_dialyse :
    fahrtkosten false false true false 40 = none := by decide

end AustrianLawLean.BSVG.KvLeistungen
