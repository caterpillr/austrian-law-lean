import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Verkehrsverordnungen und wann eine Verkehrstafel gilt (§§ 43, 44, 44a, 44b, 44c StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 43 (`NOR40261451`) in Kraft ab
1. Juli 2024, § 44 (`NOR40276973`) in Kraft ab 24. April 2026, § 44a (`NOR12155416`) in Kraft ab 1. Oktober 1994, § 44b (`NOR40261452`) in Kraft ab 1. Juli 2024, § 44c
(`NOR40067384`) in Kraft ab 17. August 2005.

* **Hinter einer Verbotstafel** muss eine Verordnung der Behörde stehen. Sie gilt ab dem Anbringen der Tafel oder Bodenmarkierung. Ausnahme: Tafeln, die Polizei, Feuerwehr, Bundesheer, Straßenerhalter oder Gebrechendienst in dringenden Fällen aufstellen, und solche des
  Straßenerhalters bei Arbeiten bis 24 Stunden gelten ohne Verordnung.
* **Was sich nicht auf eine Tafel schreiben lässt,** wird anders bekannt gemacht, bei der Gemeinde etwa durch Anschlag auf der Amtstafel. Dann gilt es ab dem zweiten Tag danach.
* **Tempo 30 vor Schulen und Krankenhäusern:** Die Behörde kann im Ort das Tempo in Bereichen mit besonderem Schutzbedürfnis senken, wenn das die Sicherheit erhöhen kann.
* **Behindertenparkplatz und Ladezone** muss die Behörde einrichten, wenn die Voraussetzungen erfüllt sind.
* **Hupverbot:** Auch dort darf man hupen, wenn man nur so eine Gefahr für Menschen abwenden kann.
* **In dringenden Fällen** dürfen Polizei, Feuerwehr, Bundesheer, Straßenerhalter und Gebrechendienste den Verkehr selbst regeln und Tafeln aufstellen. Fällt der Grund weg, müssen sie das sofort aufheben.
* **Lkw ohne Abbiegeassistent:** Die Behörde kann Lkw über 7,5 Tonnen das Rechtsabbiegen verbieten. Ein volljähriger Beifahrer, der hilft, kann das System ersetzen.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §43“, „§44“, „§44a“, „§44b“ und „§44c“ und nach § 43 Abs 1 und 2, § 44 Abs 1; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Zu § 44c fand sich keiner.

*Wann eine Tafel gilt*

* **VwGH Ra 2025/02/0177** (`ECLI:AT:VWGH:2026:RA2025020177.L03`), zu einer Verordnung nach § 43 Abs 1, nicht zu § 44b: »Die Geltung einer kundgemachten Verkehrsbeschränkung setzt voraus, dass diese durch eine entsprechende Verordnung gedeckt ist«. Eine Anzeige, die sich etwa bei Regen selbst einschaltet, ist nach Rechtssatz 1 (`ECLI:AT:VWGH:2026:RA2025020177.L01`) »eine weitere Art der Kundmachung«.
* **OGH RS0075296** (`ECLI:AT:OGH0002:1993:RS0075296`): Wer eine Tempotafel ohne Verordnung missachtet, haftet deswegen nicht gegenüber jemandem, der aus einer unübersichtlichen Einfahrt »in einem Zug einfährt«. Bei Vorrangzeichen und bei der Tafel für die Wartepflicht an Engstellen gelten andere Überlegungen: Dort ist nach dem Rechtssatz auch die unwirksame Tafel zu beachten.
* **OGH RS0075190** (`ECLI:AT:OGH0002:1970:RS0075190`): »Auf die Geltung aufgestellter Verkehrszeichen muss sich jedermann verlassen können«.
* **VwGH 2013/02/0276** (Dokumentnummer `JWR_2013020276_20141010X03`): Steht die Ortstafel 3,9 m neben dem verordneten Platz, schadet das allein nicht. Sie muss aber leicht und rechtzeitig zu erkennen sein. **Ra 2021/02/0080** (`ECLI:AT:VWGH:2022:RA2021020080.L01`): Eine teilweise abgefahrene Bodenmarkierung gilt, solange sie noch erkennbar ist.
* **VwGH Ra 2024/02/0022** (`ECLI:AT:VWGH:2025:RA2024020022.L01`): Ein Tempolimit endet erst bei der Tafel, die das Ende anzeigt, auch nach einem Kreisverkehr.
* **OGH 8 Ob 218/82** (Dokumentnummer `JJR_19821014_OGH0002_0080OB00218_8200000_003`): Ob die Behörde die Tafel später kontrolliert oder in eine Kartei einträgt, ist für die Wirksamkeit »ohne rechtliche Bedeutung«.

*Verordnungen im Einzelnen*

* **VwGH Ro 2019/02/0017** (`ECLI:AT:VWGH:2021:RO2019020017.J05`): Auf die meisten Verordnungen nach § 43 hat niemand ein Recht. Beim Behindertenparkplatz ist das nach diesem Rechtssatz anders gelagert.
* **OGH 2 Ob 278/06f** (Dokumentnummer `JJR_20070927_OGH0002_0020OB00278_06F0000_003`): Die Ladezone macht öffentlichen Straßengrund »einer primär privaten Wirtschaftstätigkeit zugänglich«; nötig ist das Interesse umliegender Betriebe.
* **VwGH 96/02/0017** (Dokumentnummer `JWR_1996020017_19970718X02`): Fehlt in einer vorbereitenden Verordnung die Zeit, können die Tafeln »keinerlei Rechtswirkungen entfalten«. Die Zeit darf auch nicht dem überlassen werden, der die Tafeln aufstellt (Dokumentnummer `JWR_1996020017_19970718X01`).

*Dringende Fälle*

* **OGH 8 Ob 202/76** (Dokumentnummer `JJR_19761124_OGH0002_0080OB00202_7600000_004`): § 44b gibt dem Straßenerhalter die Befugnis, »doch sollte ihn nicht eine dementsprechende Pflicht treffen«. **1 Ob 9/77** (Dokumentnummer `JJR_19770427_OGH0002_0010OB00009_7700000_002`): Solche Maßnahmen sind Hoheitsakte.
* **VwGH 2013/02/0244** (Dokumentnummer `JWR_2013020244_20140131X01`), zur Rechtslage im Mai 2012: Ein Verkehrsverbot der Polizei wirkte nur, wenn die Behörde unverzüglich verständigt wurde und das in einem Aktenvermerk festhielt.

## Befunde

* **Tafel ohne Verordnung** (`tafel_ohne_verordnung`, `tafel_im_dringenden_fall`): Sie bindet nicht, außer Polizei, Feuerwehr, Bundesheer, Straßenerhalter oder Gebrechendienst haben sie im dringenden Fall aufgestellt oder der Straßenerhalter bei Arbeiten bis 24 Stunden. Der
  Autofahrer sieht der Tafel nicht an, was dahintersteht, und sollte sie deshalb beachten. Bei Vorrangzeichen kann nach einem Unfall auch die unwirksame Tafel zählen.
* **Hupverbot mit enger Ausnahme** (`hupverbot_beispiele`): Außerhalb eines Hupverbots genügt es, dass die Verkehrssicherheit das Hupen erfordert. Im Hupverbot muss es das einzige Mittel sein, und es muss um Menschen gehen, nicht um ein Auto.
* **Straßenerhalter mit weniger Papier** (`dringende_massnahmen_beispiele`): Er muss die Behörde nicht verständigen, sondern nur selbst aufzeichnen, was er getan hat.
* **Lkw mit genau 7,5 Tonnen** (`rechtsabbiegeverbot_grenze`): Das Rechtsabbiegeverbot kann ihn nicht erfassen, und ein 17-jähriger Beifahrer ersetzt den Assistenten nicht.

## Auslegung

* **Lücken in der vorbereitenden Verordnung:** Fehlen die Zeiten, wirken die Tafeln nach dem VwGH nicht (96/02/0017). Fehlt ein anderer Inhalt, den § 44a oder § 44c verlangt, sagt das Gesetz die Folge nicht; dort ist das Ergebnis `offen`.
* **Beifahrer statt Assistenzsystem:** Das Gesetz sagt, die Hilfestellung „kann“ das System ersetzen. Das Modell liest daraus, dass das Verbot dann nicht gilt.
* **Verordnung der Landesregierung für das ganze Land:** § 44 Abs 2 gilt „sinngemäß“. Das Modell setzt an die Stelle des Bundesgebiets das Landesgebiet; darauf deutet auch Abs 2a.
* **Fehler nach dem Aufstellen:** Fehlt nur der Aktenvermerk über das Anbringen, sagt § 44 nicht, welche Folge das hat. Das Modell macht die Wirksamkeit davon nicht abhängig. Bei dringenden Maßnahmen der Polizei hat der VwGH das für das Jahr 2012 anders entschieden; dort ist das Ergebnis `offen`, wenn die Verständigung fehlt.
* **„hat zu erlassen“ und „kann“:** Die Funktionen sagen, ob die Voraussetzungen erfüllt sind. Ein Recht darauf haben Einzelne nach dem VwGH in den meisten Fällen nicht.

## Zeitlicher Bereich

* **Tempo in Schutzbereichen seit 1. Juli 2024:** Erst seither steht Abs 4a im Gesetz; `tempoSenkenImSchutzbereich` rechnet mit dem Tag.
* § 44b wurde am 1. Juli 2024 geändert, § 44 am 24. April 2026 nur im Namen des Ministeriums. Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p43/abs5: Bezeichnung von Straßen mit Buchstaben und Nummern.
* @nicht-modelliert p43/abs9: Pflicht der Behörde, bei der Abwägung an Rad- und Fußverkehr zu denken; kein eigenes Ergebnis.
* @nicht-modelliert p44/abs1/satz3: Einsicht der Parteien in den Aktenvermerk; Verfahrensrecht.
* @nicht-modelliert p44/abs1a/satz3: Ausdruck der Aufzeichnungen für die Parteien; Verfahrensrecht.
* @nicht-modelliert p44/abs2a/satz2: Aussehen der Hinweistafeln an der Landesgrenze.
* @nicht-modelliert p44/abs2a/satz3: Angaben auf den Hinweistafeln an der Landesgrenze.
* @nicht-modelliert p44/abs2b/satz3: Aussehen der Hinweistafeln der Bezirksverwaltungsbehörde.
* @nicht-modelliert p44/abs2b/satz4: Angabe der Fundstelle auf der Hinweistafel.
* @nicht-modelliert p44/abs3/satz3: Vermerk des Tages auf dem Anschlag.
* @nicht-modelliert p44a/abs3/satz2: Wer die Tafeln anbringt, bestimmt die Behörde.
* Welche Behörde zuständig ist (§§ 94 bis 94f; siehe `StVO.Zustaendigkeit`), und ob eine Verordnung verfassungsgemäß ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 44, 44a, 44b, 44c StVO | `tafel_ohne_verordnung`, `tafel_im_dringenden_fall`, `hupverbot_beispiele`, `rechtsabbiegeverbot_grenze`, `kundmachungsweg_beispiele`, `dringende_massnahmen_beispiele`

namespace AustrianLawLean.StVO.Verkehrsverordnung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Verbote, Ladezone, Behindertenparkplatz (§ 43 Abs 1, 1a) -/

/-- § 43 Abs 1 lit a und b: Muss die Behörde ein Verkehrsverbot, eine Beschränkung oder ein bestimmtes Verhalten anordnen? Wenn ein Elementarereignis (etwa Hochwasser, Lawine) eingetreten oder mit hoher
    Wahrscheinlichkeit zu erwarten ist und der Schutz der Straßenbenützer oder die Verkehrsabwicklung es erfordert (lit a), oder wenn und soweit es Verkehr, Straße oder ein angrenzendes Gebäude oder Gebiet
    erfordern (lit b).
    * @key p43/abs1/satz1
    * @key p43/abs1/lita
    * @key p43/abs1/litb
    * @key p43/abs1/litb/z1
    * @key p43/abs1/litb/z2 -/
def verkehrsverbotNoetig (elementarereignis schutzOderAbwicklungErfordert litBErfordert : Wertung) : Wertung :=
  oder (und elementarereignis schutzOderAbwicklungErfordert) litBErfordert

/-- § 43 Abs 7: Darf die Behörde ein **allgemeines Fahrverbot** erlassen? Nur, wenn der Verkehr in größeren bestehenden Ortsteilen dadurch nicht unmöglich wird; ist es wegen besonderer Umstände (Straßenbau)
    unvermeidbar, muss sie für Umleitung und flüssigen Verkehr sorgen.
    * @key p43/abs7/satz1
    * @key p43/abs7/satz2 -/
def allgemeinesFahrverbotZulaessig (machtOrtsteilUnerreichbar unvermeidbar umleitungGesorgt : Wertung) : Wertung :=
  oder (nicht machtOrtsteilUnerreichbar) (und unvermeidbar umleitungGesorgt)

/-- Wie eine Ladezone freigehalten wird. -/
inductive LadezonenVerbot where
  | parkverbot
  | halteverbot
  deriving DecidableEq, Repr

/-- § 43 Abs 1 lit c: Darf die Ladezone mit diesem Verbot eingerichtet werden? Nur bei erheblichem wirtschaftlichem Interesse umliegender Unternehmungen und für die unbedingt notwendige Zeit und Strecke; das strengere
    Halteverbot nur, wenn ein Parkverbot das Laden erfahrungsgemäß nicht gewährleistet.
    * @key p43/abs1/litc -/
def ladezoneZulaessig (v : LadezonenVerbot) (erheblichesInteresse unbedingtNotwendig parkverbotGenuegt : Wertung) : Wertung :=
  und (und erheblichesInteresse unbedingtNotwendig) (match v with | .parkverbot => ja | .halteverbot => nicht parkverbotGenuegt)

/-- Wo der Abstellplatz liegen soll. -/
inductive Platzort where
  /-- In unmittelbarer Nähe der eigenen Wohnung oder Arbeitsstätte. -/
  | wohnungOderArbeitsstaette
  /-- In unmittelbarer Nähe eines Gebäudes, das Menschen mit Behinderungen in der Regel häufig besuchen (Krankenhaus, Ambulatorium, Sozialversicherung). -/
  | haeufigBesuchtesGebaeude
  /-- In unmittelbarer Nähe einer Fußgängerzone. -/
  | fussgaengerzone
  | andererOrt
  deriving DecidableEq, Repr

/-- § 43 Abs 1 lit d: Muss die Behörde einen Abstellplatz für Menschen mit Behinderungen freihalten? Wenn sie wegen der Behinderung darauf angewiesen sind, ein selbst gelenktes Auto oder eines, in dem sie mitfahren, an einem
    der genannten Orte abzustellen. `nein` heißt nur, dass lit d ihn nicht verlangt.
    * @key p43/abs1/litd -/
def behindertenparkplatzNoetig (o : Platzort) (wegenBehinderungAngewiesen : Wertung) : Wertung := und (ofBool (o != .andererOrt)) wegenBehinderungAngewiesen

/-- § 43 Abs 1a Satz 1: Ist für die Bauarbeiten eine Rahmenverordnung zu erlassen, deren Umfang der Bauführer vor Ort bestimmt? Für vorhersehbare und planbare Arbeiten, deren Verkehrsregelung örtlich oder zeitlich nicht genau
    vorherbestimmbar ist; nicht für Arbeitsfahrten (§ 27 Abs 1).
    * @key p43/abs1a/satz1 -/
def baustellenverordnungNoetig (arbeitsfahrt vorhersehbarUndPlanbar genauVorherbestimmbar : Bool) (erforderlich : Wertung) : Wertung :=
  und (ofBool (!arbeitsfahrt && vorhersehbarUndPlanbar && !genauVorherbestimmbar)) erforderlich

/-- § 43 Abs 1a Satz 2: Bestimmt der Bauführer mit seinen Tafeln wirksam, wo und wann die Verkehrsregelung gilt? Nur, wenn die Behörde sie verordnet hat und er sich an die Verordnung und den Arbeitsablauf hält.
    * @key p43/abs1a/satz2 -/
def tafelnDesBaufuehrersWirksam (verordnungNachAbs1a : Bool) (nachMassgabeDerArbeiten : Wertung) : Wertung := und (ofBool verordnungNachAbs1a) nachMassgabeDerArbeiten

/-- Befund: Eine Ladezone mit Halteverbot gibt es nur, wenn ein Parkverbot nicht reicht. Der Behindertenparkplatz vor der eigenen Wohnung ist zu schaffen, wenn jemand darauf angewiesen ist. Tafeln einer Baufirma ohne Verordnung
    wirken nicht. -/
theorem verbote_und_zonen_beispiele :
    verkehrsverbotNoetig ja ja nein = ja ∧ verkehrsverbotNoetig ja nein nein = nein ∧ verkehrsverbotNoetig nein ja nein = nein ∧ verkehrsverbotNoetig nein nein ja = ja ∧
    allgemeinesFahrverbotZulaessig nein nein nein = ja ∧ allgemeinesFahrverbotZulaessig ja nein ja = nein ∧ allgemeinesFahrverbotZulaessig ja ja ja = ja ∧ allgemeinesFahrverbotZulaessig ja ja nein = nein ∧
    ladezoneZulaessig .parkverbot ja ja ja = ja ∧ ladezoneZulaessig .halteverbot ja ja ja = nein ∧ ladezoneZulaessig .halteverbot ja ja nein = ja ∧ ladezoneZulaessig .parkverbot nein ja nein = nein ∧
    ladezoneZulaessig .parkverbot ja nein nein = nein ∧
    behindertenparkplatzNoetig .wohnungOderArbeitsstaette ja = ja ∧ behindertenparkplatzNoetig .haeufigBesuchtesGebaeude ja = ja ∧ behindertenparkplatzNoetig .fussgaengerzone ja = ja ∧
    behindertenparkplatzNoetig .andererOrt ja = nein ∧ behindertenparkplatzNoetig .wohnungOderArbeitsstaette nein = nein ∧
    baustellenverordnungNoetig false true false ja = ja ∧ baustellenverordnungNoetig true true false ja = nein ∧ baustellenverordnungNoetig false false false ja = nein ∧
    baustellenverordnungNoetig false true true ja = nein ∧ baustellenverordnungNoetig false true false nein = nein ∧
    tafelnDesBaufuehrersWirksam true ja = ja ∧ tafelnDesBaufuehrersWirksam false ja = nein ∧ tafelnDesBaufuehrersWirksam true nein = nein := by
  decide

/-! ## Umweltschutz, Hupverbot, Parken für Bewohner (§ 43 Abs 2, 2a, 2b) -/

/-- § 43 Abs 2: Muss die Behörde gegen Lärm, Geruch, Schadstoffe oder andere Gefahren oder Belästigungen Fahrverbote, eine Routenbindung oder ein Hupverbot verordnen? Wenn und soweit es zum Schutz der Bevölkerung oder der Umwelt oder aus anderen
    wichtigen Gründen erforderlich ist. Dabei hat sie auf den Zweck und die Verkehrserfordernisse Bedacht zu nehmen; das ist eine Regel für die Abwägung und keine eigene Voraussetzung.
    * @key p43/abs2/satz1
    * @key p43/abs2/lita
    * @key p43/abs2/litb
    * @key p43/abs2/s1 -/
def umweltmassnahmeNoetig (schutzErfordert andereWichtigeGruendeErfordern : Wertung) : Wertung := oder schutzErfordert andereWichtigeGruendeErfordern

/-- Wovor das Hupen warnen soll. -/
inductive Hupgrund where
  /-- Gefahr für Menschen; `einzigesMittel`: Nur das Schallzeichen kann sie abwenden. -/
  | gefahrFuerPersonen (einzigesMittel : Wertung)
  /-- Gefahr nur für Sachen, etwa ein Blechschaden. -/
  | gefahrNurFuerSachen
  | keineGefahr
  deriving DecidableEq, Repr

/-- § 43 Abs 2 lit c: Darf man trotz eines Hupverbots hupen? Nur, wenn es das einzige Mittel ist, um Gefahren von **Personen** abzuwenden.
    * @key p43/abs2/litc -/
def hupenTrotzHupverbot : Hupgrund → Wertung
  | .gefahrFuerPersonen einziges => einziges
  | .gefahrNurFuerSachen | .keineGefahr => nein

/-- Befund: Im Hupverbot darf man für das Kind hupen, das auf die Straße läuft, wenn nichts anderes hilft, aber nicht, um einen Blechschaden zu verhindern. -/
theorem hupverbot_beispiele :
    hupenTrotzHupverbot (.gefahrFuerPersonen ja) = ja ∧ hupenTrotzHupverbot (.gefahrFuerPersonen nein) = nein ∧ hupenTrotzHupverbot (.gefahrFuerPersonen offen) = offen ∧
    hupenTrotzHupverbot .gefahrNurFuerSachen = nein ∧ hupenTrotzHupverbot .keineGefahr = nein ∧
    umweltmassnahmeNoetig ja nein = ja ∧ umweltmassnahmeNoetig nein ja = ja ∧ umweltmassnahmeNoetig nein nein = nein := by
  decide

/-- Für wen das Parken in Kurzparkzonen erleichtert wird. -/
inductive Parkgruppe where
  /-- Bewohner des Gebiets (Z 1): Die Behörde **kann** es bestimmen. -/
  | bewohner
  /-- Personenkreise, die dort ständig tätig sind (Z 2): Die Behörde **hat** es zu bestimmen, wenn es möglich und notwendig ist. -/
  | staendigTaetige
  deriving DecidableEq, Repr

/-- § 43 Abs 2a: Darf die Verordnung der Gruppe erlauben, Ausnahmen für dieses Fahrzeug zu beantragen? Für Bewohner, um Erschwernisse durch Verkehrsbeschränkungen auszugleichen; für dort Tätige nur in einem solchen Gebiet (nach Z 1, `gebietZumAusgleichFuerBewohner`) und wenn es möglich
    und notwendig ist. Nur für Kraftfahrzeuge bis 3 500 kg höchstes zulässiges Gesamtgewicht. Die Bewilligung selbst steht in `StVO.Ausnahmebewilligung`.
    * @key p43/abs2a/z1
    * @key p43/abs2a/z2 -/
def parkerleichterungZulaessig (g : Parkgruppe) (hoechstesGesamtgewichtKg : Nat) (gebietZumAusgleichFuerBewohner moeglichUndNotwendig : Wertung) : Wertung :=
  und (ofBool (hoechstesGesamtgewichtKg ≤ 3500)) (und gebietZumAusgleichFuerBewohner (match g with | .bewohner => ja | .staendigTaetige => moeglichUndNotwendig))

/-- § 43 Abs 2b: Darf die Polizei ein Fahrzeugdokument abnehmen oder den Wagen absperren (Zwangsmaßnahmen des § 5b)? Nur, um Übertretungen eines Fahrverbots nach Abs 2 lit a zu verhindern, und nur, solange es erforderlich ist; fällt der Grund
    weg, ist die Maßnahme aufzuheben.
    * @key p43/abs2b/satz1
    * @key p43/abs2b/satz2 -/
def zwangsmassnahmeZulaessig (verbotNachAbs2LitA : Bool) (erforderlich grundWeggefallen : Wertung) : Wertung :=
  und (ofBool verbotNachAbs2LitA) (und erforderlich (nicht grundWeggefallen))

/-- Befund (Grenze beidseitig): Das Parkpickerl gibt es für Autos bis 3 500 kg. -/
theorem parkerleichterung_beispiele :
    parkerleichterungZulaessig .bewohner 3500 ja nein = ja ∧ parkerleichterungZulaessig .bewohner 3501 ja ja = nein ∧ parkerleichterungZulaessig .bewohner 1500 nein ja = nein ∧
    parkerleichterungZulaessig .staendigTaetige 3500 ja ja = ja ∧ parkerleichterungZulaessig .staendigTaetige 3500 ja nein = nein ∧
    zwangsmassnahmeZulaessig true ja nein = ja ∧ zwangsmassnahmeZulaessig false ja nein = nein ∧ zwangsmassnahmeZulaessig true nein nein = nein ∧ zwangsmassnahmeZulaessig true ja ja = nein := by
  decide

/-! ## Autobahn, Autostraße, Tempo, Hinweise, Ausnahmen (§ 43 Abs 3, 4, 4a, 6, 8, 11) -/

/-- Eine Straße, die zur Autobahn oder Autostraße erklärt werden soll. -/
structure Schnellstrasse where
  /-- Das Bundesstraßengesetz 1971 bezeichnet sie als Bundesautobahn. -/
  bundesautobahnNachGesetz : Bool
  /-- Sie überschneidet sich nicht mit anderen Straßen. -/
  ohneUeberschneidungen : Bool
  /-- Es gibt besondere Anschlussstellen für die Zu- und Abfahrt. -/
  anschlussstellen : Bool
  /-- Sie eignet sich für den Schnellverkehr. -/
  fuerSchnellverkehrGeeignet : Wertung
  /-- Die ausgeschlossenen Straßenbenützer würden wesentlich beeinträchtigt. -/
  ausgeschlosseneWesentlichBeeintraechtigt : Wertung
  deriving DecidableEq, Repr

/-- § 43 Abs 3 lit a: Ist die Straße zur Autobahn zu erklären?
    * @key p43/abs3/lita -/
def autobahnErklaeren (s : Schnellstrasse) : Wertung :=
  oder (ofBool s.bundesautobahnNachGesetz) (und (ofBool (s.ohneUeberschneidungen && s.anschlussstellen)) s.fuerSchnellverkehrGeeignet)

/-- § 43 Abs 3 lit b: Ist die Straße zur Autostraße zu erklären? Nur, wenn sie keine Autobahn sein kann und die ausgeschlossenen Straßenbenützer nicht wesentlich beeinträchtigt werden.
    * @key p43/abs3/litb -/
def autostrasseErklaeren (s : Schnellstrasse) : Wertung :=
  und (nicht (autobahnErklaeren s)) (und s.fuerSchnellverkehrGeeignet (nicht s.ausgeschlosseneWesentlichBeeintraechtigt))

/-- § 43 Abs 3 lit c und d: Ist eine Vorrangstraße zu erklären oder eine Strecke festzulegen, auf der der Pannenstreifen zeitweise befahren werden darf (`pannenstreifen`)? Zur Erleichterung oder Beschleunigung des Verkehrs; der Pannenstreifen nur auf
    geeigneten Autobahnstrecken. Wann er freigegeben ist, steht in `StVO.Autobahn` (§ 44d).
    * @key p43/abs3/satz1
    * @key p43/abs3/litc
    * @key p43/abs3/litd -/
def vorrangOderPannenstreifen (pannenstreifen : Bool) (erleichtertVerkehr geeigneteAutobahnstrecke : Wertung) : Wertung :=
  und erleichtertVerkehr (if pannenstreifen then geeigneteAutobahnstrecke else ja)

/-- § 43 Abs 4: Darf die Behörde mehr Tempo erlauben als § 20 Abs 2? Wenn es dem Verkehr dient und Sicherheitsbedenken fehlen.
    * @key p43/abs4 -/
def tempoErhoehen (dientDemVerkehr sicherheitsbedenken : Wertung) : Wertung := und dientDemVerkehr (nicht sicherheitsbedenken)

/-- Seit diesem Tag gilt § 43 Abs 4a. -/
def abs4aNeu : Datum := ⟨2024, 7, 1⟩

/-- § 43 Abs 4a (seit 1. Juli 2024): Erlaubt Abs 4a, im Ort das Tempo zu senken? In Bereichen mit besonderem Schutzbedürfnis (Schulen, Kindergärten, Krankenhäuser, Freizeit- und Senioreneinrichtungen und Ähnliches), wenn die Senkung geeignet ist, die
    Verkehrssicherheit zu erhöhen. `nein` heißt nur, dass Abs 4a es nicht erlaubt; Abs 1 und § 20 Abs 2a bleiben.
    * @key p43/abs4a -/
def tempoSenkenImSchutzbereich (amTag : Datum) (ortsgebiet : Bool) (besonderesSchutzbeduerfnis geeignet : Wertung) : Wertung :=
  und (ofBool (abs4aNeu.le amTag && ortsgebiet)) (und besonderesSchutzbeduerfnis geeignet)

/-- § 43 Abs 6: Muss auf eine Gefahr oder einen anderen verkehrswichtigen Umstand hingewiesen werden? Ja, außer man kann ihn auch ohne Hinweis leicht erkennen. Sonderfälle des Gesetzes gehen vor.
    * @key p43/abs6 -/
def gefahrenhinweisNoetig (verkehrswichtig leichtErkennbar : Wertung) : Wertung := und verkehrswichtig (nicht leichtErkennbar)

/-- § 43 Abs 11: Muss die Behörde Zustelldienste und das rasche Ein- und Aussteigen von einem Halteverbot ausnehmen? Auf Antrag der gesetzlichen Interessenvertretung, wenn die Verkehrssicherheit nicht dagegen spricht.
    * @key p43/abs11 -/
def zustellausnahmeNoetig (antragInteressenvertretung : Bool) (sicherheitsbedenken : Wertung) : Wertung := und (ofBool antragInteressenvertretung) (nicht sicherheitsbedenken)

/-- Befund: Tempo 30 vor der Schule kann die Behörde seit 1. Juli 2024 auch auf Abs 4a stützen; im Freiland nicht. Für eine Autostraße dürfen die Ausgeschlossenen, etwa Radfahrende, nicht wesentlich leiden. -/
theorem strassen_und_tempo_beispiele :
    tempoSenkenImSchutzbereich ⟨2024, 7, 1⟩ true ja ja = ja ∧ tempoSenkenImSchutzbereich ⟨2024, 6, 30⟩ true ja ja = nein ∧ tempoSenkenImSchutzbereich ⟨2026, 12, 26⟩ false ja ja = nein ∧
    tempoSenkenImSchutzbereich ⟨2026, 12, 26⟩ true nein ja = nein ∧ tempoSenkenImSchutzbereich ⟨2026, 12, 26⟩ true ja nein = nein ∧
    autobahnErklaeren ⟨true, false, false, nein, nein⟩ = ja ∧ autobahnErklaeren ⟨false, true, true, ja, nein⟩ = ja ∧ autobahnErklaeren ⟨false, true, false, ja, nein⟩ = nein ∧
    autobahnErklaeren ⟨false, false, true, ja, nein⟩ = nein ∧ autobahnErklaeren ⟨false, true, true, nein, nein⟩ = nein ∧
    autostrasseErklaeren ⟨false, false, true, ja, nein⟩ = ja ∧ autostrasseErklaeren ⟨false, false, true, ja, ja⟩ = nein ∧ autostrasseErklaeren ⟨false, true, true, ja, nein⟩ = nein ∧
    autostrasseErklaeren ⟨false, false, false, nein, nein⟩ = nein ∧
    vorrangOderPannenstreifen false ja nein = ja ∧ vorrangOderPannenstreifen true ja nein = nein ∧ vorrangOderPannenstreifen true ja ja = ja ∧ vorrangOderPannenstreifen false nein ja = nein ∧
    tempoErhoehen ja nein = ja ∧ tempoErhoehen ja ja = nein ∧ tempoErhoehen nein nein = nein ∧
    gefahrenhinweisNoetig ja nein = ja ∧ gefahrenhinweisNoetig ja ja = nein ∧ gefahrenhinweisNoetig nein nein = nein ∧
    zustellausnahmeNoetig true nein = ja ∧ zustellausnahmeNoetig true ja = nein ∧ zustellausnahmeNoetig false nein = nein := by
  decide

/-- Ein Lkw, der in einem Gebiet mit Rechtsabbiegeverbot nach rechts abbiegen will. -/
structure Rechtsabbieger where
  hoechstesGesamtgewichtKg : Nat
  /-- Er hat ein Assistenzsystem gegen den toten Winkel. -/
  assistenzsystem : Bool
  /-- Alter des Beifahrers, der dem Lenker beim Abbiegen hilft; `none`: niemand hilft. -/
  helfenderBeifahrerAlter : Option Nat
  /-- Die Straße ist von der Verordnung ausgenommen (Satz 3). -/
  strasseAusgenommen : Bool
  deriving DecidableEq, Repr

/-- § 43 Abs 8: Trifft den Lkw ein verordnetes Rechtsabbiegeverbot? Nur über 7 500 kg und ohne Assistenzsystem; die Hilfe eines volljährigen Beifahrers kann das System ersetzen (Lesart: Das Verbot gilt dann nicht).
    * @key p43/abs8/satz2 -/
def rechtsabbiegeverbotTrifft (r : Rechtsabbieger) : Bool :=
  decide (7500 < r.hoechstesGesamtgewichtKg) && !r.assistenzsystem && !r.strasseAusgenommen && (match r.helfenderBeifahrerAlter with | some a => decide (a < 18) | none => true)

/-- § 43 Abs 8 Satz 1 und 3: Darf die Behörde das Rechtsabbiegeverbot verordnen? Wenn es nach dem Stand der Wissenschaft für mehr Sicherheit oder aus anderen wichtigen Gründen geeignet erscheint; Straßen, bei denen der Zweck dadurch nicht leidet, sind
    auszunehmen.
    * @key p43/abs8/satz1
    * @key p43/abs8/satz3 -/
def rechtsabbiegeverbotZulaessig (geeignet ausnahmenMoeglichOhneZweckZuGefaehrden ausgenommen : Wertung) : Wertung :=
  und geeignet (oder (nicht ausnahmenMoeglichOhneZweckZuGefaehrden) ausgenommen)

/-- Befund (Grenzen beidseitig): Das Rechtsabbiegeverbot erfasst Lkw über 7 500 kg. Hilft ein Beifahrer mit 18 Jahren, darf der Lkw abbiegen, mit 17 nicht. -/
theorem rechtsabbiegeverbot_grenze :
    rechtsabbiegeverbotTrifft ⟨7501, false, none, false⟩ = true ∧ rechtsabbiegeverbotTrifft ⟨7500, false, none, false⟩ = false ∧ rechtsabbiegeverbotTrifft ⟨18000, true, none, false⟩ = false ∧
    rechtsabbiegeverbotTrifft ⟨18000, false, some 18, false⟩ = false ∧ rechtsabbiegeverbotTrifft ⟨18000, false, some 17, false⟩ = true ∧ rechtsabbiegeverbotTrifft ⟨18000, false, none, true⟩ = false ∧
    rechtsabbiegeverbotZulaessig ja nein nein = ja ∧ rechtsabbiegeverbotZulaessig ja ja nein = nein ∧ rechtsabbiegeverbotZulaessig ja ja ja = ja ∧ rechtsabbiegeverbotZulaessig nein nein nein = nein := by
  decide

/-! ## Kundmachung (§ 44) -/

/-- Womit eine Verkehrsregelung angezeigt wird. -/
inductive Anzeige where
  | vorschriftszeichen
  /-- Hinweiszeichen, das § 44 Abs 1 nennt (Autobahn, Autostraße, Einbahnstraße, Ortstafel, Vorrangstraße, Straße oder Fahrstreifen für Omnibusse und die zugehörigen Endtafeln). -/
  | genanntesHinweiszeichen
  /-- Gefahrenzeichen oder anderes Hinweiszeichen. -/
  | anderesZeichen
  /-- Bodenmarkierung; `verbotOderGebot`: Sie bedeutet ein Verbot oder Gebot (Sperrlinie, Haltelinie, Richtungspfeil, Zickzacklinie, Schutzweg). -/
  | bodenmarkierung (verbotOderGebot : Bool)
  deriving DecidableEq, Repr

/-- § 44 Abs 1 Satz 4 und 5: Kann eine Verordnung nach § 43 mit diesem Zeichen kundgemacht werden?
    * @key p44/abs1/satz4
    * @key p44/abs1/satz5 -/
def Anzeige.geeignet : Anzeige → Bool
  | .vorschriftszeichen | .genanntesHinweiszeichen => true
  | .anderesZeichen => false
  | .bodenmarkierung verbotOderGebot => verbotOderGebot

/-- Worauf die Tafel oder Markierung beruht. -/
inductive Grundlage where
  /-- Eine Verordnung der Behörde deckt sie. -/
  | verordnung
  /-- Maßnahme nach § 44b ohne Verordnung, im dringenden Fall oder bei kurzen Arbeiten; ob sie wirkt (`dringendesVerbotWirkt`, `kurzarbeitenRegeln`). -/
  | nach44b (wirkt : Wertung)
  /-- Weder noch. -/
  | keine
  deriving DecidableEq, Repr

/-- Trägt die Grundlage die Tafel? § 44b Abs 1 und 5: Die Maßnahme wirkt, als hätte sie die Behörde getroffen. -/
def Grundlage.traegt : Grundlage → Wertung
  | .verordnung => ja
  | .nach44b wirkt => wirkt
  | .keine => nein

/-- § 44 Abs 1 Satz 1: Gilt die Verkehrsregelung, die Tafel oder Markierung anzeigt? Nur, wenn eine Verordnung (VwGH Ra 2025/02/0177) oder eine wirksame Maßnahme nach § 44b dahintersteht, das Zeichen dafür geeignet und schon angebracht ist und man es leicht und rechtzeitig erkennen kann
    (`erkennbar`, § 48; VwGH 2013/02/0276).
    * @key p44/abs1/satz1 -/
def regelungGilt (g : Grundlage) (z : Anzeige) (angebracht : Bool) (erkennbar : Wertung) : Wertung := und g.traegt (und (ofBool (z.geeignet && angebracht)) erkennbar)

/-- Befund: Eine Tempotafel, hinter der weder eine Verordnung noch eine Maßnahme nach § 44b steht, bindet nicht. Mit Verordnung gilt sie ab dem Aufstellen, wenn man sie erkennen kann. Eine Leitlinie oder ein Gefahrenzeichen kann kein Verbot kundmachen. -/
theorem tafel_ohne_verordnung :
    regelungGilt .keine .vorschriftszeichen true ja = nein ∧ regelungGilt .verordnung .vorschriftszeichen true ja = ja ∧ regelungGilt .verordnung .vorschriftszeichen false ja = nein ∧
    regelungGilt .verordnung .vorschriftszeichen true nein = nein ∧ regelungGilt .verordnung .vorschriftszeichen true offen = offen ∧ regelungGilt .verordnung .genanntesHinweiszeichen true ja = ja ∧
    regelungGilt .verordnung .anderesZeichen true ja = nein ∧ regelungGilt .verordnung (.bodenmarkierung true) true ja = ja ∧ regelungGilt .verordnung (.bodenmarkierung false) true ja = nein := by
  decide

/-- Wer die Verordnung erlässt. -/
inductive Verordnungsgeber where
  | minister
  | landesregierung
  | bezirksverwaltungsbehoerde
  /-- Jede andere Behörde, etwa die Gemeinde. -/
  | andere
  deriving DecidableEq, Repr

/-- Für welches Gebiet die Verordnung gilt. -/
inductive Gebiet where
  | einzelneStrassen
  /-- Ein ganzes Ortsgebiet oder Straßen mit bestimmten Merkmalen darin. -/
  | ganzesOrtsgebiet
  /-- Das ganze Gebiet, für das der Verordnungsgeber zuständig ist: Bundesgebiet beim Minister, Landesgebiet bei der Landesregierung. -/
  | ganzesBundesOderLandesgebiet
  deriving DecidableEq, Repr

/-- Wie die Verordnung kundzumachen ist. -/
inductive Kundmachungsweg where
  /-- Durch Straßenverkehrszeichen oder Bodenmarkierungen. -/
  | strassenverkehrszeichen
  /-- Mit den Vorschriftszeichen an der Ortstafel, dazu ortsüblich verlautbart. -/
  | anDerOrtstafel
  /-- Nach den allgemeinen Vorschriften (Gesetzblatt, Amtsblatt). -/
  | gesetzlicheVorschriften
  /-- Ebenso, dazu Hinweistafeln an der Landesgrenze. -/
  | gesetzlichUndTafelnAnDerLandesgrenze
  /-- Ebenso, dazu Hinweistafeln am Beginn der Strecke. -/
  | gesetzlichUndTafelnAmStreckenbeginn
  /-- Anschlag auf der Amtstafel, dazu ortsüblich verlautbart. -/
  | amtstafel
  deriving DecidableEq, Repr

/-- § 44 Abs 1 bis 4: Wie ist die Verordnung kundzumachen? Lässt sie sich durch Verkehrszeichen ausdrücken (`ausdrueckbar`), mit diesen; für ein ganzes Ortsgebiet an der Ortstafel (Abs 4, setzt ein Vorschriftszeichen voraus). Sonst, und immer beim ganzen
    Bundes- oder Landesgebiet, nach den allgemeinen Vorschriften; andere Behörden durch Anschlag auf der Amtstafel. `ganzesBundesOderLandesgebiet` kommt nur bei Minister und Landesregierung vor.
    * @key p44/abs2/satz1
    * @key p44/abs2/satz2
    * @key p44/abs2a/satz1
    * @key p44/abs2b/satz1
    * @key p44/abs2b/satz2
    * @key p44/abs3/satz1
    * @key p44/abs3/satz5
    * @key p44/abs4/satz1
    * @key p44/abs4/satz3 -/
def kundmachungsweg (v : Verordnungsgeber) (g : Gebiet) (ausdrueckbar : Bool) : Kundmachungsweg :=
  match v, g, ausdrueckbar with
  | .landesregierung, .ganzesBundesOderLandesgebiet, _ => .gesetzlichUndTafelnAnDerLandesgrenze
  | .minister, .ganzesBundesOderLandesgebiet, _ => .gesetzlicheVorschriften
  | _, .ganzesOrtsgebiet, true => .anDerOrtstafel
  | _, _, true => .strassenverkehrszeichen
  | .minister, _, false | .landesregierung, _, false => .gesetzlicheVorschriften
  | .bezirksverwaltungsbehoerde, _, false => .gesetzlichUndTafelnAmStreckenbeginn
  | .andere, _, false => .amtstafel

/-- § 44 Abs 5: Ist die Verordnung über Presse, Rundfunk oder Fernsehen kundzumachen? Nur solche des Ministers, einer Landesregierung oder einer Bezirksverwaltungsbehörde, und nur, wenn es anders nicht rechtzeitig und wirksam geht.
    * @key p44/abs5 -/
def kundmachungInMedien (v : Verordnungsgeber) (andersRechtzeitigUndWirksam : Wertung) : Wertung := und (ofBool (v != .andere)) (nicht andersRechtzeitigUndWirksam)

/-- § 44 Abs 3 Satz 2: Ab wann gilt eine Verordnung, die auf der Amtstafel angeschlagen wurde? Ab dem zweiten Tag nach dem Anschlag, außer sie nennt einen späteren Tag.
    * @key p44/abs3/satz2 -/
def inKraftNachAnschlag (anschlag : Datum) (genannterTag : Option Datum) : Datum :=
  let zweiterTag := anschlag.plusTage 2
  match genannterTag with
  | some t => if zweiterTag.lt t then t else zweiterTag
  | none => zweiterTag

/-- § 44 Abs 3 Satz 4: Hing der Anschlag lange genug? Sechs Wochen. Dass ein zu frühes Abnehmen die Verordnung unwirksam macht, sagt § 44 nicht.
    * @key p44/abs3/satz4 -/
def anschlagLangGenug (anschlag abgenommen : Datum) : Bool := (anschlag.plusTage 42).le abgenommen

/-- Befund: Die Gemeinde schlägt an der Amtstafel an, was sich nicht auf eine Verkehrstafel schreiben lässt; es gilt ab dem zweiten Tag danach. Ein Tempolimit für den ganzen Ort steht an der Ortstafel. Ein Tempolimit für ein ganzes Bundesland muss auch
    an der Landesgrenze angezeigt werden. -/
theorem kundmachungsweg_beispiele :
    kundmachungsweg .andere .einzelneStrassen true = .strassenverkehrszeichen ∧ kundmachungsweg .andere .einzelneStrassen false = .amtstafel ∧ kundmachungsweg .andere .ganzesOrtsgebiet true = .anDerOrtstafel ∧
    kundmachungsweg .andere .ganzesOrtsgebiet false = .amtstafel ∧ kundmachungsweg .bezirksverwaltungsbehoerde .einzelneStrassen false = .gesetzlichUndTafelnAmStreckenbeginn ∧
    kundmachungsweg .bezirksverwaltungsbehoerde .ganzesOrtsgebiet true = .anDerOrtstafel ∧
    kundmachungsweg .landesregierung .ganzesBundesOderLandesgebiet true = .gesetzlichUndTafelnAnDerLandesgrenze ∧ kundmachungsweg .landesregierung .einzelneStrassen false = .gesetzlicheVorschriften ∧
    kundmachungsweg .minister .ganzesBundesOderLandesgebiet true = .gesetzlicheVorschriften ∧ kundmachungsweg .minister .einzelneStrassen true = .strassenverkehrszeichen ∧
    kundmachungsweg .minister .einzelneStrassen false = .gesetzlicheVorschriften ∧
    kundmachungInMedien .minister nein = ja ∧ kundmachungInMedien .minister ja = nein ∧ kundmachungInMedien .andere nein = nein ∧ kundmachungInMedien .bezirksverwaltungsbehoerde nein = ja := by
  decide

/-- Befund (Grenzen beidseitig): Anschlag am 30. Dezember 2026: Die Verordnung gilt ab 1. Jänner 2027. Der Anschlag muss sechs Wochen hängen, also bis 10. Februar 2027. -/
theorem amtstafel_fristen :
    inKraftNachAnschlag ⟨2026, 12, 30⟩ none = ⟨2027, 1, 1⟩ ∧ inKraftNachAnschlag ⟨2026, 12, 30⟩ (some ⟨2027, 2, 1⟩) = ⟨2027, 2, 1⟩ ∧
    inKraftNachAnschlag ⟨2026, 12, 30⟩ (some ⟨2026, 12, 31⟩) = ⟨2027, 1, 1⟩ ∧
    anschlagLangGenug ⟨2026, 12, 30⟩ ⟨2027, 2, 10⟩ = true ∧ anschlagLangGenug ⟨2026, 12, 30⟩ ⟨2027, 2, 9⟩ = false := by
  decide +kernel

/-! ## Wer was festhält (§ 43 Abs 1a, § 44 Abs 1, 1a, 4, § 44a Abs 3, § 44b Abs 3 und 3a) -/

/-- Wer die Tafel oder Markierung wie anbringt. -/
inductive Anbringung where
  /-- Gewöhnliche Verordnung (§ 44 Abs 1), auch an der Ortstafel (Abs 4) und bei vorbereitenden Maßnahmen (§ 44a). -/
  | gewoehnlich
  /-- Anlage, die sich nach Regen, Schnee oder Verkehrsdichte selbst schaltet (§ 44 Abs 1a). -/
  | beeinflussungssystem
  /-- Bauführer nach § 43 Abs 1a. -/
  | baufuehrer
  /-- Dringende Maßnahme von Polizei, Feuerwehr, Bundesheer oder Gebrechendienst (§ 44b Abs 1). -/
  | dringendAnderesOrgan
  /-- Dringende Maßnahme des Straßenerhalters (§ 44b Abs 1 und 3a). -/
  | dringendStrassenerhalter
  deriving DecidableEq, Repr

/-- Wie Zeit und Ort festzuhalten sind. -/
inductive Aufzeichnung where
  /-- Aktenvermerk der Behörde. -/
  | aktenvermerkBehoerde
  /-- Das System zeichnet Inhalt, Zeitpunkt und Dauer selbst auf. -/
  | automatisch
  /-- Aktenvermerk des Bauführers. -/
  | aktenvermerkBaufuehrer
  /-- Verständigung der Behörde, die sie in einem Aktenvermerk festhält. -/
  | verstaendigungUndAktenvermerk
  /-- Eigene Dokumentation, in die die Behörde einsehen kann. -/
  | eigeneDokumentation
  deriving DecidableEq, Repr

/-- § 43 Abs 1a Satz 3, § 44 Abs 1 Satz 2, Abs 1a, Abs 4 Satz 2, § 44a Abs 3 Satz 3, § 44b Abs 3 und 3a: Wer hält das Anbringen wie fest?
    * @key p43/abs1a/satz3
    * @key p44/abs1/satz2
    * @key p44/abs1a/satz1
    * @key p44/abs1a/satz2
    * @key p44/abs4/satz2
    * @key p44a/abs3/satz3
    * @key p44b/abs3/satz1
    * @key p44b/abs3/satz2
    * @key p44b/abs3a/satz1
    * @key p44b/abs3a/satz2
    * @key p44b/abs3a/satz3
    * @key p44b/abs3a/satz4 -/
def Anbringung.aufzeichnung : Anbringung → Aufzeichnung
  | .gewoehnlich => .aktenvermerkBehoerde
  | .beeinflussungssystem => .automatisch
  | .baufuehrer => .aktenvermerkBaufuehrer
  | .dringendAnderesOrgan => .verstaendigungUndAktenvermerk
  | .dringendStrassenerhalter => .eigeneDokumentation

/-! ## Vorbereitete und selbsttätige Regelungen (§§ 44a, 44c) -/

/-- § 44a Abs 1 und § 44c Abs 1: Welche Art von Verordnung passt? -/
inductive Vorausverordnung where
  /-- § 44a: Das Ereignis (etwa ein Konzert, der Urlauberverkehr) ist vorhersehbar. -/
  | vorbereitend
  /-- § 44c: Die besonderen Verhältnisse (etwa Glätte, Stau) sind zeitlich oder örtlich nicht vorhersehbar. -/
  | verkehrsbeeinflussung
  deriving DecidableEq, Repr

/-- § 44a Abs 1 und § 44c Abs 1: Vorhersehbare Ereignisse führen zur vorbereitenden Verordnung, nicht vorhersehbare Verhältnisse zur Verkehrsbeeinflussung. § 44a verlangt, dass besondere Maßnahmen
    **notwendig** sind; dann hat die Behörde sie zu verordnen. § 44c genügt, dass sie **zweckmäßig** sind; dann kann sie es. `none`: Diese Voraussetzung fehlt.
    * @key p44a/abs1
    * @key p44c/abs1 -/
def vorausverordnung (vorhersehbar notwendig zweckmaessig : Bool) : Option Vorausverordnung :=
  if vorhersehbar then (if notwendig then some .vorbereitend else none) else if zweckmaessig then some .verkehrsbeeinflussung else none

/-- Was in einer solchen Verordnung steht. -/
structure Verordnungsinhalt where
  strecke : Bool
  /-- Zeiten, in denen die Maßnahmen gelten sollen; nur bei § 44a verlangt. -/
  zeiten : Bool
  /-- Voraussetzungen, unter denen sie gelten sollen, oder die Verkehrs- und Fahrbahnverhältnisse. -/
  voraussetzungen : Bool
  massnahmen : Bool
  deriving DecidableEq, Repr

/-- § 44a Abs 2 und § 44c Abs 2: Enthält die Verordnung alles Nötige?
    * @key p44a/abs2/satz1
    * @key p44a/abs2/lita
    * @key p44a/abs2/litb
    * @key p44a/abs2/litc
    * @key p44a/abs2/litd
    * @key p44c/abs2/satz1
    * @key p44c/abs2/z1
    * @key p44c/abs2/z2
    * @key p44c/abs2/z3 -/
def Verordnungsinhalt.vollstaendig (i : Verordnungsinhalt) (v : Vorausverordnung) : Bool := i.strecke && i.voraussetzungen && i.massnahmen && (v == .verkehrsbeeinflussung || i.zeiten)

/-- § 44a Abs 3 Satz 1 und § 44c Abs 3: Gilt die vorbereitete Maßnahme jetzt? Die vorbereitende, sobald die Tafeln angebracht oder sichtbar sind; die Verkehrsbeeinflussung nur, während ein Verkehrsbeeinflussungssystem die Zeichen anzeigt (`durchSystem`). Fehlen in
    der vorbereitenden Verordnung die Zeiten, wirken die Tafeln nicht (VwGH 96/02/0017). Fehlt etwas anderes, bleibt es `offen`.
    * @key p44a/abs3/satz1
    * @key p44c/abs3/satz1
    * @key p44c/abs3/satz2 -/
def massnahmeGilt (v : Vorausverordnung) (i : Verordnungsinhalt) (zeichenSichtbar durchSystem : Bool) : Wertung :=
  if !(zeichenSichtbar && (v == .vorbereitend || durchSystem)) then nein
  else if i.vollstaendig v then ja
  else if v == .vorbereitend && !i.zeiten then nein
  else offen

/-- Befund: Fehlen in der Verordnung für das Konzert die Zeiten, wirken auch die aufgestellten Halteverbotstafeln nicht. Für die Anzeige bei Glätte braucht es keine Zeiten, aber ein System, das sie selbst schaltet. -/
theorem vorausverordnung_beispiele :
    vorausverordnung true true false = some .vorbereitend ∧ vorausverordnung true false true = none ∧ vorausverordnung false false true = some .verkehrsbeeinflussung ∧ vorausverordnung false true false = none ∧
    massnahmeGilt .vorbereitend ⟨true, true, true, true⟩ true false = ja ∧ massnahmeGilt .vorbereitend ⟨true, false, true, true⟩ true false = nein ∧
    massnahmeGilt .vorbereitend ⟨true, true, true, true⟩ false false = nein ∧ massnahmeGilt .vorbereitend ⟨false, true, true, true⟩ true false = offen ∧
    massnahmeGilt .vorbereitend ⟨true, true, false, true⟩ true false = offen ∧ massnahmeGilt .vorbereitend ⟨true, true, true, false⟩ true false = offen ∧
    massnahmeGilt .verkehrsbeeinflussung ⟨true, false, true, true⟩ true true = ja ∧ massnahmeGilt .verkehrsbeeinflussung ⟨true, false, true, true⟩ true false = nein ∧
    massnahmeGilt .verkehrsbeeinflussung ⟨true, false, false, true⟩ true true = offen := by
  decide

/-! ## Dringende Maßnahmen (§ 44b) -/

/-- Wer in dringenden Fällen den Verkehr regeln will. -/
inductive Einsatzstelle where
  /-- Straßenaufsicht, vor allem die Polizei. -/
  | strassenaufsicht
  | strassenerhalter
  | feuerwehr
  | bundesheer
  /-- Gebrechendienst eines öffentlichen Versorgungs- oder Entsorgungsunternehmens (Gas, Wasser). -/
  | gebrechendienst
  /-- Jeder andere, etwa ein Hausbesitzer oder ein Veranstalter. -/
  | privat
  deriving DecidableEq, Repr

/-- § 44b Abs 1: Darf diese Stelle den Verkehr sofort selbst regeln oder Tafeln aufstellen, mit derselben Wirkung wie die Behörde? Nur die genannten, wenn es unaufschiebbar ist und nach Erfordernis; Naturereignisse, Baugebrechen, Brände und Unfälle sind Beispiele. Eine Pflicht
    des Straßenerhalters folgt daraus nicht (OGH 8 Ob 202/76).
    * @key p44b/abs1/satz1
    * @key p44b/abs1/satz2
    * @key p44b/abs1/lita
    * @key p44b/abs1/litb
    * @key p44b/abs1/litc -/
def darfSofortRegeln (e : Einsatzstelle) (unaufschiebbar erforderlich : Wertung) : Wertung := und (ofBool (e != .privat)) (und unaufschiebbar erforderlich)

/-- § 44b Abs 5 Satz 1: Darf der Straßenerhalter bei kurzen Arbeiten (§ 90 Abs 2) selbst Tafeln aufstellen, auch wenn es nicht dringend ist? Nur, wenn sie voraussichtlich höchstens 24 Stunden dauern; der Arbeitsbereich ist nach dem Stand der Technik abzusichern
    (`abgesichert`).
    * @key p44b/abs5/satz1 -/
def kurzarbeitenRegeln (e : Einsatzstelle) (arbeitenNach90Abs2 : Bool) (voraussichtlichStunden : Nat) (abgesichert : Wertung) : Wertung :=
  und (ofBool (e == .strassenerhalter && arbeitenNach90Abs2 && voraussichtlichStunden ≤ 24)) abgesichert

/-- Warum eine dringende Maßnahme enden soll. -/
structure Endegrund where
  /-- Der Grund ist weggefallen. -/
  weggefallen : Wertung
  /-- Sie ist gesetzwidrig oder sachlich unrichtig. -/
  gesetzwidrigOderUnrichtig : Wertung
  /-- Bei kurzen Arbeiten des Straßenerhalters (Abs 5): seither vergangene Stunden; `none`, wenn Abs 5 nicht gilt. -/
  stundenKurzarbeiten : Option Nat
  deriving DecidableEq, Repr

/-- § 44b Abs 2 und Abs 5 Satz 2: Muss die Stelle ihre Maßnahme von sich aus aufheben? Sobald der Grund weggefallen ist, bei kurzen Arbeiten jedenfalls nach 24 Stunden.
    * @key p44b/abs2
    * @key p44b/abs5/satz2 -/
def selbstAufheben (g : Endegrund) : Wertung := oder g.weggefallen (ofBool (match g.stundenKurzarbeiten with | some h => decide (24 ≤ h) | none => false))

/-- § 44b Abs 4: Muss die Behörde die Aufhebung verlangen? Wenn der Grund weggefallen, die Maßnahme gesetzwidrig oder sachlich unrichtig ist, bei kurzen Arbeiten auch nach 24 Stunden.
    * @key p44b/abs4 -/
def behoerdeVerlangtAufhebung (g : Endegrund) : Wertung := oder (selbstAufheben g) g.gesetzwidrigOderUnrichtig

/-- § 44b Abs 1 und 3: Wirkt das Verbot, das eine Stelle dringend angeordnet hat? Wurde die Behörde nicht unverzüglich verständigt, obwohl es nötig war, bleibt das `offen`: Der VwGH verneinte die Wirkung für die Rechtslage 2012 (2013/02/0244). Der Straßenerhalter muss nicht
    verständigen (Abs 3a). -/
def dringendesVerbotWirkt (e : Einsatzstelle) (unaufschiebbar erforderlich : Wertung) (behoerdeVerstaendigt : Bool) : Wertung :=
  und (darfSofortRegeln e unaufschiebbar erforderlich) (if e == .strassenerhalter || behoerdeVerstaendigt then ja else offen)

/-- Befund (Grenzen beidseitig): Die Feuerwehr darf nach einem Unfall die Straße sperren, ein Veranstalter nicht. Der Straßenerhalter muss die Behörde nicht verständigen. Für Arbeiten bis 24 Stunden darf er selbst Tafeln aufstellen, für längere nicht. -/
theorem dringende_massnahmen_beispiele :
    darfSofortRegeln .feuerwehr ja ja = ja ∧ darfSofortRegeln .strassenaufsicht ja ja = ja ∧ darfSofortRegeln .bundesheer ja ja = ja ∧ darfSofortRegeln .gebrechendienst ja ja = ja ∧
    darfSofortRegeln .privat ja ja = nein ∧ darfSofortRegeln .feuerwehr nein ja = nein ∧ darfSofortRegeln .feuerwehr ja nein = nein ∧
    dringendesVerbotWirkt .strassenaufsicht ja ja true = ja ∧ dringendesVerbotWirkt .strassenaufsicht ja ja false = offen ∧ dringendesVerbotWirkt .strassenerhalter ja ja false = ja ∧
    dringendesVerbotWirkt .privat ja ja true = nein ∧
    kurzarbeitenRegeln .strassenerhalter true 24 ja = ja ∧ kurzarbeitenRegeln .strassenerhalter true 25 ja = nein ∧ kurzarbeitenRegeln .gebrechendienst true 5 ja = nein ∧
    kurzarbeitenRegeln .strassenerhalter false 5 ja = nein ∧ kurzarbeitenRegeln .strassenerhalter true 5 nein = nein ∧
    selbstAufheben ⟨ja, nein, none⟩ = ja ∧ selbstAufheben ⟨nein, ja, none⟩ = nein ∧ behoerdeVerlangtAufhebung ⟨nein, ja, none⟩ = ja ∧ behoerdeVerlangtAufhebung ⟨nein, nein, none⟩ = nein ∧
    selbstAufheben ⟨nein, nein, some 24⟩ = ja ∧ selbstAufheben ⟨nein, nein, some 23⟩ = nein ∧ behoerdeVerlangtAufhebung ⟨ja, nein, none⟩ = ja ∧
    Anbringung.aufzeichnung .dringendStrassenerhalter = .eigeneDokumentation ∧ Anbringung.aufzeichnung .dringendAnderesOrgan = .verstaendigungUndAktenvermerk ∧
    Anbringung.aufzeichnung .beeinflussungssystem = .automatisch ∧ Anbringung.aufzeichnung .baufuehrer = .aktenvermerkBaufuehrer ∧ Anbringung.aufzeichnung .gewoehnlich = .aktenvermerkBehoerde := by
  decide

/-- Befund: Die Tafel, die die Feuerwehr nach einem Unfall aufstellt, gilt ohne Verordnung, ebenso die des Straßenerhalters bei einer Baustelle, die höchstens 24 Stunden dauert. Stellt ein Hausbesitzer sie auf, gilt sie nicht. Hat die Polizei die Behörde nicht
    verständigt, ist die Wirkung offen. -/
theorem tafel_im_dringenden_fall :
    regelungGilt (.nach44b (dringendesVerbotWirkt .feuerwehr ja ja true)) .vorschriftszeichen true ja = ja ∧ regelungGilt (.nach44b (dringendesVerbotWirkt .strassenerhalter ja ja false)) .vorschriftszeichen true ja = ja ∧
    regelungGilt (.nach44b (kurzarbeitenRegeln .strassenerhalter true 24 ja)) .vorschriftszeichen true ja = ja ∧ regelungGilt (.nach44b (kurzarbeitenRegeln .strassenerhalter true 25 ja)) .vorschriftszeichen true ja = nein ∧
    regelungGilt (.nach44b (dringendesVerbotWirkt .privat ja ja true)) .vorschriftszeichen true ja = nein ∧ regelungGilt (.nach44b (dringendesVerbotWirkt .strassenaufsicht ja ja false)) .vorschriftszeichen true ja = offen ∧
    regelungGilt (.nach44b (dringendesVerbotWirkt .feuerwehr ja ja true)) .vorschriftszeichen true nein = nein := by
  decide

end AustrianLawLean.StVO.Verkehrsverordnung
