import AustrianLawLean.Grundlagen.Wertung

/-!
# Gewerbe: Gewerbsmäßigkeit, freie und reglementierte Gewerbe, Anmeldung, Ausschlussgründe

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Gewerbeordnung 1994: § 1
(`NOR40204188`), § 2 (`NOR40282671`, seit 29. Dezember 2026), § 5 (`NOR40194266`), § 13 (`NOR40263411`), § 16
(`NOR40058312`), § 94 (`NOR40194282`), § 339 (`NOR40263417`).

Zitate:
* **§ 1 Abs 1 GewO:** „Dieses Bundesgesetz gilt, soweit nicht die §§ 2 bis 4 anderes bestimmen, für
  alle gewerbsmäßig ausgeübten und nicht gesetzlich verbotenen Tätigkeiten.“
* **§ 1 Abs 2 GewO:** „Eine Tätigkeit wird gewerbsmäßig ausgeübt, wenn sie selbständig, regelmäßig
  und in der Absicht betrieben wird, einen Ertrag oder sonstigen wirtschaftlichen Vorteil zu
  erzielen, gleichgültig für welche Zwecke dieser bestimmt ist; […]“
* **§ 1 Abs 3 GewO:** „Selbständigkeit im Sinne dieses Bundesgesetzes liegt vor, wenn die Tätigkeit
  auf eigene Rechnung und Gefahr ausgeübt wird.“
* **§ 1 Abs 4 Satz 1 GewO:** „Auch eine einmalige Handlung gilt als regelmäßige Tätigkeit, wenn nach
  den Umständen des Falles auf die Absicht der Wiederholung geschlossen werden kann oder wenn sie
  längere Zeit erfordert.“
* **§ 2 Abs 1 GewO** (Auszug): „Dieses Bundesgesetz ist – unbeschadet weiterer ausdrücklich
  angeordneter Ausnahmen durch besondere bundesgesetzliche Vorschriften – auf die in den
  nachfolgenden Bestimmungen angeführten Tätigkeiten nicht anzuwenden: 1. die Land- und Forstwirtschaft
  (Abs. 2 und 3); 2. die Nebengewerbe der Land- und Forstwirtschaft (Abs. 4); […] 7. die literarische
  Tätigkeit, die Ausübung der schönen Künste (Abs. 11) sowie die Ausübung des Selbstverlages der
  Urheber; 8. die gegen Stunden- oder Taglohn oder gegen Werksentgelt zu leistenden Verrichtungen
  einfachster Art; […] 12. die Ausübung der Erwerbszweige des Privatunterrichtes und der Erziehung
  […]“ (weiter Z 3 bis 6, 9 bis 11 und 13 bis 15 ff.: Vereinsvermittlung, Genossenschaften,
  Buschenschank, Bergbau, häusliche Nebenbeschäftigungen, Berufe der Rechtsanwälte, Notare und
  anderer, Heilkunde, Wohlfahrtsanstalten, Bank- und Versicherungsgeschäfte, Eisenbahn und
  Schifffahrt und weitere).
* **§ 5 Abs 1 GewO:** „Soweit dieses Bundesgesetz hinsichtlich einzelner Gewerbe nicht anderes
  bestimmt, dürfen Gewerbe bei Erfüllung der allgemeinen und der bei einzelnen Gewerben
  vorgeschriebenen besonderen Voraussetzungen auf Grund der Anmeldung des betreffenden Gewerbes
  (§ 339) ausgeübt werden.“
* **§ 5 Abs 2 GewO:** „Freie Gewerbe sind Tätigkeiten im Sinne des § 1 Abs. 1, die nicht als
  reglementierte Gewerbe (§ 94) oder Teilgewerbe (§ 31) ausdrücklich angeführt sind. Unbeschadet
  allfälliger Ausübungsvorschriften ist für freie Gewerbe kein Befähigungsnachweis zu erbringen.“
* **§ 94 GewO** (Einleitung und Auszug): „Folgende Gewerbe sind reglementierte Gewerbe: […] 22. Friseur
  und Perückenmacher (Stylist) (Handwerk) […] 26. Gastgewerbe […] 35. Immobilientreuhänder
  (Immobilienmakler, Immobilienverwalter, Bauträger) […] 46. Lebens- und Sozialberatung […] 74.
  Unternehmensberatung einschließlich der Unternehmensorganisation […] 82. Holzbau-Meister“.
* **§ 16 Abs 1 Satz 1 GewO:** „Voraussetzung für die Ausübung von reglementierten Gewerben und von
  Teilgewerben ist ferner der Nachweis der Befähigung.“ (Satz 2: ohne Nachweis ist ein Geschäftsführer
  zu bestellen.)
* **§ 339 Abs 1 GewO:** „Wer ein Gewerbe ausüben will, hat die Gewerbeanmeldung bei der
  Bezirksverwaltungsbehörde des Standortes zu erstatten.“
* **§ 13 Abs 1 Z 1 und 2 GewO** (gekürzt): „Natürliche Personen sind von der Ausübung eines Gewerbes
  ausgeschlossen, wenn sie 1. von einem Gericht verurteilt worden sind a) wegen betrügerischen
  Vorenthaltens von Sozialversicherungsbeiträgen […], organisierter Schwarzarbeit […], betrügerischer
  Krida, Schädigung fremder Gläubiger, Begünstigung eines Gläubigers oder grob fahrlässiger
  Beeinträchtigung von Gläubigerinteressen […] oder b) wegen einer sonstigen strafbaren Handlung zu
  einer drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180
  Tagessätzen und 2. die Verurteilung nicht getilgt ist.“ Weiter: „Bei Geldstrafen, die nicht in
  Tagessätzen bemessen sind, ist die Ersatzfreiheitsstrafe maßgebend. Bei Verhängung einer
  Freiheitsstrafe und einer Geldstrafe sind Freiheitsstrafe und Ersatzfreiheitsstrafe
  zusammenzuzählen. Dabei ist ein Monat dreißig Tagen gleichzuhalten.“
* **§ 13 Abs 2 GewO** (gekürzt): „Wer wegen der Finanzvergehen des Schmuggels, der Hinterziehung von
  Eingangs- oder Ausgangsabgaben, […] von einer Finanzstrafbehörde bestraft worden ist, ist von der
  Ausübung des Gewerbes ausgeschlossen, wenn über ihn wegen eines solchen Finanzvergehens eine
  Geldstrafe von mehr als 726 € oder neben einer Geldstrafe eine Freiheitsstrafe verhängt wurde und
  wenn seit der Bestrafung noch nicht fünf Jahre vergangen sind.“
* **§ 13 Abs 3 GewO** (gekürzt): „Rechtsträger sind von der Gewerbeausübung als Gewerbetreibende
  (§ 38 Abs. 2) ausgeschlossen, wenn 1. das Insolvenzverfahren mangels kostendeckenden Vermögens
  rechtskräftig nicht eröffnet oder aufgehoben wurde und 2. der Zeitraum, in dem in der
  Insolvenzdatei Einsicht in den genannten Insolvenzfall gewährt wird, noch nicht abgelaufen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GewO 1994 §1" --gericht Vwgh` (165 Treffer, die ersten 10 gelesen) und
`"GewO 1994 §1 Abs2"`.
* **VwGH Ra 2024/04/0338** (Rechtssatz, 4. Februar 2026, zu § 1 Abs 2 GewO; Verein): Es kommt auf die
  Ertragsabsicht der in Rede stehenden Tätigkeit an, nicht auf die Gesamtgebarung; entscheidend ist,
  »ob jene Vereinstätigkeit, in deren Rahmen Einkünfte erzielt werden, in der Absicht betrieben wird,
  einen Ertrag zu erzielen, der den mit dieser Tätigkeit im Zusammenhang stehenden Aufwand
  übersteigt«. **Anwendung** auf natürliche Personen: Die Ertragsabsicht wird je Tätigkeit
  beurteilt, nicht nach dem Hauptberuf (Analogie; der Rechtssatz betrifft einen Verein).
* **VwGH Ra 2025/11/0065** (28. April 2026, zu § 1 Abs 2 und 4): im Stammrechtssatz heißt es, jede im
  Rahmen eines Gewerbebetriebes ausgeübte Tätigkeit trage »schon hiedurch allein den Charakter der
  Gewerbsmäßigkeit«; nicht modelliert.
* Rechtssätze zu § 1 Abs 4 und § 52 (Anbieten, z. B. Ra 2026/04/0102): nicht gelesen, das Anbieten an
  einen größeren Kreis (Abs 4 Satz 2) ist nicht modelliert.

## Befunde

* **Nebenberuflich ist nicht gewerbefrei (`nebenberuf_websites`):** Wer neben einer Anstellung
  selbständig, regelmäßig und mit Ertragsabsicht Websites erstellt, übt eine gewerbsmäßige Tätigkeit
  aus. Ob sie ein freies oder reglementiertes Gewerbe ist, hängt davon ab, ob sie in § 94 (oder § 31)
  ausdrücklich angeführt ist; das ist im Modell ein Parameter (hier: nicht angeführt, also frei).
* **Freie Gewerbe brauchen keinen Befähigungsnachweis, aber die Anmeldung
  (`freies_gewerbe_nur_anmeldung`):** Erst mit der Gewerbeanmeldung darf ausgeübt werden.
* **Ausschlussgründe gehen vor (`ausschluss_geht_vor`, `darf_nur_ohne_ausschluss`):** Wer ausgeschlossen ist, darf nie ausüben,
  auch nicht nach Anmeldung und mit Befähigungsnachweis; ist offen, ob eine ausländische Tat vergleichbar ist, bleibt auch die Antwort offen. Nachsicht nach §§ 26, 27 GewO hebt den betroffenen Grund auf; er steht dann nicht in der Eingabe (die Behörde „hat“ sie zu erteilen, wenn die Gefahr der Wiederholung bzw. die
  Zahlungsunfähigkeit nicht mehr zu befürchten ist; Bescheid, nicht modelliert).
* **Schwelle bei Verurteilungen (`grenze_drei_monate`):** Genau 90 Tage Freiheitsstrafe schließen
  nicht aus, 91 Tage ja; ebenso 180 und 181 Tagessätze.
* **Die Liste der reglementierten Gewerbe** (`reglementiertZiffern`) hat im Modell die Ziffern 2 bis 82
  abzüglich der aufgehobenen Ziffern 9, 17, 20, 44, 57, 60, also 75 Ziffern.

## Nicht modelliert

* Die Nachsicht von den Ausschlussgründen (§§ 26, 27 GewO) steht in `GewO.Nachsicht26`.
* Die Vergleichbarkeit ausländischer Tatbestände (§ 13 Abs 1, 2 und 3) ist eine Wertung der Eingabe; den Gastgewerbe-Ausschluss nach §§ 28 bis 31a SMG, die Ausschlüsse nach § 13 Abs 4 bis 7 und die
  fünfjährige Sperre nach Abs 8 rechnet `GewO.Nachsicht26` als `Sperre13`, die hier bindet.
* Die Einordnung einer konkreten Tätigkeit unter eine Ziffer des § 94 oder unter ein freies Gewerbe
  (Parameter `angefuehrt`), die Teilgewerbe des § 31 (nur als Wert), die Ausnahmen des § 2 im Einzelnen
  (Abs 2 bis 11); die Aufzählung der Ausnahmen in `Ausnahme` ist eine Auswahl. Die §§ 3, 4 und 34
  stehen in `GewO.Ausnahmen3`.
* Das Anbieten an einen größeren Kreis (§ 1 Abs 4 Satz 2) und die Vermutung bei Vereinen
  (§ 1 Abs 6), Standort und Betriebsanlage, Entziehung (§ 87) sowie die Fristen der Tilgung und der
  Einsicht in die Insolvenzdatei (Parameter).
* Nicht hier, sondern in eigenen Modulen: Nebenrechte und Umfang (§§ 29, 32, 33, `GewO.Nebenrechte32`),
  Geschäftsführer (§§ 9, 39, `GewO.Voraussetzungen8` und `GewO.Geschaeftsfuehrer39`).
* Die Umrechnung von Tagessätzen in die Ersatzfreiheitsstrafe: Ist die Geldstrafe in Tagessätzen
  bemessen, zählt nur im Zusammentreffen mit einer Freiheitsstrafe auch ihre Ersatzfreiheitsstrafe
  mit (**Lesart** des Satzes „Bei Verhängung einer Freiheitsstrafe und einer Geldstrafe sind
  Freiheitsstrafe und Ersatzfreiheitsstrafe zusammenzuzählen“; dazu wurde keine Rechtsprechung
  abgefragt, die Abfrage zu § 1 betraf § 13 nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 5, 13, 16, 94, 339 GewO, VwGH Ra 2024/04/0338 | `ausschluss_geht_vor`, `freies_gewerbe_nur_anmeldung`, `grenze_drei_monate`

namespace AustrianLawLean.GewO.Gewerbe

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gewerbsmäßigkeit (§ 1) -/

/-- Eine Tätigkeit. -/
structure Taetigkeit where
  /-- § 1 Abs 3: auf eigene Rechnung und Gefahr (nicht als Dienstnehmer). -/
  selbstaendig : Bool
  /-- § 1 Abs 2: regelmäßig betrieben. -/
  regelmaessig : Bool := false
  /-- § 1 Abs 4 Satz 1: einmalige Handlung, aus den Umständen auf die Absicht der Wiederholung
      zu schließen, oder die längere Zeit erfordert. -/
  einmaligMitWiederholungOderLaenger : Bool := false
  /-- § 1 Abs 2: Absicht, einen Ertrag oder sonstigen wirtschaftlichen Vorteil zu erzielen. -/
  ertragsabsicht : Bool
  /-- § 1 Abs 1: gesetzlich verboten. -/
  gesetzlichVerboten : Bool := false
  deriving DecidableEq, Repr

/-- § 1 Abs 2 bis 4: gewerbsmäßig ausgeübt. -/
def gewerbsmaessig (t : Taetigkeit) : Bool :=
  t.selbstaendig && (t.regelmaessig || t.einmaligMitWiederholungOderLaenger) && t.ertragsabsicht

/-! ## Ausnahmen (§ 2) und Einteilung (§§ 5, 94) -/

/-- Eine Auswahl der Ausnahmen des § 2 Abs 1 (nach Ziffer). -/
inductive Ausnahme where
  /-- Z 1: Land- und Forstwirtschaft. -/
  | landUndForstwirtschaft
  /-- Z 2: Nebengewerbe der Land- und Forstwirtschaft. -/
  | nebengewerbeLandForst
  /-- Z 7: literarische Tätigkeit, schöne Künste, Selbstverlag der Urheber. -/
  | kunstUndLiteratur
  /-- Z 8: Verrichtungen einfachster Art gegen Stunden- oder Taglohn oder Werksentgelt. -/
  | einfachsteVerrichtungen
  /-- Z 12: Privatunterricht und Erziehung. -/
  | privatunterricht
  /-- Eine andere Ziffer des § 2 Abs 1 (Z 3 bis 6, 9 bis 11, 13 ff.). -/
  | sonstigeZiffer
  deriving DecidableEq, Repr

/-- Ausdrücklich angeführt: als reglementiertes Gewerbe (Ziffer von § 94) oder Teilgewerbe (§ 31). -/
inductive Angefuehrt where
  | reglementiert (ziffer : Nat)
  | teilgewerbe
  deriving DecidableEq, Repr

/-- Die Ziffern, die in § 94 GewO stehen: 2 bis 82 ohne die aufgehobenen Ziffern 9, 17, 20, 44, 57
    und 60 (Ziffer 1 ist ebenfalls aufgehoben). Stand 4. Dezember 2026. -/
def reglementiertZiffern : List Nat :=
  (List.range 83).filter fun z => 2 ≤ z && ![9, 17, 20, 44, 57, 60].contains z

/-- Einige Ziffern zum Wiedererkennen (§ 94 Z 22, 26, 35, 46, 74). -/
def zFriseur : Nat := 22
def zGastgewerbe : Nat := 26
def zImmobilientreuhaender : Nat := 35
def zLebensUndSozialberatung : Nat := 46
def zUnternehmensberatung : Nat := 74

/-- Einordnung nach §§ 1, 2, 5. -/
inductive Einordnung where
  /-- § 1 Abs 1 und 2: nicht gewerbsmäßig, die GewO gilt nicht. -/
  | nichtGewerbsmaessig
  /-- § 1 Abs 1: gesetzlich verboten, die GewO gilt nicht. -/
  | gesetzlichVerboten
  /-- § 2 Abs 1: von der GewO ausgenommen. -/
  | ausgenommen (a : Ausnahme)
  /-- § 5 Abs 2: freies Gewerbe. -/
  | freiesGewerbe
  /-- § 94: reglementiertes Gewerbe mit der Ziffer. -/
  | reglementiertesGewerbe (ziffer : Nat)
  /-- § 31: Teilgewerbe. -/
  | teilgewerbe
  /-- Eine Ziffer, die nicht (mehr) in § 94 steht, wird als nicht angeführt angesehen: Ergebnis
      „nicht modelliert“ statt „frei“. -/
  | ziffernichtImModell (ziffer : Nat)
  deriving DecidableEq, Repr

/-- § 1, § 2, § 5 Abs 2: Einordnung einer Tätigkeit. Die Ausnahme (`ausnahme`) und die ausdrückliche
    Nennung (`angefuehrt`) sind Parameter des Sachverhalts. -/
def einordnung (t : Taetigkeit) (ausnahme : Option Ausnahme) (angefuehrt : Option Angefuehrt) :
    Einordnung :=
  if !gewerbsmaessig t then .nichtGewerbsmaessig
  else if t.gesetzlichVerboten then .gesetzlichVerboten
  else match ausnahme with
    | some a => .ausgenommen a
    | none => match angefuehrt with
      | none => .freiesGewerbe
      | some .teilgewerbe => .teilgewerbe
      | some (.reglementiert z) =>
        if reglementiertZiffern.contains z then .reglementiertesGewerbe z else .ziffernichtImModell z

/-- § 5 Abs 2 und § 16 Abs 1: ob ein Befähigungsnachweis nötig ist (`none`: die GewO gilt nicht,
    die Frage stellt sich nicht oder das Modell weiß es nicht). Die Befreiung der Industriebetriebe
    (§ 7 Abs 5) ist hier nicht berücksichtigt; dafür `GewO.Befaehigung17.nachweisNoetig`. -/
def befaehigungsnachweis : Einordnung → Option Bool
  | .freiesGewerbe => some false
  | .reglementiertesGewerbe _ => some true
  | .teilgewerbe => some true
  | _ => none

/-! ## Ausschlussgründe (§ 13) -/

/-- Eine Geldstrafe: nicht verhängt, in Tagessätzen oder nicht in Tagessätzen bemessen. Die
    Ersatzfreiheitsstrafe in Tagen. -/
inductive Geldstrafe where
  | keine
  | inTagessaetzen (tagessaetze ersatzfreiheitsstrafeTage : Nat)
  | nichtInTagessaetzen (ersatzfreiheitsstrafeTage : Nat)
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung (§ 13 Abs 1). -/
structure Verurteilung where
  /-- Z 1 lit a: wegen eines der aufgezählten Delikte (§§ 153d, 153e, 156 bis 159 StGB). -/
  listendelikt : Bool := false
  freiheitsstrafeTage : Nat := 0
  geldstrafe : Geldstrafe := .keine
  /-- Z 2: Die Verurteilung ist getilgt. -/
  getilgt : Bool := false
  /-- § 13 Abs 1 letzter Satz: `none`: verwirklicht im Inland; sonst im Ausland, mit der Wertung, ob der Tatbestand vergleichbar ist. -/
  ausland : Option Wertung := none
  deriving DecidableEq, Repr

/-- Ob ein Tatbestand zählt: im Inland (`none`) ja, im Ausland nach der Wertung der Vergleichbarkeit. -/
def vergleichbar13 : Option Wertung → Wertung
  | none => .ja
  | some w => w

/-- § 13 Abs 1 Z 1 lit b: Die Tage, die für „mehr als drei Monate Freiheitsstrafe“ zählen: die
    Freiheitsstrafe, dazu die Ersatzfreiheitsstrafe einer nicht in Tagessätzen bemessenen Geldstrafe,
    und bei einer Geldstrafe in Tagessätzen nur dann, wenn auch eine Freiheitsstrafe verhängt wurde. -/
def freiheitTage (v : Verurteilung) : Nat :=
  v.freiheitsstrafeTage +
  match v.geldstrafe with
  | .keine => 0
  | .inTagessaetzen _ e => if v.freiheitsstrafeTage > 0 then e else 0
  | .nichtInTagessaetzen e => e

/-- § 13 Abs 1 Z 1: Delikt der lit a oder Strafe über der Schwelle der lit b. -/
def schwelle13 (v : Verurteilung) : Bool :=
  v.listendelikt || decide (90 < freiheitTage v) ||
    match v.geldstrafe with
    | .inTagessaetzen n _ => decide (180 < n)
    | _ => false

/-- § 13 Abs 1: Die Verurteilung schließt fest von der Gewerbeausübung aus (`false` heißt nicht ‚nein‘, wenn die Vergleichbarkeit einer ausländischen Tat offen ist, siehe `schliesstAusOffen`). Ein Monat gilt
    als dreißig Tage: „drei Monate übersteigenden“ heißt mehr als 90 Tage. -/
def schliesstAus (v : Verurteilung) : Bool :=
  !v.getilgt && decide (vergleichbar13 v.ausland = .ja) && schwelle13 v

/-- Ob die Verurteilung ausschlösse, die Vergleichbarkeit der ausländischen Tat aber offen ist. -/
def schliesstAusOffen (v : Verurteilung) : Bool :=
  !v.getilgt && decide (vergleichbar13 v.ausland = .offen) && schwelle13 v

/-- § 13 Abs 2: Bestrafung durch eine Finanzstrafbehörde wegen Schmuggels, Abgabenhinterziehung und
    ähnlicher Vergehen. Geldstrafe in Cent. -/
structure Finanzvergehen where
  geldstrafeCent : Nat
  zusaetzlichFreiheitsstrafe : Bool := false
  jahreSeitBestrafung : Nat
  /-- § 13 Abs 2 letzter Satz: `none`: im Inland; sonst im Ausland, mit der Wertung der Vergleichbarkeit. -/
  ausland : Option Wertung := none

/-- § 13 Abs 2: die Voraussetzungen der Geldstrafe und der Frist. -/
def finanzSchwelle (f : Finanzvergehen) : Bool :=
  (decide (72600 < f.geldstrafeCent) || f.zusaetzlichFreiheitsstrafe) && decide (f.jahreSeitBestrafung < 5)

/-- § 13 Abs 2: „Geldstrafe von mehr als 726 €“ (72 600 Cent) oder neben einer Geldstrafe eine
    Freiheitsstrafe, und „noch nicht fünf Jahre vergangen“. -/
def finanzAusschluss (f : Finanzvergehen) : Bool :=
  decide (vergleichbar13 f.ausland = .ja) && finanzSchwelle f

/-- Ob das Finanzvergehen ausschlösse, die Vergleichbarkeit aber offen ist. -/
def finanzAusschlussOffen (f : Finanzvergehen) : Bool :=
  decide (vergleichbar13 f.ausland = .offen) && finanzSchwelle f

/-- Die Ausschlussgründe nach § 13 (für die Nachsicht). -/
inductive Grund13 where
  /-- § 13 Abs 1: Verurteilung. -/
  | verurteilung
  /-- § 13 Abs 2: Finanzstrafe. -/
  | finanzstrafe
  /-- § 13 Abs 3: Insolvenz eines Rechtsträgers. -/
  | insolvenzRechtstraeger
  /-- § 13 Abs 4: Insolvenz bei Vermittlungsgewerben. -/
  | insolvenzVermittlung
  /-- § 13 Abs 5: maßgebender Einfluss. -/
  | massgebenderEinfluss
  /-- § 13 Abs 6: Entziehung oder Verlustigerklärung. -/
  | entziehung
  /-- § 13 Abs 8: fünfjährige Sperre. -/
  | sperreAbs8
  deriving DecidableEq, Repr

/-- Von welchen Gewerben ein Ausschluss gilt. -/
inductive Umfang13 where
  | jedesGewerbe
  /-- § 13 Abs 1 Satz 2: nur das Gastgewerbe. -/
  | gastgewerbe
  | nurVersicherungsvermittlung
  /-- Gewerbe mit Versicherungs- oder Kreditvermittlung. -/
  | versicherungsUndKreditvermittlung
  | nichtAusDiesemAbsatz
  deriving DecidableEq, Repr

/-- Ob das Gewerbe Vermittlungstätigkeiten beinhaltet (§ 13 Abs 4, 5 und 7). -/
inductive Vermittlung13 where
  | keine
  | versicherung
  | kredit
  | beides
  deriving DecidableEq, Repr

/-- Ein festgestellter oder möglicher Ausschluss nach § 13 Abs 1 Satz 2 oder Abs 3 bis 8. Die Rechnung steht in `GewO.Nachsicht26`. Ist über eine Nachsicht (§§ 26, 27) entschieden, steht der Grund
    nicht mehr in der Liste. -/
structure Sperre13 where
  grund : Grund13
  umfang : Umfang13
  /-- Ob der Grund vorliegt (bei ausländischen Tatbeständen die Vergleichbarkeit). -/
  steht : Wertung
  deriving DecidableEq, Repr

/-- Ob der Umfang des Ausschlusses das Gewerbe erfaßt; ohne Angabe zur Vermittlung bleibt es offen. -/
def trifft13 (e : Einordnung) (v : Option Vermittlung13) : Umfang13 → Wertung
  | .jedesGewerbe => .ja
  | .gastgewerbe => .ofBool (decide (e = .reglementiertesGewerbe zGastgewerbe))
  | .nurVersicherungsvermittlung => match v with
    | none => .offen
    | some i => .ofBool (decide (i = .versicherung ∨ i = .beides))
  | .versicherungsUndKreditvermittlung => match v with
    | none => .offen
    | some i => .ofBool (decide (i ≠ .keine))
  | .nichtAusDiesemAbsatz => .nein

/-- Alle Ausschlussgründe, die das Modell kennt. Gründe, von denen Nachsicht erteilt wurde (§§ 26, 27), werden nicht angeführt. -/
structure Ausschluss where
  verurteilungen : List Verurteilung := []
  finanzvergehen : List Finanzvergehen := []
  /-- § 13 Abs 3: Insolvenzverfahren mangels Vermögens nicht eröffnet, und die Einsichtsfrist der
      Insolvenzdatei läuft noch. -/
  insolvenzMangelsVermoegenUndEinsichtLaeuft : Bool := false
  /-- Ausschlüsse nach § 13 Abs 1 Satz 2 und Abs 3 (Ausland) bis 8. -/
  weitere : List Sperre13 := []
  /-- Vermittlungstätigkeiten des Gewerbes; `none`: nicht angegeben. -/
  vermittlungInhalt : Option Vermittlung13 := none

/-- Ob ein Ausschluss von jedem Gewerbe feststeht. `false` heißt nicht ‚nein‘: Ausschlüsse von einzelnen Gewerben und offene Vergleichbarkeiten zeigt `ausschlussW`. -/
def ausgeschlossen (a : Ausschluss) : Bool :=
  a.verurteilungen.any schliesstAus || a.finanzvergehen.any finanzAusschluss ||
  a.insolvenzMangelsVermoegenUndEinsichtLaeuft ||
  a.weitere.any (fun s => decide (s.umfang = .jedesGewerbe ∧ s.steht = .ja))

/-- Ob ein Ausschluss für dieses Gewerbe feststeht. -/
def ausschlussFest (e : Einordnung) (a : Ausschluss) : Bool :=
  ausgeschlossen a || a.weitere.any (fun s => decide (Wertung.und s.steht (trifft13 e a.vermittlungInhalt s.umfang) = .ja))

/-- Ob ein Ausschluss für dieses Gewerbe möglich, aber nicht entschieden ist. -/
def ausschlussMoeglich (e : Einordnung) (a : Ausschluss) : Bool :=
  a.verurteilungen.any schliesstAusOffen || a.finanzvergehen.any finanzAusschlussOffen ||
  a.weitere.any (fun s => decide (Wertung.und s.steht (trifft13 e a.vermittlungInhalt s.umfang) = .offen))

/-- Ob die Person von diesem Gewerbe ausgeschlossen ist. -/
def ausschlussW (e : Einordnung) (a : Ausschluss) : Wertung :=
  if ausschlussFest e a then .ja else if ausschlussMoeglich e a then .offen else .nein

/-! ## Ausübung -/

/-- Ergebnis: Was steht der Ausübung nach Anmeldung, Befähigung und Ausschlussgründen entgegen? -/
inductive Ausuebung where
  /-- Die GewO gilt nicht (nicht gewerbsmäßig, verboten, ausgenommen) oder das Modell weiß es nicht. -/
  | gewerbeordnungGiltNicht
  | ausgeschlossen
  | befaehigungsnachweisFehlt
  | anmeldungFehlt
  /-- Alles andere ist erfüllt, aber ob ein Ausschluss besteht, ist nicht entschieden. -/
  | ausschlussOffen
  /-- Angemeldet, befähigt und kein Ausschlussgrund. Ob schon begonnen werden darf, sagt das nicht: Bei § 95-Gewerben und bei Gewerben mit Eintragung im Register rechnet `GewO.Anmeldung339.darfBeginnen`. -/
  | anmeldungBefaehigungUndKeinAusschluss
  deriving DecidableEq, Repr

/-- §§ 5, 13, 16, 339: Prüft bei freien und reglementierten Gewerben nur, ob ein Ausschlussgrund vorliegt, der Befähigungsnachweis (falls nötig; oder ein Geschäftsführer) fehlt oder das Gewerbe nicht angemeldet ist.
    Den Beginn der Ausübung bei § 95-Gewerben und bei Eintragungsgewerben rechnet `GewO.Anmeldung339.darfBeginnen`. -/
def ausuebung (e : Einordnung) (a : Ausschluss) (befaehigung angemeldet : Bool) : Ausuebung :=
  match befaehigungsnachweis e with
  | none => .gewerbeordnungGiltNicht
  | some noetig =>
    if ausschlussW e a = .ja then .ausgeschlossen
    else if noetig && !befaehigung then .befaehigungsnachweisFehlt
    else if !angemeldet then .anmeldungFehlt
    else if ausschlussW e a = .offen then .ausschlussOffen
    else .anmeldungBefaehigungUndKeinAusschluss

/-- Wer von jedem Gewerbe ausgeschlossen ist, darf nie ausüben. Hat die Behörde Nachsicht erteilt (§§ 26, 27), ist der Grund, den sie betrifft, aufgehoben und steht nicht in der Eingabe. -/
theorem ausschluss_geht_vor (e : Einordnung) (a : Ausschluss) (h : ausgeschlossen a = true)
    (b m : Bool) : ausuebung e a b m ≠ .anmeldungBefaehigungUndKeinAusschluss := by
  have hw : ausschlussW e a = .ja := by simp [ausschlussW, ausschlussFest, h]
  unfold ausuebung
  split <;> simp [hw]

/-- Ausgeübt werden darf nur, wenn ein Ausschluss für dieses Gewerbe verneint ist. -/
theorem darf_nur_ohne_ausschluss (e : Einordnung) (a : Ausschluss) (b m : Bool)
    (h : ausuebung e a b m = .anmeldungBefaehigungUndKeinAusschluss) : ausschlussW e a = .nein := by
  unfold ausuebung at h
  split at h
  · simp at h
  · cases hw : ausschlussW e a <;> simp_all <;> split at h <;> simp_all <;> split at h <;> simp_all

/-- § 13 Abs 1 und 2 mit Auslandstat: Offen ist nur, was bei bejahter Vergleichbarkeit ausschlösse. -/
theorem vergleichbarkeit_offen :
    schliesstAusOffen { freiheitsstrafeTage := 91, ausland := some .offen } = true ∧
    schliesstAusOffen { freiheitsstrafeTage := 91, ausland := some .ja } = false ∧
    finanzAusschlussOffen { geldstrafeCent := 100000, jahreSeitBestrafung := 4, ausland := some .offen } = true ∧
    finanzAusschlussOffen { geldstrafeCent := 100000, jahreSeitBestrafung := 4, ausland := some .ja } = false ∧
    finanzAusschlussOffen { geldstrafeCent := 100000, jahreSeitBestrafung := 4 } = false ∧
    finanzAusschlussOffen { geldstrafeCent := 100, jahreSeitBestrafung := 4, ausland := some .offen } = false ∧
    finanzSchwelle { geldstrafeCent := 100000, jahreSeitBestrafung := 4 } = true := by decide

/-- § 13: welche Gewerbe ein Ausschluss je nach Umfang erfasst. -/
theorem umfang_erfasst :
    trifft13 .freiesGewerbe none .jedesGewerbe = .ja ∧
    trifft13 (.reglementiertesGewerbe zGastgewerbe) none .gastgewerbe = .ja ∧
    trifft13 (.reglementiertesGewerbe zImmobilientreuhaender) none .gastgewerbe = .nein ∧
    trifft13 (.ziffernichtImModell zGastgewerbe) none .gastgewerbe = .nein ∧
    trifft13 .freiesGewerbe none .nurVersicherungsvermittlung = .offen ∧
    trifft13 .freiesGewerbe (some .versicherung) .nurVersicherungsvermittlung = .ja ∧
    trifft13 .freiesGewerbe (some .beides) .nurVersicherungsvermittlung = .ja ∧
    trifft13 .freiesGewerbe (some .kredit) .nurVersicherungsvermittlung = .nein ∧
    trifft13 .freiesGewerbe (some .keine) .nurVersicherungsvermittlung = .nein ∧
    trifft13 .freiesGewerbe none .versicherungsUndKreditvermittlung = .offen ∧
    trifft13 .freiesGewerbe (some .versicherung) .versicherungsUndKreditvermittlung = .ja ∧
    trifft13 .freiesGewerbe (some .kredit) .versicherungsUndKreditvermittlung = .ja ∧
    trifft13 .freiesGewerbe (some .keine) .versicherungsUndKreditvermittlung = .nein ∧
    trifft13 .freiesGewerbe none .nichtAusDiesemAbsatz = .nein := by decide

/-- Jeder Grund allein schließt von jedem Gewerbe aus; ein verneinter oder auf das Gastgewerbe beschränkter nicht. -/
theorem jeder_grund_allein :
    ausgeschlossen { verurteilungen := [{ freiheitsstrafeTage := 91 }] } = true ∧
    ausgeschlossen { finanzvergehen := [{ geldstrafeCent := 100000, jahreSeitBestrafung := 1 }] } = true ∧
    ausgeschlossen { weitere := [⟨.sperreAbs8, .jedesGewerbe, .ja⟩] } = true ∧
    ausgeschlossen { weitere := [⟨.sperreAbs8, .jedesGewerbe, .nein⟩] } = false ∧
    ausgeschlossen { weitere := [⟨.verurteilung, .gastgewerbe, .ja⟩] } = false := by decide

/-- § 13: fest, offen und verneint für das konkrete Gewerbe. -/
theorem ausschluss_fuer_das_gewerbe :
    let gast : Einordnung := .reglementiertesGewerbe zGastgewerbe
    let sperre (w : Wertung) : Ausschluss := { weitere := [⟨.verurteilung, .gastgewerbe, w⟩] }
    let vermittlung (w : Wertung) : Ausschluss :=
      { weitere := [⟨.insolvenzVermittlung, .nurVersicherungsvermittlung, w⟩] }
    ausschlussW gast (sperre .ja) = .ja ∧
    ausschlussW gast (sperre .offen) = .offen ∧
    ausschlussW gast (sperre .nein) = .nein ∧
    ausschlussW .freiesGewerbe (sperre .ja) = .nein ∧
    ausschlussW .freiesGewerbe (sperre .offen) = .nein ∧
    ausschlussW .freiesGewerbe (vermittlung .ja) = .offen ∧
    ausschlussW .freiesGewerbe (vermittlung .nein) = .nein ∧
    ausschlussW gast { verurteilungen := [{ freiheitsstrafeTage := 91, ausland := some .offen }] } = .offen ∧
    ausschlussW gast { finanzvergehen :=
      [{ geldstrafeCent := 100000, jahreSeitBestrafung := 1, ausland := some .offen }] } = .offen ∧
    ausschlussMoeglich gast { verurteilungen := [{ freiheitsstrafeTage := 91 }] } = false ∧
    ausschlussMoeglich gast { finanzvergehen := [{ geldstrafeCent := 100000, jahreSeitBestrafung := 1 }] } = false := by
  decide

/-- Beim freien Gewerbe zählt nur Anmeldung und Ausschlussgrund, nie der Befähigungsnachweis. -/
theorem freies_gewerbe_nur_anmeldung (a : Ausschluss) (b m : Bool) :
    ausuebung .freiesGewerbe a b m =
      (if ausschlussW .freiesGewerbe a = .ja then .ausgeschlossen else if !m then .anmeldungFehlt
       else if ausschlussW .freiesGewerbe a = .offen then .ausschlussOffen else .anmeldungBefaehigungUndKeinAusschluss) := by
  simp [ausuebung, befaehigungsnachweis]

/-- Der Befähigungsnachweis fehlt nie bei einem freien Gewerbe. -/
theorem frei_nie_befaehigungsnachweis_fehlt (a : Ausschluss) (b m : Bool) :
    ausuebung .freiesGewerbe a b m ≠ .befaehigungsnachweisFehlt := by
  unfold ausuebung
  simp only [befaehigungsnachweis]
  cases b <;> cases m <;> cases ausschlussW .freiesGewerbe a <;> simp

/-- Selbständig, regelmäßig, mit Ertragsabsicht: gewerbsmäßig. Das gilt unabhängig davon, ob daneben
    ein Dienstverhältnis besteht (ein solches Merkmal kennt § 1 nicht). -/
theorem nebenberuf_websites :
    gewerbsmaessig { selbstaendig := true, regelmaessig := true, ertragsabsicht := true } = true ∧
    einordnung { selbstaendig := true, regelmaessig := true, ertragsabsicht := true } none none
      = .freiesGewerbe := by decide

/-- Einmalige Handlung: gewerbsmäßig nur bei Wiederholungsabsicht oder längerer Dauer (Abs 4). -/
theorem einmalige_handlung :
    gewerbsmaessig { selbstaendig := true, ertragsabsicht := true } = false ∧
    gewerbsmaessig { selbstaendig := true, einmaligMitWiederholungOderLaenger := true,
                     ertragsabsicht := true } = true := by decide

/-- Ohne Ertragsabsicht, ohne Selbständigkeit oder ohne Regelmäßigkeit: nicht gewerbsmäßig. -/
theorem nicht_gewerbsmaessig :
    gewerbsmaessig { selbstaendig := true, regelmaessig := true, ertragsabsicht := false } = false ∧
    gewerbsmaessig { selbstaendig := false, regelmaessig := true, ertragsabsicht := true } = false := by
  decide

/-- Alle Einordnungen. -/
theorem einordnungen :
    let t : Taetigkeit := { selbstaendig := true, regelmaessig := true, ertragsabsicht := true }
    einordnung { t with ertragsabsicht := false } none none = .nichtGewerbsmaessig ∧
    einordnung { t with gesetzlichVerboten := true } none none = .gesetzlichVerboten ∧
    einordnung t (some .kunstUndLiteratur) none = .ausgenommen .kunstUndLiteratur ∧
    einordnung t none none = .freiesGewerbe ∧
    einordnung t none (some (.reglementiert zUnternehmensberatung))
      = .reglementiertesGewerbe 74 ∧
    einordnung t none (some .teilgewerbe) = .teilgewerbe ∧
    einordnung t none (some (.reglementiert 9)) = .ziffernichtImModell 9 := by decide

/-- Aufgehobene Ziffern stehen nicht in der Liste, Ziffer 74 schon; es sind 75 Ziffern. -/
theorem ziffern :
    reglementiertZiffern.contains 74 = true ∧ reglementiertZiffern.contains 44 = false ∧
    reglementiertZiffern.length = 75 := by decide

/-- Befähigungsnachweis nach Einordnung. -/
theorem befaehigung_beispiele :
    befaehigungsnachweis .freiesGewerbe = some false ∧
    befaehigungsnachweis (.reglementiertesGewerbe 26) = some true ∧
    befaehigungsnachweis .nichtGewerbsmaessig = none := by decide

/-- Die Ausübung in allen Ausgängen. -/
theorem ausuebung_ausgaenge :
    ausuebung .freiesGewerbe {} false true = .anmeldungBefaehigungUndKeinAusschluss ∧
    ausuebung .freiesGewerbe {} false false = .anmeldungFehlt ∧
    ausuebung (.reglementiertesGewerbe 74) {} false true = .befaehigungsnachweisFehlt ∧
    ausuebung (.reglementiertesGewerbe 74) {} true true = .anmeldungBefaehigungUndKeinAusschluss ∧
    ausuebung .freiesGewerbe { insolvenzMangelsVermoegenUndEinsichtLaeuft := true } true true
      = .ausgeschlossen ∧
    ausuebung .nichtGewerbsmaessig {} true true = .gewerbeordnungGiltNicht := by decide

/-- § 13 Abs 1 Z 1 lit b: 90 Tage Freiheitsstrafe schließen nicht aus, 91 Tage ja; 180
    Tagessätze nicht, 181 ja. -/
theorem grenze_drei_monate :
    schliesstAus { freiheitsstrafeTage := 90 } = false ∧
    schliesstAus { freiheitsstrafeTage := 91 } = true ∧
    schliesstAus { geldstrafe := .inTagessaetzen 180 90 } = false ∧
    schliesstAus { geldstrafe := .inTagessaetzen 181 91 } = true ∧
    schliesstAus { listendelikt := true, freiheitsstrafeTage := 1 } = true ∧
    schliesstAus { freiheitsstrafeTage := 365, getilgt := true } = false := by decide

/-- Freiheitsstrafe und Ersatzfreiheitsstrafe werden zusammengezählt: 60 Tage Freiheitsstrafe und 40
    Tage Ersatzfreiheitsstrafe schließen aus, 60 allein nicht. -/
theorem zusammenzaehlen :
    schliesstAus { freiheitsstrafeTage := 60, geldstrafe := .inTagessaetzen 80 40 } = true ∧
    schliesstAus { freiheitsstrafeTage := 60 } = false ∧
    schliesstAus { geldstrafe := .nichtInTagessaetzen 91 } = true := by decide

/-- § 13 Abs 2: genau 726 Euro schließen nicht aus, 726,01 Euro ja; nach fünf Jahren nicht mehr. -/
theorem finanzvergehen_grenzen :
    finanzAusschluss { geldstrafeCent := 72600, jahreSeitBestrafung := 1 } = false ∧
    finanzAusschluss { geldstrafeCent := 72601, jahreSeitBestrafung := 1 } = true ∧
    finanzAusschluss { geldstrafeCent := 72601, jahreSeitBestrafung := 5 } = false ∧
    finanzAusschluss { geldstrafeCent := 100, zusaetzlichFreiheitsstrafe := true,
                       jahreSeitBestrafung := 0 } = true := by decide

end AustrianLawLean.GewO.Gewerbe
