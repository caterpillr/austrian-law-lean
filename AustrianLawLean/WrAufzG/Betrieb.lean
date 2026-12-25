import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Wiener Aufzugsgesetz 2006: Betriebskontrollen, Notbefreiung, Sperre, Wärter und Strafe (§§ 12 bis 15, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landesrecht, Fassung vom 25. Dezember 2026 (Gesetzesnummer 20000022), CC BY 4.0. §§ 12 bis 15
(`LWI40016316`, `LWI40016317`, `LWI40016318`, `LWI40016319`), gültig ab 14. November 2023 (LGBl. Nr. 28/2023); § 20
(`LWI40013217`, ab 1. Jänner 2019). Bauordnung für Wien, § 135 (`LWI40018422`; Abs 1 mit den Fassungen 2019 und Anfang 2026 verglichen).

Zitate (wörtlich):
* **§ 12 Abs 8:** „Die Betriebskontrolle ist grundsätzlich an jedem Betriebstag vorzunehmen.“ Abs 8a: „Der Zeitabstand zwischen
  zwei Betriebskontrollen kann auf höchstens eine Woche erstreckt werden“. Abs 8b: „kann das Prüfintervall auf viermal jährlich
  erstreckt werden, wobei der Zeitabstand zwischen zwei Betriebskontrollen vier Monate nicht überschreiten darf“.
* **§ 12 Abs 10:** „dass im oder auf dem Lastträger eingeschlossenen Personen unverzüglich befreit werden, wobei die
  Befreiungsmaßnahme spätestens 30 Minuten nach Abgabe des Notrufs zu beginnen hat“.
* **§ 13 Abs 1:** „Solche Aufzüge dürfen erst nach Behebung der Mängel oder Gebrechen und Durchführung einer neuerlichen
  Betriebskontrolle wieder benützt werden.“
* **§ 13 Abs 3a:** „Sofern augenscheinlich keine Gefahr für das Leben oder die Gesundheit von Menschen besteht, kann von der
  sofortigen Verhängung einer Sperre abgesehen werden.“
* **§ 14 Abs 1:** „Der Aufzugswärter oder die Aufzugswärterin muss mindestens 18 Jahre alt, geistig, körperlich und fachlich
  geeignet und verlässlich sein.“
* **§ 15 Abs 6 Z 3:** „muss spätestens nach 60 Minuten eine Fehlermeldung an die Fernüberwachungszentrale erfolgen“.
* **§ 20 Abs 1:** „Übertretungen der Vorschriften dieses Gesetzes und der auf Grund dieses Gesetzes erlassenen
  Durchführungsverordnungen sind nach den Strafbestimmungen der Bauordnung für Wien zu bestrafen.“
* **§ 135 Abs 1 BO für Wien:** „mit Geld bis zu 50.000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu
  zwei Wochen, bestraft“.

## Annahmen und Lesarten

1. **Die Erstreckungsfälle des § 12 Abs 8a.** Bei Personenaufzügen nennen die Buchstaben a, b ‚oder‘ c je für sich ausreichende
   Ausstattungen. Die Ausstattungen selbst sind Tatsachen der Anlage (Eingaben).
2. **„Kann erstreckt werden“.** `hoechstabstand` gibt den längsten Abstand, den der Text zulässt, nicht den, den der
   Aufzugsprüfer ins Aufzugsbuch einträgt (Abs 9), und nicht die Fristen der Betriebsanleitung (Abs 6).
3. **Absehen von der Sperre.** Ob „augenscheinlich keine Gefahr“ besteht, ist eine Wertung der Behörde (Eingabe). Abs 3a erlaubt
   nur das Absehen von der **sofortigen** Verhängung; die Sperre bleibt zu verhängen (Wortlaut Abs 3: „hat ... zu sperren“).
4. **Stichtag.** Gerechnet wird nur ab dem 14. November 2023 (§§ 12 bis 15) bzw. 1. Jänner 2019 (§ 20); davor `none`. Die früheren
   Fassungen der §§ 12 und 13 weichen ab (§ 13 Abs 3 ohne ‚mit Bescheid‘; § 12 ohne die Abs 3a, 3b und 8b in der gelesenen
   Form).
5. **Strafrahmen.** § 135 Abs 1 BO steht in den gelesenen Fassungen (ab 2014) unverändert bei 50 000 Euro. Ob § 135 Abs 3 BO
   (Gefahr für Leben oder Gesundheit) auch auf Übertretungen des Aufzugsgesetzes anzuwenden ist, ist offen (Lesart: Abs 3 spricht
   von ‚diesem Gesetz‘); seine Rahmen haben sich zwischen den Fassungen geändert und sind nicht modelliert.
6. **Treuhänderische Pflichtenträger.** Wer Betreiber ist, ist Tatfrage.

7. **Anwendungsbereich.** Die Anlage steht mit dem Bauwerk in kraftschlüssiger Verbindung und unterliegt keinen bundes- oder
   anderen landesgesetzlichen Regeln (§ 1 Abs 1); das ist vorausgesetzt.

## Geltungsbeginn

§§ 12 bis 15 gelten in der gelesenen Fassung ab 14. November 2023. Die Übergangsbestimmungen zur Novelle (§ 26) nennen
anhängige Verfahren und die Ausrüstung bestehender Treppenschrägaufzüge und offener Personenaufzüge (§ 9 Abs 16, § 12 Abs 3a Z 11,
Abs 3b Z 9), nicht die hier modellierten Regeln. § 21 Abs 5 lässt bei bestimmten bestehenden Aufzügen mit Fernnotrufsystem
Auflagen alter Bescheide wegfallen (nicht modelliert). § 14 (Alter, Verlässlichkeit, 24-Stunden-Aufzüge) hat in der Fassung
2020 denselben Inhalt (bis auf ‚Fahrkorb‘ statt ‚Lastträger‘). § 13 Abs 4 steht in den Fassungen davor nicht; er gilt ab dem
14. November 2023. Nach § 26 Abs 1 gelten für Verfahren, die an diesem Tag anhängig waren (etwa eine Sperre), die bisherigen
Bestimmungen; `sperre` setzt voraus, dass das Verfahren später begonnen hat.

## Rechtsprechung

LVwG Wien 3. November 2017, VGW-011/030/33336/2014 (ECLI:AT:LVWGWI:2017:VGW.011.030.33336.2014): Verstöße gegen das
Aufzugsgesetz werden als Übertretungen nach § 135 Abs 1 BO in Verbindung mit dem Aufzugsgesetz verfolgt (so der Spruch des
aufgehobenen Straferkenntnisses). Die Verständigungspflicht des Prüfers nach § 22 Abs 9 setzt einen festgestellten Mangel
voraus. LVwG Wien 15. Mai 2014, VGW-111/075/24345/2014 (ECLI:AT:LVWGWI:2014:VGW.111.075.24345.2014): Sperre wegen
fehlender Notrufverbindung nach § 13 Abs 3 Z 2 mit Bescheid; die Beschwerde wurde zurückgewiesen. LVwG Wien
4. Juni 2014, VGW-111/067/24347/2014 (ECLI:AT:LVWGWI:2014:VGW.111.067.24347.2014): ebenfalls Sperre nach § 13 Abs 3; die
Beschwerde wurde zurückgewiesen, weil die Sperre inzwischen rechtskräftig aufgehoben war (kein Rechtsschutzinteresse), aus
demselben Grund in VGW-111/075/24345/2014. Abfrage „AufzugsG Wr 2006 §13“ (Lvwg): diese zwei Treffer. Zu den Abständen der
Betriebskontrolle und zum Alter der Wärter wurde in den Suchwortabfragen nichts gefunden.

## Befunde

* Den Höchstabstand der Betriebskontrolle von vier Monaten gibt es nur, wenn alle fünf Voraussetzungen zusammentreffen
  (`vier_monate_nur_mit_allen`).
* Die Sperre ist nach dem Wortlaut verpflichtend; das Ermessen des Abs 3a betrifft nur den Zeitpunkt.

## Nicht modelliert

* Die Inhalte der Betriebskontrolle (§ 12 Abs 2 bis 7: Prüfpunkte, Meldung von Mängeln), Eintragung nach Abs 9.
* § 13 Abs 2 (Unfallmeldung und unfallbezogene Überprüfung).
* § 14 Abs 1 Sätze 2 bis 6 (Prüfung, Zeugnis, Erklärung), die Erreichbarkeit nach Abs 2 Sätze 1 und 2.
* § 15 Abs 2, 4, 5, 6 Z 1 und 2, 7 und 8 (Anforderungen an Zentrale und System, Widerruf der Bestellung).
* § 16 bis § 19 (Aufzugsprüfer, Berufsanerkennung, Behörde), § 21 (Übergang), § 24, § 25.
* Verjährung nach § 31 VStG und Tilgung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 12 bis 15, 20 Wiener Aufzugsgesetz 2006 (Betriebskontrolle, Notbefreiung, Sperre, Strafe) | `hoechstabstand`, `vier_monate_nur_mit_allen`, `sperre_immer_bei_grund`

namespace AustrianLawLean.WrAufzG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der gelesenen Fassung der §§ 12 bis 15 (LGBl. Nr. 28/2023). -/
def fassungAb : Datum := ⟨2023, 11, 14⟩

/-! ## Betriebskontrollen (§ 12 Abs 8 bis 8b) -/

/-- Längster zulässiger Abstand zwischen zwei Betriebskontrollen: jeder Betriebstag (Abs 8), höchstens eine Woche (Abs 8a),
    höchstens vier Monate bei viermal jährlich (Abs 8b). -/
inductive Abstand where
  | betriebstag
  | eineWoche
  | vierMonate
  deriving DecidableEq, Repr

/-- Anlagenart mit den Tatsachen, die Abs 8a nennt. -/
inductive Anlage where
  /-- Personenaufzug oder Hebeeinrichtung für Personen: Schachtumwehrung durchgehend (lit a sublit i), nicht durchgehend, aber
      Lastträger allseits geschlossen und Lastträgertüren mit Fehlschließsicherung (sublit ii), Schachttüren mit
      Fehlschließsicherung (lit b), Lastträgeröffnungen mit Türen oder Schutzeinrichtungen (lit c). -/
  | person (umwehrungDurchgehend geschlossenMitFehlschlussLasttraeger schachttuerenFehlschluss oeffnungenGesichert : Bool)
  | treppenschraeg
  /-- Güteraufzug (ohne Kleingüteraufzug): Schachttüren mit Fehlschließsicherung. -/
  | gueter (fehlschluss : Bool)
  /-- Kleingüteraufzug: mit Fehlschließsicherung, oder ohne sie mit Parapethöhe in Zentimetern. -/
  | kleinGueter (fehlschluss : Bool) (parapetCm : Nat)
  | fahrtreppeOderFahrsteig
  deriving DecidableEq, Repr

/-- § 12 Abs 8b Z 1 bis 5: die fünf Voraussetzungen der viermaligen Kontrolle, alle gleichzeitig. -/
structure FernVoraussetzungen where
  /-- Z 1: Fernüberwachungssystem und Maßnahmen nach § 15 Abs 1, 3, 5 und 6. -/
  fernueberwachung : Bool
  /-- Z 2: allseits geschlossener Lastträger mit Türen an allen Zugangsseiten. -/
  geschlossenMitTueren : Bool
  /-- Z 3: Fehlschließsicherung an allen Schachttürverriegelungen. -/
  fehlschlussAlle : Bool
  /-- Z 4: massive Aufzugsschächte. -/
  massiverSchacht : Bool
  /-- Z 5: unzerbrechliche Materialien und Glaselemente nach dem Stand der Wissenschaft. -/
  unzerbrechlich : Bool
  deriving DecidableEq, Repr

def FernVoraussetzungen.alle (f : FernVoraussetzungen) : Bool :=
  f.fernueberwachung && f.geschlossenMitTueren && f.fehlschlussAlle && f.massiverSchacht && f.unzerbrechlich

/-- § 12 Abs 8a: darf der Abstand auf eine Woche erstreckt werden? Die Parapethöhe: mindestens 50 cm (Z 4). -/
def wochenErstreckung : Anlage → Bool
  | .person durchgehend geschlossen schachttueren oeffnungen => durchgehend || geschlossen || schachttueren || oeffnungen
  | .treppenschraeg => true
  | .gueter f => f
  | .kleinGueter f parapet => f || decide (50 ≤ parapet)
  | .fahrtreppeOderFahrsteig => true

/-- § 12 Abs 8, 8a, 8b: längster zulässiger Abstand am Tag `stichtag`. Abs 8b gilt nur für Personenaufzüge und Hebeeinrichtungen
    für Personen. `none` vor der gelesenen Fassung. -/
def hoechstabstand (stichtag : Datum) (a : Anlage) (f : FernVoraussetzungen) : Option Abstand :=
  if stichtag.lt fassungAb then none
  else some (match a with
    | .person .. => if f.alle then .vierMonate else if wochenErstreckung a then .eineWoche else .betriebstag
    | _ => if wochenErstreckung a then .eineWoche else .betriebstag)

/-- § 12 Abs 10: eingeschlossene Personen sind **unverzüglich** zu befreien, die Befreiungsmaßnahme hat **spätestens** 30 Minuten
    nach Abgabe des Notrufs zu beginnen. 30 Minuten sind nur die äußerste Grenze; ob früher unverzüglich gewesen wäre, ist eine
    Wertung (`unverzueglich`). -/
def befreiungRechtzeitig (stichtag : Datum) (minutenNachNotruf : Nat) (unverzueglich : Wertung) : Option Wertung :=
  if stichtag.lt fassungAb then none else some (if 30 < minutenNachNotruf then .nein else unverzueglich)

/-- § 15 Abs 6 Z 3: Fehlermeldung an die Zentrale spätestens nach 60 Minuten. -/
def fehlermeldungRechtzeitig (stichtag : Datum) (minuten : Nat) : Option Bool :=
  if stichtag.lt fassungAb then none else some (decide (minuten ≤ 60))

/-- § 15 Abs 3 Z 2: die Eignungsprüfung des Fernnotruf- oder Fernüberwachungssystems ist längstens alle fünf Jahre zu
    wiederholen, außerdem nach wesentlichen Änderungen (dafür nennt der Text keine Frist: `offen`, solange die fünf Jahre nicht
    um sind). `offen` auch am Wochenende oder Feiertag nach dem rechnerischen Ende und vor der Fassung. -/
def systempruefungRechtzeitig (letzte tag : Datum) (wesentlicheAenderungSeither : Bool) : Wertung :=
  if tag.lt fassungAb then .offen
  else match rechtzeitigMitOderOhneVerschiebung (letzte.plusMonate 60) tag with
    | .nein => .nein
    | w => if wesentlicheAenderungSeither then .offen else w

/-! ## Außerbetriebnahme und Sperre (§ 13) -/

/-- § 13 Abs 1 Z 1 bis 3: muss der Aufzug unverzüglich außer Betrieb gesetzt werden? Die Pflicht trifft Prüfer, Betreiber, Wärter
    und Betreuungsperson. -/
def ausserBetriebZuSetzen (stichtag : Datum) (nichtBetriebssicherErkannt notrufDefekt kontrollenUnterlassen : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none
  else some (nichtBetriebssicherErkannt || notrufDefekt || kontrollenUnterlassen)

/-- § 13 Abs 1 letzter Satz: wieder benützt werden darf er erst nach Behebung **und** neuerlicher Betriebskontrolle. `some true`
    heißt nur, dass diese zwei Voraussetzungen des Abs 1 erfüllt sind; die Überprüfung vor der Wiederinbetriebnahme nach
    § 13 Abs 4 (`pruefungVorWiederinbetriebnahme`) kann dazukommen. -/
def wiederbenuetzbarNachAusserBetrieb (stichtag : Datum) (behoben neueKontrolle : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none else some (behoben && neueKontrolle)

/-- § 13 Abs 3 Z 1 bis 6: die Gründe einer Sperre. -/
inductive Sperrgrund where
  /-- Z 1: mangelhaft und nicht betriebssicher. -/
  | nichtBetriebssicher
  /-- Z 2: Gefahr oder unzumutbare Belästigung. -/
  | gefahrOderBelaestigung
  /-- Z 3: nicht vorschriftsmäßig überprüft. -/
  | nichtUeberprueft
  /-- Z 4: ohne Wärter oder Betreuungsunternehmen. -/
  | ohneWaerter
  /-- Z 5: vor der vollständig belegten Anzeige nach § 7 betrieben. -/
  | vorAnzeige
  /-- Z 6: Sicherheitsprüfung nach § 22 unterlassen oder Maßnahmen nicht fristgerecht. -/
  | sicherheitspruefung
  deriving DecidableEq, Repr

/-- Ausgang nach § 13 Abs 3 und 3a. -/
inductive Sperre where
  | keinGrund
  /-- Die Behörde hat mit Bescheid zu sperren, sofort. -/
  | sofortZuSperren
  /-- Grund liegt vor, augenscheinlich keine Gefahr: von der **sofortigen** Verhängung kann abgesehen werden. -/
  | aufschiebbar
  /-- Grund liegt vor, ob Gefahr besteht, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 3 und 3a. `ohneGefahr` = „augenscheinlich keine Gefahr für das Leben oder die Gesundheit“. `none` vor der Fassung. -/
def sperre (stichtag : Datum) (gruende : List Sperrgrund) (ohneGefahr : Wertung) : Option Sperre :=
  if stichtag.lt fassungAb then none
  else some (if gruende.isEmpty then .keinGrund
    else match ohneGefahr with
      | .ja => .aufschiebbar
      | .nein => .sofortZuSperren
      | .offen => .offen)

/-- § 13 Abs 3a Satz 2: ein nach Abs 3 gesperrter Aufzug darf erst nach der rechtskräftigen Aufhebung der Sperre benützt
    werden; das Gutachten oder die Behebung allein genügt nicht. -/
def benuetzbarNachSperre (stichtag : Datum) (aufhebungsbescheid rechtskraeftig : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none else some (aufhebungsbescheid && rechtskraeftig)

/-- § 13 Abs 3a Z 1 bis 4: die Belege zum Antrag auf Aufhebung. -/
inductive Beleg where
  | gutachten
  | waerterBestaetigung
  | anzeige
  | pruefBestaetigung
  deriving DecidableEq, Repr

def belegZu : Sperrgrund → Beleg
  | .nichtBetriebssicher | .gefahrOderBelaestigung | .nichtUeberprueft => .gutachten
  | .ohneWaerter => .waerterBestaetigung
  | .vorAnzeige => .anzeige
  | .sicherheitspruefung => .pruefBestaetigung

/-- § 13 Abs 4 Satz 1: meldepflichtig sind Abtragung, Wiederinbetriebnahme und eine Außerbetriebnahme, die über den Stichtag der
    nächsten regelmäßigen Überprüfung hinausgeht (Lesart: über den Stichtag, nicht erst über die drei Monate Überschreitung). -/
inductive Ereignis where
  | abtragung
  | stillstandBis (ende : Datum)
  | wiederinbetriebnahme
  deriving Repr

/-- `none` für Ereignisse vor dem 14. November 2023 (tag des Ereignisses): § 13 Abs 4 stand davor nicht im Gesetz. Ob jede Wiederinbetriebnahme gemeint ist, ist wie bei `pruefungVorWiederinbetriebnahme` offen; die
    Funktion folgt dem weiten Wortlaut. -/
def meldepflichtig (tag stichtagPruefung : Datum) (e : Ereignis) : Option Bool :=
  if tag.lt fassungAb then none
  else some (match e with
    | .abtragung => true
    | .wiederinbetriebnahme => true
    | .stillstandBis ende => stichtagPruefung.lt ende)

/-- § 13 Abs 4 letzter Satz: vor der Wiederinbetriebnahme ‚hat gleichzeitig‘ eine regelmäßige Überprüfung zu erfolgen. Ob der
    Satz nur für die Wiederinbetriebnahme nach einer meldepflichtigen Außerbetriebnahme gilt oder für jede, ist aus der Stellung
    offen; nach einem Stillstand über den Stichtag ist die Überprüfung jedenfalls nötig. -/
def pruefungVorWiederinbetriebnahme (tag : Datum) (ueberStichtag : Bool) : Wertung :=
  if tag.lt fassungAb then .offen else if ueberStichtag then .ja else .offen

/-! ## Wärter (§ 14) und Betreuungsunternehmen (§ 15 Abs 1) -/

/-- § 14 Abs 1 Satz 1: mindestens 18 Jahre alt, geeignet (geistig, körperlich, fachlich) und verlässlich. Eignung und
    Verlässlichkeit sind Wertungen. -/
def waerterGeeignet (alterInVollendetenJahren : Nat) (geeignet verlaesslich : Wertung) : Wertung :=
  if alterInVollendetenJahren < 18 then .nein else Wertung.und geeignet verlaesslich

/-- § 14 Abs 2 Satz 3: für Aufzüge, die täglich 24 Stunden in Betrieb stehen, darf nicht nur ein einziger Wärter mit der
    Notbefreiung beauftragt werden. `none`, wenn kein Wärter mit der Befreiung beauftragt ist (dann ein Unternehmen oder ein
    anderer Mangel, den diese Regel nicht beurteilt). -/
def waerterzahlZulaessig (rundUmDieUhr : Bool) (waerterFuerBefreiung : Nat) : Option Bool :=
  if waerterFuerBefreiung = 0 then none else some (!(rundUmDieUhr && decide (waerterFuerBefreiung = 1)))

/-- § 15 Abs 1: mit Betriebskontrollen oder Notbefreiung darf ein Betreuungsunternehmen nur beauftragt werden, wenn der
    Personenaufzug an ein Fernnotrufsystem angeschlossen ist (Z 1), Nachweis und letzter Prüfbericht im Aufzugsbuch liegen (Z 2) und
    das Unternehmen bestellt ist (Z 3). Z 1 nennt Personenaufzüge und Hebeeinrichtungen für Personen; die frühere Fassung nannte jeden
    Aufzug. Vor dem 14. November 2023: `none`. Notwendige Bedingungen, nicht die Bestellungsvoraussetzungen des Abs 3. -/
def betreuungZulaessig (stichtag : Datum) (fuerPersonen fernnotruf aufzugsbuchNachweis bestellt : Bool) : Option Bool :=
  if stichtag.lt fassungAb then none else some ((!fuerPersonen || fernnotruf) && aufzugsbuchNachweis && bestellt)

/-! ## Strafe (§ 20) -/

/-- Höchststrafe nach § 135 Abs 1 BO für Wien (über § 20 Abs 1): 50 000 Euro, Ersatzfreiheitsstrafe bis zu zwei Wochen. -/
structure Strafrahmen where
  maxGeldCent : Nat
  maxErsatzTage : Nat
  deriving DecidableEq, Repr

/-- § 20 Abs 1 mit § 135 Abs 1 BO. `none` vor 2019 (nicht modelliert) und wenn die Übertretung eine Gefahr für Leben oder
    Gesundheit bewirkt (§ 135 Abs 3 BO: Anwendung und Rahmen offen, Lesart 5). -/
def strafrahmen (tattag : Datum) (gefahrBewirkt : Bool) : Option Strafrahmen :=
  if tattag.lt ⟨2019, 1, 1⟩ || gefahrBewirkt then none else some ⟨5000000, 14⟩

/-- § 20 Abs 2: § 33a VStG (Beratung statt Strafe) findet nur auf Übertretungen des § 7 Abs 2 (Durchschrift ins Aufzugsbuch),
    § 11 Abs 3 (Gutachten und Mängelmeldung) und § 18 Abs 2 (Aufzugsbuch zur Einsicht) Anwendung. -/
inductive Uebertretung where
  | p7Abs2
  | p11Abs3
  | p18Abs2
  | andere
  deriving DecidableEq, Repr

def p33aAnwendbar (tattag : Datum) (u : Uebertretung) : Option Bool :=
  if tattag.lt ⟨2019, 1, 1⟩ then none else some (u != .andere)

/-! ## Sätze -/

/-- Vier Monate gibt es nur bei Personenaufzügen mit allen fünf Voraussetzungen des Abs 8b. -/
theorem vier_monate_nur_mit_allen (s : Datum) (a : Anlage) (f : FernVoraussetzungen)
    (h : hoechstabstand s a f = some .vierMonate) : f.alle = true ∧ ∃ d g sch o, a = .person d g sch o := by
  unfold hoechstabstand at h
  split at h
  · cases h
  · cases a with
    | person d g sch o =>
      simp only at h
      split at h
      · rename_i hf; exact ⟨hf, d, g, sch, o, rfl⟩
      · split at h <;> simp at h
    | _ => simp only at h; split at h <;> simp at h

/-- Ohne die Fernvoraussetzungen ist der Abstand nie länger als eine Woche. -/
theorem ohne_fern_hoechstens_woche (s : Datum) (a : Anlage) (f : FernVoraussetzungen) (h : f.alle = false) :
    hoechstabstand s a f ≠ some .vierMonate := by
  intro hv
  have := (vier_monate_nur_mit_allen s a f hv).1
  rw [h] at this
  cases this

/-- Ein Grund führt nie zu „kein Grund“: jede nicht leere Liste führt, ab der Fassung, zu einem Ausgang mit Sperre. Das
    Ermessen des Abs 3a kann nur den Zeitpunkt verschieben. -/
theorem sperre_immer_bei_grund (s : Datum) (g : Sperrgrund) (gs : List Sperrgrund) (w : Wertung)
    (h : s.lt fassungAb = false) : sperre s (g :: gs) w ≠ some .keinGrund := by
  unfold sperre
  rw [h]
  cases w <;> simp

/-- Genau die Gründe Z 1 bis 3 verlangen das Gutachten. -/
theorem gutachten_genau_bei_z1_bis_z3 (g : Sperrgrund) :
    belegZu g = .gutachten ↔ g = .nichtBetriebssicher ∨ g = .gefahrOderBelaestigung ∨ g = .nichtUeberprueft := by
  cases g <;> simp [belegZu]

/-- Mehr als 30 Minuten sind immer verspätet, was immer die Wertung zur Unverzüglichkeit sagt. -/
theorem befreiung_nach_30_zu_spaet (s : Datum) (m : Nat) (u : Wertung) (h : s.lt fassungAb = false) (hm : 30 < m) :
    befreiungRechtzeitig s m u = some .nein := by
  unfold befreiungRechtzeitig
  simp [h, hm]

/-! ## Beispiele: Nicht-Leerheit und Grenzen -/

/-- Kein Fernüberwachungssystem und alle übrigen Voraussetzungen. -/
def musterFern : FernVoraussetzungen := ⟨true, true, true, true, true⟩

/-- Offener Personenaufzug ohne jede Ausstattung der lit a bis c. -/
def musterOffen : Anlage := .person false false false false

example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen ⟨false, true, true, true, true⟩ = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.person true false false false) ⟨false, true, true, true, true⟩ = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.person false true false false) ⟨false, true, true, true, true⟩ = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.person false false true false) ⟨false, true, true, true, true⟩ = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.person false false false true) ⟨false, true, true, true, true⟩ = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen musterFern = some .vierMonate := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen ⟨true, false, true, true, true⟩ = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen ⟨true, true, false, true, true⟩ = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen ⟨true, true, true, false, true⟩ = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen ⟨true, true, true, true, false⟩ = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ .treppenschraeg musterFern = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.gueter false) musterFern = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.gueter true) musterFern = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.kleinGueter false 49) musterFern = some .betriebstag := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.kleinGueter false 50) musterFern = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ (.kleinGueter true 0) musterFern = some .eineWoche := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ .fahrtreppeOderFahrsteig musterFern = some .eineWoche := by decide
example : hoechstabstand ⟨2023, 11, 13⟩ .treppenschraeg musterFern = none := by decide
example : hoechstabstand fassungAb .treppenschraeg musterFern = some .eineWoche := by decide
example : (FernVoraussetzungen.mk false true true true true).alle = false := by decide
example : hoechstabstand ⟨2026, 1, 15⟩ musterOffen ⟨false, true, true, true, true⟩ ≠ some .vierMonate :=
  ohne_fern_hoechstens_woche _ _ _ (by decide)
example := vier_monate_nur_mit_allen ⟨2026, 1, 15⟩ musterOffen musterFern (by decide)

example : befreiungRechtzeitig ⟨2026, 1, 15⟩ 30 .ja = some .ja := by decide
example : befreiungRechtzeitig ⟨2026, 1, 15⟩ 30 .offen = some .offen := by decide
example : befreiungRechtzeitig ⟨2026, 1, 15⟩ 20 .nein = some .nein := by decide
example : befreiungRechtzeitig ⟨2026, 1, 15⟩ 31 .ja = some .nein := by decide
example : befreiungRechtzeitig ⟨2023, 11, 13⟩ 1 .ja = none := by decide
example := befreiung_nach_30_zu_spaet ⟨2026, 1, 15⟩ 31 .ja (by decide) (by decide)
example : fehlermeldungRechtzeitig ⟨2026, 1, 15⟩ 60 = some true := by decide
example : fehlermeldungRechtzeitig ⟨2026, 1, 15⟩ 61 = some false := by decide

/-- Letzte Systemprüfung 1. März 2022: bis 1. März 2027 (Montag) rechtzeitig, am 2. März nicht. -/
example : systempruefungRechtzeitig ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ false = .ja := by decide +kernel
example : systempruefungRechtzeitig ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ false = .nein := by decide +kernel
/-- Fünf Jahre nach dem 2. Jänner 2022 ist Samstag, der 2. Jänner 2027: der Montag danach ist offen. -/
example : systempruefungRechtzeitig ⟨2022, 1, 2⟩ ⟨2027, 1, 4⟩ false = .offen := by decide +kernel
example : systempruefungRechtzeitig ⟨2022, 1, 2⟩ ⟨2027, 1, 5⟩ false = .nein := by decide +kernel
/- Liegt vor der gelesenen Fassung, daher offen. -/
example : systempruefungRechtzeitig ⟨2016, 1, 2⟩ ⟨2021, 1, 4⟩ false = .offen := by decide +kernel

example : systempruefungRechtzeitig ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ true = .offen := by decide +kernel
example : systempruefungRechtzeitig ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ true = .nein := by decide +kernel

example : ausserBetriebZuSetzen ⟨2026, 1, 15⟩ false true false = some true := by decide
example : ausserBetriebZuSetzen ⟨2026, 1, 15⟩ true false false = some true := by decide
example : ausserBetriebZuSetzen ⟨2026, 1, 15⟩ false false true = some true := by decide
example : ausserBetriebZuSetzen ⟨2026, 1, 15⟩ false false false = some false := by decide
example : wiederbenuetzbarNachAusserBetrieb ⟨2026, 1, 15⟩ true false = some false := by decide
example : wiederbenuetzbarNachAusserBetrieb ⟨2026, 1, 15⟩ false true = some false := by decide
example : wiederbenuetzbarNachAusserBetrieb ⟨2026, 1, 15⟩ true true = some true := by decide

example : sperre ⟨2026, 1, 15⟩ [] .nein = some .keinGrund := by decide
example : sperre ⟨2026, 1, 15⟩ [.ohneWaerter] .ja = some .aufschiebbar := by decide
example : sperre ⟨2026, 1, 15⟩ [.gefahrOderBelaestigung] .nein = some .sofortZuSperren := by decide
example : sperre ⟨2026, 1, 15⟩ [.nichtUeberprueft] .offen = some .offen := by decide
example : sperre ⟨2023, 11, 13⟩ [.vorAnzeige] .nein = none := by decide
example := sperre_immer_bei_grund ⟨2026, 1, 15⟩ .sicherheitspruefung [] .ja (by decide)
example : benuetzbarNachSperre ⟨2026, 1, 15⟩ false true = some false := by decide
example : benuetzbarNachSperre ⟨2026, 1, 15⟩ true false = some false := by decide
example : benuetzbarNachSperre ⟨2026, 1, 15⟩ true true = some true := by decide
example : (Sperrgrund.sicherheitspruefung |> belegZu) = .pruefBestaetigung := by decide
example : belegZu .ohneWaerter = .waerterBestaetigung := by decide
example : belegZu .vorAnzeige = .anzeige := by decide
example := (gutachten_genau_bei_z1_bis_z3 .nichtBetriebssicher).2 (Or.inl rfl)

/-- Stillstand genau bis zum Stichtag ist nicht meldepflichtig, einen Tag länger schon. -/
example : meldepflichtig ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ (.stillstandBis ⟨2026, 5, 4⟩) = some false := by decide
example : meldepflichtig ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ (.stillstandBis ⟨2026, 5, 5⟩) = some true := by decide
example : meldepflichtig ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ .abtragung = some true := by decide
example : meldepflichtig ⟨2026, 5, 4⟩ ⟨2026, 5, 4⟩ .wiederinbetriebnahme = some true := by decide
example : meldepflichtig ⟨2023, 11, 13⟩ ⟨2026, 5, 4⟩ .abtragung = none := by decide
example : pruefungVorWiederinbetriebnahme ⟨2026, 5, 4⟩ true = .ja := by decide
example : pruefungVorWiederinbetriebnahme ⟨2026, 5, 4⟩ false = .offen := by decide
example : pruefungVorWiederinbetriebnahme ⟨2023, 11, 13⟩ true = .offen := by decide

example : waerterGeeignet 17 .ja .ja = .nein := by decide
example : waerterGeeignet 18 .ja .ja = .ja := by decide
example : waerterGeeignet 18 .offen .ja = .offen := by decide
example : waerterGeeignet 18 .ja .nein = .nein := by decide
example : waerterzahlZulaessig true 1 = some false := by decide
example : waerterzahlZulaessig true 2 = some true := by decide
example : waerterzahlZulaessig false 1 = some true := by decide
example : waerterzahlZulaessig true 0 = none := by decide
example : betreuungZulaessig ⟨2026, 1, 15⟩ true false true true = some false := by decide
example : betreuungZulaessig ⟨2026, 1, 15⟩ false false true true = some true := by decide
example : betreuungZulaessig ⟨2026, 1, 15⟩ true true true true = some true := by decide
example : betreuungZulaessig ⟨2026, 1, 15⟩ true true false true = some false := by decide
example : betreuungZulaessig ⟨2026, 1, 15⟩ true true true false = some false := by decide

example : betreuungZulaessig ⟨2023, 11, 13⟩ true true true true = none := by decide

example : strafrahmen ⟨2026, 1, 15⟩ false = some ⟨5000000, 14⟩ := by decide
example : strafrahmen ⟨2026, 1, 15⟩ true = none := by decide
example : strafrahmen ⟨2018, 12, 31⟩ false = none := by decide
example : strafrahmen ⟨2019, 1, 1⟩ false = some ⟨5000000, 14⟩ := by decide
example : p33aAnwendbar ⟨2026, 1, 15⟩ .p7Abs2 = some true := by decide
example : p33aAnwendbar ⟨2026, 1, 15⟩ .p11Abs3 = some true := by decide
example : p33aAnwendbar ⟨2026, 1, 15⟩ .p18Abs2 = some true := by decide
example : p33aAnwendbar ⟨2026, 1, 15⟩ .andere = some false := by decide
example : p33aAnwendbar ⟨2018, 12, 31⟩ .andere = none := by decide

end AustrianLawLean.WrAufzG.Betrieb
