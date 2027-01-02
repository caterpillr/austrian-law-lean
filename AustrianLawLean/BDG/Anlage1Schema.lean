import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: gemeinsames Schema der besonderen Ernennungs- und Definitivstellungserfordernisse (§ 4 Abs 2, Anlage 1 BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: Anl 1 (`NOR40185521`), § 4 (`NOR40185488`). Die Gliederung der Anlage 1 (Dokumente 1/01 bis 1/59) steht in den Modulen,
die dieses Schema füllen.

Personenkreis: Beamtinnen und Beamte des Bundes. Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter
fallen nicht darunter; für sie ist das Ergebnis offen.

Zitate:
* **Anlage 1 BDG, Einleitung:** „Die Beamten haben neben den allgemeinen Ernennungserfordernissen (§ 4 Abs. 1 bis 1b) folgende
  besondere Ernennungserfordernisse und folgende Definitivstellungserfordernisse zu erfüllen:“
* **§ 4 Abs 2 Satz 1 BDG:** „Die besonderen Ernennungserfordernisse werden im Besonderen Teil und durch die Anlage 1 geregelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Das Schema

Ein Erfordernis ist eine Liste von Wegen, jeder Weg eine Liste von Bausteinen (alle nötig). Eine Ziffer der Anlage wird so ein
Wert dieser Form; „wird ersetzt durch“ fügt einen Weg hinzu, „zusätzlich“ fügt jedem Weg Bausteine hinzu. Was der Text offen
lässt, ist ein Baustein `offen`: der Weg trägt dann nie ein Ja, sondern höchstens ein „nicht entschieden“. Beurteilungen
(Bewährung, besondere Leistungen, gleichzuwertende Praxis) sind Bausteine `urteil`; ohne Angabe sind sie offen. Was eine Person
hat, sind Angaben des Aufrufers (Nachweise, Zeiten in Monaten, Eignung als Wertung).

## Rechtsprechung

Zu den Anlagen nicht abgefragt.

## Annahmen und Lesarten

* Ein Ja heißt: Die in der Anlage genannten Erfordernisse sind erfüllt. Es ist kein Anspruch auf Ernennung (§ 4 Abs 3: Auswahl
  unter mehreren Bewerbern).
* Die Verwendung auf dem Arbeitsplatz (Richtverwendung oder Zuordnung nach § 137 oder § 143) ist Eingabe.
* Zeiten werden als volle Monate eingegeben; wie sie zusammengerechnet werden, sagt die Anlage nicht.

## Nicht modelliert

* Die Richtverwendungen der Anlage 1 (Listen von Arbeitsplätzen je Funktionsgruppe): Katalog. Sie sind Maßstab der Bewertung
  (§ 137, §§ 143, 147); welche Funktionsgruppe ein Arbeitsplatz hat, ist hier Eingabe.
* Nachsicht: die Anlage selbst sieht keine vor; § 4 Abs 1b betrifft nur die Handlungsfähigkeit (Modul `BDG.Ernennung`).

**Mutation:** `tools/mutiere.py`: 30 gültige Mutanten, 27 getötet. Die drei Überlebenden vertauschen Argumente von
`Wertung.und` und `Wertung.oder`; sie ändern kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 BDG (Schema der besonderen Erfordernisse, Verbindung mit § 4) | `bdg_anlage_ernennung_braucht_alles`, `bdg_anlage_schema_beispiele`

namespace AustrianLawLean.BDG.Anlage1Schema

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BDG.Ernennung (Ernennbarkeit)

/-! ## Gruppen und besondere Verwendungen -/

/-- Die Verwendungsgruppen und Gruppen der Anlage 1 (Z 1 bis Z 59). -/
inductive Gruppe
  | a1 | a2 | a3 | a4 | a5 | a6 | a7
  | e1 | e2a | e2b | e2c
  | mbo1 | mbo2 | mbuo | mzo1 | mzo2 | mzo3 | mzuo | mzch
  | univProf | univDoz | univAss | univLehrer
  | ph1 | ph2 | ph3 | l1 | l2a2 | l2a1 | l2b1 | l3 | sqm | fi1 | fi2
  | pt1 | pt2 | pt3 | pt4 | pt5 | pt6 | pt7 | pt8 | pt9
  | k1 | k2 | k3 | k4 | k5 | k6
  | allgA | allgB | allgC | allgD | allgE | p1 | p2 | p3 | p4 | p5
  | w1 | w2 | h1 | h2
  deriving DecidableEq, Repr

/-- Besondere Verwendungen, für die die Anlage etwas anderes verlangt. `allgemein`: keine davon. -/
inductive Sonder
  | allgemein
  /-- Apotheker; `leiter`: Leiterin oder Leiter einer Apotheke. -/
  | apotheker (leiter : Bool)
  /-- Ärztin oder Arzt; `anKrankenOderJustizanstalt` befreit von der Grundausbildung (Z 1.20). -/
  | arzt (anKrankenOderJustizanstalt : Bool)
  | auswaertigerDienst
  /-- Dienst bei der Finanzprokuratur; Zahl: Funktionsgruppe (A 1) oder Dienstklasse (alte Gruppe A). -/
  | finanzprokuratur (stufe : Nat)
  /-- Seelsorge; `anJustizanstalt` befreit von der Grundausbildung (Z 1.20). -/
  | seelsorger (anJustizanstalt : Bool)
  | rechtskundig
  -- A 2 und B
  | arbeitsmarktverwaltung | arbeitsinspektion | graveur | kellereiinspektor | landwirtschaft | rechnungsdienst
  | reitschule | sozialerBetreuungsdienst | staatsdruckerei | verkehrsArbeitsinspektion | veterinaer
  | medizinischTechnisch | ptaDienst | ptaTechnik | verkehrsleiter (dienstklasse : Nat)
  -- A 3 und C
  | badebetrieb | militaerLuftfahrt | ehemaligerExekutivdienst | gebaeudeaufsichtLeiter
  | kraftfahrerPraesidentschaft | kraftfahrerBezuegeG | schifffahrtsaufsicht | spezialarbeiter | spezialarbeiterSchifffahrt
  | strassenmeister | technischerDienst | verhandlungsschriftfuehrer | geraetekommandant | kapitaenWasserbau
  | leitenderFacharbeiterWasserbau | wirtschaftsdienst
  -- A 4, A 5, D, P
  | gebaeudeaufsicht | berufskraftfahrer | facharbeiter | leitenderFacharbeiter | munitionsfacharbeiter
  | facharbeiterSchifffahrt | spezialarbeiterWasserbau | hilfsdienstHoehererArt | kraftwagenlenker | militaerhundefuehrer
  | spezialfahrzeug | strassenwaerter | taucher | kurierPraesidentschaft
  -- Militär, Wache, Exekutive
  | hoehereMilitaerischeFuehrung | intendanzdienst | militaerfachlicherDienst | musikoffizier | sanitaetsunteroffizier
  | garageWerkmeister | unteroffiziersfunktion
  | funktionsgruppe12 | allgemeinerVerwaltungsdienst | sondervertragGrenzdienst | dienstklasse (nummer : Nat)
  | dienststufeUeberGrundstufe
  -- Universität, PH, Schule
  | kunstfach | facharzt | religion | lebendeFremdsprache | keinLehramtVorgesehen | wirtschaftspaedagogik
  | haushaltsoekonomie | allgemeinbildend | sozialfach | musikfach | bildnerisch
  /-- Universitäten der Künste (Z 19.3): jedes Fach; `kunstfach` sind die künstlerischen Fächer (Z 19.4, 21.1 lit b, 21a.1). -/
  | kunstUniversitaet
  /-- Hort- und Heimpraxis (Z 25.1 Abs 6). -/
  | hortHeimPraxis
  | minderheitenschulwesen
  /-- E 2c und E 2b: ob die Dienstbehörde die Selbstverpflichtung zur Kasernierung verlangt (Z 11 lit b). -/
  | kasernierungVerlangt | kasernierungNichtVerlangt
  | musikoffizierDienstklasse (nummer : Nat)
  | kindergartenPraxis | sport | fachpraktisch | landForstFachunterricht | pflichtschulPraxisschule | bundessportakademie
  | landForstPraktisch | werkerziehung
  -- PT und PF
  | pt2Gehoben | mitLehrberuf | fernmeldebauOderPostautowerkstaette
  -- K
  | oberin | staendigeVertretung | lehrhebamme | kinderpflege | psychiatrisch | sanitaetshilfsdienst | pflegehilfe
  deriving DecidableEq, Repr

/-! ## Bausteine -/

/-- Grundausbildungen und vergleichbare Ausbildungen. -/
inductive GA
  | a1 | a2 | a3 | a4 | a5 | e1 | e2a | exekutiv | wachebeamte | mbo1 | mbuo | milizunteroffizier | musikoffizier | mzo
  | i | ii | iii | iv | a | b | c | d | dienstfuehrende | kriminalbeamte | w1 | w2 | h1 | h2 | h3 | p3
  deriving DecidableEq, Repr

/-- Beurteilungen, die die Anlage neben der Eignung verlangt. Jede ist eine eigene Angabe; was nicht angegeben ist, ist offen. -/
inductive Urteil
  /-- Bewährung bei den Aufgaben gemäß § 200d (Z 22a Abs 2 lit b). -/
  | bewaehrungHochschule
  /-- Die entsprechend der Ausschreibung vorgesehene Lehr- oder Berufspraxis liegt vor (Z 22b Abs 2). -/
  | praxisAusschreibung
  /-- Sonstige Berufspraxis, die für die Verwendung von Bedeutung ist (Z 37.3 lit c). -/
  | sonstigeBerufspraxis
  /-- Mehrjährige erfolgreiche Unterrichtstätigkeit (Z 29.1 lit b). -/
  | mehrjaehrigeUnterrichtstaetigkeit
  /-- Die Lehr- oder Schulleitungspraxis war erfolgreich (Z 28 lit b). -/
  | erfolgreicheSchulpraxis
  /-- Besondere Leistungen facheinschlägiger Richtung (Z 26.1 lit c sublit aa). -/
  | besondereLeistungenFachrichtung
  /-- Besondere Leistungen auf dem in Betracht kommenden Fachgebiet (Z 26.1 lit g). -/
  | besondereLeistungenLandForst
  /-- Gleichzuwertende Praxis in einem einschlägigen Betrieb (Z 2.23 lit a). -/
  | gleichzuwertendePraxisDruck
  deriving DecidableEq, Repr

/-- Nachweise, die eine Person hat (Angaben des Aufrufers; was nicht angegeben ist, fehlt). Ist ein Merkmal eine Eignung,
    so heißt es: sie ist festgestellt. -/
inductive Merkmal
  | aufstiegskurs
  /-- Die Erlernung eines einschlägigen Lehrberufes ist für die Verwendung nicht von wesentlicher Bedeutung (Z 47.2 Abs 2). -/
  | lehrberufNichtWesentlich
  /-- Technische Verwendung (Z 47.7 Abs 2). -/
  | technischeVerwendung
  | hochschulbildung | bachelor | diplomatischeAkademie | apothekerpruefung | apothekenleitung | aerzteberechtigung
  | rechtsanwaltspruefung | seelsorgeErmaechtigung | rechtsstudium
  /-- Reife- und Diplomprüfung, Reifeprüfung, Berufsreifeprüfung, Diplom einer Akademie für Sozialarbeit oder ein
      abgeschlossenes Universitäts- oder Fachhochschulstudium (Z 2.11). -/
  | matura
  | lehrabschluss | fachakademie | studienberechtigung | meisterpruefung | lehrberufErlernt
  /-- Erlernung eines einschlägigen Lehrberufes, nachgewiesen nach Z 3.13 lit a, b oder c (auch durch die
      Facharbeiter-Aufstiegsausbildung). -/
  | lehrberufEinschlaegig
  | htl | sozialeLehranstalt | haushaltsrechtKenntnisse | graveurkunst | hoheSchule | veterinaerLehrgang
  | mtdBerechtigung | leiterLehrgang
  | grundausbildung (g : GA)
  /-- Ausbildung zum Sportlehrer (Z 3.16). -/
  | sportlehrerAusbildung
  /-- Abschlussprüfung der staatlichen Sportlehrerausbildung mit dem Spezialfach Leibeserziehung an Schulen an einer
      Bundessportakademie (Z 26.3 lit b). -/
  | sportlehrerLeibeserziehungSchulen
  /-- Befähigung als Militär-Luftfahrtwart, Wart I. Klasse oder Militär-Luftfahrtmeister (Z 3.17). -/
  | militaerLuftfahrtWart
  /-- Befähigung als Militär-Luftfahrttechnischer Assistent in Ausbildung zum Wart (Z 4.11). -/
  | militaerLuftfahrtAssistent
  | ausgeschiedenNurGesundheit | fachdienstArbeitsplatz | leitungsfunktion
  | besondersQualifiziert | lenkerberechtigung | kurierErfordernisse | sicherheitsEignung | sicherheitsAusbildung
  | schifffahrtsaufsichtsorgan | schiffsfuehrerPatent20m | ukwSprechfunkzeugnis | schiffsfuehrerPatentA | funkZeugnis
  | fachschuleBauMaschinen | stenotypiepruefung
  /-- Erlernung eines für den Straßenbau besonders bedeutsamen Lehrberufes (Z 3.29 Abs 2 lit a), Nachweis nach Z 3.13. -/
  | lehrberufStrassenbau
  /-- Fachschule für Reproduktions- und Drucktechnik (Z 2.23 lit a). -/
  | fachschuleReproDruck
  /-- Technische Fachschule mechanischer oder elektrotechnischer Richtung (Z 3.32 Abs 1 lit a). -/
  | fachschuleMechElektro
  | motorenwaerterpruefung
  | geraetekommandantVerwendung | motorschiffBerechtigung | kapitaenVerwendung | fuehrerscheinC | lehrberufBerufskraftfahrer
  | berufskraftfahrerVerwendung | lenkerberechtigungSpezial | munitionsLehrgang | facharbeiterAufstieg
  | verwendungImLehrberuf | arbeitsplatzDerGruppeImLehrberuf | keineMeisterpruefungVorgesehen | kraftfahrerUeberwiegend
  /-- Die Tätigkeit des Munitionsfacharbeiters ist vom Berufsausbildungsgesetz nicht erfasst, oder sie ist erfasst (Z 4.12). -/
  | taetigkeitNichtVomBAG | taetigkeitVomBAG
  | verwendungMunitionsfacharbeiter
  /-- Bereich des Bundesministeriums für Landesverteidigung (Z 3.22). -/
  | bereichLandesverteidigung
  /-- Lehre als Kraftfahrzeug- oder Landmaschinenmechaniker spätestens am 1. September 1992 begonnen und bis 1. September
      1997 abgeschlossen (Z 36.5). -/
  | lehreKfzFristgerecht
  /-- Fernmeldetechnischer, kraftfahrzeugtechnischer, posttechnischer oder Post- und Fernmeldedienst nach Z 46.3 oder 46.4. -/
  | dienstNachZ463oder464
  | militaerhundeVerwendung | spezialfahrzeugBerechtigung | strassenwaerterVerwendung | sprengberechtigung | unterwasserSprengen
  | taucherVerwendung | anlernFaehigkeit | dauerndeVerwendung
  -- Militär
  | fhMilitaerischeFuehrung | praesenzdienst | rechtOderWirtschaftsstudium | truppenoffiziersAuswahl
  | fhBachelorMilitaer | truppenoffizierslehrgang | truppenoffizierAltBegonnen | zulassungOhneMatura | milizoffizierAusbildung
  /-- Studienberechtigungsprüfung für eine in Z 13.13 Abs 1 lit a sublit bb genannte Studienrichtung. -/
  | studienberechtigungMilitaer
  | musikstudium | gukgBerechtigung | sanitaetsArbeitsplatz | leutnant | kioEinheit | leistungssportBehindert
  | fuehrungskraefteTraining | aufnahmepruefung | kasernierungVerpflichtung | stabsoffizierAusbildung
  | milizStabsoffizier | dienstAlsUnteroffizier
  -- Universität, PH, Schule
  | lehrbefugnis | lehrbefugnisGleichwertig | paedagogischeEignung | fuehrungEinrichtung | internationaleForschung
  | ausseruniPraxisOderNichtMoeglich | kuenstlerischeLeistung | kuenstlerischeEignung | doktorat | doktoratHeilkunde
  | facharztAusbildung | lehramtDiplom | kirchlicheBefaehigung | wissenschaftlichePublikationen | didaktikLehrgang60
  | akademiediplom | lehramtZweiFaecher | wirtschaftspaedagogikStudium | unterrichtspraktikum
  | kunstpaedagogischeLeistung
  /-- Berufspraktikum von mindestens 30 Wochen Vollbeschäftigung im Studium (Z 24.1 Abs 3). -/
  | berufspraktikum30Wochen
  /-- Lehramt und Befähigungsprüfung für den land- und forstwirtschaftlichen Beratungs- und Förderungsdienst (Z 24.1 Abs 1). -/
  | landForstLehramtBefaehigung
  /-- Lehrbefähigung oder Bachelor aus zwei Fächern; wer sie hat, gibt auch `musikLehrbefaehigung` oder `bachelorMusik` an. -/
  | musikLehrbefaehigungZwei | bachelorMusikZwei
  | schwerpunktZweitesInstrument | lehrerAnHochschule
  /-- Bachelor of Education oder Diplom für das Lehramt an Volksschulen (Z 24.3 Abs 2). -/
  | lehramtVolksschule
  | anBildungsanstalt | einschlaegigeFachlicheAusbildung | keineHochschulausbildungVorgesehen | schuleFuerSozialberufe
  | bundessportAusbildungDreisemestrig | anderesStudiumFachgebiet
  | keinLehramtOderMintHtl | bachelorEducation | theologieStudium | lehrbefaehigungVergleichbar | musikLehrbefaehigung
  | bachelorMusik | masterMusik | kunststudium | sozialakademie | pflegeSonderausbildung | kindergartenReife
  | zusatzpruefungDidaktik | befaehigungLehrerEinschlaegig | leibeserzieherPruefung | erzieherReife
  | lehrberufLandForst | mittlereSchule | einschlaegigeAusbildung | sozialfachAusbildung
  | lehrpersonErfordernisse | minderheitenErfordernisse | ldgAnlageZ1Oder2
  -- PT, K, alte Gruppen
  | hauptschulabschluss | eignungspruefungPost | pflichtschule | aufnahmsPruefungPost | berufsausbildungEinschlaegig | befaehigungsnachweisPost
  | mtdSonderausbildung | mtfBerechtigung | hebammenBerechtigung | kinderpflegeBerechtigung | psychiatrieBerechtigung
  | pflegehilfeBerechtigung | sanitaetshilfeBerechtigung | gukgWeiterbildung
  deriving DecidableEq, Repr

/-- Zeiten, die die Anlage verlangt, in Monaten (die Auslandsübungen der Z 12.19 in Tagen). -/
inductive Zeitart
  | rechtsberuflich | praxisBetrieb | praxisNachHtl | hauptmuenzamt | praxis | reitschuleDienst | staatsdruckereiFachdienst
  | amvFachdienst | amvProbeGehoben | bundesdienst | ptaBereich | ptaHandwerk | definitivC | arbeitsinspektion | verkehrsInspektion
  | mittlererDienst | mittlereLehranstalt | lehreNachVerwendung | bundVerwendung
  /-- Verwendung im Straßenbau zusätzlich zu den vier Jahren der Z 3.11 (Z 3.29 Abs 2 lit b). -/
  | strassenbauZusaetzlich
  | wasserbauVerwendung
  /-- Zeiten nach Z 3.22 (Militärperson auf Zeit, Zeitsoldat, verlängerter Grundwehrdienst). -/
  | wehrdienst322
  /-- Militärseelsorge (Z 12.20). -/
  | militaerseelsorge
  /-- Qualifizierte Praxis in einem Betrieb (Z 2.15 Abs 2) oder in einem Betrieb des Nachrichten- oder Verkehrswesens
      (Z 2.23a Abs 2); die einfache Praxis in einem solchen Betrieb (Z 2.23a Abs 1). -/
  | qualifiziertePraxisBetrieb | qualifiziertePraxisVerkehr | praxisVerkehrsbetrieb
  /-- Lehrpraxis in einer Verwendung L 2, auf die Berufspraxis anzurechnen (Z 24.1 Abs 2, 25.1 Abs 1 und 2). -/
  | lehrpraxisL2
  /-- Facheinschlägige Berufspraxis im Zeitraum der Z 23.1 Abs 2 lit a oder b. -/
  | praxisUmWirtschaftspaedagogik
  | berufspraxisNach18
  /-- Verwendung als Berufskraftfahrer für Fahrzeuge über 7 500 kg (Z 36.5). -/
  | berufskraftfahrerSchwer
  /-- Verwendung als Angehöriger des Bundesheeres (Z 48.10). -/
  | bundesheer
  | berufskraftfahrer | hilfsdienstGebietskoerperschaft | verhandlungsschriftfuehrer | praktischE2a | praktischE2b
  | gesamtdienstzeit | exekutivPraktisch | aussendienst | einsatzFuehrung | berufsmilitaerMBO2 | berufsoffizierH2
  | ausbildungsdienstUeberschuss | praktischW2 | hochschullehrperson | lehrpraxis | berufspraxis
  | berufsOderLehrpraxis | sechsjahreBerufspraxis | zivildienstvertragExekutiv | vbExekutiv | assistent | pt2oder3 | pt3oder4Post
  | pt4 | pt5bis6 | pt6bis9 | pt8 | pt9 | mittlererPta | einschlaegigProbeFachdienst | technischerDienst
  | ptaProbe | lehrberufVerwendung | unteroffizier
  deriving DecidableEq, Repr

/-- Ein Baustein eines Weges. -/
inductive Baustein
  | m (x : Merkmal)
  | zeit (a : Zeitart) (mindest : Nat)
  /-- Zeit `a`, der höchstens `hoechst` Monate Zeit `b` angerechnet werden („bis zum Höchstausmaß“). -/
  | zeitMit (a b : Zeitart) (hoechst mindest : Nat)
  /-- Die Eignung oder die erforderlichen Kenntnisse: eine Beurteilung. -/
  | eignung
  /-- Eine weitere Beurteilung. -/
  | urteil (u : Urteil)
  /-- Der Text entscheidet nicht, ob der Weg trägt. -/
  | offen
  deriving DecidableEq, Repr

/-- Alternativen („wird ersetzt durch“), jede eine Liste von Bausteinen, die alle nötig sind. `[[]]`: nichts verlangt. -/
abbrev Erfordernis := List (List Baustein)

/-- Jeder Weg des ersten zusammen mit jedem Weg des zweiten („zusätzlich“). -/
def zusaetzlich (a b : Erfordernis) : Erfordernis := a.flatMap (fun x => b.map (fun y => x ++ y))

/-- Ein Weg aus diesen Merkmalen. -/
def weg (xs : List Merkmal) : Erfordernis := [xs.map .m]

/-- Die Angaben über eine Person. -/
structure Person where
  /-- Die Nachweise, die sie hat. -/
  merkmale : List Merkmal
  /-- Zurückgelegte Zeiten in Monaten (Z 12.19: Übungstage). -/
  zeiten : List (Zeitart × Nat)
  /-- Beurteilung der Eignung oder der erforderlichen Kenntnisse. -/
  eignung : Wertung
  /-- Die übrigen Beurteilungen; was fehlt, ist offen. -/
  urteile : List (Urteil × Wertung)

/-- Die Beurteilung `u` der Person; ohne Angabe offen. -/
def Person.urteil (p : Person) (u : Urteil) : Wertung := ((p.urteile.find? (fun x => x.1 = u)).map Prod.snd).getD .offen

/-- Die zusammengezählten Monate einer Zeitart. -/
def Person.monate (p : Person) (a : Zeitart) : Nat := (p.zeiten.filterMap (fun z => if z.1 = a then some z.2 else none)).sum

/-- Wertung eines Bausteins. -/
def bausteinWert (p : Person) : Baustein → Wertung
  | .m x => if p.merkmale.contains x then .ja else .nein
  | .zeit a n => if n ≤ p.monate a then .ja else .nein
  | .zeitMit a b h n => if n ≤ p.monate a + min h (p.monate b) then .ja else .nein
  | .eignung => p.eignung
  | .urteil u => p.urteil u
  | .offen => .offen

/-- Wertung eines Weges: alle Bausteine. -/
def wegWert (p : Person) (w : List Baustein) : Wertung := w.foldr (fun b r => Wertung.und (bausteinWert p b) r) .ja

/-- Wertung eines Erfordernisses: ein Weg genügt. -/
def wert (p : Person) (e : Erfordernis) : Wertung := e.foldr (fun w r => Wertung.oder (wegWert p w) r) .nein

/-- Die Anlage verlangt nach Gruppe und Verwendung: `none`, wenn dieses Modell dazu nichts weiß (dann offen). -/
def pruefe (e : Option Erfordernis) (p : Person) : Wertung :=
  match e with
  | none => .offen
  | some e => wert p e

/-- § 4 Abs 1 als Wertung. Nur die mögliche Nachsicht (Abs 1b) ist offen. -/
def allgemeinWert : Ernennbarkeit → Wertung
  | .allgemeineErfuellt => .ja
  | .fehlt _ => .nein
  | .nachsichtMoeglich => .offen

/-- Anlage 1 mit § 4: Sind die Ernennungserfordernisse erfüllt? Nur für Beamtinnen und Beamte des Bundes (sonst offen): die
    allgemeinen Erfordernisse, die Verwendung auf dem Arbeitsplatz und die besonderen Erfordernisse.

    @key anl1/t1, p4/abs2/satz2 -/
def ernennung (beamterDesBundes : Bool) (allgemein : Ernennbarkeit) (verwendung besondere : Wertung) : Wertung :=
  if !beamterDesBundes then .offen
  else Wertung.und (allgemeinWert allgemein) (Wertung.und verwendung besondere)

/-- Befund: Ein Ja verlangt die allgemeinen Erfordernisse, die Verwendung und die besonderen Erfordernisse zugleich. -/
theorem bdg_anlage_ernennung_braucht_alles (b : Bool) (a : Ernennbarkeit) (v s : Wertung) (h : ernennung b a v s = .ja) :
    b = true ∧ a = .allgemeineErfuellt ∧ v = .ja ∧ s = .ja := by
  cases b
  · simp [ernennung] at h
  · cases a <;> cases v <;> cases s <;> simp_all [ernennung, allgemeinWert, Wertung.und]

/-- Beispiele zum Schema: Wege, Ersatz, Zusatz, angerechnete Zeit und offene Bausteine. -/
theorem bdg_anlage_schema_beispiele :
    let p : Person := ⟨[.matura], [(.praxis, 20), (.praxis, 4), (.mittlererDienst, 24), (.mittlereLehranstalt, 30)], .offen, []⟩
    wert p (weg [.matura]) = .ja ∧ wert p (weg [.matura, .htl]) = .nein ∧ wert p (weg [.htl] ++ weg [.matura]) = .ja ∧
    wert p (zusaetzlich (weg [.matura]) [[.zeit .praxis 24]]) = .ja ∧ wert p (zusaetzlich (weg [.matura]) [[.zeit .praxis 25]]) = .nein ∧
    wert p [[.zeitMit .mittlererDienst .mittlereLehranstalt 24 48]] = .ja ∧
    wert p [[.zeitMit .mittlererDienst .mittlereLehranstalt 24 49]] = .nein ∧
    wert p [[.eignung]] = .offen ∧ wert p [[.m .matura, .offen]] = .offen ∧ wert p [[.m .htl, .offen]] = .nein ∧
    wert p [[]] = .ja ∧ wert p [] = .nein ∧ pruefe none p = .offen ∧
    ernennung true .allgemeineErfuellt .ja .ja = .ja ∧ ernennung false .allgemeineErfuellt .ja .ja = .offen ∧
    ernennung true (.fehlt [.mindestalter]) .ja .ja = .nein ∧ ernennung true .nachsichtMoeglich .ja .ja = .offen ∧
    ernennung true .allgemeineErfuellt .nein .ja = .nein ∧ ernennung true .allgemeineErfuellt .ja .offen = .offen ∧
    -- Ein Urteil zählt nur, wenn es angegeben ist: ohne Angabe offen, sonst der angegebene Wert.
    wert p [[.urteil .bewaehrungHochschule]] = .offen ∧
    wert ⟨[], [], .ja, [(.bewaehrungHochschule, .ja)]⟩ [[.urteil .bewaehrungHochschule]] = .ja ∧
    wert ⟨[], [], .ja, [(.bewaehrungHochschule, .nein)]⟩ [[.urteil .bewaehrungHochschule]] = .nein ∧
    wert ⟨[], [], .ja, [(.praxisAusschreibung, .nein), (.bewaehrungHochschule, .ja)]⟩
      [[.urteil .bewaehrungHochschule]] = .ja := by decide

end AustrianLawLean.BDG.Anlage1Schema
