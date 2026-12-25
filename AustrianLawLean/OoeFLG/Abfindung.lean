import AustrianLawLean.Flurverfassung.Abfindung
import AustrianLawLean.Flurverfassung.Fristen
import AustrianLawLean.Flurverfassung.Zustimmung
import AustrianLawLean.OoeFLG.Verfahren

/-!
# Oö. Flurverfassungs-Landesgesetz 1979: Abfindung, vorläufige Übernahme, Anträge, Schadenersatz und Pacht

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Flurverfassungs-Landesgesetz 1979 (Gesetzesnummer 10000163), Gesamtfassung abgerufen am 24. Dezember 2026.
Dokumentnummern: § 14 `LOO12001981`, § 15 `LOO40001757`, § 19 `LOO40001758`, § 20 `LOO40001759`, § 20a `LOO40014276`,
§ 22 `LOO40014277`, § 25 `LOO12001993`.

Wortlaut (Auszug):

* § 14 Abs 2 Satz 1: „Wurde der Wert eines der Zusammenlegung unterzogenen Grundstückes oder eines der abgesonderten Bewertung
  vorbehaltenen Gegenstandes vor der Übergabe an den neuen Eigentümer durch ein wenn auch zufälliges Ereignis dauernd
  vermindert, so kann der neue Eigentümer binnen zwei Monaten nach der Übernahme von dem früheren Eigentümer einen
  nachträglichen Wertausgleich begehren.“
* § 15 Abs 3 erster Halbsatz: „Grundstücke, die keine land- oder forstwirtschaftlichen Grundstücke sind, und Hofstellen dürfen
  nur mit Zustimmung ihrer Eigentümer der Zusammenlegung unterzogen werden“
* § 19 Abs 2: „Mit Zustimmung der Partei ist der Abfindungsanspruch ganz oder teilweise durch eine Geldabfindung abzugelten,
  wenn die Personen damit einverstanden sind, denen an den Grundstücken, für die eine Geldabfindung gewährt werden soll, Rechte
  aus persönlichen Dienstbarkeiten, Ausgedings-, verbücherte Vorkaufs- oder Wiederkaufsrechte zustehen.“
* § 19 Abs 5: „Der Abfindungsanspruch von Miteigentümern ist im Verhältnis der Eigentumsanteile ganz oder teilweise
  aufzuteilen, wenn dies den Zielen und Aufgaben der Zusammenlegung (§ 1) dient und von allen Miteigentümern beantragt wird.“
* § 19 Abs 7 Satz 2: „Grundabfindungen, die eine vollständige Umstellung des Wirtschaftsbetriebes zur Folge hätten, dürfen nur
  mit Zustimmung der Partei zugewiesen werden.“
* § 19 Abs 8 letzter Satz: „Unvermeidliche Abweichungen sind bis einschließlich einem Fünftel dieses Verhältnisses zulässig.“
* § 19 Abs 9 Satz 2 und 3: „Der Unterschied zwischen dem Abfindungsanspruch und dem Wert der Grundabfindung darf - unbeschadet
  der Bestimmung des Abs. 2 - nicht mehr als fünf vom Hundert des Wertes des Abfindungsanspruches betragen und ist in Geld
  auszugleichen. Geldwertänderungen im Ausmaß von mehr als einem Zwanzigstel zwischen dem Zeitpunkt der Erlassung des
  Bewertungsplanes und dem Zeitpunkt der Verfügung des Geldausgleiches sind beim Geldausgleich zu berücksichtigen.“
* § 19 Abs 10: „Ohne Zustimmung der Partei darf der Verkehrswert der Abfindung mit Grundstücken von besonderem Wert um höchstens
  fünf Prozent vom Verkehrswert der von ihr eingebrachten und nach § 12 Abs. 8 bewerteten Grundstücke von besonderem Wert
  abweichen, wenn eine solche Abweichung unvermeidlich ist.“
* § 19 Abs 11: „Grundstücke, die erheblichen Gefahren, wie Vermurungen, Überschwemmungen u.dgl. ausgesetzt sind, dürfen einer
  anderen Partei nur mit deren Zustimmung als Grundabfindung zugewiesen werden. Die Zustimmung ist nicht erforderlich, wenn im
  wesentlichen gleichartige Grundstücke der Partei im mindestens gleichen Wert in die Zusammenlegung einbezogen wurden.“
* § 20 Abs 6: „Die Festsetzung von Geldausgleichen und Entschädigungen gemäß den vorstehenden Absätzen erfolgt über Antrag, der
  bei sonstigem Anspruchsverlust spätestens zwei Monate nach der Übernahme der Abfindungsgrundstücke bei der Agrarbehörde
  einzubringen ist.“
* § 20a Abs 1: „War die einer Partei übergebene Abfindung gesetzwidrig, so kann diese Partei den Ersatz des dadurch
  entstandenen Schadens innerhalb von vier Wochen ab Eintritt der Rechtskraft des Zusammenlegungsplans mit Beschwerde an das
  Landesverwaltungsgericht begehren.“
* § 20a Abs 2 letzter Satz: „Die antragstellende Partei muß sich Beträge anrechnen lassen, die ihr als Ausgleich für den
  erlittenen Schaden bereits gewährt wurden.“
* § 25 Abs 2 Satz 1 und 2: „Der Pächter kann innerhalb der Frist von drei Monaten nach Eintritt der Rechtskraft des Bescheides
  das Pachtverhältnis kündigen. Das Pachtverhältnis endet in diesem Fall, wenn nichts anderes vereinbart wird, mit dem laufenden
  Pachtjahr, jedoch frühestens drei Monate nach Kündigung.“
* § 22 Abs 1 Z 5: „die Agrarbehörde die Einwendungen der nicht übernahmewilligen Parteien auf deren Verlangen an Ort und Stelle
  überprüft, die Erzielung einvernehmlicher Lösungen mit anderen Parteien angestrebt und die Parteien über die damit
  zusammenhängenden Fragen beraten hat (Schlichtungstermin)“

## Geltungsbeginn

Nach RIS „ab“: § 14 seit 13. September 1979; § 15, § 19 und § 20 seit 1. September 2001 (Art. IV der Novelle LGBl. Nr. 86/2001:
auch auf zu diesem Tag nicht abgeschlossene Verfahren anzuwenden); § 20a und § 22 seit 1. Jänner 2014; § 25 seit
13. September 1979. Für einen Stichtag davor geben die Funktionen `offen` oder `none`; frühere Fassungen sind nicht gelesen. Nach
§ 107 Abs 3 und 4 werden 1979 anhängige Zusammenlegungsverfahren mit bereits angeordneter vorläufiger Übernahme nach den
bisherigen Vorschriften fortgeführt; solche Altfälle sind nicht modelliert.

## Rechtsprechung

Am 25. Dezember 2026 gesucht: `FlVfLG OÖ 1979 §19` (110 Treffer), `§20` (12), `§21` (32, betrifft den Zusammenlegungsplan) und `§25` (kein Treffer) beim Verwaltungsgerichtshof, je die
zehn neuesten Rechtssätze gelesen; keiner widerspricht den Rechnungen. Zu § 19 Abs 7 (Betriebserfolg) gibt es Rechtsprechung,
die das Modell nicht berührt, weil der Betriebserfolg eine Wertung ist. `§22` (13 Treffer, die zehn neuesten Rechtssätze gelesen; keiner zum Schlichtungstermin). Zu §§ 14, 15 und 20a ist keine eigene
Abfrage gemacht.

* **VwGH 99/07/0020** (22. April 1999, ECLI:AT:VWGH:1999:1999070020.X01): »Dass die Zufahrt zu einem Abfindungsgrundstück ungünstig ist, steht der Anordnung der vorläufigen Übernahme nicht entgegen, solange dadurch die Bewirtschaftung nicht unmöglich gemacht wird«.

## Lesarten

* **Bergbauberechtigte (Lesart):** Ihre Zustimmung verlangt das Modell auch dort, wo es ohne Zustimmung der Eigentümer geht; der
  Wortlaut hebt nur die der Eigentümer ausdrücklich auf.

* **Geldabfindung ist Pflicht:** „ist … abzugelten“, wenn alle Zustimmungen vorliegen (Burgenland und Kärnten sagen „kann“).
* **Aufteilung nur auf Antrag aller:** „von allen Miteigentümern“; für die Vereinigung mehrerer Ansprüche nennt § 19 keine Regel.
* **Fünf Prozent beim besonderen Wert:** Die Grenze gilt nach dem Wortlaut nur „ohne Zustimmung der Partei“ und nur für eine
  unvermeidliche Abweichung; das Modell lässt eine vermeidbare ohne Zustimmung auch innerhalb der fünf Prozent nicht zu.
* **Mit Zustimmung:** Sagt die Partei zu, ist die Grenze des Abs 10 und die Gefahrenregel des Abs 11 erfüllt.
* **Geldwertänderung:** „mehr als einem Zwanzigstel“, also mehr als fünf Prozent nach oben oder unten; die Grenze selbst zählt
  nicht.
* **Begehren nach § 14 Abs 2 und § 20 Abs 7:** Das Ende am Wochenende wird nach § 33 Abs 2 AVG und nach Art 5 EuFrÜb gerechnet;
  wo sie auseinandergehen, ist es offen.

* **COVID-19 2020 (Lesart):** Berührt eine Frist die Zeit vom 22. März bis 30. April 2020, rechnet das Modell zwei Enden
  (ungehemmt und neu ab 1. Mai 2020) und antwortet dazwischen `offen` (Grundlagen im Kopf von `Flurverfassung.Fristen`).

## Befunde

* **Pflicht statt Ermessen (`geldabfindung_oe_pflicht`):** Stimmen Partei und Rechtsinhaber zu, ist in Oberösterreich die
  Geldabfindung vorzunehmen; in Burgenland und Kärnten kann die Behörde.
* **Ein Miteigentümer genügt nicht (`aufteilung_braucht_alle_ooe`):** Von zweien, von denen nur eine oder einer beantragt, wird in
  Oberösterreich nicht aufgeteilt, im Burgenland (§ 20 Abs 5) und in Kärnten (§ 25 Abs 6) schon.
* **Schlichtungstermin (`schlichtungstermin_noetig`):** Er wird nur für Parteien gebraucht, die nicht übernehmen wollen; verlangen
  sie die Überprüfung und fehlt der Termin, ist die vorläufige Übernahme nicht zulässig.

## Nicht modelliert

* Fristen für Anträge, Begehren und Kündigungen, die vor dem Jahr 2000 beginnen (`Flurverfassung.Fristen.zaehlbar`): Die
  Funktionen antworten dann `none` oder `offen`.
* § 16 (gemeinsame Anlagen; zur Umlage `AustrianLawLean/Flurverfassung/Umlage.lean`), § 17, § 18.
* § 19 Abs 1, 3, 4, 6 und 7 Satz 1 und 3, Abs 12 (Bedachtnahme, Verwendung des Grundes, Niederschrift, Betriebserfolg, Form,
  Erschließung); Abs 10 Satz 1, 2 und 4 bis 6 (Wiederzuweisung, gesonderte Berechnung).
* § 20 Abs 1 bis 5 und 7 außer der Frist des Abs 7; § 20a Abs 2 außer der Anrechnung und Abs 3.
* § 21, § 23, § 24 und § 26 bis § 30 (Zusammenlegungsplan, Rechtsbeziehungen zu Dritten, Ausführung, Abschluss, Flurbereinigung).
* § 25 Abs 1 und 3 (Ersatzgrundstücke, Verträge nach § 1103 ABGB); § 22 Abs 2 bis 4.
-/

-- Modultabelle: §§ 14, 15, 19, 20, 20a, 22 und 25 Oö. FLG 1979 (Abfindung, vorläufige Übernahme, Anträge, Schadenersatz, Pacht) | `geldabfindung_oe_pflicht`, `aufteilung_braucht_alle_ooe`, `schlichtungstermin_noetig`

namespace AustrianLawLean.OoeFLG.Abfindung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Fristende AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Flurverfassung.Abfindung AustrianLawLean.Flurverfassung.Fristen

/-- Die Fassung mit dem Inkrafttreten `ab` gilt am Stichtag. -/
def gilt (ab stichtag : Datum) : Bool := Datum.le ab stichtag

/-! ## § 15 und § 19: Einbeziehung und Abfindung -/

/-- § 15 Abs 3 und 4: Ein nicht land- und forstwirtschaftliches Grundstück oder eine Hofstelle darf mit Zustimmung einbezogen
werden; ohne Zustimmung nur im notwendigen Ausmaß für Grenzänderungen und gemeinsame Anlagen, wenn keine öffentlichen
Interessen entgegenstehen. Bergbauberechtigte müssen, soweit betroffen, zustimmen. **Annahme:** Ohne Zustimmung geht es nur um das notwendige Ausmaß, und
es handelt sich nicht um die Verlegung einer Hofstelle (die stets Zustimmung braucht, § 15 Abs 3); beides prüft die Funktion nicht. -/
def nichtLandwirtschaftlichZulaessig (stichtag : Datum) (eigentuemerZustimmt fuerGrenzeOderAnlage : Bool)
    (keinEntgegenstehendesInteresse : Wertung) (bergbauBetroffen bergbauZustimmt : Bool) : Wertung :=
  if gilt ⟨2001, 9, 1⟩ stichtag then
    let grund := if eigentuemerZustimmt then .ja
      else (Wertung.ofBool fuerGrenzeOderAnlage).und keinEntgegenstehendesInteresse
    grund.und (.ofBool (!bergbauBetroffen || bergbauZustimmt))
  else .offen

/-- § 19 Abs 2: Geldabfindung statt Grund, mit allen Zustimmungen Pflicht. **Annahme:** Die Zustimmung deckt nach § 19 Abs 4 auch die
Höhe. -/
def geldabfindungOoe (stichtag : Datum) (partei rechtsinhaber : Bool) : Option Geldabfindung :=
  if gilt ⟨2001, 9, 1⟩ stichtag then some (geldabfindung true partei rechtsinhaber) else none

/-- § 19 Abs 5: Aufzuteilen, wenn es den Zielen dient und alle Miteigentümer es beantragen. `none`: weniger als zwei
Miteigentümer oder mehr Anträge als Miteigentümer. -/
def aufzuteilen (stichtag : Datum) (dientZielen : Wertung) (antraege miteigentuemer : Nat) : Option Wertung :=
  if miteigentuemer < 2 ∨ miteigentuemer < antraege then none
  else some (if gilt ⟨2001, 9, 1⟩ stichtag then dientZielen.und (.ofBool (decide (miteigentuemer ≤ antraege))) else .offen)

/-- § 19 Abs 7 Satz 2: Eine vollständige Umstellung des Betriebes braucht die Zustimmung. -/
def zuteilbar (stichtag : Datum) (vollstaendigeUmstellung : Wertung) (zustimmung : Bool) : Wertung :=
  if gilt ⟨2001, 9, 1⟩ stichtag then (vollstaendigeUmstellung.nicht).oder (.ofBool zustimmung) else .offen

/-- § 19 Abs 8: Verhältnis von Fläche zu Wert mit dem Fünftel. -/
def verhaeltnisOk (stichtag : Datum) (flaecheAlt wertAlt flaecheNeu wertNeu : Nat) (unvermeidlich : Wertung) : Option Wertung :=
  if gilt ⟨2001, 9, 1⟩ stichtag then verhaeltnis flaecheAlt wertAlt flaecheNeu wertNeu unvermeidlich else none

/-- § 19 Abs 9: höchstens fünf Prozent Unterschied. `anspruch` ist der Abfindungsanspruch nach Abzug der Geldabfindung und der Grundaufbringung (§ 19 Abs 1 und 9), nicht der volle Anspruch. -/
def unterschiedOk (stichtag : Datum) (anspruch wert : Nat) : Wertung :=
  if gilt ⟨2001, 9, 1⟩ stichtag then .ofBool (unterschiedZulaessig anspruch wert) else .offen

/-- § 19 Abs 9 Satz 3: Ob eine Geldwertänderung beim Geldausgleich zu berücksichtigen ist (mehr als ein Zwanzigstel des Index
bei Erlassung des Bewertungsplanes). Indexwerte als ganze Zahlen (etwa in Zehnteln). `none`: vor dem 1. September 2001 oder
ein Index von 0. -/
def geldwertBeruecksichtigen (stichtag : Datum) (indexBewertungsplan indexAusgleich : Nat) : Option Bool :=
  if gilt ⟨2001, 9, 1⟩ stichtag && indexBewertungsplan != 0 && indexAusgleich != 0 then
    some (decide (indexBewertungsplan < 20 * abstand indexBewertungsplan indexAusgleich))
  else none

/-- § 19 Abs 10 Satz 3: Grundstücke von besonderem Wert: Abweichung des Verkehrswertes (in Cent) der Abfindung von den
eingebrachten Grundstücken. Ohne Zustimmung höchstens fünf Prozent und nur, wenn unvermeidlich. -/
def besondererWertOk (stichtag : Datum) (eingebracht abfindung : Nat) (unvermeidlich : Wertung) (zustimmung : Bool) : Wertung :=
  if !gilt ⟨2001, 9, 1⟩ stichtag then .offen
  else if zustimmung then .ja
  else if abstand eingebracht abfindung = 0 then .ja
  else (Wertung.ofBool (unterschiedZulaessig eingebracht abfindung)).und unvermeidlich

/-- § 19 Abs 11: Ein gefährdetes Grundstück darf einer anderen Partei nur mit Zustimmung zugewiesen werden, außer im
Wesentlichen gleichartige Grundstücke dieser Partei in mindestens gleichem Wert wurden einbezogen. -/
def gefaehrdetZuteilbar (stichtag : Datum) (zustimmung : Bool) (gleichartigeEingebracht : Wertung) : Wertung :=
  if gilt ⟨2001, 9, 1⟩ stichtag then (Wertung.ofBool zustimmung).oder gleichartigeEingebracht else .offen

/-! ## § 22: vorläufige Übernahme -/

/-- Voraussetzungen der vorläufigen Übernahme nach § 22 Abs 1 Z 1 bis 6. -/
structure Uebernahme where
  /-- Einleitungssatz: Der Plan der gemeinsamen Anlagen ist erlassen. -/
  planErlassen : Bool
  /-- Einleitungssatz: Der Zusammenlegungsplan ist noch nicht in Rechtskraft. -/
  vorRechtskraftDesPlanes : Bool
  /-- Z 1: zur zweckmäßigen Bewirtschaftung erforderlich. -/
  erforderlich : Wertung := .offen
  /-- Z 2: Besitzstandsausweis und Bewertungsplan sind in Rechtskraft. -/
  ausweisUndPlanRechtskraeftig : Bool
  /-- Z 3: Bewirtschaftung möglich. -/
  bewirtschaftbar : Wertung := .offen
  /-- Z 4: abgesteckt, erläutert, auf Verlangen vorgezeigt, Gelegenheit zur Stellungnahme. -/
  abgestecktUndGehoert : Bool
  /-- Z 5: Schlichtungstermin (Einwendungen an Ort und Stelle geprüft, Lösungen angestrebt, beraten) hat stattgefunden. -/
  schlichtungstermin : Bool
  /-- Z 5: Eine nicht übernahmewillige Partei hat die Überprüfung verlangt. -/
  ueberpruefungVerlangt : Bool
  /-- Z 6: Zustimmende. -/
  zustimmend : Nat
  /-- Z 6: Ablehnende. -/
  ablehnend : Nat
  /-- Z 6: ohne Erklärung. -/
  schweigend : Nat

/-- § 22 Abs 1 Z 5: Erfüllt, wenn der Termin stattfand oder niemand ablehnt. Lehnt jemand ab und verlangt die Überprüfung, muss er
stattfinden. Ob er ohne Verlangen nötig ist, sagt der Wortlaut nicht eindeutig („auf deren Verlangen“ kann nur die Überprüfung
meinen): `offen`. `none`: eine Überprüfung verlangt, obwohl niemand ablehnt. -/
def schlichtung (termin verlangt : Bool) (ablehnend : Nat) : Option Wertung :=
  if verlangt && ablehnend == 0 then none
  else some (if termin || ablehnend == 0 then .ja else if verlangt then .nein else .offen)

/-- § 22 Abs 1: Die Agrarbehörde kann die vorläufige Übernahme anordnen (`ja` heißt: sie darf). `offen` vor dem 1. Jänner 2014.
`none`: unmögliche Angaben zum Schlichtungstermin (`schlichtung`). -/
def uebernahmeZulaessig (stichtag : Datum) (u : Uebernahme) : Option Wertung :=
  (schlichtung u.schlichtungstermin u.ueberpruefungVerlangt u.ablehnend).map fun termin =>
    if gilt ⟨2014, 1, 1⟩ stichtag then
      (Wertung.ofBool (u.planErlassen && u.vorRechtskraftDesPlanes)).und (u.erforderlich.und ((Wertung.ofBool u.ausweisUndPlanRechtskraeftig).und (u.bewirtschaftbar.und
        ((Wertung.ofBool u.abgestecktUndGehoert).und (termin.und
          (.ofBool (AustrianLawLean.Flurverfassung.Zustimmung.zweiDrittelZustimmung u.zustimmend u.ablehnend u.schweigend)))))))
    else .offen

/-- Muster: alle Voraussetzungen erfüllt, drei Parteien ohne ausdrückliche Zustimmung. -/
def musterUebernahme : Uebernahme :=
  { planErlassen := true, vorRechtskraftDesPlanes := true, erforderlich := .ja, ausweisUndPlanRechtskraeftig := true, bewirtschaftbar := .ja, abgestecktUndGehoert := true,
    schlichtungstermin := true, ueberpruefungVerlangt := false, zustimmend := 0, ablehnend := 0, schweigend := 3 }

/-! ## § 14, § 20, § 20a: Anträge, Begehren und Schadenersatz -/

/-- § 20 Abs 6: Antrag auf Geldausgleich oder Entschädigung spätestens zwei Monate nach der Übernahme, sonst Anspruchsverlust. -/
def antragFrist (uebernahme antrag : Datum) : Option Wertung :=
  if gilt ⟨2001, 9, 1⟩ uebernahme then antragRechtzeitig uebernahme antrag else none

/-- § 14 Abs 2 (nachträglicher Wertausgleich): Begehren an den früheren Eigentümer binnen zwei Monaten nach der Übernahme. -/
def begehrenFrist (uebernahme tag : Datum) : Option Wertung :=
  if gilt ⟨1979, 9, 13⟩ uebernahme then
    some (begehrenRechtzeitig uebernahme tag) else none

/-- § 20 Abs 7: Vergütung wegen Nichterfüllung der Übergangsverfügungen, binnen zwei Monaten nach der Übernahme. -/
def verguetungFrist (uebernahme tag : Datum) : Option Wertung :=
  if gilt ⟨2001, 9, 1⟩ uebernahme then begehrenFrist uebernahme tag else none

/-- § 20a Abs 1: Schadenersatz bei gesetzwidriger Abfindung, Beschwerde innerhalb von vier Wochen ab Rechtskraft. -/
def schadenersatz (gesetzwidrig : Wertung) (rechtskraft beschwerde : Datum) : Option Wertung :=
  if !gilt ⟨2014, 1, 1⟩ rechtskraft then none
  else if gesetzwidrig == .nein then some .nein
  else some (gesetzwidrig.und (if Datum.lt beschwerde rechtskraft then .offen else vierWochenRechtzeitig rechtskraft beschwerde))

/-- § 20a Abs 2 letzter Satz: Bereits gewährte Ausgleichsbeträge sind anzurechnen (Beträge in Cent; nie unter null). Rechnet nur; ob § 20a am Stichtag gilt, prüft `schadenersatz`. -/
def ersatzBetrag (schaden bereitsGewaehrt : Nat) : Nat := schaden - bereitsGewaehrt

/-! ## § 25: Pacht und Miete -/

/-- § 25 Abs 2 und 4: Frist zur Kündigung ab Rechtskraft (Pacht drei Monate, Miete ein Monat). -/
def kuendigungsfrist (miete : Bool) (rechtskraft kuendigung : Datum) : Option Wertung :=
  if gilt ⟨1979, 9, 13⟩ rechtskraft then
    some (if Datum.lt kuendigung rechtskraft then .offen
      else kuendigungRechtzeitig (if miete then 1 else 3) rechtskraft kuendigung) else none

/-- § 25 Abs 2 und 4: Ende des Vertrages nach der Kündigung (setzt eine fristgerechte Kündigung voraus, siehe
`kuendigungsfrist`; die Funktion prüft das nicht). -/
def vertragsende (miete : Bool) (kuendigung laufendEnde : Datum) (vereinbart : Option Datum) : Option Ende :=
  if gilt ⟨1979, 9, 13⟩ kuendigung then vertragsEnde (if miete then 1 else 3) kuendigung laufendEnde vereinbart else none

/-! ## Sätze und Beispiele -/

/-- Voraussetzungen der Übernahme: ohne Plan der gemeinsamen Anlagen und nach Rechtskraft des Zusammenlegungsplanes nicht. -/
example : uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with planErlassen := false } = some .nein ∧
    uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with vorRechtskraftDesPlanes := false } = some .nein := by decide

/-- Rechtskraft 21. 12. 2019: das Ende rückt in die Aussetzung 2020; ob der 24. März noch reicht, ist offen. -/
example : kuendigungsfrist false ⟨2019, 12, 21⟩ ⟨2020, 3, 24⟩ = some .offen := by decide +kernel


/-- Mit allen Zustimmungen ist die Geldabfindung in Oberösterreich Pflicht, ohne die Zustimmung eines Rechtsinhabers nie. -/
theorem geldabfindung_oe_pflicht :
    geldabfindungOoe ⟨2026, 12, 25⟩ true true = some .pflicht ∧ geldabfindungOoe ⟨2026, 12, 25⟩ true false = some .unzulaessig ∧
      geldabfindungOoe ⟨2001, 8, 31⟩ true true = none := by decide

/-- Aufgeteilt wird erst, wenn alle Miteigentümer beantragen (§ 19 Abs 5). -/
theorem aufteilung_braucht_alle_ooe :
    aufzuteilen ⟨2026, 12, 25⟩ .ja 1 2 = some .nein ∧ aufzuteilen ⟨2026, 12, 25⟩ .ja 2 2 = some .ja ∧
      aufzuteilen ⟨2026, 12, 25⟩ .offen 2 2 = some .offen ∧ aufzuteilen ⟨2026, 12, 25⟩ .ja 0 2 = some .nein ∧
      aufzuteilen ⟨2026, 12, 25⟩ .ja 3 2 = none ∧ aufzuteilen ⟨2026, 12, 25⟩ .ja 1 1 = none ∧
      aufzuteilen ⟨2001, 8, 31⟩ .ja 2 2 = some .offen := by decide

/-- Verlangt eine ablehnende Partei die Überprüfung und findet kein Schlichtungstermin statt, ist die vorläufige Übernahme nicht
zulässig; ohne Ablehnende schadet das Fehlen nicht, ohne Verlangen bleibt es offen. -/
theorem schlichtungstermin_noetig :
    uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with schlichtungstermin := false, ueberpruefungVerlangt := true, zustimmend := 2, ablehnend := 1, schweigend := 0 } = some .nein ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with schlichtungstermin := false, zustimmend := 2, ablehnend := 1, schweigend := 0 } = some .offen ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with schlichtungstermin := false } = some .ja ∧
      uebernahmeZulaessig ⟨2013, 12, 31⟩ musterUebernahme = some .offen ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with ueberpruefungVerlangt := true } = none := by decide

/-- § 22 Abs 1 Z 3 nach der Rechtsprechung: Maßgeblich ist, ob die Bewirtschaftung unmöglich ist, nicht ob die Zufahrt günstig ist. -/
def bewirtschaftbarBeiZufahrt (dadurchUnmoeglich : Wertung) : Wertung := dadurchUnmoeglich.nicht

/-- Ausgewiesen (Wortlaut § 22 Abs 1 Z 3; der Satz ist die Verneinung der Eingabe). Lesart nach VwGH 99/07/0020
(ECLI:AT:VWGH:1999:1999070020.X01, zu einer Fassung vor 2014): Eine ungünstige Zufahrt, die die Bewirtschaftung
nicht unmöglich macht, steht der vorläufigen Übernahme nicht entgegen; macht sie sie unmöglich, ist sie nicht zulässig. -/
theorem unguenstige_zufahrt_hindert_nicht :
    uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with bewirtschaftbar := bewirtschaftbarBeiZufahrt .nein } = some .ja ∧
      uebernahmeZulaessig ⟨2026, 12, 25⟩ { musterUebernahme with bewirtschaftbar := bewirtschaftbarBeiZufahrt .ja } = some .nein := by
  decide

/-- Die Grenze von fünf Prozent bei besonderem Wert: ohne Zustimmung genau fünf Prozent bei Unvermeidlichkeit, sechs nie, mit
Zustimmung immer. -/
theorem besonderer_wert_grenze :
    besondererWertOk ⟨2026, 12, 25⟩ 10000 10500 .ja false = .ja ∧ besondererWertOk ⟨2026, 12, 25⟩ 10000 10501 .ja false = .nein ∧
      besondererWertOk ⟨2026, 12, 25⟩ 10000 9500 .nein false = .nein ∧ besondererWertOk ⟨2026, 12, 25⟩ 10000 9500 .offen false = .offen ∧
      besondererWertOk ⟨2026, 12, 25⟩ 10000 20000 .nein true = .ja ∧ besondererWertOk ⟨2026, 12, 25⟩ 10000 10000 .nein false = .ja := by
  decide

/-- Geldwertänderungen über ein Zwanzigstel (Index 1000 auf 1050 nicht, auf 1051 ja, auf 949 ja). -/
theorem geldwert_grenze :
    geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 1000 1050 = some false ∧ geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 1000 1051 = some true ∧
      geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 1000 949 = some true ∧ geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 1000 950 = some false ∧
      geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 0 950 = none ∧ geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 1000 0 = none ∧
      geldwertBeruecksichtigen ⟨2026, 12, 25⟩ 1 1 = some false := by
  decide

/-- Gefährdetes Grundstück: Zustimmung oder gleichartige eingebrachte Grundstücke. -/
example : gefaehrdetZuteilbar ⟨2026, 12, 25⟩ false .nein = .nein ∧ gefaehrdetZuteilbar ⟨2026, 12, 25⟩ true .nein = .ja ∧
    gefaehrdetZuteilbar ⟨2026, 12, 25⟩ false .ja = .ja ∧ gefaehrdetZuteilbar ⟨2026, 12, 25⟩ false .offen = .offen ∧
    zuteilbar ⟨2026, 12, 25⟩ .ja false = .nein ∧ zuteilbar ⟨2026, 12, 25⟩ .nein false = .ja := by decide

example : nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ false false .ja false false = .nein ∧
    nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ false true .ja false false = .ja ∧
    nichtLandwirtschaftlichZulaessig ⟨2026, 12, 25⟩ true false .nein true false = .nein ∧
    nichtLandwirtschaftlichZulaessig ⟨2001, 8, 31⟩ true true .ja false false = .offen ∧
    unterschiedOk ⟨2026, 12, 25⟩ 1000000 1050001 = .nein ∧ unterschiedOk ⟨2026, 12, 25⟩ 1000000 950000 = .ja ∧
    verhaeltnisOk ⟨2026, 12, 25⟩ 1000 100 1200 100 .ja = some .ja := by decide

example : antragFrist ⟨2026, 7, 5⟩ ⟨2026, 9, 7⟩ = some .ja ∧ antragFrist ⟨2026, 7, 5⟩ ⟨2026, 9, 8⟩ = some .nein ∧
    begehrenFrist ⟨2026, 8, 5⟩ ⟨2026, 10, 5⟩ = some .ja ∧ begehrenFrist ⟨2026, 8, 5⟩ ⟨2026, 10, 6⟩ = some .nein ∧
    antragFrist ⟨2001, 8, 31⟩ ⟨2001, 9, 1⟩ = none ∧ verguetungFrist ⟨2001, 8, 31⟩ ⟨2001, 9, 3⟩ = none ∧
    verguetungFrist ⟨2026, 8, 5⟩ ⟨2026, 10, 5⟩ = some .ja := by decide +kernel

example : schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .ja ∧ schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .nein ∧
    ersatzBetrag 100000 30000 = 70000 ∧ ersatzBetrag 100000 130000 = 0 := by decide +kernel

example : kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja ∧ kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    kuendigungsfrist false ⟨1979, 9, 12⟩ ⟨1979, 9, 13⟩ = none ∧
    vertragsende true ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none = some (.offen (Datum.toTag ⟨2026, 4, 2⟩) (Datum.toTag ⟨2027, 3, 31⟩)) := by
  decide +kernel

/-! Grenztage und Zweige. -/

example : aufzuteilen ⟨2001, 9, 1⟩ .ja 2 2 = some .ja ∧ aufzuteilen ⟨2001, 8, 31⟩ .ja 2 2 = some .offen := by decide
example : geldwertBeruecksichtigen ⟨2001, 9, 1⟩ 1000 1051 = some true ∧ geldwertBeruecksichtigen ⟨2001, 8, 31⟩ 1000 1051 = none := by
  decide
example :
    uebernahmeZulaessig ⟨2014, 1, 1⟩ musterUebernahme = some .ja ∧
      uebernahmeZulaessig ⟨2013, 12, 31⟩ musterUebernahme = some .offen := by decide
example : antragFrist ⟨2001, 9, 1⟩ ⟨2001, 9, 3⟩ = some .ja ∧ antragFrist ⟨2001, 8, 31⟩ ⟨2001, 9, 3⟩ = none := by decide +kernel
example : begehrenFrist ⟨1979, 9, 13⟩ ⟨1979, 9, 13⟩ = some .offen ∧ begehrenFrist ⟨1979, 9, 12⟩ ⟨1979, 9, 13⟩ = none := by decide +kernel

example :
    schadenersatz .ja ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = some .ja ∧ schadenersatz .ja ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = none ∧
      schadenersatz .ja ⟨2026, 6, 1⟩ ⟨2026, 5, 29⟩ = some .offen ∧ schadenersatz .nein ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .nein ∧
      schadenersatz .offen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = some .offen := by decide +kernel

example :
    kuendigungsfrist false ⟨1979, 9, 13⟩ ⟨1979, 9, 13⟩ = some .offen ∧ kuendigungsfrist false ⟨1979, 9, 12⟩ ⟨1979, 9, 13⟩ = none ∧
      kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧ kuendigungsfrist false ⟨2026, 3, 2⟩ ⟨2026, 2, 27⟩ = some .offen ∧
      kuendigungsfrist true ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja := by decide +kernel

end AustrianLawLean.OoeFLG.Abfindung
