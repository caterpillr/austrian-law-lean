import AustrianLawLean.VbgBestG.Grab
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Vorarlberger Bestattungsgesetz: Bestattungsanlagen, private Urnenstätten, Notstand, Enteignung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Leichen- und Bestattungswesen (Bestattungsgesetz), Vorarlberg, Gesetzesnummer 20000387, Fassung
vom 27. Dezember 2026, CC BY 4.0. § 4 (`LVB40005451`), § 28 (`LVB40005469`), § 29 (`LVB40005470`), § 30 (`LVB40005430`),
§ 32 (`LVB40005431`), § 34 (`LVB40005433`), § 36 (`LVB40005473`), § 37 (`LVB40005474`), § 52 (`LVB40005443`), § 53
(`LVB40005444`), § 54 (`LVB40005445`), § 56 (`LVB40005481`), § 57 (`LVB40005447`), § 59 (`LVB40042293`), § 66
(`LVB40005490`).

**§ 4 Abs 5:** „Ein Antrag auf Entschädigung oder Einlösung nach Abs. 4 ist bei sonstigem Verlust des Anspruchs innerhalb
von zwei Jahren nach der tatsächlichen Inanspruchnahme des Grundstücks geltend zu machen.“ Danach: „so kann der Eigentümer bei
sonstigem Verlust des Anspruchs innerhalb eines Jahres nach Geltendmachung des Anspruchs eine Entscheidung durch die
Bezirkshauptmannschaft beantragen.“

**§ 28 Abs 2:** „Diese Verpflichtung besteht insoweit nicht, als in der Gemeinde von einer gesetzlich anerkannten Kirche oder
Religionsgesellschaft oder deren Einrichtungen ein Friedhof für die Bestattung von Leichen zur Verfügung gestellt wird, die in
der Gemeinde zu bestatten sind.“

**§ 29 Abs 3:** „In jedem Friedhof, ausgenommen in einer Urnenstätte (§ 28 Abs. 1), sowie in jeder Feuerbestattungsanlage
muss ein für die Aufbahrung von Leichen geeigneter und nur hiezu bestimmter Raum (Leichenhalle, Leichenkammer) vorhanden
sein.“

**§ 34 Abs 2:** „Ein solcher Beschluss darf nur gefasst werden, wenn für die Vornahme von Bestattungen in der
Bestattungsanlage oder in Teilen derselben kein Bedarf mehr besteht oder die Anlage den Anforderungen des § 29 Abs. 2 nicht
mehr entspricht.“

**§ 37 Abs 6:** „in allen anderen Fällen gebührt dem Enteignungsgegner eine Pauschalvergütung in Höhe von 1,5 % der
festgesetzten Enteignungsentschädigung, mindestens aber 500 Euro und höchstens 7.500 Euro.“

**§ 56 Abs 1:** „Die Stilllegung oder Auflassung einer Bestattungsanlage ist dem Bürgermeister mindestens sechs Monate vorher
anzuzeigen.“ § 53 Abs 1 und § 54 Abs 1 verlangen die Anzeige „mindestens einen Monat vorher“.

**§ 59 Abs 1 lit b:** „die antragstellende Person selbst Eigentümer des Grundstückes ist oder ein grundbücherlich
einverleibtes Verfügungsrecht an dem betreffenden Grundstück für mindestens 30 Jahre hat“.

**§ 66 Abs 2:** „Für Gemeinden, in deren Gebiet im Zeitpunkt des Inkrafttretens dieses Gesetzes kein Friedhof erhalten wird,
gilt die Bestimmung des § 28 Abs. 2 vorläufig nicht.“

## Geltungsbeginn

Jede Funktion rechnet nur ab dem Inkrafttreten der heutigen Fassung der angewendeten Bestimmung und sagt für frühere Tage
nichts (`none`): §§ 4 und 37 ab 1. Jänner 2014, §§ 28, 29, 36, 56 ab 14. August 2009, §§ 30, 32, 34, 52, 53, 54, 57 ab
31. Dezember 1969 (`pruefungInDerZeit` rechnet auch für § 57 erst ab 14. August 2009, dem Stand des § 36), § 59 ab 1. Juli 2022, § 66 ab 1. Jänner 2014 (deshalb rechnet `aufbahrungsraumPflicht`, die § 66 Abs 7 anwendet, erst ab diesem
Tag). Bei Anzeigefristen und Entschädigungsfristen ist der Tag
der auslösenden Handlung maßgebend.

## Lesarten

* **§ 4 Abs 5:** Beide Fristen rechnen mit `Grundlagen.GrundverkehrFrist`: ein Ende am freien Tag nach § 33 Abs 2 AVG oder
  Art 5 EuFrÜb (das Gesetz schweigt dazu), Frühjahr 2020 nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz. Satz 1 als
  verfahrenseinleitender Antrag (die Zeit vom 22. März bis 30. April 2020 wird nicht eingerechnet), Satz 2 nach Geltendmachung
  als Frist in einem anhängigen Verfahren (dort auch Neubeginn ab 1. Mai 2020). Welche der beiden Regeln des Gesetzes trifft,
  entscheidet das Modell nicht: bis zum späteren Ende `offen`.
* **Fristen nach Jahren (§ 36 Abs 1, § 57 Abs 1):** Ob das Ende auf den nächsten Werktag rückt, sagt das Gesetz nicht;
  dazwischen ist das Ergebnis `offen`.
* **‚Mindestens … vorher anzeigen‘:** `BgldLBG.Grab.mindestensMonateVor`.
* **§ 34 Abs 2 und § 37 Abs 1:** notwendige Bedingungen: fehlt eine, darf nicht beschlossen oder enteignet werden (`nein`);
  sind sie erfüllt, bleibt es `offen` (§ 37 Abs 1: „kann“, Ermessen).
* **§ 59 Abs 1:** Die Genehmigung ist zu erteilen, wenn alle Buchstaben a bis f vorliegen; fehlt einer, besteht kein
  Anspruch (`keinAnspruch`). Die Dauer des Verfügungsrechts in ganzen Jahren (lit b: mindestens 30).
* **§ 36 Abs 1 und § 57 Abs 1:** „in Abständen von höchstens drei Jahren“: die letzte Prüfung plus drei Jahre ist der letzte
  zulässige Tag; fällt er auf einen freien Tag, ist das Ergebnis für die folgenden Tage bis zum nächsten Werktag `offen`.
* **§§ 29 Abs 4, 30, 32 Abs 1, 34:** gelten für gemeindliche Bestattungsanlagen; für konfessionelle und private Anlagen
  sagen `obduktionsraumPflicht`, `verwendungZulaessig`, `aufnahmePflicht` und `stilllegungBeschliessbar` nichts.
* **§ 37 Abs 6:** Die Vergütung wird als Bruchteil eines Cents geführt (`Rat`), weil das Gesetz keine Rundung nennt.

## Rechtsprechung

Abfragen am 27. 12. 2026 (Norm ‚LeichenbestattungsG Vlbg‘ bei Vwgh, Lvwg, Vfgh und Justiz): zu den hier modellierten
Bestimmungen keine Rechtssätze außer VwGH 4. 2. 2009, 2006/15/0220, zur Gebührenvorschreibung (`VbgBestG/Gebuehren.lean`).

## Nicht modelliert

* § 4 Abs 1, 2, 4 und 6 (Verordnung, Inanspruchnahme, Entschädigungshöhe), § 28 Abs 1, 3 bis 7 (Abs 3: Pflicht zur Feuerbestattungsanlage), § 29 Abs 1, 2, 5 und 6 (Lage,
  Beschlüsse, Augenschein), § 31 (Inhalt der Friedhofsordnung), § 33 (Bücher), § 34 Abs 3, § 37 Abs 2 bis 5 und 7
  (Entschädigung nach dem Eisenbahn-Enteignungsentschädigungsgesetz), § 37a, § 55, § 58, § 59 Abs 2 und 4, § 60, § 61 (Verweis
  auf § 59: dieselbe Funktion), § 62, § 66 Abs 4 bis 6.
* § 37a Abs 6 erklärt die §§ 56 und 57 für private Feuerbestattungsanlagen sinngemäß anwendbar, § 37a Abs 2 lit b verlangt
  eine Anzeige an die Gemeinde; beides ist nicht modelliert.
-/

-- Modultabelle: §§ 4, 28, 29, 30, 32, 34, 36, 37, 52, 53, 54, 56, 57, 59, 66 Vorarlberger Bestattungsgesetz (Anlagen, Fristen) | `friedhofPflicht_faelle`, `urnenstaette_alle_noetig`, `vbg_pauschale_grenzen`

namespace AustrianLawLean.VbgBestG.Anlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgBestG.Grab (ab)

/-- Inkrafttreten der heutigen Fassung der §§ 4, 37 und 66. -/
def inKraft2014 : Datum := ⟨2014, 1, 1⟩
/-- Inkrafttreten der heutigen Fassung der §§ 28, 29, 36 und 56. -/
def inKraft2009 : Datum := ⟨2009, 8, 14⟩
/-- Inkrafttreten der heutigen Fassung des § 59. -/
def inKraft2022 : Datum := ⟨2022, 7, 1⟩

/-! ## § 4 Notstand: Entschädigung -/

/-- § 4 Abs 5 Satz 1: Antrag auf Entschädigung oder Einlösung binnen zwei Jahren nach der tatsächlichen Inanspruchnahme. -/
def entschaedigungRechtzeitig (inanspruchnahme antrag : Datum) : Option Wertung :=
  ab inKraft2014 inanspruchnahme
    (GrundverkehrFrist.antragsfrist inanspruchnahme (inanspruchnahme.plusJahre 2) antrag)

/-- § 4 Abs 5 Satz 2: ohne Einigung Antrag an die Bezirkshauptmannschaft binnen eines Jahres nach Geltendmachung. -/
def bhAntragRechtzeitig (geltendmachung antrag : Datum) : Option Wertung :=
  ab inKraft2014 geltendmachung
    (GrundverkehrFrist.antragsfristAnhaengig geltendmachung (geltendmachung.plusJahre 1)
      (GrundverkehrFrist.covidNeubeginn.plusJahre 1) antrag)

/-- § 4 Abs 3: Wann die Inanspruchnahme aufzuheben ist. -/
inductive Aufhebung where
  /-- Keine Bestattung auf der Fläche: unverzüglich nach Wegfall der Verhältnisse. -/
  | unverzueglich
  /-- Bestattungen: erst nach Umbettung oder Ablauf der ortsüblichen Mindestruhezeit. -/
  | nachUmbettungOderRuhezeit
  /-- Die außerordentlichen Verhältnisse dauern an. -/
  | nochNicht
  deriving DecidableEq, Repr

/-- § 4 Abs 3. Satz 2 (Flächen mit Bestattungen) nennt den Wegfall der Verhältnisse nicht; er knüpft an Umbettung oder
Ruhezeit. -/
def aufhebung (stichtag : Datum) (verhaeltnisseWeggefallen bestattungen : Bool) : Option Aufhebung :=
  ab inKraft2014 stichtag <|
    if bestattungen then .nachUmbettungOderRuhezeit
    else if verhaeltnisseWeggefallen then .unverzueglich else .nochNicht

/-! ## §§ 28, 29, 30, 34 Anlagen -/

/-- § 28 Abs 2 und § 66 Abs 2: Muss die Gemeinde einen Friedhof errichten und erhalten? Nicht, soweit eine Kirche oder
Religionsgesellschaft einen für die in der Gemeinde zu Bestattenden stellt, und nicht in einer Gemeinde, die 1969 keinen
erhielt und für die die Landesregierung die Voraussetzungen nicht festgestellt hat. -/
def friedhofPflicht (stichtag : Datum) (kirchlicherFriedhofDeckt ohneFriedhof1969 verordnungFestgestellt : Bool) :
    Option Bool :=
  ab inKraft2014 stichtag (!kirchlicherFriedhofDeckt && (!ohneFriedhof1969 || verordnungFestgestellt))

/-- Art der Anlage (§ 28 Abs 1). Eine Urnenstätte ist ein Friedhof nur für Urnen. -/
inductive Anlage where
  | friedhof
  | urnenstaette
  | feuerbestattung
  | begraebnisstaette
  deriving DecidableEq, Repr

/-- § 29 Abs 3, § 52 Satz 2 und § 66 Abs 7: Braucht die Anlage eine Leichenhalle oder Leichenkammer? Nur Friedhof und
Feuerbestattungsanlage nennt § 29 Abs 3; die Urnenstätte ist ausgenommen, ebenso der Friedhof nur für Mitglieder eines
Ordens und ein Friedhof, in dessen unmittelbarer Nähe ein solcher Raum beim Inkrafttreten der Novelle LGBl.Nr. 43/2009
schon vorhanden war. Lesart: § 66 Abs 7 ist eine Übergangsbestimmung („Fehlt in einem Friedhof ein Raum“); die Eingabe
`raumSeit2009InNaehe` ist nur für Friedhöfe gedacht, die damals schon bestanden. -/
def aufbahrungsraumPflicht (stichtag : Datum) (a : Anlage) (nurOrdensfriedhof raumSeit2009InNaehe : Bool) : Option Bool :=
  ab inKraft2014 stichtag
    (match a with
     | .friedhof => !nurOrdensfriedhof && !raumSeit2009InNaehe
     | .feuerbestattung => true
     | .urnenstaette | .begraebnisstaette => false)

/-- § 29 Abs 4 (gemeindliche Anlagen): Bei Errichtung oder Erweiterung einer Leichenhalle ist ein Obduktionsraum einzurichten, wenn der Gemeinde in
angemessener Entfernung keiner zur Verfügung steht. -/
def obduktionsraumPflicht (stichtag : Datum) (errichtungOderErweiterung : Bool) (inNaeheVorhanden : Wertung) :
    Option Wertung :=
  ab inKraft2009 stichtag (Wertung.und (Wertung.ofBool errichtungOderErweiterung) (Wertung.nicht inNaeheVorhanden))

/-- § 30 Abs 2 (gemeindliche Bestattungsanlage; konfessionelle: § 54): Steht einer Verwendung eine der drei Voraussetzungen entgegen (`nein`)? Sind alle erfüllt, bleibt `offen`,
weil § 30 Abs 1 noch einen Beschluss des Gemeindevorstandes verlangt. -/
def verwendungZulaessig (stichtag : Datum) (entsprichtPar29 einrichtungen ordnung : Bool) : Option Wertung :=
  ab Grab.inKraft stichtag (if entsprichtPar29 && einrichtungen && ordnung then .offen else .nein)

/-- § 34 Abs 2 (gemeindliche Bestattungsanlage): Ohne einen der beiden Gründe darf die Stilllegung nicht beschlossen werden (`nein`); mit ihm ist sie noch
nicht geboten (`offen`). -/
def stilllegungBeschliessbar (stichtag : Datum) (keinBedarf anforderungenNichtErfuellt : Bool) : Option Wertung :=
  ab Grab.inKraft stichtag (if keinBedarf || anforderungenNichtErfuellt then .offen else .nein)

/-- § 32 Abs 1: Muss die gemeindliche Bestattungsanlage die Leiche aufnehmen? Für konfessionelle und private Anlagen sagt
    die Funktion nichts (§§ 52, 58 verweisen auf § 32 Abs 1 nicht). Wenn sie nach der Ordnung für sie bestimmt ist und kein Gesetz
entgegensteht. -/
def aufnahmePflicht (stichtag : Datum) (bestimmt gesetzSteht : Bool) : Option Bool :=
  ab Grab.inKraft stichtag (bestimmt && !gesetzSteht)

/-! ## §§ 36, 57, 53, 54, 56: Prüfung und Anzeigen -/

/-- § 36 Abs 1 und § 57 Abs 1: Ist die nächste Prüfung am Tag `tag` noch in der Zeit? Höchstens drei Jahre nach der letzten. -/
def pruefungInDerZeit (letzte tag : Datum) : Option Wertung :=
  ab inKraft2009 letzte (Fristende.rechtzeitigMitOderOhneVerschiebung (letzte.plusJahre 3) tag)

/-- Was geschieht, wenn eine Bestattungsanlage nicht den Vorschriften entspricht. -/
inductive Abhilfe where
  | keine
  /-- § 36 Abs 2: Die Gemeinde hat unverzüglich die nötigen Maßnahmen zu treffen. -/
  | gemeindeTrifftMassnahmen
  /-- § 57 Abs 2: Der Bürgermeister trägt sie dem Rechtsträger mit Bescheid auf. -/
  | bescheidAnRechtstraeger
  deriving DecidableEq, Repr

/-- § 36 Abs 2 (gemeindliche Anlage) und § 57 Abs 2 (konfessionelle). -/
def abhilfe (stichtag : Datum) (gemeindlich entspricht : Bool) : Option Abhilfe :=
  ab (if gemeindlich then inKraft2009 else Grab.inKraft) stichtag
    (if entspricht then .keine else if gemeindlich then .gemeindeTrifftMassnahmen else .bescheidAnRechtstraeger)

/-- Anzeigen an den Bürgermeister bei konfessionellen Anlagen. -/
inductive AnzeigeArt where
  /-- § 53 Abs 1: Errichtung. -/
  | errichtung
  /-- § 54 Abs 1: Verwendung. -/
  | verwendung
  /-- § 56 Abs 1: Stilllegung oder Auflassung. -/
  | stilllegungOderAuflassung
  deriving DecidableEq, Repr

/-- Mindestabstand in Monaten. -/
def AnzeigeArt.monate : AnzeigeArt → Nat
  | .errichtung | .verwendung => 1
  | .stilllegungOderAuflassung => 6

/-- Beginn der Fassung der Bestimmung, aus der die Anzeigepflicht folgt. -/
def AnzeigeArt.beginn : AnzeigeArt → Datum
  | .errichtung | .verwendung => Grab.inKraft
  | .stilllegungOderAuflassung => inKraft2009

/-- §§ 53 Abs 1, 54 Abs 1, 56 Abs 1: Ist die Anzeige mindestens die Mindestzeit vor dem Vorhaben erstattet? -/
def anzeigeRechtzeitig (a : AnzeigeArt) (anzeige vorhaben : Datum) : Option Wertung :=
  ab a.beginn anzeige (BgldLBG.Grab.mindestensMonateVor a.monate anzeige vorhaben)

/-- § 57 Abs 3: Stilllegung einer konfessionellen Anlage durch den Bürgermeister. `schwereMaengel`: so schwer wiegend, dass
die ordnungsgemäße Benützung nicht mehr gesichert erscheint; `angedrohtMitFrist`: vorher unter Festsetzung einer Frist
angedroht; `fristOhneBehebung`: die Frist ist ohne Behebung verstrichen. -/
def zwangsStilllegung (stichtag : Datum) (schwereMaengel : Wertung) (angedrohtMitFrist fristOhneBehebung : Bool) :
    Option Wertung :=
  ab Grab.inKraft stichtag (Wertung.und schwereMaengel (Wertung.ofBool (angedrohtMitFrist && fristOhneBehebung)))

/-! ## § 37 Enteignung -/

/-- § 37 Abs 1: Darf enteignet werden? Die Bezirkshauptmannschaft „kann“ es nur für Errichtung oder Erweiterung, wenn es
notwendig ist und Bedarf besteht. Fehlt eines, `nein`; sonst `offen` (Ermessen). -/
def enteignungZulaessig (stichtag : Datum) (antragGemeinde friedhofOderKrematorium : Bool) (notwendig bedarf : Wertung) :
    Option Wertung :=
  ab inKraft2014 stichtag
    (Wertung.und .offen
      (Wertung.und (Wertung.ofBool (antragGemeinde && friedhofOderKrematorium)) (Wertung.und notwendig bedarf)))

/-- § 37 Abs 6 letzter Satz: Kostenersatz des Enteignungsgegners. -/
inductive Kostenersatz where
  /-- Voller Ersatz der notwendigen Kosten. -/
  | voll
  /-- Teilweise ab- oder zurückgewiesen oder zurückgezogen: voller Ersatz, soweit dies der Fall ist; wie sich der Rest
  bemisst, sagt der Text nicht weiter. -/
  | vollSoweit
  /-- Pauschalvergütung in Cent. -/
  | pauschale (cent : Rat)
  deriving DecidableEq, Repr

/-- 1,5 % der Entschädigung (in Cent), mindestens 500 und höchstens 7.500 Euro. -/
def pauschaleCent (entschaedigung : Nat) : Rat :=
  let anteil : Rat := (entschaedigung : Rat) * 3 / 200
  if anteil < 50000 then 50000 else if 750000 < anteil then 750000 else anteil

/-- Wie es dem Enteignungsantrag ergangen ist. -/
inductive Antragsausgang where
  | erfolg
  /-- Zur Gänze ab- oder zurückgewiesen. -/
  | abgewiesen
  /-- Teils ab- oder zurückgewiesen, oder in nicht nur geringfügigem Umfang zurückgezogen. -/
  | teilweise
  deriving DecidableEq, Repr

/-- § 37 Abs 6. `anhaengig2013`: Verfahren am 31. Dezember 2013 beim ordentlichen Gericht anhängig (§ 66 Abs 8): dann gilt das
alte Recht (`none`). -/
def kostenersatz (stichtag : Datum) (anhaengig2013 : Bool) (ausgang : Antragsausgang) (entschaedigung : Nat) :
    Option Kostenersatz :=
  if anhaengig2013 then none else
  ab inKraft2014 stichtag <|
    match ausgang with
    | .erfolg => .pauschale (pauschaleCent entschaedigung)
    | .abgewiesen => .voll
    | .teilweise => .vollSoweit

/-! ## § 59 Private Urnenstätte -/

/-- Die Voraussetzungen des § 59 Abs 1. `eigentuemer`: die Person ist selbst Eigentümer; `verfuegungsrechtJahre`: Dauer eines
grundbücherlich einverleibten Verfügungsrechts (0: keines). -/
structure Urnenstaettenantrag where
  raumplanungUndOrtsbild : Bool
  widmungImSiedlungsrand : Bool
  innerhalbSiedlungsraender : Bool
  eigentuemer : Bool
  verfuegungsrechtJahre : Nat
  /-- Lit c: längerfristig und zur Beisetzung einer größeren Anzahl von Urnen. -/
  laengerfristigGlaubhaft : Bool
  oeffentlichZugaenglich : Bool
  pietaet : Wertung
  friedhofsordnung : Bool

/-- § 59 Abs 1 lit b. -/
def grundrecht (a : Urnenstaettenantrag) : Bool := a.eigentuemer || decide (30 ≤ a.verfuegungsrechtJahre)

/-- § 59 Abs 1: Ist die Genehmigung zu erteilen? -/
def urnenstaetteGenehmigung (stichtag : Datum) (a : Urnenstaettenantrag) : Option Grab.Enterdigung :=
  ab inKraft2022 stichtag <|
    let ortslage := a.raumplanungUndOrtsbild && (!a.innerhalbSiedlungsraender || a.widmungImSiedlungsrand)
    let rest := ortslage && grundrecht a && a.laengerfristigGlaubhaft && a.oeffentlichZugaenglich && a.friedhofsordnung
    if !rest || a.pietaet = .nein then .keinAnspruch
    else if a.pietaet = .offen then .offen
    else .zuGenehmigen

/-- § 59 Abs 3: Ist die Genehmigung zu befristen? Ja, wenn das Verfügungsrecht zeitlich beschränkt ist (nicht beim
Eigentum). -/
def befristungNoetig (stichtag : Datum) (eigentuemer verfuegungsrechtBefristet : Bool) : Option Bool :=
  ab inKraft2022 stichtag (!eigentuemer && verfuegungsrechtBefristet)

/-- § 59 Abs 5: Widerruf, wenn die Pietät nicht gewahrt ist und trotz vorheriger Aufforderung die Maßnahmen unterbleiben. -/
def widerruf (stichtag : Datum) (pietaetGewahrt : Wertung) (aufgefordert massnahmenGesetzt : Bool) : Option Wertung :=
  ab inKraft2022 stichtag (Wertung.und (Wertung.nicht pietaetGewahrt) (Wertung.ofBool (aufgefordert && !massnahmenGesetzt)))

/-! ## Sätze -/

/-- Die Gemeinde muss einen Friedhof haben, außer die Kirche deckt den Bedarf oder die Altgemeinde ohne Friedhof ist noch
nicht festgestellt. -/
theorem friedhofPflicht_faelle :
    friedhofPflicht ⟨2026, 1, 1⟩ false false false = some true ∧ friedhofPflicht ⟨2026, 1, 1⟩ true false false = some false ∧
    friedhofPflicht ⟨2026, 1, 1⟩ false true false = some false ∧ friedhofPflicht ⟨2026, 1, 1⟩ false true true = some true ∧
    friedhofPflicht ⟨2026, 1, 1⟩ true true true = some false ∧ friedhofPflicht ⟨2013, 12, 31⟩ false false false = none := by
  decide

/-- Aufbahrungsraum und Obduktionsraum. -/
theorem raum_faelle :
    aufbahrungsraumPflicht ⟨2026, 1, 1⟩ .friedhof false false = some true ∧
    aufbahrungsraumPflicht ⟨2026, 1, 1⟩ .friedhof true false = some false ∧
    aufbahrungsraumPflicht ⟨2026, 1, 1⟩ .friedhof false true = some false ∧
    aufbahrungsraumPflicht ⟨2026, 1, 1⟩ .feuerbestattung true true = some true ∧
    aufbahrungsraumPflicht ⟨2026, 1, 1⟩ .urnenstaette false false = some false ∧
    aufbahrungsraumPflicht ⟨2026, 1, 1⟩ .begraebnisstaette false false = some false ∧
    obduktionsraumPflicht ⟨2026, 1, 1⟩ true .nein = some .ja ∧
    obduktionsraumPflicht ⟨2026, 1, 1⟩ true .ja = some .nein ∧
    obduktionsraumPflicht ⟨2026, 1, 1⟩ false .nein = some .nein ∧
    obduktionsraumPflicht ⟨2026, 1, 1⟩ true .offen = some .offen := by decide

/-- Verwendung, Stilllegung, Aufnahme, Enteignung, Zwangsstilllegung, Aufhebung. -/
theorem vbg_anlage_faelle :
    verwendungZulaessig ⟨2026, 1, 1⟩ true true true = some .offen ∧ verwendungZulaessig ⟨2026, 1, 1⟩ false true true = some .nein ∧
    verwendungZulaessig ⟨2026, 1, 1⟩ true false true = some .nein ∧ verwendungZulaessig ⟨2026, 1, 1⟩ true true false = some .nein ∧
    stilllegungBeschliessbar ⟨2026, 1, 1⟩ false false = some .nein ∧ stilllegungBeschliessbar ⟨2026, 1, 1⟩ true false = some .offen ∧
    stilllegungBeschliessbar ⟨2026, 1, 1⟩ false true = some .offen ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ true false = some true ∧ aufnahmePflicht ⟨2026, 1, 1⟩ true true = some false ∧
    aufnahmePflicht ⟨2026, 1, 1⟩ false false = some false ∧
    enteignungZulaessig ⟨2026, 1, 1⟩ true true .ja .ja = some .offen ∧
    abhilfe ⟨2026, 1, 1⟩ true false = some .gemeindeTrifftMassnahmen ∧
    abhilfe ⟨2026, 1, 1⟩ false false = some .bescheidAnRechtstraeger ∧ abhilfe ⟨2026, 1, 1⟩ true true = some .keine ∧
    enteignungZulaessig ⟨2026, 1, 1⟩ true false .ja .ja = some .nein ∧
    enteignungZulaessig ⟨2026, 1, 1⟩ false true .ja .ja = some .nein ∧
    enteignungZulaessig ⟨2026, 1, 1⟩ true true .ja .nein = some .nein ∧
    enteignungZulaessig ⟨2026, 1, 1⟩ true true .offen .ja = some .offen ∧
    zwangsStilllegung ⟨2026, 1, 1⟩ .ja true true = some .ja ∧ zwangsStilllegung ⟨2026, 1, 1⟩ .ja false true = some .nein ∧
    zwangsStilllegung ⟨2026, 1, 1⟩ .offen true true = some .offen ∧
    aufhebung ⟨2026, 1, 1⟩ false false = some .nochNicht ∧
    aufhebung ⟨2026, 1, 1⟩ false true = some .nachUmbettungOderRuhezeit ∧ aufhebung ⟨2026, 1, 1⟩ true true = some .nachUmbettungOderRuhezeit ∧
    aufhebung ⟨2026, 1, 1⟩ true false = some .unverzueglich := by decide

/-- Entschädigung: am 3. März 2026 beansprucht, Antrag am 3. März 2028 rechtzeitig, am 4. März nicht. Wer am 1. Jänner 2019
beansprucht hat, war nach dem 10. Februar 2021 jedenfalls zu spät (die 40 Tage im Frühjahr 2020 zählten nicht). -/
theorem vbg_entschaedigung_grenze :
    entschaedigungRechtzeitig ⟨2026, 3, 3⟩ ⟨2028, 3, 3⟩ = some .ja ∧
    entschaedigungRechtzeitig ⟨2026, 3, 3⟩ ⟨2028, 3, 4⟩ = some .nein ∧
    entschaedigungRechtzeitig ⟨2019, 1, 1⟩ ⟨2019, 6, 1⟩ = some .ja ∧
    entschaedigungRechtzeitig ⟨2019, 1, 1⟩ ⟨2021, 2, 1⟩ = some .offen ∧
    entschaedigungRechtzeitig ⟨2019, 1, 1⟩ ⟨2021, 2, 11⟩ = some .nein ∧
    entschaedigungRechtzeitig ⟨2019, 1, 1⟩ ⟨2022, 1, 1⟩ = some .nein ∧
    bhAntragRechtzeitig ⟨2026, 3, 3⟩ ⟨2027, 3, 3⟩ = some .ja ∧
    bhAntragRechtzeitig ⟨2026, 3, 3⟩ ⟨2027, 3, 4⟩ = some .nein ∧
    entschaedigungRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ = none ∧
    bhAntragRechtzeitig ⟨2019, 6, 1⟩ ⟨2021, 4, 30⟩ = some .offen ∧
    bhAntragRechtzeitig ⟨2019, 6, 1⟩ ⟨2021, 5, 10⟩ = some .nein ∧
    bhAntragRechtzeitig ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ = none ∧
    abhilfe ⟨2009, 1, 1⟩ false false = some .bescheidAnRechtstraeger ∧ abhilfe ⟨2009, 1, 1⟩ true false = none ∧
    abhilfe ⟨2010, 1, 1⟩ true false = some .gemeindeTrifftMassnahmen ∧
    enteignungZulaessig ⟨2013, 12, 31⟩ true true .ja .ja = none := by decide +kernel

/-- Prüfung alle drei Jahre; Anzeigen mindestens ein bzw. sechs Monate vorher. -/
theorem vbg_fristen_grenzen :
    pruefungInDerZeit ⟨2026, 3, 3⟩ ⟨2029, 3, 3⟩ = some .ja ∧ pruefungInDerZeit ⟨2026, 3, 3⟩ ⟨2029, 3, 6⟩ = some .nein ∧
    anzeigeRechtzeitig .errichtung ⟨2026, 2, 16⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    anzeigeRechtzeitig .errichtung ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ = some .nein ∧
    anzeigeRechtzeitig .stilllegungOderAuflassung ⟨2026, 6, 30⟩ ⟨2026, 12, 31⟩ = some .ja ∧
    anzeigeRechtzeitig .stilllegungOderAuflassung ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = some .nein := by decide +kernel

/-- Die Pauschale an ihren Grenzen: unter 500 Euro nie, über 7.500 Euro nie; dazwischen 1,5 %. -/
theorem vbg_pauschale_grenzen :
    pauschaleCent 1000000 = 50000 ∧ pauschaleCent 10000000 = 150000 ∧ pauschaleCent 100000000 = 750000 ∧
    kostenersatz ⟨2026, 1, 1⟩ false .erfolg 10000000 = some (.pauschale 150000) ∧
    kostenersatz ⟨2026, 1, 1⟩ false .abgewiesen 10000000 = some .voll ∧
    kostenersatz ⟨2026, 1, 1⟩ false .teilweise 10000000 = some .vollSoweit ∧
    kostenersatz ⟨2026, 1, 1⟩ true .erfolg 10000000 = none := by
  decide +kernel

/-- Für jede Entschädigung liegt die Pauschale zwischen 500 und 7.500 Euro. -/
theorem pauschale_schranken (e : Nat) : (50000 : Rat) ≤ pauschaleCent e ∧ pauschaleCent e ≤ 750000 := by
  unfold pauschaleCent
  dsimp only
  split
  · exact ⟨Rat.le_refl, by decide +kernel⟩
  · split
    · exact ⟨by decide +kernel, Rat.le_refl⟩
    · exact ⟨Rat.not_lt.mp ‹_›, Rat.not_lt.mp ‹_›⟩

/-- Ein vollständiger Antrag ist zu genehmigen; fehlt das Verfügungsrecht über 30 Jahre, nie. -/
theorem urnenstaette_alle_noetig (a : Urnenstaettenantrag) (h : grundrecht a = false) (t : Datum)
    (ht : Datum.le inKraft2022 t = true) : urnenstaetteGenehmigung t a = some .keinAnspruch := by
  simp [urnenstaetteGenehmigung, ab, ht, h]

theorem urnenstaette_faelle :
    let a : Urnenstaettenantrag := ⟨true, false, false, false, 30, true, true, .ja, true⟩
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ a = some .zuGenehmigen ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with verfuegungsrechtJahre := 29 } = some .keinAnspruch ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with verfuegungsrechtJahre := 0, eigentuemer := true } = some .zuGenehmigen ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with innerhalbSiedlungsraender := true } = some .keinAnspruch ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with innerhalbSiedlungsraender := true, widmungImSiedlungsrand := true } =
      some .zuGenehmigen ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with pietaet := .offen } = some .offen ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with pietaet := .nein } = some .keinAnspruch ∧
    urnenstaetteGenehmigung ⟨2026, 1, 1⟩ { a with oeffentlichZugaenglich := false } = some .keinAnspruch ∧
    urnenstaetteGenehmigung ⟨2022, 6, 30⟩ a = none ∧
    befristungNoetig ⟨2026, 1, 1⟩ false true = some true ∧ befristungNoetig ⟨2026, 1, 1⟩ true true = some false ∧
    befristungNoetig ⟨2026, 1, 1⟩ false false = some false ∧
    widerruf ⟨2026, 1, 1⟩ .nein true false = some .ja ∧ widerruf ⟨2026, 1, 1⟩ .nein false false = some .nein ∧
    widerruf ⟨2026, 1, 1⟩ .nein true true = some .nein ∧ widerruf ⟨2026, 1, 1⟩ .ja true false = some .nein := by decide

example : urnenstaetteGenehmigung ⟨2026, 3, 1⟩ ⟨true, false, false, false, 10, true, true, .ja, true⟩ =
    some .keinAnspruch := urnenstaette_alle_noetig _ rfl _ (by decide)

end AustrianLawLean.VbgBestG.Anlagen
