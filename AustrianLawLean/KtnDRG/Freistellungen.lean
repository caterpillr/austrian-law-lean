import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.FristendeWerktag
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Dienstrechtsgesetz 1994: Karenzurlaub, Hospiz, Frühkarenz, Pflegefreistellung, Sabbatical (§§ 79 bis 82)

Gesetzesnummer 20000360, Fassung: RIS, geltende Fassung am 1. Jänner 2027. § 79 (LKT40018559, ab 1. Jänner 2024), § 79a
(LKT40013464), § 79b (LKT40013465), § 79c (LKT40020606, ab 1. Dezember 2025), § 80 (LKT40020607, ab 1. Dezember 2025),
§ 82 (LKT40018560, ab 1. Jänner 2024). Gelesen wurden die früheren Fassungen LKT40014609 und LKT40013463 (§ 79),
LKT40015358 und LKT40013466 (§ 79c), LKT40017415 und LKT40013468 (§ 80). Zu § 82 führt das RIS eine frühere Fassung
(LKT40013470) ohne lesbaren Text.

Das Gesetz gilt für Beamte des Landes Kärnten, nicht für Vertragsbedienstete und nicht für Landeslehrer (§ 1 Abs 4).

## Geltungsbeginn

Landesrecht ist im RIS erst ab 2020 historisch erfasst. Die Funktionen zu Anträgen, Ansprüchen und Ausmaßen geben für frühere Tage `none` oder
`offen`; die reinen Altersrechnungen (`kindUnterZwei`, `imDrittenMonat`, `begleitungAlter`, `alterZweiteWoche`) nicht. § 79 Abs 1c letzter Satz steht im RIS ab 1. Jänner 2024; die Inkrafttretensbestimmung nennt
für § 79 Abs 1c den 1. Dezember 2023, weshalb Urlaube mit früherem Beginn, deren zehn Jahre erst danach enden, bei Arbeit im
öffentlichen Interesse offen sind. Die Frühkarenz dauert nach der Fassung bis 28. Februar 2021 höchstens vier
Wochen, bis 30. November 2025 nur nach Abs 1 höchstens 31 Tage und nach Abs 2 und 3 vier Wochen, seit 1. Dezember 2025
überall 31 Tage; Abs 2a (Beamtinnen mit Partnerin) gibt es seit dann. Ob Abs 1 vorher schon die Partnerin der Mutter
erfasste (§ 1a: personenbezogene Ausdrücke meinen alle Geschlechter), ist offen. Bei der Pflegefreistellung brauchte man bis
27. Dezember 2022 für einen nahen Angehörigen den gemeinsamen Haushalt. § 82 ist nur in der Fassung ab 2024 modelliert. Die
Übergangsregel zum Sabbatical für die Gruppe nach § 15b (Anlage 11 Abs 5, LGBl mit Inkrafttreten am 1. Jänner 2026) ist ab
2026 gerechnet; frühere Fassungen dieser Regel sind nicht gelesen.

## Quellen

§ 79 Abs 1a: „Die Gewährung eines Karenzurlaubes kommt nicht in Betracht, wenn der Karenzurlaub zum Zweck der Ausübung einer
Tätigkeit gegen Entgelt bei einem anderen Dienstgeber beantragt wird, es sei denn, die Ausübung dieser Tätigkeit liegt im
öffentlichen Interesse.“

§ 79 Abs 1c: „spätestens mit dem Ablauf des Kalendermonates, in dem er gemeinsam mit früheren Karenzurlauben eine Gesamtdauer von
10 Jahren erreicht“ und „spätestens mit Ablauf des Jahres, in dem der Beamte sein 64. Lebensjahr vollendet“.

§ 79 Abs 3 Z 2: „für alle von Z 2 erfaßten Karenzurlaube insgesamt drei Jahre“.

§ 79 Abs 3b: „Mit dem Antritt eines die Dauer von sechs Monaten übersteigenden Karenzurlaubes“ … „ist, sofern gesetzlich nicht
anderes bestimmt ist, die Abberufung des Beamten von seinem Arbeitsplatz verbunden“.

§ 79a Abs 2: „hat mindestens einen Monat und höchstens drei Monate zu dauern und ist für jeden zu betreuenden Angehörigen
grundsätzlich nur einmal zulässig“. Abs 5: „spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn“.

§ 79b Abs 1: „für einen bestimmten, drei Monate nicht übersteigenden Zeitraum“ und „die Gesamtdauer der Maßnahmen pro Anlassfall
sechs Monate nicht überschreiten darf“. Abs 4: „fünf Monate nicht übersteigenden Zeitraum“, „neun Monate nicht überschreiten“,
„höchstens zweimal in der Dauer von jeweils höchstens neun Monaten“. Abs 8: „frühestens zwei Wochen nach Wegfall der
Sterbebegleitung“.

§ 79c Abs 1: „im Ausmaß von bis zu 31 Tagen“. Abs 2: „bis zur Vollendung des dritten Lebensmonats des Kindes“. Abs 3: „welches
das zweite Lebensjahr noch nicht vollendet hat“. Abs 4: „spätestens vier Wochen vor dem beabsichtigten Antritt bzw. spätestens
am Tag der Annahme an Kindes Statt“. Abs 7: „nur einmal zulässig“.

§ 80 Abs 1 Schlussteil: „Als nahe Angehörige sind der Ehegatte und Personen anzusehen, die mit dem Beamten in gerader Linie
verwandt sind, ferner Geschwister, Stief-, Wahl- und Pflegekinder sowie die Person, mit der der Beamte in eingetragener
Partnerschaft oder in Lebensgemeinschaft lebt.“ Abs 1 lit c: „sofern das Kind das zwölfte Lebensjahr noch nicht vollendet hat“.
Abs 2: „das Ausmaß der auf eine Woche entfallenden dienstplanmäßigen Dienstzeit“. Abs 2a: „das das zwölfte Lebensjahr noch
nicht überschritten hat“. Abs 3: „Bruchteile von Stunden sind hiebei auf volle Stunden aufzurunden.“

§ 82 Abs 1: „für einen Zeitraum von mindestens sechs und höchstens zwölf Monaten gegen anteilige Bezugskürzung innerhalb einer
Rahmenzeit von zwei bis fünf vollen Jahren“ und „seit mindestens drei Jahren ununterbrochen ein Dienstverhältnis zum Land
Kärnten besteht“. Abs 2: „spätestens drei Monate vor Beginn der beantragten Rahmenzeit“. Abs 3: „im Falle einer zwei- oder
dreijährigen Rahmenzeit erst nach Zurücklegung einer einjährigen und im Falle einer vier- oder fünfjährigen Rahmenzeit erst nach
Zurücklegung einer zweijährigen Dienstleistungszeit“. Abs 6: „sobald feststeht, dass der jeweilige Anlass die Dauer eines Monats
überschreitet“.

## Lesarten

* **Fristen rückwärts.** Wo eine Meldung oder ein Antrag spätestens eine Zahl von Monaten vor einem Tag zu stellen ist, werden
  beide Rechnungen gebildet (vom Beginn zurück und vom Antrag vorwärts). Wo sie verschieden ausgehen, ist die Antwort `offen`.
* **Vollendung des 64. Lebensjahres bei Geburt am 1. Jänner.** Je nach Zählweise endet das Jahr früher oder später: `none`.
* **Dritter Lebensmonat.** Der Monatstag selbst liegt nach der einen Zählung noch im dritten Monat, nach der anderen nicht.
* **§ 80 Abs 2a ‚nicht überschritten‘.** Der Text sagt in Abs 1 lit c ‚nicht vollendet‘ und in Abs 2a ‚nicht überschritten‘.
  Zwischen dem 12. und dem 13. Geburtstag ist Abs 2a offen gelassen.
* **Geburtstage.** Am 12. und am 40. Geburtstag und am 2. Geburtstag bei der Annahme ist offen, ob das Lebensjahr mit Beginn
  oder mit Ablauf des Tages vollendet wird.
* **Fristen rückwärts am freien Tag.** Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist bis zum nächsten
  Werktag offen.
* **Monate und Tage.** Eine Dauer wird als volle Monate und Resttage angegeben.

## Befunde

* Schwiegereltern sind keine nahen Angehörigen im Sinn des § 80 Abs 1: Pflegefreistellung für sie braucht den gemeinsamen
  Haushalt. § 79b Abs 1 nennt sie dagegen ausdrücklich für die Familienhospizfreistellung (im Modell ist der Personenkreis
  dort keine Eingabe).
* Für Beamtinnen mit Partnerin steht die Frühkarenz ausdrücklich erst seit 1. Dezember 2025 im Gesetz (Abs 2a).
* Seit 2024 endet ein Karenzurlaub für eine bezahlte Tätigkeit im öffentlichen Interesse nicht mehr nach zehn Jahren, sondern
  nur mit dem 64. Lebensjahr. Die zehn Jahre gelten auch nicht bei der Pflege eines behinderten Kindes (§ 79a Abs 2).

## Rechtsprechung

Gesucht am 1. Jänner 2027 im RIS: Rechtssätze von VwGH und LVwG zu K-DRG §§ 79, 79a, 80 und 82 (je 0 Treffer) und
Entscheidungstexte des VwGH zu ‚K-DRG‘ mit ‚Pflegefreistellung‘ (0 Treffer). Keine Entscheidung wird verwendet.

## Nicht modelliert

§§ 78 und 81 sind nicht modelliert. Von § 79c Abs 1 wird der Zeitraum (bis zum Ende des Beschäftigungsverbots der Mutter)
nicht geprüft.

@nicht-modelliert 20000360/p79/abs1a/satz2: Beendigung des Urlaubs, wenn währenddessen eine solche Tätigkeit aufgenommen wird.
@nicht-modelliert 20000360/p79/abs1b: Beurlaubung kraft Gesetzes für die Mitgliedschaft in einem zwischenstaatlichen Organ, ohne Rechenwert.
@nicht-modelliert 20000360/p79/abs1d/z1: Kinderbetreuung bis zur Schulpflicht, Z 2 und 3: die Eingabe `ausgenommen`.
@nicht-modelliert 20000360/p79/abs2: Nichtberücksichtigung der Karenzzeit für zeitabhängige Rechte ist die Regel zu Abs 3.
@nicht-modelliert 20000360/p79/abs3/z1: Anrechnung für die Dauer des Anlasses, ohne Höchstmaß.
@nicht-modelliert 20000360/p79/abs3a: Anrechnung früherer Karenzurlaube auf das Höchstmaß: in der Eingabe `bisher` enthalten.
@nicht-modelliert 20000360/p79/abs4: Rückkehr an den Arbeitsplatz, Wertung der Dienstinteressen.
@nicht-modelliert 20000360/p79/abs5: Besoldung bei anderem Arbeitsplatz (§ 166b).
@nicht-modelliert 20000360/p79/abs6: Abändernde Anordnung bei Katastrophen.
@nicht-modelliert 20000360/p79a/abs4: Glaubhaftmachung.
@nicht-modelliert 20000360/p79a/abs6: Vorzeitige Beendigung ist Ermessen.
@nicht-modelliert 20000360/p79a/abs7: Anrechnung für zeitabhängige Rechte nach den dort genannten Paragraphen.
@nicht-modelliert 20000360/p79a/abs8: Ende der Berücksichtigung als ruhegenussfähige Dienstzeit.
@nicht-modelliert 20000360/p79b/abs1/s1/satz4: Für die Herabsetzung der Wochendienstzeit gelten die §§ 53, 54 und 55 Abs 1
(Verfahren und Folgen der Herabsetzung); diese sind nicht gelesen. `hospizGesamt` sagt daher nur, ob die Dauer passt.
@nicht-modelliert 20000360/p79b/abs2: Glaubhaftmachung.
@nicht-modelliert 20000360/p79b/abs3: Entscheidungsfrist in Arbeitstagen, ohne Kalender des Landes.
@nicht-modelliert 20000360/p79b/abs5: Bezüge nach § 147.
@nicht-modelliert 20000360/p79b/abs6: Kein gemeinsamer Haushalt nötig; daher fehlt er bei den Eingaben.
@nicht-modelliert 20000360/p79b/abs7: Berücksichtigung für zeitabhängige Rechte.
@nicht-modelliert 20000360/p79b/abs8/satz1: Meldung des Wegfalls.
@nicht-modelliert 20000360/p79b/abs8/satz3: Rückkehr auf Verlangen der Landesregierung.
@nicht-modelliert 20000360/p79b/abs1/s1/satz2: Weiterer Personenkreis (Wahl- und Pflegeeltern, Kinder des Partners); er ist
nicht Eingabe.
@nicht-modelliert 20000360/p79c/abs1/satz2: Fristen nach § 5 K-MEKG, wenn für die Mutter keine Mutterschutzvorschrift gilt.
@nicht-modelliert 20000360/p79c/abs5: Vorzeitiges Ende bei Aufhebung des Haushalts.
@nicht-modelliert 20000360/p79c/abs6: Gleichstellung mit der Väter-Karenz.
@nicht-modelliert 20000360/p80/abs1/litb: Ausfall der Betreuungsperson nach § 23 K-MEKG, ohne eigene Zahl.
@nicht-modelliert 20000360/p80/abs4: Anrechnung aus dem Vertragsdienstverhältnis: in der Eingabe `verbraucht` enthalten.
@nicht-modelliert 20000360/p80/abs5: Erholungsurlaub ohne kalendermäßige Festlegung.
@nicht-modelliert 20000360/p82/abs1/z1: Wichtige dienstliche Interessen sind eine Wertung der Behörde.
@nicht-modelliert 20000360/p82/abs2/satz2-5: Inhalt des Antrags, Vereinbarung und Vertretung; ohne Rechenwert.
@nicht-modelliert 20000360/p82/abs3/satz2-3: Ungeteilter Verbrauch und keine Heranziehung zum Dienst.
@nicht-modelliert 20000360/p82/abs4: Dienst im gewöhnlichen Beschäftigungsausmaß während der Dienstleistungszeit; ohne
Rechenwert.
@nicht-modelliert 20000360/p82/abs5: Widerruf ist Ermessen.
-/

-- Modultabelle: §§ 79, 79a, 79b, 79c, 80, 82 K-DRG (Karenz- und Freistellungsrechte der Kärntner Landesbeamten) | `hospiz_gesamt`, `fruehkarenz_seit_2025`, `ktn_sabbatical_fruehestens`

namespace AustrianLawLean.KtnDRG.Freistellungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Eine Dauer in vollen Monaten und Resttagen liegt nicht über `grenze` Monaten. -/
def bisMonate (monate tage grenze : Nat) : Bool := decide (monate < grenze ∨ (monate = grenze ∧ tage = 0))

/-- Das Ergebnis nur für Stichtage ab `von`; davor ist die Fassung nicht modelliert. -/
def ab {α : Type} (stichtag von : Datum) (x : α) : Option α := if Datum.lt stichtag von then none else some x

/-- Beginn der im RIS erfassten Fassungen. -/
def erfasst : Datum := ⟨2020, 1, 1⟩

/-- Beginn der modellierten Fassung des § 82. -/
def sabbaticalFassung : Datum := ⟨2024, 1, 1⟩

/-! ## Karenzurlaub (§ 79) -/

/-- Steht der Gewährung eines Karenzurlaubs nichts Gesetzliches entgegen (§ 79 Abs 1 und 1a)? Ein Anspruch folgt daraus
    nicht, der Urlaub ‚kann‘ gewährt werden. Die Höchstdauer (Abs 1c, siehe `karenzEnde`) ist hier nicht geprüft.
    @key 20000360/p79/abs1
    @key 20000360/p79/abs1a/satz1 -/
def karenzurlaubNichtAusgeschlossen (stichtag : Datum) (entgeltlichAnderswo : Bool)
    (oeffentlichesInteresse zwingendeGruende : Wertung) : Option Wertung :=
  ab stichtag erfasst
    (Wertung.und (Wertung.nicht zwingendeGruende) (if entgeltlichAnderswo then oeffentlichesInteresse else .ja))

/-- Wann ein Karenzurlaub spätestens endet. -/
inductive Hoechstende where
  | spaetestens (tag : Datum)
  | keineHoechstdauer
  | offen
  deriving DecidableEq, Repr

/-- Letzter Tag des Kalendermonats eines Tages. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Der frühere zweier Tage. -/
def frueher (a b : Datum) : Datum := if Datum.le a b then a else b

/-- Spätestes Ende eines Karenzurlaubs (§ 79 Abs 1c und 1d). `ausgenommen`: Karenz, Karenzurlaub zur Kinderbetreuung bis zur
    Schulpflicht, nach Elternschutzrecht oder kraft Gesetzes (Abs 1d). `zehnJahre`: Tag, an dem mit den früheren
    Karenzurlauben zehn Jahre erreicht sind. `oeffentlicheArbeit`: bezahlte Tätigkeit bei einem anderen Dienstgeber im
    öffentlichen Interesse (Abs 1c letzter Satz, ab 2024). `pflegeBehindertesKind`: Urlaub nach § 79a Abs 1 Z 1, für den
    die zehn Jahre nicht gelten (§ 79a Abs 2); dann gilt die frühere der Grenzen aus dem 64. Lebensjahr des Beamten und dem
    40. Geburtstag des Kindes (§ 79a Abs 1 Z 1, `geburtKind`; am Geburtstag selbst endet das 40. Lebensjahr spätestens).
    Ohne bekannten Geburtstag des Kindes (`none`) ist das Ende offen. `beginn`: Beginn des Urlaubs.
    @key 20000360/p79/abs1c
    @key 20000360/p79/abs1d
    @key 20000360/p79a/abs2/satz1 -/
def karenzEnde (beginn geburt zehnJahre : Datum) (ausgenommen pflegeBehindertesKind : Bool) (geburtKind : Option Datum)
    (oeffentlicheArbeit : Wertung) : Hoechstende :=
  if beginn.jahr < 2020 then .offen
  else if ausgenommen then .keineHoechstdauer
  else if geburt.monat = 1 ∧ geburt.tag = 1 then .offen
  else
    let alter : Datum := ⟨geburt.jahr + 64, 12, 31⟩
    let beide := Hoechstende.spaetestens (frueher (monatsende zehnJahre) alter)
    if pflegeBehindertesKind then
      match geburtKind with
      | none => .offen
      | some k => .spaetestens (frueher (Datum.geburtstag k 40) alter)
    else if beginn.jahr < 2024 then
      if oeffentlicheArbeit = .nein ∨ Datum.lt (monatsende zehnJahre) ⟨2023, 12, 1⟩ ∨
          Datum.le alter (monatsende zehnJahre) then beide
      else .offen
    else match oeffentlicheArbeit with
      | .ja => .spaetestens alter
      | .nein => beide
      | .offen => if Datum.le alter (monatsende zehnJahre) then beide else .offen

/-- Anrechenbare Monate eines Karenzurlaubs zur Ausbildung, bei der EU oder im Entwicklungsdienst (§ 79 Abs 3 Z 2):
    zusammen mit den früher angerechneten höchstens drei Jahre; nur auf Antrag.
    @key 20000360/p79/abs3/satz1
    @key 20000360/p79/abs3/z2
    @key 20000360/p79/abs3/s1 -/
def anrechenbareMonate (stichtag : Datum) (bisher neu : Nat) (antrag : Bool) : Option Nat :=
  ab stichtag erfasst (if antrag then min neu (36 - bisher) else 0)

/-- Wird der Beamte mit Antritt vom Arbeitsplatz abberufen (§ 79 Abs 3b)? Maßgebend ist, ob die Karenz oder der
    Karenzurlaub zusammen mit denen der letzten zwölf Monate sechs Monate übersteigt.
    @key 20000360/p79/abs3b -/
def abberufung (stichtag : Datum) (monate tage : Nat) (gesetzlichAnderes : Wertung) : Option Wertung :=
  ab stichtag erfasst (if bisMonate monate tage 6 then .nein else Wertung.nicht gesetzlichAnderes)

/-! ## Karenzurlaub zur Pflege (§ 79a) -/

/-- Stufe der Schulpflicht des behinderten Kindes (§ 79a Abs 3). -/
inductive Schulstufe where
  | vorSchulpflicht
  | waehrendSchulpflicht
  | nachSchulpflicht
  deriving DecidableEq, Repr

/-- Beansprucht das behinderte Kind die Arbeitskraft gänzlich (§ 79a Abs 3)?
    @key 20000360/p79a/abs3 -/
def gaenzlichBeansprucht (stufe : Schulstufe) (staendigeHilfe vomSchulbesuchBefreit dauerndBettlaegerig : Bool) : Bool :=
  match stufe with
  | .vorSchulpflicht => staendigeHilfe
  | .waehrendSchulpflicht => vomSchulbesuchBefreit || staendigeHilfe
  | .nachSchulpflicht => dauerndBettlaegerig || staendigeHilfe

/-- Anspruch auf Karenzurlaub zur Pflege eines behinderten Kindes (§ 79a Abs 1 Z 1): Der Beamte widmet sich der Pflege
    (`widmetSichDerPflege`), gemeinsamer Haushalt, erhöhte Familienbeihilfe, gänzliche Beanspruchung, bis zum 40.
    Geburtstag. Den Antrag setzt die Funktion voraus. Der Haushalt besteht bei Heilbehandlung weiter.
    Am 40. Geburtstag offen. Vor 2020 offen.
    @key 20000360/p79a/abs1/satz1
    @key 20000360/p79a/abs1/z1
    @key 20000360/p79a/abs1/s1 -/
def anspruchKind (widmetSichDerPflege haushalt erhoehteBeihilfe beansprucht : Bool) (geburt tag : Datum) : Wertung :=
  if tag.jahr < 2020 then .offen
  else if !(widmetSichDerPflege && haushalt && erhoehteBeihilfe && beansprucht) then .nein
  else if Datum.lt tag (Datum.geburtstag geburt 40) then .ja
  else if tag = Datum.geburtstag geburt 40 then .offen
  else .nein

/-- Anspruch bei Pflege eines Angehörigen (§ 79a Abs 1 Z 2 und 3). Der Beamte muss sich der Pflege widmen
    (`widmetSichDerPflege`); den Antrag setzt die Funktion voraus. Die Person muss in § 79b Abs 1 genannt sein
    (`angehoeriger`). Z 2: Pflegegeld ab Stufe 3 und Pflege unter gänzlicher Beanspruchung in häuslicher Umgebung
    (`ganzZuhause`). Z 3: demenziell erkrankt oder minderjährig mit Pflegegeld ab Stufe 1.
    @key 20000360/p79a/abs1/z2
    @key 20000360/p79a/abs1/z3 -/
def anspruchAngehoerige (stichtag : Datum) (pflegestufe : Nat)
    (widmetSichDerPflege dementOderMinderjaehrig angehoeriger ganzZuhause : Bool) : Option Bool :=
  ab stichtag erfasst
    (widmetSichDerPflege && angehoeriger && ((decide (3 ≤ pflegestufe) && ganzZuhause) ||
      (dementOderMinderjaehrig && decide (1 ≤ pflegestufe))))

/-- Hält die Dauer der Pflegekarenz nach Abs 1 Z 2 und 3 die Grenzen ein: mindestens ein, höchstens drei Monate
    (§ 79a Abs 2)? Über den Anspruch sagt das nichts (`anspruchAngehoerige`).
    @key 20000360/p79a/abs2/satz1
    @key 20000360/p79a/abs2/satz2 -/
def pflegekarenzDauer (stichtag : Datum) (monate tage : Nat) : Option Bool :=
  ab stichtag erfasst (decide (1 ≤ monate) && bisMonate monate tage 3)

/-- Steht die Einmaligkeit einer Pflegekarenz für denselben Angehörigen nicht entgegen (§ 79a Abs 2 letzter Satz)? Einmal
    grundsätzlich, ein zweites Mal nur nach Erhöhung um mindestens eine Pflegegeldstufe. Über den Anspruch sagt das nichts.
    @key 20000360/p79a/abs2/satz3 -/
def pflegekarenzNichtVerbraucht (stichtag : Datum) (bisherige : Nat) (erhoehungSeitherUmStufe : Bool) : Option Bool :=
  ab stichtag erfasst (bisherige == 0 || (bisherige == 1 && erhoehungSeitherUmStufe))

/-- Ist eine Handlung am `tag` spätestens bis `letzter` noch rechtzeitig? Nach dem letzten Tag, aber bis zum nächsten
    Werktag ist das offen. -/
def spaetestensBis (tag letzter : Datum) : Wertung :=
  if Datum.le tag letzter then .ja
  else if Datum.toTag tag ≤ AustrianLawLean.Grundlagen.Fristende.werktagAvg (Datum.toTag letzter) then .offen
  else .nein

/-- War ein Antrag spätestens `monate` Monate vor `beginn` gestellt? Wo die Rechnung vom Beginn zurück und die vom Antrag
    vorwärts verschieden ausgehen (Monatsende), offen.
    @key 20000360/p79a/abs5 -/
def monateVorher (antrag beginn : Datum) (monate : Nat) : Wertung :=
  if Datum.lt antrag erfasst then .offen
  else if spaetestensBis antrag (DatumZurueck.monateZurueck beginn monate) = .nein ∧
      Datum.le (Datum.plusMonate antrag monate) beginn then .offen
  else spaetestensBis antrag (DatumZurueck.monateZurueck beginn monate)

/-- Antrag rechtzeitig (§ 79a Abs 5): eine Frist gilt nur bei mehr als drei Monaten Karenzurlaub nach Abs 1 Z 1. Ohne diese
    Frist ist ein Antrag bis zum Beginn rechtzeitig, ein späterer offen. -/
def antragPflegeKindRechtzeitig (monate tage : Nat) (antrag beginn : Datum) : Wertung :=
  if Datum.lt antrag erfasst then .offen
  else if bisMonate monate tage 3 then (if Datum.le antrag beginn then .ja else .offen)
  else monateVorher antrag beginn 2

/-! ## Familienhospizfreistellung (§ 79b) -/

/-- Anlass der Familienhospizfreistellung. -/
inductive Anlass where
  /-- Sterbebegleitung eines nahen Angehörigen, auch der Schwiegereltern und Schwiegerkinder (Abs 1). -/
  | sterbebegleitung
  /-- Betreuung eines schwersterkrankten Kindes (Abs 4). -/
  | schwerkrankesKind
  deriving DecidableEq, Repr

/-- Höchstdauer der ersten Gewährung in Monaten (§ 79b Abs 1 und 4). -/
def erstHoechst : Anlass → Nat
  | .sterbebegleitung => 3
  | .schwerkrankesKind => 5

/-- Höchstgesamtdauer je Anlassfall in Monaten (§ 79b Abs 1 und 4). -/
def gesamtHoechst : Anlass → Nat
  | .sterbebegleitung => 6
  | .schwerkrankesKind => 9

/-- Passt die Dauer der ersten Gewährung? Nur die Dauer, nicht die übrigen Voraussetzungen.
    @key 20000360/p79b/abs1/satz1
    @key 20000360/p79b/abs1/z1
    @key 20000360/p79b/abs1/z2
    @key 20000360/p79b/abs1/z3
    @key 20000360/p79b/abs1/s1/satz1
    @key 20000360/p79b/abs4/satz2 -/
def hospizErst (stichtag : Datum) (a : Anlass) (monate tage : Nat) : Option Bool :=
  ab stichtag erfasst (bisMonate monate tage (erstHoechst a))

/-- Passt die Gesamtdauer mit Verlängerung? Nur die Dauer, nicht die übrigen Voraussetzungen.
    @key 20000360/p79b/abs1/s1/satz5
    @key 20000360/p79b/abs4/satz1 -/
def hospizGesamt (stichtag : Datum) (a : Anlass) (monate tage : Nat) : Option Bool :=
  ab stichtag erfasst (bisMonate monate tage (gesamtHoechst a))

/-- Dienstplanerleichterungen dürfen den Dienstbetrieb nicht erheblich beeinträchtigen (§ 79b Abs 1 Schlussteil Satz 3).
    Gibt `ja`, wenn keine erhebliche Beeinträchtigung vorliegt, `nein`, wenn sie vorliegt; ist das noch nicht beurteilt,
    `offen`.
    @key 20000360/p79b/abs1/s1/satz3 -/
def ktnHospizErleichterungZulaessig (erheblicheBeeintraechtigung : Wertung) : Wertung := Wertung.nicht erheblicheBeeintraechtigung

/-- Nach voller Ausschöpfung: eine weitere Verlängerung für ein schwersterkranktes Kind (§ 79b Abs 4 letzter Satz): höchstens
    zweimal, je höchstens neun Monate, und nur anlässlich einer weiteren medizinisch notwendigen Therapie.
    @key 20000360/p79b/abs4/satz3 -/
def hospizWeitere (stichtag : Datum) (ausgeschoepft : Bool) (bisherigeWeitere : Nat) (neueTherapie : Bool)
    (monate tage : Nat) : Option Bool :=
  ab stichtag erfasst (ausgeschoepft && decide (bisherigeWeitere < 2) && neueTherapie && bisMonate monate tage 9)

/-- Frühester Tag, an dem der Beamte die Rückkehr zur ursprünglichen Wochendienstzeit verlangen kann (§ 79b Abs 8):
    zwei Wochen nach Wegfall der Sterbebegleitung.
    @key 20000360/p79b/abs8/satz2 -/
def rueckkehrAb (wegfall : Datum) : Option Datum := ab wegfall erfasst (Datum.plusTage wegfall 14)

/-! ## Frühkarenz (§ 79c) -/

/-- Für wen die Frühkarenz ist. -/
inductive Frueh where
  /-- Partner der Mutter (Abs 1). -/
  | partnerDerMutter
  /-- Männlicher Beamter mit männlichem Partner (Abs 2). -/
  | vaterMitPartner
  /-- Beamtin mit Partnerin (Abs 2a). -/
  | mitPartnerin
  /-- Adoption oder Pflege eines Kindes unter zwei Jahren (Abs 3). -/
  | annahme
  deriving DecidableEq, Repr

/-- Höchstausmaß der Frühkarenz in Tagen für eine Geburt oder Annahme am `ereignis` (§ 79c Abs 1 bis 3). `none`: vor 2020
    oder in der damaligen Fassung nicht geregelt.
    @key 20000360/p79c/abs1/satz1
    @key 20000360/p79c/abs2
    @key 20000360/p79c/abs2a
    @key 20000360/p79c/abs3 -/
def fruehHoechstTage (f : Frueh) (ereignis : Datum) : Option Nat :=
  if ereignis.jahr < 2020 then none
  else if Datum.le ⟨2025, 12, 1⟩ ereignis then some 31
  else if f = .mitPartnerin then none
  else if Datum.le ⟨2021, 3, 1⟩ ereignis ∧ f = .partnerDerMutter then some 31
  else some 28

/-- Liegt der Tag noch vor dem Ende des dritten Lebensmonats (§ 79c Abs 2 und 2a)? Am Monatstag selbst offen.
    @key 20000360/p79c/abs2a -/
def imDrittenMonat (geburt tag : Datum) : Wertung :=
  if Datum.lt tag geburt then .nein
  else if Datum.lt tag (Datum.plusMonate geburt 3) then .ja
  else if tag = Datum.plusMonate geburt 3 then .offen
  else .nein

/-- Darf das Kind angenommen werden (§ 79c Abs 3): am Tag der Annahme noch nicht zwei Jahre alt. Am zweiten Geburtstag
    offen.
    @key 20000360/p79c/abs3 -/
def kindUnterZwei (geburt annahme : Datum) : Wertung :=
  if Datum.lt annahme (Datum.geburtstag geburt 2) then .ja
  else if annahme = Datum.geburtstag geburt 2 then .offen
  else .nein

/-- Rechtzeitige Meldung (§ 79c Abs 4): vier Wochen vor dem Antritt, bei Annahme spätestens am Tag der Annahme (dann ist
    `antritt` der Tag der Annahme).
    @key 20000360/p79c/abs4 -/
def meldungRechtzeitig (meldung antritt : Datum) (beiAnnahme : Bool) : Option Wertung :=
  ab meldung erfasst
    (if beiAnnahme then (if Datum.le meldung antritt then .ja else .nein)
     else spaetestensBis meldung (Datum.ofTag (Datum.toTag antritt - 28)))

/-- Hält eine Frühkarenz dieser Länge das Ausmaß ein (§ 79c Abs 1 und 7): im Höchstausmaß, ungeteilt und nur einmal je
    Kind. Partnerschaft, gemeinsamer Haushalt, Alter des Kindes und Zeitraum sind hier nicht geprüft.
    `tage` ist die Länge des einen, ungeteilten Blocks.
    @key 20000360/p79c/abs1/satz3
    @key 20000360/p79c/abs7 -/
def fruehAusmassEingehalten (f : Frueh) (ereignis : Datum) (tage : Nat) (schonBezogen : Bool) : Option Bool :=
  (fruehHoechstTage f ereignis).map fun h => !schonBezogen && decide (tage ≤ h)

/-! ## Pflegefreistellung (§ 80) -/

/-- Verwandtschaft der zu pflegenden Person zum Beamten. -/
inductive Person where
  | ehegatteOderPartner
  | geradeLinie
  | geschwister
  | stiefWahlPflegekind
  | kindDesPartners
  /-- Nicht naher Angehöriger, etwa Schwiegereltern, Onkel, Freunde. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Nahe Angehörige nach dem Schlussteil des § 80 Abs 1. Das Kind des Partners steht dort nicht, kommt aber in Abs 1 lit a der
    früheren Fassung ausdrücklich vor.
    @key 20000360/p80/abs1/s1 -/
def naherAngehoeriger : Person → Bool
  | .ehegatteOderPartner | .geradeLinie | .geschwister | .stiefWahlPflegekind => true
  | .kindDesPartners | .sonstige => false

/-- Eigenes, Wahl- oder Pflegekind: Anspruch auch ohne gemeinsamen Haushalt (§ 80 Abs 6). -/
def eigenesKind (p : Person) (istEigenesWahlOderPflegekind : Bool) : Bool :=
  (p == .geradeLinie || p == .stiefWahlPflegekind) && istEigenesWahlOderPflegekind

/-- Gehört die Person zum Kreis, für dessen Pflege § 80 Abs 1 lit a Pflegefreistellung gibt? Erkrankung oder Unfall,
    Notwendigkeit der Pflege und Nachweis sind nicht geprüft. Seit 28. Dezember 2022
    genügt die nahe Angehörigkeit oder der gemeinsame Haushalt; davor brauchte es den Haushalt, außer beim eigenen, Wahl- oder
    Pflegekind (Abs 6). Vor 2020 `none`.
    @key 20000360/p80/abs1/satz1
    @key 20000360/p80/abs1/lita
    @key 20000360/p80/abs6 -/
def pflegeKreisLitA (tag : Datum) (p : Person) (haushalt eigenesWahlPflegekind : Bool) : Option Bool :=
  if tag.jahr < 2020 then none
  else if Datum.le ⟨2022, 12, 28⟩ tag then some (naherAngehoeriger p || haushalt || eigenesKind p eigenesWahlPflegekind)
  else some ((haushalt && (naherAngehoeriger p || p == .kindDesPartners)) || eigenesKind p eigenesWahlPflegekind)

/-- Begleitung eines Kindes in die Krankenanstalt (§ 80 Abs 1 lit c): Kind noch nicht zwölf. Am 12. Geburtstag offen.
    @key 20000360/p80/abs1/litc -/
def begleitungAlter (geburt tag : Datum) : Wertung :=
  if Datum.lt tag (Datum.geburtstag geburt 12) then .ja
  else if tag = Datum.geburtstag geburt 12 then .offen
  else .nein

/-- Darf die Pflegefreistellung in dieser Dauer in Minuten genommen werden (§ 80 Abs 2 Satz 1 und 2)? Volle Stunden sind
    stundenweise möglich. Bei Schicht-, Wechsel- oder unregelmäßigem Dienst gehen nur volle Stunden; sonst ist ein
    Bruchteil einer Stunde offen, weil ein ganzer Diensttag (‚tageweise‘) auch einen Bruchteil enthalten kann.
    @key 20000360/p80/abs2/satz1
    @key 20000360/p80/abs2/satz2 -/
def ktnPflegefreiDauerZulaessig (schichtdienst : Bool) (minuten : Nat) : Wertung :=
  if minuten % 60 = 0 then .ja else if schichtdienst then .nein else .offen

/-- Restanspruch der ersten Woche in Stunden (§ 80 Abs 2 Satz 3 und 4): eine Wochendienstzeit je Kalenderjahr. Bei Teilzeit
    ist `wochenstunden` die verminderte Zeit.
    @key 20000360/p80/abs2/satz3
    @key 20000360/p80/abs2/satz4 -/
def restStunden (stichtag : Datum) (wochenstunden verbraucht : Nat) : Option Nat :=
  ab stichtag erfasst (wochenstunden - verbraucht)

/-- Umrechnung der verbrauchten Zeit bei geänderter Wochendienstzeit, aufgerundet auf volle Stunden (§ 80 Abs 3).
    @key 20000360/p80/abs3 -/
def umgerechnet (stichtag : Datum) (verbraucht alt neu : Nat) : Option Nat :=
  if Datum.lt stichtag erfasst ∨ alt = 0 then none else some ((verbraucht * neu + alt - 1) / alt)

/-- Alter für die zweite Woche (§ 80 Abs 2a lit b, ‚das zwölfte Lebensjahr noch nicht überschritten‘): vor dem 12. Geburtstag
    ja, ab dem 13. nein, dazwischen offen. -/
def alterZweiteWoche (geburt tag : Datum) : Wertung :=
  if Datum.lt tag (Datum.geburtstag geburt 12) then .ja
  else if Datum.lt tag (Datum.geburtstag geburt 13) then .offen
  else .nein

/-- Anspruch auf eine zweite Woche Pflegefreistellung (§ 80 Abs 2a und 6): erste Woche verbraucht, wegen der notwendigen
    Pflege (`notwendigePflege`) eines erkrankten Kindes (`erkranktesKind`, auch Wahl-, Pflege- oder Stiefkind oder Kind des
    Partners) neuerlich an der Dienstleistung verhindert (`neuerlichVerhindert`), Kind im gemeinsamen Haushalt oder eigenes,
    Wahl- oder Pflegekind, Alter wie oben.
    @key 20000360/p80/abs2a -/
def zweiteWoche (tag geburt : Datum)
    (ersteVerbraucht erkranktesKind notwendigePflege neuerlichVerhindert haushalt eigenesWahlPflegekind : Bool) : Wertung :=
  if tag.jahr < 2020 then .offen
  else if !(ersteVerbraucht && erkranktesKind && notwendigePflege && neuerlichVerhindert &&
      (haushalt || eigenesWahlPflegekind)) then .nein
  else alterZweiteWoche geburt tag

/-! ## Sabbatical (§ 82)

`ruhestandsUebergang`: Beamte, die durch Erklärung nach § 15b ausscheiden und vor dem 31. März 1966 geboren sind, haben nach
der Übergangsbestimmung (Anlage 11 Abs 5) eine Rahmenzeit von einem Jahr und sechs Monate frei, angetreten nach einer
sechsmonatigen Dienstleistungszeit. Die Regel rechnet das Modul ab 2026 (Inkrafttreten der Novelle). Sind sie vor dem
1. September 1965 geboren, genügt der Antrag einen Monat vor der Rahmenzeit (`einMonatUebergang` in `sabbaticalAntrag`). -/

/-- Beginn der Übergangsregel nach Anlage 11 Abs 5. -/
def uebergangFassung : Datum := ⟨2026, 1, 1⟩

/-- Dauer der Freistellung: sechs bis zwölf Monate (§ 82 Abs 1), in der Übergangsgruppe genau sechs.
    @key 20000360/p82/abs1/satz1 -/
def sabbaticalDauer (stichtag : Datum) (ruhestandsUebergang : Bool) (monate tage : Nat) : Option Bool :=
  if ruhestandsUebergang then ab stichtag uebergangFassung (decide (monate = 6 ∧ tage = 0))
  else ab stichtag sabbaticalFassung (decide (6 ≤ monate) && bisMonate monate tage 12)

/-- Rahmenzeit: zwei bis fünf volle Jahre (§ 82 Abs 1), in der Übergangsgruppe ein Jahr. -/
def rahmenzeit (stichtag : Datum) (ruhestandsUebergang : Bool) (jahre : Nat) : Option Bool :=
  if ruhestandsUebergang then ab stichtag uebergangFassung (decide (jahre = 1))
  else ab stichtag sabbaticalFassung (decide (2 ≤ jahre ∧ jahre ≤ 5))

/-- Drei Jahre ununterbrochen im Dienstverhältnis (§ 82 Abs 1 Z 2)? Sind sie beim Antrag voll, ja; erst beim Beginn der
    Rahmenzeit voll, offen (der Text nennt den Zeitpunkt nicht). Vor 2024 offen.
    @key 20000360/p82/abs1/z2 -/
def dienstzeitErfuellt (eintritt antrag beginn : Datum) : Wertung :=
  if antrag.jahr < 2024 then .offen
  else if Datum.le (Datum.plusJahre eintritt 3) antrag then .ja
  else if Datum.le (Datum.plusJahre eintritt 3) beginn then .offen
  else .nein

/-- Antrag rechtzeitig: spätestens drei Monate vor Beginn der Rahmenzeit (§ 82 Abs 2). `einMonatUebergang`: Der Beamte
    scheidet durch Erklärung nach § 15b aus und ist vor dem 1. September 1965 geboren; dann genügt ein Monat
    (Übergangsbestimmung zu § 82, Anlage 11).
    @key 20000360/p82/abs2/satz1 -/
def sabbaticalAntrag (antrag beginn : Datum) (einMonatUebergang : Bool) : Wertung :=
  if Datum.lt antrag (if einMonatUebergang then uebergangFassung else sabbaticalFassung) then .offen
  else monateVorher antrag beginn (if einMonatUebergang then 1 else 3)

/-- Wartezeit vor der Freistellung in Jahren Dienstleistung (§ 82 Abs 3): ein Jahr bei zwei oder drei, zwei bei vier oder
    fünf Jahren Rahmenzeit. Nur für zulässige Rahmenzeiten (zwei bis fünf Jahre) und nicht für die Übergangsgruppe.
    @key 20000360/p82/abs3/satz1 -/
def wartejahre (jahre : Nat) : Nat := if jahre ≤ 3 then 1 else 2

/-- Frühester Beginn der Freistellung: nach den Wartejahren, in der Übergangsgruppe nach sechs Monaten; `none` bei
    unzulässiger Rahmenzeit und vor der modellierten Fassung. -/
def freistellungAb (rahmenBeginn : Datum) (ruhestandsUebergang : Bool) (jahre : Nat) : Option Datum :=
  if ruhestandsUebergang then
    if jahre ≠ 1 then none else ab rahmenBeginn uebergangFassung (Datum.plusMonate rahmenBeginn 6)
  else if jahre < 2 || 5 < jahre then none
  else ab rahmenBeginn sabbaticalFassung (Datum.plusJahre rahmenBeginn (wartejahre jahre))

/-- Die Gründe, aus denen ein Sabbatical endet (§ 82 Abs 6). -/
inductive EndeGrund where
  | karenzurlaubOderKarenz
  | fruehkarenz
  | gaenzlicheFreistellung
  | praesenzOderZivildienst
  | suspendierung
  | unentschuldigteAbwesenheit
  | beschaeftigungsverbot
  deriving DecidableEq, Repr

/-- Endet das Sabbatical (§ 82 Abs 6)? Sobald feststeht, dass der Anlass länger als einen Monat dauert; die Frühkarenz ist
    ausgenommen.
    @key 20000360/p82/abs6 -/
def sabbaticalEndet (stichtag : Datum) (g : EndeGrund) (laengerAlsMonat : Wertung) : Option Wertung :=
  ab stichtag sabbaticalFassung (if g = .fruehkarenz then .nein else laengerAlsMonat)

/-! ## Sätze -/

/-- Die Gesamtdauer ist nie kürzer als die erste Gewährung: Was für den ersten Zeitraum zulässig ist, ist es auch gesamt. -/
theorem hospiz_gesamt (d : Datum) (a : Anlass) (m t : Nat) (h : hospizErst d a m t = some true) :
    hospizGesamt d a m t = some true := by
  unfold hospizErst ab at h
  unfold hospizGesamt ab
  split at h
  · cases h
  · rename_i hd
    rw [ite_eq_right hd]
    simp only [bisMonate, Option.some.injEq, decide_eq_true_eq] at *
    cases a <;> simp only [erstHoechst, gesamtHoechst] at * <;> omega

/-- Seit 1. Dezember 2025 gibt es für jede der vier Gruppen 31 Tage. -/
theorem fruehkarenz_seit_2025 (f : Frueh) (d : Datum) (hj : 2020 ≤ d.jahr) (h : Datum.le ⟨2025, 12, 1⟩ d = true) :
    fruehHoechstTage f d = some 31 := by
  unfold fruehHoechstTage
  rw [ite_eq_right (by omega), ite_eq_left h]

/-- Wo es außerhalb der Übergangsgruppe eine Antwort gibt, beginnt die Freistellung frühestens nach den Wartejahren,
    also ein oder zwei Jahre nach Beginn der Rahmenzeit. -/
theorem ktn_sabbatical_fruehestens (rb d : Datum) (jahre : Nat) (h : freistellungAb rb false jahre = some d) :
    d = Datum.plusJahre rb (wartejahre jahre) ∧ 1 ≤ wartejahre jahre ∧ wartejahre jahre ≤ 2 := by
  unfold freistellungAb at h
  simp only [Bool.false_eq_true, ite_false] at h
  split at h
  · cases h
  · unfold ab at h
    split at h
    · cases h
    · refine ⟨(Option.some.inj h).symm, ?_⟩
      unfold wartejahre; split <;> omega

example : (⟨2029, 1, 1⟩ : Datum) = Datum.plusJahre ⟨2027, 1, 1⟩ (wartejahre 4) ∧ 1 ≤ wartejahre 4 ∧ wartejahre 4 ≤ 2 :=
  ktn_sabbatical_fruehestens ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ 4 (by decide)
example : freistellungAb ⟨2027, 1, 1⟩ false 1 = none ∧ freistellungAb ⟨2027, 1, 1⟩ false 6 = none := by decide
example : sabbaticalAntrag ⟨2027, 5, 3⟩ ⟨2027, 7, 1⟩ true = .ja := by decide +kernel
example : hospizGesamt ⟨2027, 1, 5⟩ .sterbebegleitung 3 0 = some true := hospiz_gesamt _ _ _ _ (by decide)
example : fruehHoechstTage .annahme ⟨2027, 1, 5⟩ = some 31 := fruehkarenz_seit_2025 _ _ (by decide) (by decide)

example : karenzurlaubNichtAusgeschlossen ⟨2027, 1, 5⟩ false .nein .nein = some .ja := by decide
example : karenzurlaubNichtAusgeschlossen ⟨2027, 1, 5⟩ true .nein .nein = some .nein := by decide
example : karenzurlaubNichtAusgeschlossen ⟨2027, 1, 5⟩ true .ja .offen = some .offen := by decide
example : karenzurlaubNichtAusgeschlossen ⟨2027, 1, 5⟩ false .ja .ja = some .nein := by decide

example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .nein = .spaetestens ⟨2036, 2, 29⟩ := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2045, 2, 10⟩ false false none .nein = .spaetestens ⟨2039, 12, 31⟩ := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .ja = .spaetestens ⟨2039, 12, 31⟩ := by decide
example : karenzEnde ⟨2023, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .ja = .offen := by decide
example : karenzEnde ⟨2023, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .nein = .spaetestens ⟨2036, 2, 29⟩ := by decide
example : karenzEnde ⟨2023, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2023, 11, 10⟩ false false none .ja = .spaetestens ⟨2023, 11, 30⟩ := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2030, 5, 10⟩ false true (some ⟨2005, 3, 4⟩) .nein = .spaetestens ⟨2039, 12, 31⟩ := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2030, 5, 10⟩ false true (some ⟨1995, 3, 4⟩) .nein = .spaetestens ⟨2035, 3, 4⟩ := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2030, 5, 10⟩ false true none .nein = .offen := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .offen = .offen := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2045, 2, 10⟩ false false none .offen = .spaetestens ⟨2039, 12, 31⟩ := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ true false none .nein = .keineHoechstdauer := by decide
example : karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 1, 1⟩ ⟨2036, 2, 10⟩ false false none .nein = .offen := by decide
example : karenzEnde ⟨2019, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .nein = .offen := by decide

example : anrechenbareMonate ⟨2027, 1, 5⟩ 0 24 true = some 24 ∧ anrechenbareMonate ⟨2027, 1, 5⟩ 24 24 true = some 12 ∧ anrechenbareMonate ⟨2027, 1, 5⟩ 40 5 true = some 0
    ∧ anrechenbareMonate ⟨2027, 1, 5⟩ 0 24 false = some 0 := by decide

example : abberufung ⟨2027, 1, 5⟩ 6 0 .nein = some .nein ∧ abberufung ⟨2027, 1, 5⟩ 6 1 .nein = some .ja ∧ abberufung ⟨2027, 1, 5⟩ 12 0 .ja = some .nein
    ∧ abberufung ⟨2027, 1, 5⟩ 7 0 .offen = some .offen := by decide

example : gaenzlichBeansprucht .waehrendSchulpflicht false true false = true
    ∧ gaenzlichBeansprucht .vorSchulpflicht false true false = false
    ∧ gaenzlichBeansprucht .nachSchulpflicht false false true = true := by decide

example : anspruchKind true true true true ⟨1990, 5, 20⟩ ⟨2030, 5, 19⟩ = .ja := by decide
example : anspruchKind true true true true ⟨1990, 5, 20⟩ ⟨2030, 5, 20⟩ = .offen := by decide
example : anspruchKind true true true true ⟨1990, 5, 20⟩ ⟨2030, 5, 21⟩ = .nein := by decide
example : anspruchKind true false true true ⟨2015, 5, 20⟩ ⟨2027, 1, 1⟩ = .nein := by decide
example : anspruchKind false true true true ⟨2015, 5, 20⟩ ⟨2027, 1, 1⟩ = .nein := by decide

example : anspruchAngehoerige ⟨2027, 1, 5⟩ 3 true false true true = some true
    ∧ anspruchAngehoerige ⟨2027, 1, 5⟩ 2 true false true true = some false
    ∧ anspruchAngehoerige ⟨2027, 1, 5⟩ 1 true true true true = some true
    ∧ anspruchAngehoerige ⟨2027, 1, 5⟩ 0 true true true true = some false
    ∧ anspruchAngehoerige ⟨2027, 1, 5⟩ 3 false false true true = some false := by decide

example : pflegekarenzDauer ⟨2027, 1, 5⟩ 1 0 = some true ∧ pflegekarenzDauer ⟨2027, 1, 5⟩ 0 29 = some false ∧ pflegekarenzDauer ⟨2027, 1, 5⟩ 3 0 = some true
    ∧ pflegekarenzDauer ⟨2027, 1, 5⟩ 3 1 = some false := by decide

example : pflegekarenzNichtVerbraucht ⟨2027, 1, 5⟩ 0 false = some true ∧ pflegekarenzNichtVerbraucht ⟨2027, 1, 5⟩ 1 false = some false ∧ pflegekarenzNichtVerbraucht ⟨2027, 1, 5⟩ 1 true = some true
    ∧ pflegekarenzNichtVerbraucht ⟨2027, 1, 5⟩ 2 true = some false := by decide

example : antragPflegeKindRechtzeitig 3 0 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .ja := by decide +kernel
example : antragPflegeKindRechtzeitig 4 0 ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ = .ja := by decide +kernel
example : antragPflegeKindRechtzeitig 4 0 ⟨2027, 4, 2⟩ ⟨2027, 6, 1⟩ = .nein := by decide +kernel
/-- Der letzte Tag ist der 1. Jänner, ein Feiertag: Am 2. Jänner ist es offen. -/
example : antragPflegeKindRechtzeitig 4 0 ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ = .offen := by decide +kernel
/-- Monatsende: Wer am 31. Dezember für den 28. Februar beantragt, ist nach der Rückrechnung zu spät, vorwärts rechtzeitig. -/
example : antragPflegeKindRechtzeitig 4 0 ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

example : hospizErst ⟨2027, 1, 5⟩ .sterbebegleitung 3 0 = some true ∧ hospizErst ⟨2027, 1, 5⟩ .sterbebegleitung 3 1 = some false
    ∧ hospizGesamt ⟨2027, 1, 5⟩ .sterbebegleitung 6 0 = some true ∧ hospizGesamt ⟨2027, 1, 5⟩ .sterbebegleitung 6 1 = some false
    ∧ hospizErst ⟨2027, 1, 5⟩ .schwerkrankesKind 5 0 = some true ∧ hospizGesamt ⟨2027, 1, 5⟩ .schwerkrankesKind 9 1 = some false := by decide

example : hospizWeitere ⟨2027, 1, 5⟩ true 1 true 9 0 = some true ∧ hospizWeitere ⟨2027, 1, 5⟩ true 2 true 9 0 = some false
    ∧ hospizWeitere ⟨2027, 1, 5⟩ false 0 true 9 0 = some false ∧ hospizWeitere ⟨2027, 1, 5⟩ true 0 false 9 0 = some false
    ∧ hospizWeitere ⟨2027, 1, 5⟩ true 0 true 9 1 = some false := by decide

example : rueckkehrAb ⟨2027, 2, 20⟩ = some ⟨2027, 3, 6⟩ := by decide +kernel

example : fruehHoechstTage .partnerDerMutter ⟨2025, 11, 30⟩ = some 31 := by decide
example : fruehHoechstTage .vaterMitPartner ⟨2025, 11, 30⟩ = some 28 := by decide
example : fruehHoechstTage .annahme ⟨2025, 11, 30⟩ = some 28 := by decide
example : fruehHoechstTage .annahme ⟨2025, 12, 1⟩ = some 31 := by decide
example : fruehHoechstTage .mitPartnerin ⟨2025, 11, 30⟩ = none := by decide
example : fruehHoechstTage .partnerDerMutter ⟨2021, 2, 28⟩ = some 28 := by decide
example : fruehHoechstTage .partnerDerMutter ⟨2019, 12, 31⟩ = none := by decide

example : imDrittenMonat ⟨2027, 3, 10⟩ ⟨2027, 6, 9⟩ = .ja ∧ imDrittenMonat ⟨2027, 3, 10⟩ ⟨2027, 6, 10⟩ = .offen
    ∧ imDrittenMonat ⟨2027, 3, 10⟩ ⟨2027, 6, 11⟩ = .nein
    ∧ imDrittenMonat ⟨2027, 3, 10⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel

example : kindUnterZwei ⟨2025, 6, 15⟩ ⟨2027, 6, 14⟩ = .ja ∧ kindUnterZwei ⟨2025, 6, 15⟩ ⟨2027, 6, 15⟩ = .offen
    ∧ kindUnterZwei ⟨2025, 6, 15⟩ ⟨2027, 6, 16⟩ = .nein := by decide

example : meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ false = some .ja
    ∧ meldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 29⟩ false = some .nein
    ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ false = some .offen
    ∧ meldungRechtzeitig ⟨2027, 3, 29⟩ ⟨2027, 3, 29⟩ true = some .ja
    ∧ meldungRechtzeitig ⟨2027, 3, 30⟩ ⟨2027, 3, 29⟩ true = some .nein := by decide +kernel

example : fruehAusmassEingehalten .partnerDerMutter ⟨2027, 1, 5⟩ 31 false = some true
    ∧ fruehAusmassEingehalten .partnerDerMutter ⟨2027, 1, 5⟩ 32 false = some false
    ∧ fruehAusmassEingehalten .partnerDerMutter ⟨2027, 1, 5⟩ 10 true = some false := by decide

/-- Schwiegereltern (sonstige) nur mit gemeinsamem Haushalt, Eltern auch ohne. -/
example : pflegeKreisLitA ⟨2027, 1, 5⟩ .sonstige false false = some false
    ∧ pflegeKreisLitA ⟨2027, 1, 5⟩ .sonstige true false = some true
    ∧ pflegeKreisLitA ⟨2027, 1, 5⟩ .geradeLinie false false = some true
    ∧ pflegeKreisLitA ⟨2022, 12, 27⟩ .geradeLinie false false = some false
    ∧ pflegeKreisLitA ⟨2022, 12, 28⟩ .geradeLinie false false = some true
    ∧ pflegeKreisLitA ⟨2022, 6, 1⟩ .geradeLinie false true = some true
    ∧ pflegeKreisLitA ⟨2022, 6, 1⟩ .kindDesPartners true false = some true
    ∧ pflegeKreisLitA ⟨2019, 6, 1⟩ .geradeLinie true true = none := by decide

example : begleitungAlter ⟨2016, 4, 1⟩ ⟨2028, 3, 31⟩ = .ja ∧ begleitungAlter ⟨2016, 4, 1⟩ ⟨2028, 4, 1⟩ = .offen
    ∧ begleitungAlter ⟨2016, 4, 1⟩ ⟨2028, 4, 2⟩ = .nein := by decide

example : restStunden ⟨2027, 1, 5⟩ 40 24 = some 16 ∧ restStunden ⟨2027, 1, 5⟩ 40 50 = some 0 := by decide
example : umgerechnet ⟨2027, 1, 5⟩ 10 40 25 = some 7 ∧ umgerechnet ⟨2027, 1, 5⟩ 10 40 40 = some 10 ∧ umgerechnet ⟨2027, 1, 5⟩ 5 0 40 = none := by decide

example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ true true true true true false = .ja := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ true false true true true false = .nein := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ true true false true true false = .nein := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ true true true false true false = .nein := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2015, 5, 1⟩ true true true true true false = .offen := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2014, 5, 1⟩ true true true true true false = .nein := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ false true true true true false = .nein := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ true true true true false true = .ja := by decide
example : zweiteWoche ⟨2027, 5, 1⟩ ⟨2020, 5, 5⟩ true true true true false false = .nein := by decide

example : ktnPflegefreiDauerZulaessig true 120 = .ja ∧ ktnPflegefreiDauerZulaessig true 90 = .nein
    ∧ ktnPflegefreiDauerZulaessig false 90 = .offen ∧ ktnPflegefreiDauerZulaessig false 60 = .ja := by decide
example : ktnHospizErleichterungZulaessig .nein = .ja ∧ ktnHospizErleichterungZulaessig .ja = .nein
    ∧ ktnHospizErleichterungZulaessig .offen = .offen := by decide

example : sabbaticalDauer ⟨2027, 1, 5⟩ false 6 0 = some true ∧ sabbaticalDauer ⟨2027, 1, 5⟩ false 5 30 = some false ∧ sabbaticalDauer ⟨2027, 1, 5⟩ false 12 0 = some true
    ∧ sabbaticalDauer ⟨2027, 1, 5⟩ false 12 1 = some false ∧ rahmenzeit ⟨2027, 1, 5⟩ false 2 = some true ∧ rahmenzeit ⟨2027, 1, 5⟩ false 5 = some true ∧ rahmenzeit ⟨2027, 1, 5⟩ false 1 = some false
    ∧ rahmenzeit ⟨2027, 1, 5⟩ false 6 = some false := by decide

example : dienstzeitErfuellt ⟨2024, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = .ja
    ∧ dienstzeitErfuellt ⟨2024, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = .offen
    ∧ dienstzeitErfuellt ⟨2025, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ = .nein
    ∧ dienstzeitErfuellt ⟨2010, 3, 1⟩ ⟨2023, 1, 1⟩ ⟨2023, 6, 1⟩ = .offen := by decide

example : sabbaticalAntrag ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ false = .ja ∧ sabbaticalAntrag ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ false = .nein := by
  decide +kernel

/-- Übergangsgruppe: ein Jahr Rahmenzeit, sechs Monate frei, Antritt nach sechs Monaten; vor 2026 keine Antwort. -/
theorem ktn_sabbatical_uebergang :
    sabbaticalDauer ⟨2027, 1, 5⟩ true 6 0 = some true ∧ sabbaticalDauer ⟨2027, 1, 5⟩ true 6 1 = some false
    ∧ sabbaticalDauer ⟨2027, 1, 5⟩ true 12 0 = some false ∧ rahmenzeit ⟨2027, 1, 5⟩ true 1 = some true
    ∧ rahmenzeit ⟨2027, 1, 5⟩ true 2 = some false ∧ freistellungAb ⟨2027, 1, 1⟩ true 1 = some ⟨2027, 7, 1⟩
    ∧ freistellungAb ⟨2027, 1, 1⟩ true 2 = none ∧ sabbaticalDauer ⟨2025, 12, 31⟩ true 6 0 = none
    ∧ rahmenzeit ⟨2025, 12, 31⟩ true 1 = none ∧ freistellungAb ⟨2025, 12, 31⟩ true 1 = none
    ∧ sabbaticalAntrag ⟨2025, 12, 31⟩ ⟨2026, 7, 1⟩ true = .offen := by decide +kernel

example : wartejahre 2 = 1 ∧ wartejahre 3 = 1 ∧ wartejahre 4 = 2 ∧ wartejahre 5 = 2 := by decide
example : freistellungAb ⟨2027, 9, 1⟩ false 4 = some ⟨2029, 9, 1⟩ := by decide +kernel

example : sabbaticalEndet ⟨2027, 1, 5⟩ .fruehkarenz .ja = some .nein ∧ sabbaticalEndet ⟨2027, 1, 5⟩ .suspendierung .ja = some .ja
    ∧ sabbaticalEndet ⟨2027, 1, 5⟩ .suspendierung .offen = some .offen ∧ sabbaticalEndet ⟨2027, 1, 5⟩ .suspendierung .nein = some .nein := by decide

/-- Vor der jeweils modellierten Fassung gibt es keine Antwort. -/
example : sabbaticalDauer ⟨2023, 12, 31⟩ false 6 0 = none ∧ rahmenzeit ⟨2023, 12, 31⟩ false 3 = none
    ∧ sabbaticalEndet ⟨2023, 12, 31⟩ .suspendierung .ja = none ∧ hospizErst ⟨2019, 12, 31⟩ .sterbebegleitung 1 0 = none
    ∧ abberufung ⟨2019, 12, 31⟩ 7 0 .nein = none ∧ freistellungAb ⟨2023, 9, 1⟩ false 4 = none
    ∧ sabbaticalAntrag ⟨2023, 3, 1⟩ ⟨2024, 6, 1⟩ false = .offen ∧ rueckkehrAb ⟨2019, 2, 20⟩ = none
    ∧ meldungRechtzeitig ⟨1999, 3, 1⟩ ⟨2027, 3, 29⟩ false = none := by decide

-- Karenzurlaub: die Grenzen der Jahre 2020 und 2024 und der Gleichstand von Alter und zehn Jahren.
example : karenzEnde ⟨2020, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .nein = .spaetestens ⟨2036, 2, 29⟩
    ∧ karenzEnde ⟨2024, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2036, 2, 10⟩ false false none .ja = .spaetestens ⟨2039, 12, 31⟩
    ∧ karenzEnde ⟨2023, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2024, 5, 10⟩ false false none .ja = .offen
    ∧ karenzEnde ⟨2023, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2039, 12, 5⟩ false false none .ja = .spaetestens ⟨2039, 12, 31⟩
    ∧ karenzEnde ⟨2027, 1, 1⟩ ⟨1975, 6, 1⟩ ⟨2039, 12, 5⟩ false false none .offen = .spaetestens ⟨2039, 12, 31⟩ := by
  decide +kernel
example : anspruchKind true true true true ⟨2000, 6, 1⟩ ⟨2020, 1, 1⟩ = .ja
    ∧ anspruchKind true true true true ⟨2000, 6, 1⟩ ⟨2019, 12, 31⟩ = .offen := by decide +kernel
example : zweiteWoche ⟨2020, 1, 1⟩ ⟨2015, 6, 1⟩ true true true true true false = .ja
    ∧ zweiteWoche ⟨2019, 12, 31⟩ ⟨2015, 6, 1⟩ true true true true true false = .offen := by decide +kernel
-- Fassungen ab 2020 gelten schon vor dem Beginn der modellierten Fassung des § 82.
example : anspruchAngehoerige ⟨2020, 1, 1⟩ 3 true false true true = some true
    ∧ pflegekarenzNichtVerbraucht ⟨2020, 1, 1⟩ 0 false = some true ∧ restStunden ⟨2020, 1, 1⟩ 40 8 = some 32 := by decide +kernel
-- Sabbatical: Beginn der beiden Fassungen, die Monatsfrist und die Grenzen der Rahmenzeit.
example : sabbaticalDauer ⟨2026, 1, 1⟩ true 6 0 = some true ∧ sabbaticalDauer ⟨2024, 1, 1⟩ false 6 0 = some true
    ∧ rahmenzeit ⟨2024, 1, 1⟩ false 2 = some true := by decide +kernel
example : sabbaticalAntrag ⟨2024, 1, 1⟩ ⟨2024, 7, 1⟩ false = .ja ∧ sabbaticalAntrag ⟨2025, 1, 1⟩ ⟨2025, 7, 1⟩ false = .ja
    ∧ sabbaticalAntrag ⟨2027, 6, 20⟩ ⟨2027, 7, 1⟩ true = .nein := by decide +kernel
example : freistellungAb ⟨2027, 1, 1⟩ false 2 = some ⟨2028, 1, 1⟩ ∧ freistellungAb ⟨2027, 1, 1⟩ false 5 = some ⟨2029, 1, 1⟩
    ∧ freistellungAb ⟨2024, 1, 1⟩ false 2 = some ⟨2025, 1, 1⟩ := by decide +kernel

end AustrianLawLean.KtnDRG.Freistellungen
