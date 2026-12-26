import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Schonstätten, Fangverbote, Fangvorrichtungen und Verfall

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 26. Dezember 2026, § 37 (`LWI40008669`), § 42 (`LWI40008674`), § 43 (`LWI40008675`),
§ 45 (`LWI40013523`), § 46 (`LWI40015039`), § 47 (`LWI40008679`), § 49 (`LWI40008681`), § 49a (`LWI40008682`),
§ 50 (`LWI40008683`), § 51 (`LWI40008684`), § 52 (`LWI40008685`), § 64 (`LWI40015044`), § 65 (`LWI40008701`);
Gesetzesnummer `20000446`, ‚Gesetz betreffend das Fischereiwesen im Gebiete der Stadt Wien (Wiener Fischereigesetz)‘,
LGBl Nr 1/1948.

Zum Verfall: § 17 Abs 1 VStG (`NOR12063099`).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 45 Abs 3:** „Fische, die während der Schonzeit oder unter dem Mindestmaß gefangen werden, sind sofort mit der nötigen
  Vorsicht in das Wasser zurückzuversetzen.“
* **§ 49 Abs 2:** „Verbotene Vorrichtungen und Fangmittel im Sinne des Abs. 1 sind insbesondere Sprengstoffe, Schusswaffen,
  Harpunen, Schlingen, Legschnüre (Nachtschnüre), Betäubungsmittel und Gifte sowie elektrischer Strom.“
* **§ 49 Abs 7:** „Die Verwendung von Drahtsetzkeschern ist verboten.“
* **§ 51 Abs 2:** Andere Fangvorrichtungen „dürfen nicht über die halbe Breite des Wasserlaufes, bei gewöhnlichem niederen
  Wasserstande vom Ufer aus im rechten Winkel gemessen hinausreichen.“
* **§ 65 Abs 1:** Auf Verfall der verbotenen Geräte ist zu erkennen, „ohne Unterschied, ob sie dem Täter oder einem
  Mitschuldigen gehören oder ihnen vom Verfügungsberechtigten überlassen worden sind.“

## Geltungsbeginn

§§ 37, 42, 43, 47, 49, 49a, 50, 51, 52 und 65 stehen im RIS seit 1. Jänner 2014 unverändert; § 45 gilt in dieser Fassung seit
29. Juni 2019 (vorher ohne den Satz über Krusten- und Muscheltiere, `LWI40009814`), § 46 seit 14. Dezember 2021 (vorher mit
einem Abs 2 über Verkaufsverbote durch Verordnung, `LWI40008678`). Für Tage davor antworten die Funktionen mit `none`.

**Annahme:** Das Gesetz ist anwendbar; § 1 Abs 5 nimmt etwa anerkannte Teichwirtschaften und Fischzuchtanstalten aus.

## Lesarten

* **Auflagen (§ 49a):** § 64 Abs 1 lit b bestraft die Nichteinhaltung eigens. Ob eine verletzte Auflage zugleich die
  Ausnahme entfallen lässt, ist offen.
* **§ 52 lit a:** ‚nicht verpackte oder nicht als Reise- oder Frachtgut zu befördernde‘ lesen wir so, dass Verpackung oder
  Beförderung als Gepäck genügt.

* **„insbesondere“ (§ 49 Abs 2 und 3):** Die aufgezählten Mittel und Methoden sind verboten; für andere entscheidet die
  Weidgerechtigkeit (Wertung).
* **Ausnahmebewilligung nach § 49a:** Sie befreit nur von § 49 Abs 1 bis 3, nicht von Abs 4, 6 und 7.
* **Ausnahme nach § 47 Abs 1:** Sie nennt die Verbote der §§ 45 und 46, knüpft aber an den Fang zu drei Zwecken. Was eine
  erteilte Bewilligung für Besitz oder Handel deckt, ist offen und bestimmt sich nach dem Bescheid.
* **Anzeige der Trockenlegung (§ 43 Abs 2):** Ob sich eine rückwärts berechnete Frist auf den vorangehenden Werktag
  verschiebt, sagt der Text nicht; dazwischen ist die Rechtzeitigkeit offen.
* **Weder eigenes noch überlassenes Gerät (§ 65 Abs 1), etwa gestohlenes:** Der Satz nennt nur Eigentum des Täters oder
  Mitschuldigen und Überlassung durch den Verfügungsberechtigten. Ob ‚ohne Unterschied‘ darüber hinausreicht, ist offen.
* **Verfall nach § 65 Abs 2:** Ohne die Regel des Abs 1 über das Eigentum gilt § 17 Abs 1 VStG (Eigentum des Täters oder
  Mitschuldigen oder eine vorwerfbare Überlassung). § 65 Abs 2 nennt § 52 und die Verordnung nach § 45 Abs 1, nicht § 45 Abs 3.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (VwGH, VfGH, LVwG, Justiz; Volltext „Wiener Fischereigesetz“): VwGH und Justiz keine
Treffer, VfGH zwei, LVwG fünf. Nur LVwG-AV-555/001-2015 führt das Wiener Fischereigesetz unter seinen Normen (§§ 9, 10,
61 Abs 1); keine Entscheidung zu diesen Bestimmungen. Die übrigen Treffer führen andere Gesetze und sind nicht gelesen.

## Befunde

* **Ausnahmebewilligung hilft nicht gegen den Drahtsetzkescher (`ausnahme_nicht_fuer_kescher`).**
* **Überlassenes fremdes Gerät (`verfall_fremdes_geraet`):** Verbotene Geräte verfallen nach § 65 Abs 1 auch, wenn der
  Verfügungsberechtigte sie dem Täter überlassen hat, ohne die Übertretung erkennen zu müssen; Fische und andere Geräte nach
  § 65 Abs 2 dann nicht (§ 17 Abs 1 VStG).

## Nicht modelliert

* @nicht-modelliert 20000446/p37/abs2: Kennzeichnung der Schonstätten durch Tafeln, Gestaltung ohne Schwelle.
* @nicht-modelliert 20000446/p37/abs3: Duldung der Tafeln und Ersatz des dadurch entstandenen Schadens.
* § 42 Abs 1: Die Entnahme von Wasserproben ist nur ‚nach Möglichkeit‘ verlangt und nicht modelliert.
* @nicht-modelliert 20000446/p42/abs2: Einschreiten des Fischereiausschusses bei den Behörden.
* @nicht-modelliert 20000446/p45/abs1: Verordnungsermächtigung für Schonzeiten und Mindestmaße; die Verordnung ist nicht gelesen.
* @nicht-modelliert 20000446/p45/abs2: Verordnungsermächtigung für vorübergehende Fangverbote.
* @nicht-modelliert 20000446/p47/abs2: Nachweis über die Verwendung der bewilligt gefangenen Fische.
* @nicht-modelliert 20000446/p49/abs5: Vermeidung unnötiger Schmerzen (Wertung ohne Schwelle) und Verordnungsermächtigung.
* @nicht-modelliert 20000446/p49a/abs3: Beispielhafte Aufzählung öffentlicher Interessen; geht in die Wertung `interesse` ein.
* @nicht-modelliert 20000446/p51/abs4: Verordnungsermächtigung.
* @nicht-modelliert 20000446/p65/abs4: Verwendung des Erlöses verfallener Geräte.
* § 44 (Vorbehalt des Naturschutzrechts) und § 48 (vorübergehende Änderung von Schonzeit und Mindestmaß durch die
  Landesregierung: in die Eingaben `schonzeit` und `unterMass` einzurechnen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 42, 43, 45 bis 47, 49 bis 52, 65 Wiener Fischereigesetz: Fangverbote, Schonstätten, Verfall | `ausnahme_nicht_fuer_kescher`, `verfall_fremdes_geraet`

namespace AustrianLawLean.WrFischG.Fangregeln

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der im RIS gelesenen Fassungen ohne spätere Änderung. -/
def stand2014 : Datum := ⟨2014, 1, 1⟩
/-- § 45 in der gelesenen Fassung. -/
def stand45 : Datum := ⟨2019, 6, 29⟩
/-- § 46 in der gelesenen Fassung. -/
def stand46 : Datum := ⟨2021, 12, 14⟩

/-- `none` vor dem Beginn der Fassung, sonst `w`. -/
def abStand {α : Type} (stand tag : Datum) (w : α) : Option α := if Datum.lt tag stand then none else some w

/-! ## Laichschonstätten, Eis, Wassergeflügel (§§ 37, 42) -/

/-- § 37 Abs 1: Ist eine Beunruhigung oder ein Fang in einer Laichschonstätte oder einem Winterlager verboten? `schutzzeit`:
    während der von der Wasserrechtsbehörde bestimmten Zeiten. `false` heißt nur: § 37 verbietet es nicht.
    @key p37/abs1 -/
def schonstaetteVerboten (tag : Datum) (schonstaette schutzzeit : Bool) : Option Bool :=
  abStand stand2014 tag (schonstaette && schutzzeit)

/-- § 42 Abs 4: Tauchen in einem mit Eis bedeckten Fischwasser ist verboten.
    @key p42/abs4 -/
def tauchenVerboten (tag : Datum) (eisbedeckt : Bool) : Option Bool := abStand stand2014 tag eisbedeckt

/-- § 42 Abs 3: Wassergeflügel an Laichplätzen zu Laichzeiten ist verboten.
    @key p42/abs3 -/
def gefluegelVerboten (tag : Datum) (laichplatz laichzeit : Bool) : Option Bool :=
  abStand stand2014 tag (laichplatz && laichzeit)

/-- § 42 Abs 1: Muss der Inhaber einer Fischerkarte eine wahrgenommene Verunreinigung sofort dem Ausschuss anzeigen?
    @key p42/abs1 -/
def verunreinigungAnzeigen (tag : Datum) (fischerkarte wahrgenommen : Bool) : Option Bool :=
  abStand stand2014 tag (fischerkarte && wahrgenommen)

/-! ## Trockenlegung (§ 43) -/

/-- § 43 Abs 2: Ist die Mindestfrist gewahrt, also die Anzeige am `anzeige` mindestens zwei Wochen vor dem Arbeitsbeginn
    eingelangt? Ob sie darüber hinaus „zeitgerecht“ ist, prüft die Funktion nicht. Liegt der vierzehnte Tag
    davor auf einem freien Tag, ist zwischen ihm und dem vorangehenden Werktag offen (Lesart). Bei Gefahr im Verzug gilt
    stattdessen „unverzüglich“ (`trockenlegungGefahr`).
    @key p43/abs2/satz1 -/
def trockenlegungMindestfrist (k : Fristkalender) (anzeige beginn : Datum) : Option Wertung :=
  if Datum.lt beginn stand2014 || anzeige.jahr < 2000 then none else
    let spaet := beginn.toTag - 14
    let frueh := vorangehenderWerktag k spaet
    let a := anzeige.toTag
    some (if a ≤ frueh then ja else if spaet < a then nein else offen)

/-- § 43 Abs 2 Satz 2: Bei sofortiger Arbeit wegen Gefahr im Verzug ist unverzüglich anzuzeigen; ob das geschah, ist eine
    Wertung. Ohne Gefahr im Verzug ist der Satz nicht einschlägig (`none`).
    @key p43/abs2/satz2 -/
def trockenlegungGefahr (tag : Datum) (gefahrImVerzug : Bool) (unverzueglich : Wertung) : Option Wertung :=
  if Datum.lt tag stand2014 then none else
    if gefahrImVerzug then some unverzueglich else none

/-- § 43 Abs 1: Die Frist, über die Fische zu verfügen, ist angemessen; im Streit setzt sie der Magistrat fest.
    `festgesetzt`: die festgesetzte Frist in Tagen, sofern es einen Streit und eine Festsetzung gibt. Ohne Festsetzung
    entscheidet die Angemessenheit (Wertung).
    @key p43/abs1 -/
def verfuegungNochMoeglich (tag : Datum) (vergangeneTage : Nat) (festgesetzt : Option Nat) (angemessen : Wertung) :
    Option Wertung :=
  abStand stand2014 tag (match festgesetzt with
  | some f => ofBool (decide (vergangeneTage ≤ f))
  | none => angemessen)

/-! ## Gefangene Fische (§ 45) -/

/-- Was mit einem gefangenen Tier zu geschehen hat. -/
inductive Verbleib where
  /-- Sofort und vorsichtig zurück ins Wasser. -/
  | zuruecksetzen
  /-- Sofort töten und futtergerecht zerstückelt ins Fischwasser einbringen. -/
  | toetenEinbringen
  /-- Darf nicht ins Wasser zurückgesetzt werden. -/
  | nichtZuruecksetzen
  /-- Eine bewilligte Ausnahme (§ 47) oder Anordnung (§ 54 Abs 2) bestimmt, was geschieht. -/
  | nachBescheid
  /-- § 45 Abs 3 und 4 ordnen nichts an. -/
  | keineVorgabe
  /-- Hängt an der offenen Überlebensfrage. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Fang. -/
structure Fang where
  /-- Während der Schonzeit gefangen. -/
  schonzeit : Bool
  /-- Unter dem Mindestmaß. -/
  unterMass : Bool
  /-- Fischart in der Verordnung nach § 45 Abs 1 angeführt. -/
  inVerordnung : Bool
  /-- Heimisch. -/
  heimisch : Bool
  /-- Lässt der Zustand ein Weiterleben erwarten? -/
  lebensfaehig : Wertung
  /-- Von einer Ausnahme nach § 47 oder einer Anordnung nach § 54 Abs 2 erfasst. -/
  ausnahme : Bool
  deriving DecidableEq, Repr

/-- § 45 Abs 3 und 4 für Fische.
    @key p45/abs3
    @key p45/abs4/satz1 -/
def verbleib (tag : Datum) (f : Fang) : Option Verbleib :=
  abStand stand45 tag <|
    if f.ausnahme then Verbleib.nachBescheid
    else if !f.inVerordnung && !f.heimisch then Verbleib.nichtZuruecksetzen
    else if f.schonzeit || f.unterMass then
      match f.lebensfaehig with
      | .ja => Verbleib.zuruecksetzen
      | .nein => Verbleib.toetenEinbringen
      | .offen => Verbleib.offen
    else Verbleib.keineVorgabe

/-- § 45 Abs 4 Satz 2: Krusten- und Muscheltiere und Fischnährtiere, die nicht in der Verordnung stehen, nicht heimisch sind und
    unter die Verordnung (EU) Nr. 1143/2014 fallen, dürfen nicht zurückgesetzt werden.
    @key p45/abs4/satz2 -/
def wirbellosNichtZuruecksetzen (tag : Datum) (inVerordnung heimisch unterEu : Bool) : Option Bool :=
  abStand stand45 tag (!inVerordnung && !heimisch && unterEu)

/-! ## Geschützte Arten (§§ 46, 47) -/

/-- Die Handlungen des § 46. -/
inductive Handlung where
  | besitz | transport | handel | tausch | angebot
  deriving DecidableEq, Repr

/-- § 46: Verbot für der Natur entnommene Exemplare der Arten des Anhangs IV lit. a der Richtlinie 92/43/EWG, in allen
    Lebensstadien, lebend oder tot. Mit einer erteilten Ausnahme nach § 47 Abs 1 ist offen, was sie deckt.
    @key p46 -/
def geschuetztVerboten (tag : Datum) (anhangIV ausNatur ausnahme47 : Bool) (_handlung : Handlung) (_lebend : Bool) :
    Option Wertung :=
  abStand stand46 tag (if !(anhangIV && ausNatur) then nein else if ausnahme47 then offen else ja)

/-- Die Zwecke des § 47 Abs 1. -/
inductive Zweck where
  | zucht | wissenschaft | futter | sonstiger
  deriving DecidableEq, Repr

/-- § 47 Abs 1: Kann der Magistrat eine Ausnahme von den Verboten der §§ 45 und 46 gestatten? Nur auf Ansuchen der
    Fischereiausübungsberechtigten und zu einem der drei Zwecke; „kann“ heißt, dass kein Anspruch folgt.
    @key p47/abs1 -/
def ausnahmeMoeglich (tag : Datum) (ansuchenBerechtigter : Bool) (zweck : Zweck) : Option Bool :=
  abStand stand2014 tag <|
    ansuchenBerechtigter && (match zweck with | .sonstiger => false | _ => true)

/-! ## Weidgerechtigkeit (§§ 49, 49a) -/

/-- Fangmittel; die ersten acht nennt § 49 Abs 2. -/
inductive Mittel where
  | sprengstoff | schusswaffe | harpune | schlinge | legschnur | betaeubungsmittel | gift | strom
  | drahtsetzkescher | anderes
  deriving DecidableEq, Repr

/-- Fangmethoden; die ersten neun nennt § 49 Abs 3. -/
inductive Methode where
  | schwimmenTauchen | lebendesWirbeltierKoeder | kuenstlichesLicht | flugzeugOderFahrzeug
  | stechen | anreissen | prellen | keulen | andere
  deriving DecidableEq, Repr

/-- § 49 Abs 1 und 2 ohne Ausnahme: Verstößt das Mittel gegen die Weidgerechtigkeit? Für `anderes` entscheidet die Wertung.
    @key p49/abs1
    @key p49/abs2
    @key p49/abs7 -/
private def mittelUnweidgerecht (m : Mittel) (widerspricht : Wertung) : Wertung :=
  match m with
  | .anderes => widerspricht
  | _ => ja

/-- § 49 Abs 1 und 3 ohne Ausnahme.
    @key p49/abs3 -/
private def methodeUnweidgerecht (m : Methode) (widerspricht : Wertung) : Wertung :=
  match m with
  | .andere => widerspricht
  | _ => ja

/-- § 49a Abs 1: Sind die drei Voraussetzungen einer Ausnahmebewilligung erfüllt? `interesse`: zwingende Gründe des
    überwiegenden öffentlichen Interesses oder Verhütung ernster Vermögensschäden (Z 1); `keinGelinderes` (Z 2);
    `erhaltungszustand` (Z 3).
    @key p49a/abs1 -/
def ausnahmeZuBewilligen (tag : Datum) (antrag : Bool) (interesse keinGelinderes erhaltungszustand : Wertung) :
    Option Wertung :=
  abStand stand2014 tag (und (ofBool antrag) (und interesse (und keinGelinderes erhaltungszustand)))

/-- § 49a Abs 2: Deckt die Bewilligung den Gebrauch? Ohne Bewilligung oder außerhalb von Befristung und Bedingungen nein; bei
    verletzter Auflage offen (§ 64 Abs 1 lit b bestraft sie eigens).
    @key p49a/abs2 -/
def bewilligungDeckt (tag : Datum) (bewilligt fristUndBedingungen auflagenEingehalten : Bool) : Option Wertung :=
  abStand stand2014 tag
    (if !(bewilligt && fristUndBedingungen) then nein else if auflagenEingehalten then ja else offen)

/-- § 49 Abs 1 bis 3, 7 mit § 49a: Ist der Gebrauch des Mittels verboten? `deckt`: `bewilligungDeckt`. Eine Ausnahme hilft nicht
    gegen den Drahtsetzkescher (Abs 7).
    @key p49/abs7 -/
def mittelVerboten (tag : Datum) (m : Mittel) (widerspricht deckt : Wertung) : Option Wertung :=
  abStand stand2014 tag <|
    if m = .drahtsetzkescher then ja else und (nicht deckt) (mittelUnweidgerecht m widerspricht)

/-- § 49 Abs 3 mit § 49a.
    @key p49/abs3 -/
def methodeVerboten (tag : Datum) (m : Methode) (widerspricht deckt : Wertung) : Option Wertung :=
  abStand stand2014 tag (und (nicht deckt) (methodeUnweidgerecht m widerspricht))

/-- § 49 Abs 4: Unbeaufsichtigte ausliegende Angelzeuge sind verboten.
    @key p49/abs4 -/
def angelzeugVerboten (tag : Datum) (ausliegend beaufsichtigt : Bool) : Option Bool :=
  abStand stand2014 tag (ausliegend && !beaufsichtigt)

/-- Wie ein Wettbewerbsfang behandelt wird (§ 49 Abs 6). -/
structure Wettbewerb where
  /-- Gezielte Befischung einzelner Arten zur Bestandsregulierung. -/
  regulierung : Bool
  /-- Sofort zurückgesetzt. -/
  zurueck : Bool
  /-- Sofort angeeignet, entnommen und versorgt. -/
  entnommen : Bool
  deriving DecidableEq, Repr

/-- § 49 Abs 6: Ist der Fischfang im Rahmen eines Wettbewerbs erlaubt?
    @key p49/abs6 -/
def wettbewerbErlaubt (tag : Datum) (w : Wettbewerb) : Option Bool :=
  abStand stand2014 tag (w.regulierung && (w.zurueck || w.entnommen))

/-! ## Fangvorrichtungen (§§ 50, 51) -/

/-- § 50: Ist das Anbringen von Reusen, Fischkörben und anderen Selbstfangvorrichtungen verboten? In Wehrdurchlässen und
    Schleusen ja, auch für den Ausübungsberechtigten; ob die Genehmigung für Zuchtanlagen auch dort hilft, ist offen. An
    Zuchtanlagen ohne Genehmigung oder zu anderem Zweck ist offen, sonst nein.
    @key p50 -/
def selbstfangImWehrVerboten (tag : Datum) (wehrOderSchleuse zuchtanlage genehmigt zumSchutz : Bool) : Option Wertung :=
  abStand stand2014 tag <|
    if wehrOderSchleuse then (if zuchtanlage && genehmigt && zumSchutz then offen else ja)
    else if zuchtanlage && !(genehmigt && zumSchutz) then offen else nein

/-- § 51 Abs 1 bis 3: Ist eine Fangvorrichtung verboten? `wehr`: ständige
    Vorrichtung (Fischwehr) im Zuge eines fließenden Gewässers (Abs 1); sonst im Gewässer oder an dessen Mündung (Abs 2); `reichweiteCm` und `breiteCm`: bei gewöhnlichem Niederwasser vom Ufer im rechten Winkel;
    `absperrnetzAbfischung`: Netz zur Absperrung einer trockenzulegenden Strecke während der Abfischung (Abs 3).
    @key p51/abs1
    @key p51/abs2
    @key p51/abs3 -/
def vorrichtungVerboten (tag : Datum) (wehr : Bool) (reichweiteCm breiteCm : Nat) (absperrnetzAbfischung : Bool) :
    Option Bool :=
  abStand stand2014 tag <|
    wehr || (!absperrnetzAbfischung && decide (breiteCm < 2 * reichweiteCm))

/-! ## Fischereigeräte ohne Befugnis (§ 52) -/

/-- Wo jemand Fischereigeräte mit sich führt. -/
inductive Lage where
  /-- Auf Wasserfahrzeugen, in Badeanstalten, Wasserkraftanlagen oder ähnlichen Anlagen. -/
  | fahrzeugOderAnlage (verpacktOderFracht : Bool)
  /-- Abseits von Wegen in der Höhe von Fischwässern, fangbereit. -/
  | abseitsDerWege (fangbereit : Bool)
  /-- Anderswo. -/
  | anderswo
  deriving DecidableEq, Repr

/-- § 52 lit a und b: Verbot für Personen, die im betreffenden Fischwasser nicht zum Fischen befugt sind.
    @key p52 -/
def mitfuehrenVerboten (tag : Datum) (befugt : Bool) (l : Lage) : Option Bool :=
  abStand stand2014 tag <|
    !befugt && (match l with
      | .fahrzeugOderAnlage v => !v
      | .abseitsDerWege f => f
      | .anderswo => false)

/-- § 52 lit a: Verbot, das Mitführen oder Halten unverpackter Geräte durch nicht zur Fischerei befugte Angehörige oder
    Angestellte auf Wasserfahrzeugen oder in solchen Anlagen (`dort`) zu dulden. Ob der Eingang der lit a („ohne im betreffenden
    Fischwasser zum Fischen befugt zu sein“) auch für das Dulden gilt, ist eine Frage der Satzlesung: Für selbst Befugte
    (`selbstBefugt`) deshalb `offen`.
    @key p52 -/
def duldenVerboten (tag : Datum) (dort angehoerigeOderAngestellte unbefugt verpacktOderFracht selbstBefugt : Bool) :
    Option Wertung :=
  abStand stand2014 tag <|
    if dort && angehoerigeOderAngestellte && unbefugt && !verpacktOderFracht then (if selbstBefugt then offen else ja)
    else nein

/-- § 52 lit c: Verbotene Geräte (§§ 49 und 51) dürfen im Bereich von Fischwässern nicht unbefugt mitgeführt werden.
    @key p52 -/
def verbotenesGeraetVerboten (tag : Datum) (verbotenesGeraet imBereich befugt : Bool) : Option Bool :=
  abStand stand2014 tag (verbotenesGeraet && imBereich && !befugt)

/-! ## Verfall (§ 65) -/

/-- Welche Übertretung den Verfall trägt. -/
inductive Anlass where
  /-- Mit verbotenen Geräten oder Fangmitteln (§§ 49, 51) begangen (Abs 1 Satz 1). -/
  | verbotenesGeraet
  /-- Verbotene Selbstfangvorrichtung nach § 50 angebracht (Abs 1 Satz 2). -/
  | selbstfang
  /-- § 52 oder Verordnung nach § 45 Abs 1 übertreten (Abs 2). -/
  | befugnisOderSchonzeit
  /-- Anderes, etwa § 45 Abs 3 selbst. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Verfallsfolge. -/
inductive Verfall where
  /-- Ist auszusprechen. -/
  | zwingend
  /-- Kann ausgesprochen werden. -/
  | moeglich
  /-- § 65 trägt keinen Verfall. -/
  | keiner
  /-- Der Text entscheidet es nicht (Lesart im Dateikopf). -/
  | offen
  deriving DecidableEq, Repr

/-- Wem die Sache gehört und wie sie zum Täter kam (§ 65 Abs 1, § 17 Abs 1 VStG). -/
inductive Herkunft where
  /-- Eigentum des Täters oder eines Mitschuldigen. -/
  | eigen
  /-- Vom Verfügungsberechtigten überlassen, der die Verwendung für die Übertretung hätte erkennen müssen. -/
  | ueberlassenErkennbar
  /-- Vom Verfügungsberechtigten überlassen, ohne dass er das hätte erkennen müssen. -/
  | ueberlassenNichtErkennbar
  /-- Weder eigen noch überlassen, etwa gestohlen. -/
  | wederNoch
  deriving DecidableEq, Repr

/-- § 65 Abs 1 und 2 mit § 17 Abs 1 VStG. Nach Abs 1 genügt Eigentum oder jede Überlassung; für andere Sachen ist er offen
    (Lesart). Nach Abs 2 gilt § 17 Abs 1 VStG: Bei Überlassung muss die Verwendung erkennbar gewesen sein.
    @key p65/abs1
    @key p65/abs2 -/
def verfall (tag : Datum) (a : Anlass) (h : Herkunft) : Option Verfall :=
  abStand stand2014 tag <|
    match a with
    | .verbotenesGeraet | .selbstfang => if h = .wederNoch then Verfall.offen else Verfall.zwingend
    | .befugnisOderSchonzeit =>
        if h = .eigen || h = .ueberlassenErkennbar then Verfall.moeglich else Verfall.keiner
    | .sonstiger => Verfall.keiner

/-- § 65 Abs 3: Darf selbständig auf Verfall erkannt werden? Ja, wenn keine bestimmte Person verfolgt oder verurteilt werden
    kann und die übrigen Voraussetzungen vorliegen (Ermessen: „kann“). Kein eigener Stichtag; Fassung seit 2014.
    @key p65/abs3 -/
def selbstaendigerVerfall (tag : Datum) (personNichtVerfolgbar uebrigeVoraussetzungen : Bool) : Option Bool :=
  abStand stand2014 tag (personNichtVerfolgbar && uebrigeVoraussetzungen)

/-! ## Sätze -/

/-- **Satz (§ 49a):** Keine Ausnahme deckt den Drahtsetzkescher. -/
theorem ausnahme_nicht_fuer_kescher (tag : Datum) (h : Datum.lt tag stand2014 = false) (w deckt : Wertung) :
    mittelVerboten tag .drahtsetzkescher w deckt = some ja := by
  simp [mittelVerboten, abStand, h]

/-- **Satz (§ 49a):** Für die Mittel des § 49 Abs 2 hebt eine eingehaltene Ausnahme das Verbot auf. -/
theorem ausnahme_hebt_auf (tag : Datum) (h : Datum.lt tag stand2014 = false) (m : Mittel) (w : Wertung)
    (hm : m ≠ .drahtsetzkescher) : mittelVerboten tag m w ja = some nein := by
  cases w <;> cases m <;> simp_all [mittelVerboten, abStand, mittelUnweidgerecht] <;> decide

/-- **Satz (§ 65 Abs 1 und 2):** Verbotene Geräte verfallen, ob sie dem Täter gehören oder ihm überlassen wurden. Musste der
    Verfügungsberechtigte die Übertretung nicht erkennen, gibt es nach Abs 2 dagegen keinen Verfall. -/
theorem verfall_fremdes_geraet (tag : Datum) (hs : Datum.lt tag stand2014 = false) (h : Herkunft) (hh : h ≠ .wederNoch) :
    verfall tag .verbotenesGeraet h = some .zwingend ∧
    verfall tag .befugnisOderSchonzeit .ueberlassenNichtErkennbar = some .keiner := by
  simp [verfall, abStand, hs, hh]

/-- **Satz (§ 45 Abs 3):** Für den Verbleib wirkt die Schonzeit gleich wie das Mindestmaß. -/
theorem schonzeit_wie_untermass (tag : Datum) (v h a : Bool) (w : Wertung) :
    verbleib tag ⟨true, false, v, h, w, a⟩ = verbleib tag ⟨false, true, v, h, w, a⟩ := by
  simp [verbleib]

/-- **Satz (§ 45 Abs 4):** Ohne Ausnahme oder Anordnung geht eine nicht angeführte, nicht heimische Art nicht zurück ins Wasser. -/
theorem fremde_art_nie_zurueck (tag : Datum) (h : Datum.lt tag stand45 = false) (s u : Bool) (w : Wertung) :
    verbleib tag ⟨s, u, false, false, w, false⟩ = some .nichtZuruecksetzen := by
  simp [verbleib, abStand, h]

/-! ## Beispiele -/

example : schonstaetteVerboten ⟨2026, 3, 1⟩ true true = some true ∧ schonstaetteVerboten ⟨2026, 3, 1⟩ true false = some false ∧
    tauchenVerboten ⟨2026, 1, 10⟩ true = some true ∧ gefluegelVerboten ⟨2026, 4, 1⟩ true false = some false ∧
    verunreinigungAnzeigen ⟨2026, 4, 1⟩ true true = some true ∧ schonstaetteVerboten ⟨2013, 12, 31⟩ true true = none := by
  decide

-- Arbeitsbeginn Montag, 15. Juni 2026: der vierzehnte Tag davor ist Montag, 1. Juni.
example : trockenlegungMindestfrist argKalender ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some ja ∧
    trockenlegungMindestfrist argKalender ⟨2026, 6, 2⟩ ⟨2026, 6, 15⟩ = some nein := by decide +kernel
-- Beginn Sonntag, 21. Juni: der vierzehnte Tag davor ist Sonntag, 7. Juni, der vorangehende Werktag Samstag, 6. Juni.
example : trockenlegungMindestfrist argKalender ⟨2026, 6, 6⟩ ⟨2026, 6, 21⟩ = some ja ∧
    trockenlegungMindestfrist argKalender ⟨2026, 6, 7⟩ ⟨2026, 6, 21⟩ = some offen ∧
    trockenlegungMindestfrist argKalender ⟨2026, 6, 8⟩ ⟨2026, 6, 21⟩ = some nein := by decide +kernel

example : trockenlegungGefahr ⟨2026, 6, 1⟩ true offen = some offen ∧ trockenlegungGefahr ⟨2026, 6, 1⟩ false ja = none ∧
    verfuegungNochMoeglich ⟨2014, 1, 1⟩ 10 (some 10) nein = some ja ∧ verfuegungNochMoeglich ⟨2013, 12, 31⟩ 11 (some 10) ja = none ∧
    verfuegungNochMoeglich ⟨2026, 5, 1⟩ 11 (some 10) ja = some nein ∧
    verfuegungNochMoeglich ⟨2026, 5, 1⟩ 11 none ja = some ja := by decide

example : verbleib ⟨2026, 5, 1⟩ ⟨false, true, true, true, ja, false⟩ = some .zuruecksetzen ∧
    verbleib ⟨2026, 5, 1⟩ ⟨true, false, true, true, nein, false⟩ = some .toetenEinbringen ∧
    verbleib ⟨2026, 5, 1⟩ ⟨true, false, true, true, offen, false⟩ = some .offen ∧
    verbleib ⟨2026, 5, 1⟩ ⟨false, false, true, true, ja, false⟩ = some .keineVorgabe ∧
    verbleib ⟨2026, 5, 1⟩ ⟨true, true, false, true, ja, false⟩ = some .zuruecksetzen ∧
    verbleib ⟨2026, 5, 1⟩ ⟨true, false, true, true, ja, true⟩ = some .nachBescheid ∧
    verbleib ⟨2019, 6, 28⟩ ⟨true, false, true, true, ja, false⟩ = none ∧
    wirbellosNichtZuruecksetzen ⟨2026, 5, 1⟩ false false true = some true ∧
    wirbellosNichtZuruecksetzen ⟨2026, 5, 1⟩ false false false = some false := by decide

example : geschuetztVerboten ⟨2026, 5, 1⟩ true true false .handel false = some ja ∧
    geschuetztVerboten ⟨2026, 5, 1⟩ true false false .besitz true = some nein ∧
    geschuetztVerboten ⟨2026, 5, 1⟩ true true true .besitz true = some offen ∧
    geschuetztVerboten ⟨2021, 12, 13⟩ true true false .handel false = none ∧
    ausnahmeMoeglich ⟨2026, 5, 1⟩ true .wissenschaft = some true ∧ ausnahmeMoeglich ⟨2026, 5, 1⟩ true .sonstiger = some false ∧
    ausnahmeMoeglich ⟨2026, 5, 1⟩ false .zucht = some false := by decide

example : mittelVerboten ⟨2026, 5, 1⟩ .strom nein nein = some ja ∧ mittelVerboten ⟨2026, 5, 1⟩ .anderes offen nein = some offen ∧
    mittelVerboten ⟨2026, 5, 1⟩ .strom ja offen = some offen ∧
    methodeVerboten ⟨2026, 5, 1⟩ .anreissen nein nein = some ja ∧ methodeVerboten ⟨2026, 5, 1⟩ .anreissen nein ja = some nein ∧
    methodeVerboten ⟨2026, 5, 1⟩ .andere nein nein = some nein ∧
    ausnahmeZuBewilligen ⟨2026, 5, 1⟩ true ja ja nein = some nein ∧ ausnahmeZuBewilligen ⟨2026, 5, 1⟩ true ja offen ja = some offen ∧
    ausnahmeZuBewilligen ⟨2026, 5, 1⟩ true ja ja ja = some ja ∧ ausnahmeZuBewilligen ⟨2026, 5, 1⟩ false ja ja ja = some nein ∧
    bewilligungDeckt ⟨2026, 5, 1⟩ true false true = some nein ∧ bewilligungDeckt ⟨2026, 5, 1⟩ true true false = some offen ∧ bewilligungDeckt ⟨2026, 5, 1⟩ true true true = some ja ∧
    angelzeugVerboten ⟨2026, 5, 1⟩ true false = some true ∧
    angelzeugVerboten ⟨2026, 5, 1⟩ true true = some false := by decide

example : wettbewerbErlaubt ⟨2026, 5, 1⟩ ⟨true, false, true⟩ = some true ∧ wettbewerbErlaubt ⟨2026, 5, 1⟩ ⟨true, true, false⟩ = some true ∧
    wettbewerbErlaubt ⟨2026, 5, 1⟩ ⟨true, false, false⟩ = some false ∧ wettbewerbErlaubt ⟨2026, 5, 1⟩ ⟨false, true, true⟩ = some false := by
  decide

-- Ein 10 m breiter Bach: 5 m Reichweite ist erlaubt, 5,01 m nicht.
example : vorrichtungVerboten ⟨2026, 5, 1⟩ false 500 1000 false = some false ∧
    vorrichtungVerboten ⟨2026, 5, 1⟩ false 501 1000 false = some true ∧
    vorrichtungVerboten ⟨2026, 5, 1⟩ false 900 1000 true = some false ∧
    vorrichtungVerboten ⟨2026, 5, 1⟩ true 0 1000 true = some true ∧
    selbstfangImWehrVerboten ⟨2026, 5, 1⟩ true false true true = some ja ∧
    selbstfangImWehrVerboten ⟨2026, 5, 1⟩ true true true true = some offen ∧
    selbstfangImWehrVerboten ⟨2026, 5, 1⟩ false true false true = some offen ∧
    selbstfangImWehrVerboten ⟨2026, 5, 1⟩ false false false false = some nein ∧
    duldenVerboten ⟨2026, 5, 1⟩ true true true false false = some ja ∧
    duldenVerboten ⟨2026, 5, 1⟩ true true true false true = some offen ∧
    duldenVerboten ⟨2026, 5, 1⟩ false true true false false = some nein ∧
    duldenVerboten ⟨2026, 5, 1⟩ true true true true false = some nein := by decide

example : mitfuehrenVerboten ⟨2026, 5, 1⟩ false (.fahrzeugOderAnlage false) = some true ∧
    mitfuehrenVerboten ⟨2026, 5, 1⟩ false (.fahrzeugOderAnlage true) = some false ∧
    mitfuehrenVerboten ⟨2026, 5, 1⟩ false (.abseitsDerWege true) = some true ∧
    mitfuehrenVerboten ⟨2026, 5, 1⟩ true (.abseitsDerWege true) = some false ∧
    mitfuehrenVerboten ⟨2026, 5, 1⟩ false .anderswo = some false ∧
    verbotenesGeraetVerboten ⟨2026, 5, 1⟩ true true false = some true ∧
    verbotenesGeraetVerboten ⟨2026, 5, 1⟩ true true true = some false := by decide

example : verfall ⟨2026, 5, 1⟩ .selbstfang .eigen = some .zwingend ∧
    verfall ⟨2026, 5, 1⟩ .selbstfang .wederNoch = some .offen ∧
    verfall ⟨2026, 5, 1⟩ .verbotenesGeraet .wederNoch = some .offen ∧
    verfall ⟨2026, 5, 1⟩ .befugnisOderSchonzeit .eigen = some .moeglich ∧
    verfall ⟨2026, 5, 1⟩ .befugnisOderSchonzeit .ueberlassenErkennbar = some .moeglich ∧
    verfall ⟨2026, 5, 1⟩ .befugnisOderSchonzeit .wederNoch = some .keiner ∧
    verfall ⟨2013, 12, 31⟩ .verbotenesGeraet .eigen = none ∧
    verfall ⟨2026, 5, 1⟩ .sonstiger .eigen = some .keiner ∧ selbstaendigerVerfall ⟨2026, 5, 1⟩ true true = some true ∧
    selbstaendigerVerfall ⟨2026, 5, 1⟩ false true = some false ∧
    selbstaendigerVerfall ⟨2013, 12, 31⟩ true true = none := by decide

example : mittelVerboten ⟨2026, 5, 1⟩ .drahtsetzkescher nein ja = some ja :=
  ausnahme_nicht_fuer_kescher _ (by decide) _ _
example : mittelVerboten ⟨2026, 5, 1⟩ .gift nein ja = some nein := ausnahme_hebt_auf _ (by decide) _ _ (by decide)
example : verfall ⟨2026, 5, 1⟩ .verbotenesGeraet .ueberlassenNichtErkennbar = some .zwingend :=
  (verfall_fremdes_geraet _ (by decide) _ (by decide)).1
example : verbleib ⟨2026, 5, 1⟩ ⟨true, false, true, true, ja, false⟩ = verbleib ⟨2026, 5, 1⟩ ⟨false, true, true, true, ja, false⟩ :=
  schonzeit_wie_untermass _ _ _ _ _
example : verbleib ⟨2026, 5, 1⟩ ⟨false, false, false, false, ja, false⟩ = some .nichtZuruecksetzen :=
  fremde_art_nie_zurueck _ (by decide) _ _ _

end AustrianLawLean.WrFischG.Fangregeln
