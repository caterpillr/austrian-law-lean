import AustrianLawLean.StVO.Verkehrsverordnung

/-!
# Straßendienst, Müllabfuhr, Straßenbahn, Kindergruppen, Bauernfuhren (§§ 27, 28, 29, 29a, 30 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 27 (`NOR40065100`) in Kraft ab
1. Juli 2005, § 28 (`NOR12146618`) in Kraft ab 1. Juli 1983, § 29 (`NOR40065101`) in Kraft ab 1. Juli 2005, § 29a (`NOR12155408`) in Kraft ab 1. Oktober 1994, § 30
(`NOR12146622`) in Kraft ab 1. Juli 1983.

* **Schneepflug und Streuwagen** dürfen auf Arbeitsfahrten im Halteverbot stehen und, gut abgesichert, auch links fahren. Kommt einer auf der linken Seite entgegen, weicht man nach links aus.
* **Die Müllabfuhr** hat weniger Vorrechte: Sie darf im Halteverbot stehen, wenn es die Arbeit erfordert und sie den übrigen Verkehr nicht wesentlich behindert.
* **Straßenbahn:** Naht sie heran, muss man die Gleise so rasch wie möglich verlassen. Direkt vor und nach ihr darf man die Gleise nicht überqueren. Rote Ampeln und die Pflicht, auf Sicht zu fahren, gelten auch für sie.
* **Eine Schulklasse in Begleitung** darf man nicht unterbrechen, auch keine Prozession und keinen Leichenzug.
* **Wollen Kinder über die Straße** und kann der Lenker das erkennen, muss er es ihnen ermöglichen und wenn nötig anhalten, auch ohne Schutzweg.
* **Am Bauernhof** darf man mit 12 Jahren ein bespanntes Fuhrwerk lenken und mit 16 eine Zugmaschine, die höchstens 10 km/h fährt.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §27“, „§28“, „§29“, „§29a“ und „§30“ und nach § 27 Abs 1 und 2, § 28 Abs 1 und 2, § 29 Abs 1 und 3, § 29a Abs 1; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Zu § 29 und § 30 fand sich
keiner, der hier hilft.

*Straßendienst und Müllabfuhr*

* **OGH 8 Ob 52/85** (Dokumentnummer `JJR_19850710_OGH0002_0080OB00052_8500000_001`): Ein gelbrotes Warnlicht allein macht ein Fahrzeug nicht zu einem des Straßendienstes. Es muss »unmittelbar« den genannten Zwecken dienen, etwa dem Straßenbau oder der Straßenreinigung. **2 Ob 11/07t**
  (Dokumentnummer `JJR_20070712_OGH0002_0020OB00011_07T0000_001`): Die Maschine, die Bodenmarkierungen aufträgt, ist ein »Fahrzeug des Straßendienstes«.
* **OGH 2 Ob 233/61** (Dokumentnummer `JJR_19610609_OGH0002_0020OB00233_6100000_001`): Gegenüber Fahrzeugen der Straßenpflege gilt »besondere Vorsicht«. Für die Müllabfuhr sah das der OGH anders (2 Ob 167/72, Dokumentnummer `JJR_19730125_OGH0002_0020OB00167_7200000_001`): »Keine
  Verpflichtung anderer Verkehrsteilnehmer«, hier mehr als die normale Sorgfalt anzuwenden.

*Straßenbahn*

* **OGH RS0074423** (`ECLI:AT:OGH0002:1970:RS0074423`): Die Pflicht, die Gleise zu räumen, »begründet keine Vorrangregel«.
* **OGH RS0075174** (`ECLI:AT:OGH0002:1970:RS0075174`): Die Straßenbahn naht heran, wenn ihre Entfernung »etwa dem Bremsweg entspricht«. **RS0075133** (`ECLI:AT:OGH0002:1953:RS0075133`): Das gilt auch, wenn sie sich »erst im Anfahren (von der Haltestelle) befand«.
* **VwGH 99/03/0172** (Dokumentnummer `JWR_1999030172_20000126X01`): § 20 Abs 1 »erfasst auch Lenker von Schienenfahrzeugen«; die passende Geschwindigkeit ist trotz der Gleise möglich. **OGH 2 Ob 163/09y** (Dokumentnummer `JJR_20100527_OGH0002_0020OB00163_09Y0000_001`): Auch die Vorschriften über
  »Arm- und Lichtzeichen an Kreuzungen« gelten.
* **VwGH 2004/03/0024** (Dokumentnummer `JWR_2004030024_20061114X01`): Für Eisenbahnen, die keine Straßenbahnen sind, »gilt also nur Eisenbahnrecht«.

*Kinder*

* **OGH 2 Ob 44/08x** (Dokumentnummer `JJR_20081030_OGH0002_0020OB00044_08X0000_001`): Der Lenker muss sich verhalten, als ob die Kinder »einen Schutzweg benützten«.
* **OGH 8 Ob 113/81** (Dokumentnummer `JJR_19810615_OGH0002_0080OB00113_8100000_001`): Das Überqueren »ist nicht eng auszulegen«. Es überquert auch ein Kind, das umkehrt, stehen bleibt oder einen Umweg läuft.
* **VwGH 2002/02/0309** (Dokumentnummer `JWR_2002020309_20030228X01`): Strafbar ist der Lenker nur, wenn er erkennen konnte, dass das Kind die Fahrbahn überquert oder überqueren will.

## Befunde

* **Müllabfuhr ohne Parkverbot im Text** (`arbeitsfahrt_beispiele`): Das Gesetz befreit sie vom Halteverbot, nennt aber das Parkverbot nicht, anders als bei Straßendienst und Kanalwartung. Ob das Absicht ist, bleibt `offen`. Dafür, dass sie auch dort stehen darf, spricht, dass sie sogar vom strengeren Halteverbot befreit ist.
* **Links ausweichen** (`ausweichseite_beispiele`): Gegenüber einem Schneepflug auf der linken Fahrbahnseite ist das Ausweichen nach links Pflicht, sonst nach rechts.
* **Polizei nicht frei** (`geschlossener_zug_beispiele`): Auch die Straßenaufsicht darf eine Schulklasse nur unterbrechen, wenn es für den Verkehr dringend nötig ist und nichts anderes ausreicht.
* **Zwölfjährige am Fuhrwerk** (`wirtschaftsfuhre_alter`): Bis 16 dürfen sie nicht auf Vorrangstraßen, nicht an besonders gefährlichen Stellen und nur auf Straßen, die bloß örtlichem Verkehr dienen.

## Auslegung

* **Müllabfuhr:** Der Vorbehalt „sofern dies der Arbeitseinsatz erfordert“ bezieht sich nach Ansicht des Modells auf alle Vorrechte des Abs 3, auch auf das Durchfahren von Nebenfahrbahnen.
* **Straßenbahn „naht heran“** ist eine Eingabe. Der OGH stellt dafür etwa auf den Bremsweg ab.
* **Ausweichen der Straßenbahn:** Dass sie nicht ausweichen kann, folgt aus dem Zweck des § 28 Abs 1. Bei anderen Regeln muss man eingeben, ob die Gleise das Befolgen unmöglich machen.
* **Zugmaschinen über 10 km/h** regelt § 30 nicht; dort ist das Ergebnis `offen`. Es gilt das Führerscheingesetz.

## Zeitlicher Bereich

* Diese Paragraphen gelten seit 1. Juli 2005 oder länger unverändert. Eine künftige Fassung enthält das RIS nicht. Ältere Fassungen rechnet das Modell nicht.

## Nicht modelliert

* @nicht-modelliert p29a/abs1/satz2: Stellt nur klar, dass die Regeln für Fußgänger bleiben.
* @nicht-modelliert p29a/abs4: Signalstab, Schutzausrüstung und Ausweis der Schülerlotsen; Ausstattung nach Verordnung.
* @nicht-modelliert p30/abs4: Beschaffenheit der Zügel.
* Wann ein Halteverbot besteht (`HaltenParken`), und die Vorrechte der Einsatzfahrzeuge (`Einsatzfahrzeug`).
* Ob eine Fahrt eine „Arbeitsfahrt“ ist und eine Gruppe ein „geschlossener Zug“, sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 28, 29, 29a, 30 StVO | `arbeitsfahrt_beispiele`, `ausweichseite_beispiele`, `gleise_beispiele`, `kinder_queren_beispiele`, `wirtschaftsfuhre_alter`

namespace AustrianLawLean.StVO.BesondereBenuetzer

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Straßendienst, Müllabfuhr, Kanalwartung (§ 27) -/

/-- Wessen Fahrzeug unterwegs ist. -/
inductive Dienst where
  /-- Straßendienst: Schneeräumung, Streuen, Straßenbau und -reinigung, Ampeln, Beleuchtung, Straßenbahnanlagen. -/
  | strassendienst
  | muellabfuhr
  | kanalwartung
  /-- Jedes andere Fahrzeug, auch wenn es ein gelbrotes Warnlicht hat (OGH 8 Ob 52/85). -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Regel, von der das Fahrzeug abweichen will. -/
inductive Abweichung where
  | bodenmarkierung
  | einordnen
  | zufahrtsbeschraenkung
  | halteverbot
  | parkverbot
  /-- Zufahren zum linken Fahrbahnrand. -/
  | zumLinkenRandZufahren
  /-- Durch eine Nebenfahrbahn durchfahren. -/
  | nebenfahrbahnDurchfahren
  /-- An einer Schutzinsel links vorbeifahren, in einer Einbahnstraße oder trotz des Gebots, rechts vorbeizufahren. -/
  | linksAnSchutzinsel
  /-- Betriebszufahrt, Betriebsabfahrt oder Betriebsumkehr einer Autobahn. -/
  | autobahnBetriebsweg
  /-- Auf der linken Fahrbahnseite fahren. -/
  | linkeFahrbahnseite
  /-- Anders aufstellen als parallel und platzsparend am Rand (§ 23 Abs 2). -/
  | andersAufstellen
  /-- Jede andere Regel, etwa Tempo, Vorrang oder Rotlicht. -/
  | andereRegel
  deriving DecidableEq, Repr

/-- Was die Vorrechte zusätzlich verlangen. -/
structure Arbeitslage where
  /-- Die Arbeit erfordert die Abweichung. -/
  erforderlich : Wertung
  /-- Der übrige Verkehr wird dadurch wesentlich beeinträchtigt. -/
  verkehrWesentlichBeeintraechtigt : Wertung
  /-- Ausstattung oder andere Maßnahmen sorgen ausreichend für die Sicherheit der anderen. -/
  ausreichendAbgesichert : Wertung
  deriving DecidableEq, Repr

/-- § 27 Abs 1, 3 und 5: Darf das Fahrzeug von der Regel abweichen? Nur bei Arbeitsfahrten. `nein` heißt: § 27 erlaubt es nicht. Beim Parkverbot der Müllabfuhr `offen`, weil Abs 3 nur Halteverbote nennt; dass sie vom strengeren
    Halteverbot befreit ist, spricht dafür, sie auch vom Parkverbot zu befreien.
    * @key p27/abs1/satz1
    * @key p27/abs1/satz2
    * @key p27/abs1/satz3
    * @key p27/abs3
    * @key p27/abs5/satz1
    * @key p27/abs5/satz2 -/
def darfAbweichen (d : Dienst) (arbeitsfahrt : Bool) (r : Abweichung) (l : Arbeitslage) : Wertung :=
  let muell := und l.erforderlich (nicht l.verkehrWesentlichBeeintraechtigt)
  und (ofBool arbeitsfahrt) (match d, r with
    | .strassendienst, .linkeFahrbahnseite => l.ausreichendAbgesichert
    | .strassendienst, .andersAufstellen | .strassendienst, .andereRegel => nein
    | .strassendienst, _ => ja
    | .muellabfuhr, .nebenfahrbahnDurchfahren | .muellabfuhr, .zufahrtsbeschraenkung | .muellabfuhr, .halteverbot => muell
    | .muellabfuhr, .parkverbot => und muell offen
    | .muellabfuhr, _ => nein
    | .kanalwartung, .linksAnSchutzinsel | .kanalwartung, .autobahnBetriebsweg | .kanalwartung, .linkeFahrbahnseite | .kanalwartung, .andereRegel => nein
    | .kanalwartung, _ => l.erforderlich
    | .keiner, _ => nein)

/-- Befund: Der Schneepflug darf links fahren, wenn er gut abgesichert ist; bei Rot über die Kreuzung darf er nach § 27 nicht. Das Müllauto darf im Halteverbot stehen, wenn es sein muss und den Verkehr nicht wesentlich behindert. Der Kanalwagen darf auch quer stehen. Auf der
    Heimfahrt gilt nichts davon. -/
theorem arbeitsfahrt_beispiele :
    darfAbweichen .strassendienst true .halteverbot ⟨nein, ja, nein⟩ = ja ∧ darfAbweichen .strassendienst true .linkeFahrbahnseite ⟨ja, nein, ja⟩ = ja ∧ darfAbweichen .strassendienst true .linkeFahrbahnseite ⟨ja, nein, nein⟩ = nein ∧
    darfAbweichen .strassendienst true .andereRegel ⟨ja, nein, ja⟩ = nein ∧ darfAbweichen .strassendienst true .andersAufstellen ⟨ja, nein, ja⟩ = nein ∧ darfAbweichen .strassendienst true .autobahnBetriebsweg ⟨ja, nein, ja⟩ = ja ∧
    darfAbweichen .strassendienst false .halteverbot ⟨ja, nein, ja⟩ = nein ∧
    darfAbweichen .muellabfuhr true .halteverbot ⟨ja, nein, ja⟩ = ja ∧ darfAbweichen .muellabfuhr true .halteverbot ⟨ja, ja, ja⟩ = nein ∧ darfAbweichen .muellabfuhr true .zufahrtsbeschraenkung ⟨nein, nein, ja⟩ = nein ∧
    darfAbweichen .muellabfuhr true .nebenfahrbahnDurchfahren ⟨ja, nein, nein⟩ = ja ∧ darfAbweichen .muellabfuhr true .parkverbot ⟨ja, nein, ja⟩ = offen ∧ darfAbweichen .muellabfuhr true .parkverbot ⟨nein, nein, ja⟩ = nein ∧
    darfAbweichen .muellabfuhr true .linkeFahrbahnseite ⟨ja, nein, ja⟩ = nein ∧ darfAbweichen .muellabfuhr true .bodenmarkierung ⟨ja, nein, ja⟩ = nein ∧
    darfAbweichen .kanalwartung true .andersAufstellen ⟨ja, nein, nein⟩ = ja ∧ darfAbweichen .kanalwartung true .parkverbot ⟨nein, nein, ja⟩ = nein ∧ darfAbweichen .kanalwartung true .linksAnSchutzinsel ⟨ja, nein, ja⟩ = nein ∧
    darfAbweichen .kanalwartung true .linkeFahrbahnseite ⟨ja, nein, ja⟩ = nein ∧ darfAbweichen .kanalwartung true .autobahnBetriebsweg ⟨ja, nein, ja⟩ = nein ∧ darfAbweichen .kanalwartung true .andereRegel ⟨ja, nein, ja⟩ = nein ∧
    darfAbweichen .keiner true .halteverbot ⟨ja, nein, ja⟩ = nein := by
  decide

/-- § 27 Abs 2 Satz 1: Müssen die anderen dem Fahrzeug Platz machen? Nur dem Straßendienst auf Arbeitsfahrt, soweit es für deren Zweck notwendig ist. Einsatzfahrzeuge gehen vor (§ 26 Abs 5).
    * @key p27/abs2/satz1 -/
def platzMachen (d : Dienst) (arbeitsfahrt : Bool) (notwendig : Wertung) : Wertung := und (ofBool (d == .strassendienst && arbeitsfahrt)) notwendig

/-- Seite, auf die man ausweicht. -/
inductive Seite where
  | links
  | rechts
  deriving DecidableEq, Repr

/-- § 27 Abs 2 Satz 2: Auf welche Seite weicht man einem entgegenkommenden Fahrzeug aus? Nach links, wenn es zum Straßendienst gehört und auf einer Arbeitsfahrt die linke Fahrbahnseite benützt; sonst nach rechts (§ 10 Abs 1).
    * @key p27/abs2/satz2 -/
def ausweichseite (d : Dienst) (arbeitsfahrt benuetztLinkeSeite : Bool) : Seite := if d == .strassendienst && arbeitsfahrt && benuetztLinkeSeite then .links else .rechts

/-- § 27 Abs 4 Satz 1 und Abs 5: Muss der Lenker die gelbrote Warnleuchte einschalten, die am Fahrzeug angebracht ist?
    * @key p27/abs4/satz1 -/
def warnleuchteEinschalten (d : Dienst) (arbeitsfahrt warnleuchteAngebracht : Bool) : Bool := d != .keiner && arbeitsfahrt && warnleuchteAngebracht

/-- § 27 Abs 4 Satz 2: Braucht es für die Arbeitsstelle noch einen Gefahrenhinweis nach § 43 Abs 6? Nicht, solange die Warnleuchte eingeschaltet ist.
    * @key p27/abs4/satz2 -/
def weitererGefahrenhinweis (warnleuchteEingeschaltet : Bool) (verkehrswichtig leichtErkennbar : Wertung) : Wertung :=
  if warnleuchteEingeschaltet then nein else Verkehrsverordnung.gefahrenhinweisNoetig verkehrswichtig leichtErkennbar

/-- Befund: Kommt der Schneepflug auf der linken Seite entgegen, weicht man links aus. Platz machen muss man nach § 27 dem Straßendienst, nicht dem Müllauto. -/
theorem ausweichseite_beispiele :
    ausweichseite .strassendienst true true = .links ∧ ausweichseite .strassendienst true false = .rechts ∧ ausweichseite .strassendienst false true = .rechts ∧ ausweichseite .muellabfuhr true true = .rechts ∧
    platzMachen .strassendienst true ja = ja ∧ platzMachen .strassendienst true nein = nein ∧ platzMachen .muellabfuhr true ja = nein ∧ platzMachen .strassendienst false ja = nein ∧
    warnleuchteEinschalten .muellabfuhr true true = true ∧ warnleuchteEinschalten .kanalwartung true true = true ∧ warnleuchteEinschalten .strassendienst false true = false ∧ warnleuchteEinschalten .keiner true true = false ∧
    warnleuchteEinschalten .strassendienst true false = false ∧
    weitererGefahrenhinweis true ja nein = nein ∧ weitererGefahrenhinweis false ja nein = ja ∧ weitererGefahrenhinweis false ja ja = nein := by
  decide

/-! ## Straßenbahn (§ 28) -/

/-- Eine Verkehrsregel, die auch die Straßenbahn treffen könnte. -/
inductive Schienenregel where
  /-- Ausweichen und rechts fahren. -/
  | ausweichen
  /-- Geschwindigkeit an die Sicht anpassen (§ 20 Abs 1). -/
  | fahrenAufSicht
  /-- Arm- und Lichtzeichen an Kreuzungen. -/
  | armUndLichtzeichen
  /-- Jede andere; `wegenGleisenUnmoeglich`: Die Bindung an die Gleise macht das Befolgen unmöglich. -/
  | andere (wegenGleisenUnmoeglich : Wertung)
  deriving DecidableEq, Repr

/-- § 28 Abs 1: Gilt die Regel auch für die Straßenbahn? Befreit ist sie nur, soweit das Befolgen wegen der Gleise nicht möglich ist. Tempo (VwGH 99/03/0172) und Ampeln (OGH 2 Ob 163/09y) gelten für sie. Für Eisenbahnen, die keine Straßenbahnen sind, gilt nur
    Eisenbahnrecht (VwGH 2004/03/0024).
    * @key p28/abs1 -/
def giltFuerStrassenbahn : Schienenregel → Wertung
  | .ausweichen => nein
  | .fahrenAufSicht | .armUndLichtzeichen => ja
  | .andere unmoeglich => nicht unmoeglich

/-- Was jemand auf oder an den Gleisen tut. -/
inductive Gleisverhalten where
  /-- Auf den Gleisen bleiben. `vorrangNach19`: Aus § 19 Abs 2 bis 6 ergibt sich etwas anderes. -/
  | bleiben (strassenbahnNaht raeumtSoRaschWieMoeglich : Wertung) (vorrangNach19 : Bool)
  /-- Als Lenker beim Halten auf den Gleisen das Fahrzeug verlassen; `betriebszeit`: Die Schienenfahrzeuge verkehren. -/
  | aussteigen (betriebszeit : Bool)
  /-- Die Gleise überqueren, während die Bahn vorbeifährt; `unmittelbarVorOderNach`: Es geschieht unmittelbar davor oder danach. -/
  | ueberqueren (unmittelbarVorOderNach : Wertung)
  /-- Bodenmarkierungen für das Einordnen vor Kreuzungen missachten, um der Bahn Platz zu machen. -/
  | einordnungMissachten
  /-- Eine Bodenschwelle oder ähnliche Einrichtung überfahren; `entlangDerGleise`: Sie ist dort angebracht. -/
  | schwelleUeberfahren (entlangDerGleise : Bool)
  deriving DecidableEq, Repr

/-- § 28 Abs 2: Verstößt das Verhalten gegen die Regeln an den Gleisen?
    * @key p28/abs2/satz1
    * @key p28/abs2/satz2
    * @key p28/abs2/satz3
    * @key p28/abs2/satz4 -/
def Gleisverhalten.verboten : Gleisverhalten → Wertung
  | .bleiben naht raeumt vorrang => und (ofBool (!vorrang)) (und naht (nicht raeumt))
  | .aussteigen betriebszeit => ofBool betriebszeit
  | .ueberqueren unmittelbar => unmittelbar
  | .einordnungMissachten => ja
  | .schwelleUeberfahren entlang => ofBool entlang

/-- Befund: Vor der Straßenbahn muss man die Gleise räumen und darf nicht knapp vor ihr hinüber. Hält ein Lenker auf den Gleisen, muss er im Fahrzeug bleiben, solange Straßenbahnen fahren; für Mitfahrende sagt § 28 das nicht. Rot gilt auch für die Straßenbahn. -/
theorem gleise_beispiele :
    (Gleisverhalten.bleiben ja nein false).verboten = ja ∧ (Gleisverhalten.bleiben ja ja false).verboten = nein ∧ (Gleisverhalten.bleiben nein nein false).verboten = nein ∧ (Gleisverhalten.bleiben ja nein true).verboten = nein ∧
    (Gleisverhalten.aussteigen true).verboten = ja ∧ (Gleisverhalten.aussteigen false).verboten = nein ∧ (Gleisverhalten.ueberqueren ja).verboten = ja ∧ (Gleisverhalten.ueberqueren nein).verboten = nein ∧
    Gleisverhalten.einordnungMissachten.verboten = ja ∧ (Gleisverhalten.schwelleUeberfahren true).verboten = ja ∧ (Gleisverhalten.schwelleUeberfahren false).verboten = nein ∧
    giltFuerStrassenbahn .armUndLichtzeichen = ja ∧ giltFuerStrassenbahn .fahrenAufSicht = ja ∧ giltFuerStrassenbahn .ausweichen = nein ∧ giltFuerStrassenbahn (.andere ja) = nein ∧ giltFuerStrassenbahn (.andere nein) = ja := by
  decide

/-! ## Geschlossene Züge (§ 29) -/

/-- Wer einen geschlossenen Zug (Schulklasse mit Aufsicht, Prozession, Leichenzug, Verband des Bundesheeres) unterbrechen will. -/
inductive Unterbrecher where
  /-- Lenker eines Einsatzfahrzeugs mit eingeschaltetem Signal (§ 2 Abs 1 Z 25). -/
  | einsatzfahrzeug
  | strassenaufsicht
  /-- Jeder andere Straßenbenützer. -/
  | andere
  deriving DecidableEq, Repr

/-- § 29 Abs 1: Darf diese Person den geschlossenen Zug unterbrechen oder behindern? Die Straßenaufsicht nur, wenn es für Sicherheit und Leichtigkeit des Verkehrs dringend erforderlich ist (`dringend`) und keine andere Maßnahme ausreicht.
    * @key p29/abs1 -/
def darfZugUnterbrechen (w : Unterbrecher) (dringend andereMassnahmeReicht : Wertung) : Wertung :=
  match w with
  | .einsatzfahrzeug => ja
  | .strassenaufsicht => und dringend (nicht andereMassnahmeReicht)
  | .andere => nein

/-- § 29 Abs 2: Ist das Bundesheer (geschlossener Verband oder Soldat am Steuer eines Heeresfahrzeugs) von der StVO befreit? Nur im Einsatz nach dem Wehrgesetz oder bei dessen Vorbereitung, soweit es der Zweck erfordert und anders für Sicherheit gesorgt ist.
    * @key p29/abs2 -/
def heerBefreit (einsatzOderVorbereitung : Bool) (zweckErfordert fuerSicherheitGesorgt : Wertung) : Wertung := und (ofBool einsatzOderVorbereitung) (und zweckErfordert fuerSicherheitGesorgt)

/-- Wer statt der Polizei den Verkehr regeln will. -/
inductive Regler where
  /-- Soldat oder Angehöriger der Heeresverwaltung im Rahmen seiner Befehle. -/
  | bundesheer
  | feuerwehr
  | andere
  deriving DecidableEq, Repr

/-- Der Anlass, für den der Verkehr geregelt wird. -/
inductive Marschanlass where
  /-- Z 1: Einsatz- oder Einsatzübungsfahrt des Bundesheeres. -/
  | heeresfahrt
  /-- Z 2: Transport gefährlicher Güter für das Bundesheer. -/
  | gefahrgut
  /-- Z 3: Transport mit Übermaß oder Übergewicht für das Bundesheer. -/
  | sondertransport
  /-- Z 4: Ausländische Militärfahrzeuge bei gemeinsamen Einsätzen, Übungen oder Ausbildungen. -/
  | auslaendischesMilitaer
  /-- Z 5: Fußmarsch eines geschlossenen Verbandes. -/
  | fussmarsch
  /-- Z 6: Bewegung, bei der militärischer Eigenschutz wahrzunehmen ist. -/
  | eigenschutz
  /-- Abs 4: Kolonne der Feuerwehr auf einer Einsatz- oder Einsatzübungsfahrt. -/
  | feuerwehrkolonne
  | andererAnlass
  deriving DecidableEq, Repr

/-- § 29 Abs 3 und 4: Darf diese Person den Verkehr regeln? Nur, wenn die Polizei es nicht kann, sie besonders geschult und ausgerüstet ist und der Anlass passt.
    * @key p29/abs3/satz1
    * @key p29/abs3/z1
    * @key p29/abs3/z2
    * @key p29/abs3/z3
    * @key p29/abs3/z4
    * @key p29/abs3/z5
    * @key p29/abs3/z6
    * @key p29/abs3/s1/satz1
    * @key p29/abs4 -/
def darfVerkehrRegeln (r : Regler) (a : Marschanlass) (geschultUndAusgeruestet : Bool) (polizeiKannRegeln : Wertung) : Wertung :=
  let passt := match r, a with
    | .bundesheer, .feuerwehrkolonne | .bundesheer, .andererAnlass => false
    | .bundesheer, _ => true
    | .feuerwehr, .feuerwehrkolonne => true
    | .feuerwehr, _ | .andere, _ => false
  und (ofBool (passt && geschultUndAusgeruestet)) (nicht polizeiKannRegeln)

/-- § 29 Abs 3 Satz 3: Muss man der Anordnung folgen? Nur der eines Berechtigten und nur, wenn es ohne Gefahr für Personen und ohne Sachschaden möglich ist.
    * @key p29/abs3/s1/satz3 -/
def anordnungBefolgen (berechtigt ohneGefahrUndSchadenMoeglich : Wertung) : Wertung := und berechtigt ohneGefahrUndSchadenMoeglich

/-- § 29 Abs 3 Satz 2: Darf das Zeichen einer behördlichen Regelung, etwa einer Ampel, widersprechen? Nur das eines Berechtigten und nur, wenn der übrige Verkehr dadurch nicht gefährdet wird.
    * @key p29/abs3/s1/satz2 -/
def zeichenGegenBehoerde (berechtigt gefaehrdetUebrigenVerkehr : Wertung) : Wertung := und berechtigt (nicht gefaehrdetUebrigenVerkehr)

/-- Befund: Zwischen einer Schulklasse darf man nicht durchfahren, auch die Polizei darf sie nur im dringenden Fall unterbrechen. Geschulte Feuerwehrleute dürfen für ihre Kolonne den Verkehr regeln, wenn die Polizei nicht kann. -/
theorem geschlossener_zug_beispiele :
    darfZugUnterbrechen .andere ja nein = nein ∧ darfZugUnterbrechen .einsatzfahrzeug nein ja = ja ∧ darfZugUnterbrechen .strassenaufsicht ja nein = ja ∧ darfZugUnterbrechen .strassenaufsicht nein nein = nein ∧
    darfZugUnterbrechen .strassenaufsicht ja ja = nein ∧
    heerBefreit true ja ja = ja ∧ heerBefreit false ja ja = nein ∧ heerBefreit true nein ja = nein ∧ heerBefreit true ja nein = nein ∧
    darfVerkehrRegeln .feuerwehr .feuerwehrkolonne true nein = ja ∧ darfVerkehrRegeln .feuerwehr .feuerwehrkolonne true ja = nein ∧ darfVerkehrRegeln .feuerwehr .feuerwehrkolonne false nein = nein ∧
    darfVerkehrRegeln .feuerwehr .heeresfahrt true nein = nein ∧ darfVerkehrRegeln .bundesheer .heeresfahrt true nein = ja ∧ darfVerkehrRegeln .bundesheer .fussmarsch true nein = ja ∧
    darfVerkehrRegeln .bundesheer .andererAnlass true nein = nein ∧ darfVerkehrRegeln .bundesheer .feuerwehrkolonne true nein = nein ∧ darfVerkehrRegeln .andere .feuerwehrkolonne true nein = nein ∧
    anordnungBefolgen ja ja = ja ∧ anordnungBefolgen ja nein = nein ∧ anordnungBefolgen nein ja = nein ∧
    zeichenGegenBehoerde ja nein = ja ∧ zeichenGegenBehoerde ja ja = nein ∧ zeichenGegenBehoerde nein nein = nein := by
  decide

/-! ## Kinder (§ 29a) -/

/-- § 29a Abs 1: Muss der Lenker den Kindern das Überqueren ermöglichen und wenn nötig anhalten? Wenn sie überqueren oder überqueren wollen und er das erkennen kann (VwGH 2002/02/0309). Ein Schutzweg ist nicht nötig, ebenso wenig eine Aufsicht.
    * @key p29a/abs1/satz1 -/
def kindernUeberquerenErmoeglichen (querenOderWollenQueren erkennbar : Wertung) : Wertung := und querenOderWollenQueren erkennbar

/-- § 29a Abs 2: Verhält sich, wer auf der Fahrbahn stehen bleibt und Kinder beim Überqueren beaufsichtigt, richtig? Solange Kinder auf der Fahrbahn sind und das Überqueren nicht unnötig dauert.
    * @key p29a/abs2/satz1
    * @key p29a/abs2/satz2 -/
def aufsichtDarfStehen (beaufsichtigtKinder kinderAufFahrbahn : Bool) (unnoetigVerzoegert : Wertung) : Wertung := und (ofBool (beaufsichtigtKinder && kinderAufFahrbahn)) (nicht unnoetigVerzoegert)

/-- § 29a Abs 3: Bekommt der Schüler einen Ausweis als Schülerlotse? Wenn die Schulleitung ihn der Behörde genannt hat und er geeignet ist.
    * @key p29a/abs3/satz1
    * @key p29a/abs3/satz2 -/
def schuelerlotseAusweis (vonSchulleitungGenannt : Bool) (geeignet : Wertung) : Wertung := und (ofBool vonSchulleitungGenannt) geeignet

/-- Befund: Steht ein Kind erkennbar am Gehsteigrand und will hinüber, muss man es queren lassen. War das nicht zu erkennen, verlangt § 29a nichts. -/
theorem kinder_queren_beispiele :
    kindernUeberquerenErmoeglichen ja ja = ja ∧ kindernUeberquerenErmoeglichen ja nein = nein ∧ kindernUeberquerenErmoeglichen nein ja = nein ∧
    aufsichtDarfStehen true true nein = ja ∧ aufsichtDarfStehen true false nein = nein ∧ aufsichtDarfStehen false true nein = nein ∧ aufsichtDarfStehen true true ja = nein ∧
    schuelerlotseAusweis true ja = ja ∧ schuelerlotseAusweis false ja = nein ∧ schuelerlotseAusweis true nein = nein := by
  decide

/-! ## Wirtschaftsfuhren (§ 30) -/

/-- Wohin ein land- oder forstwirtschaftlicher Betrieb mit seinem Fahrzeug fährt. -/
inductive Hoffahrt where
  /-- Güter im Betrieb innerhalb seines örtlichen Bereichs, etwa vom Feld zum Hof (Abs 1). -/
  | imBetrieb
  /-- Eigene Erzeugnisse mit eigenem Fahrzeug zur nächsten Bahn- oder Schiffsstation oder Sammelstelle (Abs 6); `behoerdeVerbietet`: Die Behörde hat es verboten. -/
  | zurSammelstelle (behoerdeVerbietet : Bool)
  /-- Jede andere Fahrt, etwa zum Markt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und 6: Gelten die Sonderregeln für Wirtschaftsfuhren?
    * @key p30/abs1
    * @key p30/abs6 -/
def Hoffahrt.sonderregeln : Hoffahrt → Bool
  | .imBetrieb => true
  | .zurSammelstelle verboten => !verboten
  | .andere => false

/-- Womit gefahren wird. -/
inductive Gespann where
  /-- Zugmaschine; `hoechstKmh`: was sie auf gerader, waagrechter Fahrbahn höchstens fahren kann. -/
  | zugmaschine (hoechstKmh : Nat)
  /-- Von Tieren gezogenes Fuhrwerk. -/
  | bespannt
  deriving DecidableEq, Repr

/-- § 30 Abs 2 und 3 Satz 1: Darf die Person die Wirtschaftsfuhre lenken? Zugmaschine bis 10 km/h ab 16 Jahren, bespanntes Fahrzeug ab 12; dazu muss sie körperlich und geistig geeignet sein. `nein`, wenn die Behörde
    die Fahrt zur Sammelstelle verboten hat (Abs 6). `offen`, wenn § 30 den Fall nicht regelt (schnellere Zugmaschine, andere Fahrt).
    * @key p30/abs2
    * @key p30/abs3/satz1 -/
def darfWirtschaftsfuhreLenken (f : Hoffahrt) (g : Gespann) (alter : Nat) (geeignet : Wertung) : Wertung :=
  match f, g with
  | .zurSammelstelle true, _ => nein
  | .andere, _ => offen
  | _, .zugmaschine kmh => if kmh ≤ 10 then und (ofBool (16 ≤ alter)) geeignet else offen
  | _, .bespannt => und (ofBool (12 ≤ alter)) geeignet

/-- § 30 Abs 3 Satz 2: Steht das Alter des Lenkers der Fahrt mit dem Fuhrwerk auf dieser Straße nicht entgegen? Vor dem 16. Geburtstag nur, wenn sie keine Vorrangstraße ist, keine besonders gefährlichen Stellen hat und lediglich örtlichen Verkehrsbedürfnissen dient.
    Andere Verbote auf der Straße, etwa ein Fahrverbot, sind nicht geprüft.
    * @key p30/abs3/satz2 -/
def alterStehtNichtEntgegen (alter : Nat) (vorrangstrasse : Bool) (besondersGefaehrlich nurOertlicherVerkehr : Wertung) : Wertung :=
  if 16 ≤ alter then ja else und (ofBool (!vorrangstrasse)) (und (nicht besondersGefaehrlich) nurOertlicherVerkehr)

/-- § 30 Abs 5: Darf die Wirtschaftsfuhre einen Weg benützen, der nur für Fußgänger bestimmt ist? Nur außerhalb des Ortsgebiets, wenn es sonst keine Straße für Fahrzeuge gibt oder nur einen unverhältnismäßig großen Umweg.
    * @key p30/abs5 -/
def fussgaengerwegBefahren (f : Hoffahrt) (ortsgebiet : Bool) (keineAndereStrasse unverhaeltnismaessigerUmweg : Wertung) : Wertung :=
  und (ofBool (f.sonderregeln && !ortsgebiet)) (oder keineAndereStrasse unverhaeltnismaessigerUmweg)

/-- Befund (Grenzen beidseitig): Das bespannte Fuhrwerk am Hof darf man mit 12 lenken, mit 11 nicht. Die Zugmaschine bis 10 km/h darf man mit 16 lenken, mit 15 nicht; fährt sie schneller, gilt § 30 nicht. Auf eine Vorrangstraße darf der Zwölfjährige nicht. -/
theorem wirtschaftsfuhre_alter :
    darfWirtschaftsfuhreLenken .imBetrieb .bespannt 12 ja = ja ∧ darfWirtschaftsfuhreLenken .imBetrieb .bespannt 11 ja = nein ∧ darfWirtschaftsfuhreLenken .imBetrieb .bespannt 12 nein = nein ∧
    darfWirtschaftsfuhreLenken .imBetrieb (.zugmaschine 10) 16 ja = ja ∧ darfWirtschaftsfuhreLenken .imBetrieb (.zugmaschine 10) 15 ja = nein ∧ darfWirtschaftsfuhreLenken .imBetrieb (.zugmaschine 10) 16 nein = nein ∧
    darfWirtschaftsfuhreLenken .imBetrieb (.zugmaschine 11) 16 ja = offen ∧ darfWirtschaftsfuhreLenken (.zurSammelstelle false) .bespannt 12 ja = ja ∧ darfWirtschaftsfuhreLenken (.zurSammelstelle true) .bespannt 12 ja = nein ∧
    darfWirtschaftsfuhreLenken .andere .bespannt 12 ja = offen ∧
    alterStehtNichtEntgegen 15 false nein ja = ja ∧ alterStehtNichtEntgegen 15 true nein ja = nein ∧ alterStehtNichtEntgegen 15 false ja ja = nein ∧ alterStehtNichtEntgegen 15 false nein nein = nein ∧
    alterStehtNichtEntgegen 16 true ja nein = ja ∧
    fussgaengerwegBefahren .imBetrieb false ja nein = ja ∧ fussgaengerwegBefahren .imBetrieb false nein ja = ja ∧ fussgaengerwegBefahren .imBetrieb true ja ja = nein ∧ fussgaengerwegBefahren .imBetrieb false nein nein = nein ∧
    fussgaengerwegBefahren .andere false ja ja = nein := by
  decide

end AustrianLawLean.StVO.BesondereBenuetzer
