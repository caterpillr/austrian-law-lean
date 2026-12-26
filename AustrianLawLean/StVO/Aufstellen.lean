import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.StVO.HaltenParken

/-!
# Aufstellen, Türen, Sichern, Anhänger, Fußgängerzone, Nachtparken, Pflege im Dienst (§§ 23 bis 25 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 23 (`NOR40245674`) in Kraft ab
1. Oktober 2022, § 24 (`NOR40261448`) in Kraft ab 1. Juli 2024, § 25 (`NOR40276969`) in Kraft ab 24. April 2026.

* **Gehsteig:** Schilder und Schanigärten müssen für Fußgänger mindestens 1,5 m frei lassen.
* **Türen** dürfen nicht offen stehen, solange sie jemanden gefährden oder behindern können. Vor dem Aussteigen muss das Auto gegen Wegrollen gesichert sein.
* **Anhänger ohne Auto und Container** dürfen auf der Fahrbahn nur beim Be- und Entladen stehen, danach nur, wenn man sie nicht sofort entfernen kann, das unzumutbar wäre oder andere wichtige Gründe bestehen.
* **Kurz aussteigen lassen** darf man in Haltestellen, Ladezonen und am Taxistand.
* **Nachts** dürfen Lkw über 3,5 Tonnen und Busse über 7,5 Tonnen im Ort nicht näher als 25 m an Wohnhäusern parken.
* **Ärzte, Hauskrankenpflege, Hebammen und Feuerwehrkommandanten** dürfen im Einsatz im Halte- und Parkverbot stehen, wenn in der Nähe kein Platz frei ist.

Halte- und Parkverbote im Übrigen: `StVO.HaltenParken`. Kurzparkzonen: `StVO.Kurzparkzone`.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §23“, „§24“ und „§25“, dazu einzeln nach § 23 Abs 2a, 4, 5, 6 und § 24 Abs 5, 5a; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Weitere stehen in `StVO.HaltenParken` und `StVO.Kurzparkzone`.

*Türen*

* **VwGH 88/02/0191** (Dokumentnummern `JWR_1988020191_19890118X03`, `JWR_1988020191_19890118X04`): Strafbar ist schon, dass jemand gefährdet werden kann, »auch dann«, wenn die Tür »lediglich 10 - 15 cm geöffnet wurde« und der andere zu knapp vorbeigefahren ist.
* **OGH RS0075147** (Dokumentnummer `JJR_19710428_OGH0002_0110OS00211_7000000_002`): Die Regel richtet sich »nicht nur an den Lenker, sondern auch an andere Insassen des Fahrzeugs«.

*Wegrollen*

* **OGH RS0075129** (`ECLI:AT:OGH0002:1971:RS0075129`): Wie man das Fahrzeug sichern muss, »hängt von den Umständen des Einzelfalles ab«.
* **VwGH 87/02/0175** (Dokumentnummer `JWR_1987020175_19880121X01`): Strafbar ist es auch, wenn erst ein leichter Stoß das Auto ins Rollen bringt und nichts beschädigt wird.

*Anhänger und Wohnstraße*

* **OGH RS0075126** (Dokumentnummer `JJR_19680614_OGH0002_0020OB00136_6800000_002`): Ein Anhänger ohne Auto dürfe nur stehen bleiben, »wenn ein Beladevorgang oder Entladevorgang auf der Straße stattgefunden hat«. Das war 1968. Erst danach, durch die dritte StVO-Novelle, wurde laut OGH 2 Ob 19/91 (Dokumentnummer `JJT_19910529_OGH0002_0020OB00019_9100000_000`) »aus wirtschaftlichen Gründen das Verbot des § 23 Abs 6 StVO aber gelockert«.
* **VwGH 2005/02/0072** (Dokumentnummer `JWR_2005020072_20050415X03`): Der »"Parkstreifen" gehört begrifflich bereits zur Fahrbahn«.
* **VwGH 98/02/0124** (Dokumentnummer `JWR_1998020124_19990930X01`): Gibt es in der Wohnstraße gar keine markierten Parkplätze, darf die Strafe nicht lauten, man habe nicht auf einem solchen geparkt. Der Bescheid widersprach sich selbst; ob das Parken dort erlaubt war, sagt der VwGH hier nicht. **86/18/0189** (Dokumentnummer `JWT_1986180189_19910322X00`) hob eine Strafe aus demselben Grund auf, hielt aber fest, dass es am Tatort »keine für das Parken gekennzeichnete Stelle« gab und dass den Irrtum darüber die Lenkerin zu vertreten hat. Das spricht für ein Verbot.

*Arzt im Dienst*

* **VwGH 89/17/0124** (Dokumentnummer `JWR_1989170124_19901221X02`), zu einer Abgabe: Es muss »sich um einen konkreten Fall der ärztlichen Hilfeleistung handeln«.
* **VwGH Ra 2025/09/0076** (`ECLI:AT:VWGH:2026:RA2025090076.L09`): Wer das Schild „Arzt im Dienst“ pflichtwidrig verwendet, kann auch gegen das Standesrecht verstoßen.

## Befunde

* **Pflege schlechter gestellt als Arzt** (`pflege_und_arzt_unterschied`): Nur die Hauskrankenpflege darf auch die Flüssigkeit des Verkehrs nicht beeinträchtigen.
* **Tafel „im Dienst“ nur im Dienst** (`pflege_und_arzt_unterschied`): Wer sie sonst am Auto lässt, etwa während der Fahrt oder vor der eigenen Wohnung, verstößt gegen das Gesetz.
* **Busse milder behandelt als Lkw** (`nachtparkverbot_grenzen`): Das Verbot in der Nacht beginnt für sie erst über 7,5 Tonnen und gilt am Wochenende tagsüber nicht.
* **Taxi in der Fußgängerzone** (`fussgaengerzone_beispiele`): Es darf nur zum Ein- und Aussteigen halten, nicht warten.

## Auslegung

* **Fehlende Tafel „im Dienst“:** Das Gesetz sagt nicht, ob dann die Ausnahme entfällt. Das Ergebnis bleibt `offen`.
* **Lkw am Wochenende:** In der Zeit des Wochenendfahrverbots verlangt das Modell wie in der Nacht, dass der Platz im Ortsgebiet und näher als 25 m an einem Wohnhaus liegt. Der Satz ließe sich auch so lesen, dass schwere Lkw dann nirgends parken dürfen (`wochenende_lesarten`).
* **Wohnstraße ohne markierte Parkplätze:** Das Modell folgt dem Wortlaut, wonach Autos nur auf markierten Plätzen parken dürfen. Gibt es keine, ist das Parken verboten. Dafür spricht auch VwGH 86/18/0189.
* **Anhänger ohne vorheriges Be- oder Entladen:** Nach dem heutigen Wortlaut könnten auch dann wichtige Gründe genügen. Die strengere Entscheidung des OGH stammt aus der Zeit vor der Lockerung, und seither hat er diesen Fall in den gelesenen Entscheidungen nicht entschieden. Das Ergebnis bleibt `offen`.
* **Anhänger mit Zugfahrzeug** und andere Fahrzeuge fallen nicht unter diese Regel. Dort heißt `ja` nur, dass sie nicht entgegensteht.

## Zeitlicher Bereich

* § 23 gilt in dieser Fassung seit 1. Oktober 2022, § 24 seit 1. Juli 2024. Damals änderte sich nur § 24 Abs 1 lit o (`StVO.HaltenParken`). In § 25 änderte sich am 24. April 2026 nur der Name des Ministeriums.
* Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* @nicht-modelliert p23/abs6/satz2: Die Regeln über das Halten und Parken gelten sinngemäß; siehe `StVO.HaltenParken`.
* @nicht-modelliert p25/abs1/satz2: Dauer von 30 Minuten bis 3 Stunden; siehe `StVO.Kurzparkzone.kurzparkdauerZulaessig`.
* @nicht-modelliert p25/abs2/satz1: Kundmachung der Kurzparkzone; siehe `StVO.Kurzparkzone`.
* @nicht-modelliert p25/abs2/satz2: Blaue Markierungen als Zusatz; siehe `StVO.Kurzparkzone`.
* @nicht-modelliert p25/abs3: Gebrauch der Parkscheibe; siehe `StVO.Kurzparkzone`.
* @nicht-modelliert p25/abs4: Verordnung über die Überwachung der Parkdauer.
* @nicht-modelliert p25/abs4a/satz2: Verordnung über das Aussehen des Gebührennachweises.
* @nicht-modelliert p25/abs5: Verordnung über Hilfsmittel für Zonen nach § 43 Abs 2a.
* Ob das Vermieten von Gehsteigflächen eine Bewilligung braucht (§ 82).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 1 Satz 5, 2, 2a, 4 bis 6, § 24 Abs 1 lit i, 2a, 3 lit f und i, 5 bis 5c, 7, 8, § 25 Abs 1, 4a StVO | `gehsteig_restbreite`, `nachtparkverbot_grenzen`, `anhaenger_beispiele`, `pflege_und_arzt_unterschied`, `kurz_halten_beispiele`

namespace AustrianLawLean.StVO.Aufstellen

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Gegenstände am Gehsteig (§ 23 Abs 1 Satz 5) -/

/-- § 23 Abs 1 Satz 5: Darf ein Gegenstand oder Einbau (Schild, Schanigarten, Ständer) auf der Fußgängerfläche stehen? Nur, wenn mindestens 150 cm frei bleiben. Vorübergehende
    Hindernisse wie Gerüste oder Leitern für Bau- oder Reparaturarbeiten sind zulässig. `true` heißt nur, dass Satz 5 nicht entgegensteht; eine Bewilligung (§ 82) kann trotzdem
    nötig sein.
    * @key p23/abs1/satz5 -/
def gegenstandAufGehsteig (freieBreiteCm : Nat) (voruebergehendFuerBauarbeiten : Bool) : Bool := voruebergehendFuerBauarbeiten || 150 ≤ freieBreiteCm

/-- Befund (Grenze beidseitig): 150 cm müssen für Fußgänger frei bleiben, 149 cm sind zu wenig; für die Leiter des Malers gilt das nicht. -/
theorem gehsteig_restbreite :
    gegenstandAufGehsteig 150 false = true ∧ gegenstandAufGehsteig 149 false = false ∧ gegenstandAufGehsteig 80 true = true := by
  decide

/-! ## Neben dem Radfahrstreifen, einspurig, Wohnstraße (§ 23 Abs 2 und 2a) -/

/-- § 23 Abs 2 Satz 2: Darf das Fahrzeug statt am Fahrbahnrand neben dem Radfahrstreifen stehen? Ja, wenn er gekennzeichnet und kein Mehrzweckstreifen ist.
    * @key p23/abs2/satz2 -/
def nebenRadfahrstreifen (gekennzeichnet mehrzweckstreifen : Bool) : Bool := gekennzeichnet && !mehrzweckstreifen

/-- § 23 Abs 2a: Darf ein Kraftfahrzeug in einer Wohnstraße oder Begegnungszone hier **parken**? Nur an gekennzeichneten Stellen. Das Halten regelt Abs 2a nicht; für Fahrräder gilt er nicht.
    * @key p23/abs2a -/
def parkenInWohnstrasse (kraftfahrzeug gekennzeichneteStelle : Bool) : Bool := !kraftfahrzeug || gekennzeichneteStelle

/-- § 23 Abs 2 Satz 3: Steht das einspurige Fahrzeug richtig? Am Fahrbahnrand und platzsparend (Wertung); parallel muss es nicht stehen.
    * @key p23/abs2/satz3 -/
def einspurigRichtig (amFahrbahnrand : Bool) (platzsparend : Wertung) : Wertung := und (ofBool amFahrbahnrand) platzsparend

/-! ## Türen und Sichern (§ 23 Abs 4 und 5) -/

/-- § 23 Abs 4: Darf die Tür geöffnet werden oder offen bleiben? Nicht, solange dadurch andere gefährdet oder behindert werden **können**; die bloße Möglichkeit genügt.
    * @key p23/abs4 -/
def tuerDarfOffenSein (gefaehrdungOderBehinderungMoeglich : Wertung) : Wertung := nicht gefaehrdungOderBehinderungMoeglich

/-- § 23 Abs 4 und 5: Darf der Lenker jetzt aussteigen? Erst, wenn das Fahrzeug gegen Abrollen gesichert ist (Abs 5) und die offene Tür niemanden gefährden oder behindern kann
    (Abs 4).
    * @key p23/abs5 -/
def aussteigenErlaubt (gegenAbrollenGesichert : Bool) (gefaehrdungOderBehinderungMoeglich : Wertung) : Wertung :=
  und (ofBool gegenAbrollenGesichert) (tuerDarfOffenSein gefaehrdungOderBehinderungMoeglich)

/-- Befund: Neben einem Mehrzweckstreifen darf man nicht parken, neben einem gekennzeichneten Radfahrstreifen schon. In der Wohnstraße darf das Auto nur in markierten Feldern stehen,
    das Fahrrad überall. Schon wenn die Tür jemanden behindern könnte, muss sie zu bleiben. -/
theorem aufstellen_beispiele :
    nebenRadfahrstreifen true false = true ∧ nebenRadfahrstreifen true true = false ∧ nebenRadfahrstreifen false false = false ∧
    parkenInWohnstrasse true true = true ∧ parkenInWohnstrasse true false = false ∧ parkenInWohnstrasse false false = true ∧
    einspurigRichtig true ja = ja ∧ einspurigRichtig false ja = nein ∧ einspurigRichtig true nein = nein ∧
    tuerDarfOffenSein ja = nein ∧ tuerDarfOffenSein nein = ja ∧ tuerDarfOffenSein offen = offen ∧
    aussteigenErlaubt true nein = ja ∧ aussteigenErlaubt false nein = nein ∧ aussteigenErlaubt true ja = nein := by
  decide

/-! ## Anhänger, Container, Fuhrwerke (§ 23 Abs 6) -/

/-- Was auf der Fahrbahn stehen bleibt. -/
inductive Abgestelltes where
  /-- Unbespanntes Fuhrwerk. -/
  | fuhrwerk
  /-- Anhänger ohne Zugfahrzeug. -/
  | anhaengerOhneZugfahrzeug
  /-- Transportbehälter zur Güterbeförderung (Container, Mulde). -/
  | transportbehaelter
  | anderes
  deriving DecidableEq, Repr

/-- Gründe, das Abgestellte nach der Ladetätigkeit stehen zu lassen. -/
structure Stehgrund where
  /-- Vorher wurde auf der Straße be- oder entladen. -/
  ladetaetigkeitVorher : Bool
  /-- Es kann danach nicht sofort entfernt werden. -/
  nichtSofortEntfernbar : Wertung
  /-- Das Entfernen wäre eine unbillige Wirtschaftserschwernis. -/
  unbilligeErschwernis : Wertung
  /-- Sonstige wichtige Gründe. -/
  wichtigerGrund : Wertung
  deriving DecidableEq, Repr

/-- § 23 Abs 6 Satz 1: Darf das Abgestellte auf der Fahrbahn stehen? Anhänger ohne Zugfahrzeug, Container und unbespannte Fuhrwerke nur während des Be- oder Entladens oder aus einem der drei
    Gründe. Ohne vorherige Ladetätigkeit scheidet der erste Grund aus. Ob dann die beiden anderen genügen, bleibt `offen`: Der Wortlaut spricht dafür; die strengere
    Entscheidung des OGH (Dokumentnummer `JJR_19680614_OGH0002_0020OB00136_6800000_002`) erging, bevor das Verbot gelockert wurde. Für andere Fahrzeuge gilt Abs 6 nicht (`ja` heißt nur: Abs 6 steht nicht entgegen). Auch dann gelten die Regeln über das Halten und Parken (Satz 2).
    * @key p23/abs6/satz1 -/
def aufFahrbahnErlaubt (a : Abgestelltes) (waehrendLadetaetigkeit : Bool) (g : Stehgrund) : Wertung :=
  if a == .anderes then ja
  else oder (ofBool waehrendLadetaetigkeit)
    (if g.ladetaetigkeitVorher then oder g.nichtSofortEntfernbar (oder g.unbilligeErschwernis g.wichtigerGrund)
     else und offen (oder g.unbilligeErschwernis g.wichtigerGrund))

/-- § 23 Abs 6 Satz 3: Steht die Deichsel des unbespannten Fuhrwerks richtig? Abgenommen oder so gesichert, dass niemand gefährdet oder behindert wird.
    * @key p23/abs6/satz3 -/
def deichselRichtig (abgenommen : Bool) (gesichertOhneGefahr : Wertung) : Wertung := oder (ofBool abgenommen) gesichertOhneGefahr

/-- Befund: Den Anhänger ohne Auto darf man nicht einfach auf der Fahrbahn parken, auch wenn dort Parken erlaubt ist; nach dem Entladen mit einem wichtigen Grund schon. Ohne Ladetätigkeit ist das
    auch mit gutem Grund nicht sicher. -/
theorem anhaenger_beispiele :
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, nein, nein, nein⟩ = nein ∧ aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug true ⟨true, nein, nein, nein⟩ = ja ∧
    aufFahrbahnErlaubt .transportbehaelter false ⟨true, ja, nein, nein⟩ = ja ∧ aufFahrbahnErlaubt .fuhrwerk false ⟨true, nein, ja, nein⟩ = ja ∧
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, nein, nein, ja⟩ = ja ∧ aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨true, nein, nein, offen⟩ = offen ∧
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨false, ja, nein, nein⟩ = nein ∧ aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨false, nein, ja, nein⟩ = offen ∧
    aufFahrbahnErlaubt .anhaengerOhneZugfahrzeug false ⟨false, nein, nein, ja⟩ = offen ∧
    aufFahrbahnErlaubt .anderes false ⟨true, nein, nein, nein⟩ = ja ∧
    deichselRichtig true nein = ja ∧ deichselRichtig false ja = ja ∧ deichselRichtig false nein = nein := by
  decide

/-! ## Kurz halten zum Ein- und Aussteigen (§ 24 Abs 2a) -/

/-- Orte, an denen § 24 Abs 2a das kurze Halten erlaubt. -/
inductive Kurzhalteort where
  /-- Haltestellenbereich (Abs 1 lit e). -/
  | haltestelle
  /-- Ladezone (§ 43 Abs 1 lit c). -/
  | ladezone
  /-- Taxistandplatz (§ 96 Abs 4). -/
  | taxistand
  | andererOrt
  deriving DecidableEq, Repr

/-- § 24 Abs 2a: Erlaubt Abs 2a das kurze Halten zum Aus- oder Einsteigen? `false` heißt nur, dass Abs 2a es dort nicht erlaubt.
    * @key p24/abs2a -/
def kurzHaltenErlaubt (o : Kurzhalteort) (nurAusOderEinsteigen : Bool) : Bool := o != .andererOrt && nurAusOderEinsteigen

/-- Befund: In der Ladezone, am Taxistand und in der Haltestelle darf man kurz jemanden aussteigen lassen, aber nicht warten. -/
theorem kurz_halten_beispiele :
    kurzHaltenErlaubt .ladezone true = true ∧ kurzHaltenErlaubt .taxistand true = true ∧ kurzHaltenErlaubt .haltestelle true = true ∧
    kurzHaltenErlaubt .ladezone false = false ∧ kurzHaltenErlaubt .andererOrt true = false := by
  decide

/-! ## Fußgängerzone und Nachtparkverbot (§ 24 Abs 1 lit i, Abs 3 lit f und i) -/

/-- Fahrzeuge, für die § 24 Abs 1 lit i in der Fußgängerzone eine Ausnahme macht. -/
inductive ZonenFahrzeug where
  /-- Fahrzeug bei einer Ladetätigkeit (Z 1). -/
  | ladetaetigkeit
  /-- Taxi, Mietwagen, Gästewagen, Fiaker (Z 2). -/
  | taxiOderFiaker
  /-- Fahrzeug, das nach § 76a Abs 2 Z 4 oder Abs 5 einfahren darf (Z 3). -/
  | befugtNach76a
  /-- Fahrrad (Z 4). -/
  | fahrrad
  | anderes
  deriving DecidableEq, Repr

/-- § 24 Abs 1 lit i Z 1 bis 4: Ist das Stehenbleiben in der Fußgängerzone erlaubt? `inDerZeit`: in der Zeit, in der Ladetätigkeiten oder das Befahren mit Taxis erlaubt sind;
    `imRahmen`: für die Dauer der Ladetätigkeit, im Zusammenhang mit dem Ein- und Aussteigen oder für die Dauer der Tätigkeit in der Zone. Ladefahrzeuge und Taxis dürfen nur halten,
    nicht parken. `nein` heißt: Lit i macht keine Ausnahme (Abs 2 lässt auch hier Straßenverkehrszeichen vorgehen, siehe `StVO.HaltenParken`).
    * @key p24/abs1/liti/z1
    * @key p24/abs1/liti/z2
    * @key p24/abs1/liti/z3
    * @key p24/abs1/liti/z4 -/
def fussgaengerzoneAusnahme (f : ZonenFahrzeug) (parken inDerZeit imRahmen : Bool) (behindert : Wertung) : Wertung :=
  match f with
  | .ladetaetigkeit | .taxiOderFiaker => ofBool (!parken && inDerZeit && imRahmen)
  | .befugtNach76a => ofBool imRahmen
  | .fahrrad => nicht behindert
  | .anderes => nein

/-- Befund: Das Fahrrad darf in der Fußgängerzone stehen, solange es niemanden behindert. Das Taxi darf dort nur zum Ein- und Aussteigen halten, nicht warten. -/
theorem fussgaengerzone_beispiele :
    fussgaengerzoneAusnahme .fahrrad true false false nein = ja ∧ fussgaengerzoneAusnahme .fahrrad true true true ja = nein ∧
    fussgaengerzoneAusnahme .taxiOderFiaker false true true nein = ja ∧ fussgaengerzoneAusnahme .taxiOderFiaker true true true nein = nein ∧
    fussgaengerzoneAusnahme .taxiOderFiaker false true false nein = nein ∧ fussgaengerzoneAusnahme .ladetaetigkeit false true true ja = ja ∧
    fussgaengerzoneAusnahme .ladetaetigkeit false false true nein = nein ∧ fussgaengerzoneAusnahme .befugtNach76a true false true nein = ja ∧
    fussgaengerzoneAusnahme .befugtNach76a true true false nein = nein ∧ fussgaengerzoneAusnahme .anderes false true true nein = nein := by
  decide

/-- Schwere Fahrzeuge, für die nachts ein eigenes Parkverbot gilt. -/
inductive Schwerfahrzeug where
  /-- Lastkraftwagen, Spezialkraftwagen, Anhänger, Sattelzugfahrzeug (lit f). -/
  | lkwOderAnhaenger
  /-- Omnibus (lit i); `aufBusparkplatz`: auf Parkstreifen oder Parkflächen für Omnibusse. -/
  | omnibus (aufBusparkplatz : Bool)
  deriving DecidableEq, Repr

/-- Ort und Zeit des Parkens. -/
structure Nachtparken where
  ortsgebiet : Bool
  /-- Uhrzeit in Minuten seit Mitternacht. -/
  minute : Nat
  /-- In der Zeit des Wochenend- und Feiertagsfahrverbots (§ 42 Abs 1); zählt nur für lit f. -/
  fahrverbotszeit : Bool
  /-- Entfernung vom nächsten geschützten Haus (vorwiegend Wohnhaus, Kranken- oder Kuranstalt, Altersheim) in Zentimetern. -/
  entfernungCm : Nat
  /-- Höchstes zulässiges Gesamtgewicht in Kilogramm. -/
  gesamtgewichtKg : Nat
  deriving DecidableEq, Repr

/-- § 24 Abs 3 lit f und i: Ist das Parken des schweren Fahrzeugs wegen der Nachbarschaft verboten? Im Ortsgebiet, weniger als 25 m von einem geschützten Haus, von 22 bis 6 Uhr:
    Lkw und Anhänger über 3 500 kg, Omnibusse über 7 500 kg. Für Lkw auch in der Zeit des Fahrverbots nach § 42 Abs 1; dass Ortsgebiet und Abstand auch dann verlangt sind, ist
    Lesart. Bewilligte Ausnahmen (Abs 8) sind nicht berücksichtigt.
    * @key p24/abs3/litf
    * @key p24/abs3/liti -/
def nachtparkverbot (s : Schwerfahrzeug) (n : Nachtparken) : Bool :=
  let nacht := decide (1320 ≤ n.minute) || decide (n.minute < 360)
  n.ortsgebiet && decide (n.entfernungCm < 2500) &&
    (match s with
     | .lkwOderAnhaenger => (nacht || n.fahrverbotszeit) && decide (3500 < n.gesamtgewichtKg)
     | .omnibus busplatz => nacht && !busplatz && decide (7500 < n.gesamtgewichtKg))

/-- Befund (Grenzen beidseitig): Ein Lkw über 3,5 Tonnen darf im Ort ab 22 Uhr nicht näher als 25 m an Wohnhäusern parken; genau 3 500 kg, 21:59 Uhr, 6 Uhr und 25 m sind erlaubt.
    Beim Bus liegt die Grenze bei 7,5 Tonnen, und auf dem Busparkplatz gilt das Verbot nicht. -/
theorem nachtparkverbot_grenzen :
    nachtparkverbot .lkwOderAnhaenger ⟨true, 1320, false, 2499, 3501⟩ = true ∧ nachtparkverbot .lkwOderAnhaenger ⟨true, 1319, false, 2499, 3501⟩ = false ∧
    nachtparkverbot .lkwOderAnhaenger ⟨true, 359, false, 2499, 3501⟩ = true ∧ nachtparkverbot .lkwOderAnhaenger ⟨true, 360, false, 2499, 3501⟩ = false ∧
    nachtparkverbot .lkwOderAnhaenger ⟨true, 1320, false, 2500, 3501⟩ = false ∧ nachtparkverbot .lkwOderAnhaenger ⟨true, 1320, false, 2499, 3500⟩ = false ∧
    nachtparkverbot .lkwOderAnhaenger ⟨false, 1320, false, 2499, 3501⟩ = false ∧ nachtparkverbot .lkwOderAnhaenger ⟨true, 720, true, 2499, 3501⟩ = true ∧
    nachtparkverbot (.omnibus false) ⟨true, 0, false, 2499, 7501⟩ = true ∧ nachtparkverbot (.omnibus false) ⟨true, 0, false, 2499, 7500⟩ = false ∧
    nachtparkverbot (.omnibus true) ⟨true, 0, false, 2499, 7501⟩ = false ∧ nachtparkverbot (.omnibus false) ⟨true, 720, true, 2499, 7501⟩ = false := by
  decide

/-- § 24 Abs 3 lit f in der weiteren Lesart: Ortsgebiet und Abstand gelten nur für die Nacht; in der Zeit des Fahrverbots nach § 42 Abs 1 dürfte der schwere Lkw nirgends parken. Nur zum
    Vergleich; das Modell folgt `nachtparkverbot`. -/
def lkwParkverbotWeiteLesart (n : Nachtparken) : Bool := nachtparkverbot .lkwOderAnhaenger n || (n.fahrverbotszeit && decide (3500 < n.gesamtgewichtKg))

/-- Lesarten zu lit f: Ein schwerer Lkw parkt zu Mittag in der Zeit des Wochenendfahrverbots im Freiland oder 25 m vom nächsten Wohnhaus. Nach dem Modell ist das erlaubt, nach der weiteren Lesart
    verboten. Außerhalb der Fahrverbotszeit sagen beide dasselbe. -/
theorem wochenende_lesarten (n : Nachtparken) :
    nachtparkverbot .lkwOderAnhaenger ⟨false, 720, true, 0, 3501⟩ = false ∧ lkwParkverbotWeiteLesart ⟨false, 720, true, 0, 3501⟩ = true ∧
    nachtparkverbot .lkwOderAnhaenger ⟨true, 720, true, 2500, 3501⟩ = false ∧ lkwParkverbotWeiteLesart ⟨true, 720, true, 2500, 3501⟩ = true ∧
    lkwParkverbotWeiteLesart ⟨false, 720, true, 0, 3500⟩ = false ∧
    (n.fahrverbotszeit = false → lkwParkverbotWeiteLesart n = nachtparkverbot .lkwOderAnhaenger n) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro h
  simp [lkwParkverbotWeiteLesart, h]

/-! ## Arzt, Hauskrankenpflege, Feuerwehr, Hebamme (§ 24 Abs 5 bis 5c) -/

/-- Berufe mit einer Tafel „im Dienst“. -/
inductive Beruf where
  /-- Abs 5: Arzt („Arzt im Dienst“, Siegel der Ärztekammer). -/
  | arzt
  /-- Abs 5a: diplomierte ambulante Hauskrankenpflege („Mobile Hauskrankenpflege im Dienst“, Siegel der Behörde). -/
  | hauskrankenpflege
  /-- Abs 5b: vom Landesfeuerwehrverband ermächtigter Kommandant („Feuerwehr“, Siegel des Verbands). -/
  | feuerwehrkommandant
  /-- Abs 5c: Hebamme („Hebamme im Dienst“, Siegel des Hebammengremiums). -/
  | hebamme
  deriving DecidableEq, Repr

/-- § 24 Abs 5 bis 5c: Darf die Person im Halte- oder Parkverbot stehen? Selbst gelenkt, für die Dauer der Hilfe, Pflege oder des Einsatzes, kein erlaubter Platz in unmittelbarer Nähe, keine
    Beeinträchtigung der Sicherheit; bei der **Hauskrankenpflege** auch nicht der Flüssigkeit des Verkehrs (`fluessigkeitBeeintraechtigt`). Fehlt die Tafel, ist das Ergebnis höchstens `offen`,
    weil Satz 2 sie verlangt, aber die Folge ihres Fehlens nicht nennt (Lesart wie `StVO.HaltenParken.arztAusnahme`).
    * @key p24/abs5a/satz1
    * @key p24/abs5a/satz2
    * @key p24/abs5b/satz1
    * @key p24/abs5b/satz2
    * @key p24/abs5c/satz1
    * @key p24/abs5c/satz2 -/
def imDienstParken (b : Beruf) (berechtigt fahrtZumEinsatz selbstGelenkt tafel : Bool) (keinPlatzInNaehe sicherheitBeeintraechtigt fluessigkeitBeeintraechtigt : Wertung) :
    Wertung :=
  und (StVO.HaltenParken.arztAusnahme berechtigt fahrtZumEinsatz selbstGelenkt tafel keinPlatzInNaehe (nicht sicherheitBeeintraechtigt))
    (if b == .hauskrankenpflege then nicht fluessigkeitBeeintraechtigt else ja)

/-- Was für die Tafel „… im Dienst“ gerade gilt. -/
inductive Tafel where
  | vorgeschrieben
  | verboten
  deriving DecidableEq, Repr

/-- § 24 Abs 5 bis 5c, jeweils Satz 2 und 3: Muss die Tafel am Fahrzeug sein? Während einer solchen Aufstellung ja; sonst, auch auf der Fahrt oder zu Hause, ist sie verboten.
    * @key p24/abs5/satz3
    * @key p24/abs5a/satz3
    * @key p24/abs5b/satz3
    * @key p24/abs5c/satz3 -/
def tafel (waehrendSolcherAufstellung : Bool) : Tafel := if waehrendSolcherAufstellung then .vorgeschrieben else .verboten

/-- Befund: Behindert das abgestellte Auto den fließenden Verkehr, ohne die Sicherheit zu beeinträchtigen, hilft die Ausnahme dem Arzt, der Hebamme und dem Feuerwehrkommandanten, der
    Hauskrankenpflege nicht. -/
theorem pflege_und_arzt_unterschied :
    imDienstParken .arzt true true true true ja nein ja = ja ∧ imDienstParken .hebamme true true true true ja nein ja = ja ∧
    imDienstParken .feuerwehrkommandant true true true true ja nein ja = ja ∧ imDienstParken .hauskrankenpflege true true true true ja nein ja = nein ∧
    imDienstParken .hauskrankenpflege true true true true ja nein nein = ja ∧ imDienstParken .hebamme true true true true ja ja nein = nein ∧
    imDienstParken .hebamme true true true true nein nein nein = nein ∧ imDienstParken .hebamme true true true false ja nein nein = offen ∧
    imDienstParken .hebamme false true true true ja nein nein = nein ∧ imDienstParken .hebamme true false true true ja nein nein = nein ∧
    imDienstParken .hebamme true true false true ja nein nein = nein ∧
    tafel true = .vorgeschrieben ∧ tafel false = .verboten := by
  decide

/-! ## Verordnungen (§ 24 Abs 7 und 8, § 25 Abs 1 und 4a) -/

/-- § 24 Abs 7: Darf die Behörde das Parken von Werbefahrzeugen durch Verordnung verbieten? Nur für Fahrzeuge, die vorwiegend der Werbung dienen, und soweit es der ruhende Verkehr oder die beste
    Ausnützung der Parkflächen erfordert oder zweckmäßig macht.
    * @key p24/abs7 -/
def werbefahrzeugeVerbieten (vorwiegendWerbung erforderlichOderZweckmaessig : Wertung) : Wertung := und vorwiegendWerbung erforderlichOderZweckmaessig

/-- § 24 Abs 8: Darf die Behörde Ausnahmen vom Nachtparkverbot für schwere Lkw (Abs 3 lit f) bewilligen? Nur, wenn keine Beeinträchtigung der Umwelt gegeben oder zu erwarten ist. Für das Nachtparkverbot der Omnibusse (lit i) sieht Abs 8 keine Ausnahme vor.
    * @key p24/abs8/satz1 -/
def ausnahmeNachtparkverbot (litF : Bool) (umweltBeeintraechtigt : Wertung) : Wertung := und (ofBool litF) (nicht umweltBeeintraechtigt)

/-- Wie eine Entscheidung der Behörde bekannt gemacht wird. -/
inductive Kundmachung where
  | anschlagAmtstafel
  /-- Auf andere Weise, etwa nur durch Zustellung oder im Internet. -/
  | anders
  | keine
  deriving DecidableEq, Repr

/-- § 24 Abs 8 Satz 2: Ist die bewilligte Ausnahme so kundgemacht, wie das Gesetz es verlangt? Nur durch Anschlag auf der Amtstafel der Behörde. Welche Folge ein Fehler hat, sagt Abs 8 nicht.
    * @key p24/abs8/satz2 -/
def ausnahmeRichtigKundgemacht (k : Kundmachung) : Bool := k == .anschlagAmtstafel

/-- § 25 Abs 1 Satz 1: Darf hier eine Kurzparkzone verordnet werden? Wenn und soweit es zu bestimmten Zeiten aus ortsbedingten Gründen (auch für die Wohnbevölkerung) **oder** zur Erleichterung der Verkehrslage
    erforderlich ist. Die Dauer (30 Minuten bis 3 Stunden) prüft `StVO.Kurzparkzone.kurzparkdauerZulaessig`.
    * @key p25/abs1/satz1 -/
def kurzparkzoneZulaessig (ortsbedingteGruende erleichterungVerkehrslage : Wertung) : Wertung := oder ortsbedingteGruende erleichterungVerkehrslage

/-- § 25 Abs 4a: Zählt der Nachweis der Parkgebühr auch als Nachweis der Parkdauer? Nur, wenn der Minister das durch Verordnung festgelegt hat und deren Voraussetzungen erfüllt sind.
    * @key p25/abs4a/satz1 -/
def gebuehrennachweisGiltFuerDauer (gebuehrenpflichtig verordnungLegtFest voraussetzungenErfuellt : Bool) : Bool :=
  gebuehrenpflichtig && verordnungLegtFest && voraussetzungenErfuellt

/-- Befund: Vom Nachtparkverbot für schwere Lkw kann die Behörde Ausnahmen machen, wenn die Umwelt nicht leidet; sie muss sie an der Amtstafel anschlagen. Der Parkschein für die Gebühr ersetzt die Parkscheibe nur, soweit eine Verordnung es sagt. -/
theorem verordnungen_beispiele :
    werbefahrzeugeVerbieten ja ja = ja ∧ werbefahrzeugeVerbieten nein ja = nein ∧ werbefahrzeugeVerbieten ja nein = nein ∧
    ausnahmeNachtparkverbot true nein = ja ∧ ausnahmeNachtparkverbot true ja = nein ∧ ausnahmeNachtparkverbot false nein = nein ∧
    ausnahmeNachtparkverbot true offen = offen ∧
    ausnahmeRichtigKundgemacht .anschlagAmtstafel = true ∧ ausnahmeRichtigKundgemacht .anders = false ∧ ausnahmeRichtigKundgemacht .keine = false ∧
    kurzparkzoneZulaessig ja nein = ja ∧ kurzparkzoneZulaessig nein ja = ja ∧ kurzparkzoneZulaessig nein nein = nein ∧
    gebuehrennachweisGiltFuerDauer true true true = true ∧ gebuehrennachweisGiltFuerDauer true false true = false ∧
    gebuehrennachweisGiltFuerDauer true true false = false ∧ gebuehrennachweisGiltFuerDauer false true true = false := by
  decide

end AustrianLawLean.StVO.Aufstellen
