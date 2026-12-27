import AustrianLawLean.Grundlagen.Fristende

/-!
# Abschleppen, Kosten, Abholfrist; Pannendreieck und Hindernisse (§§ 89, 89a StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 89 (`NOR12146684`) in Kraft ab 1. Jänner 1977, § 89a (`NOR40245692`) in Kraft ab 1. Oktober 2022.

* **Abgeschleppt wird,** wenn ein Fahrzeug den Verkehr beeinträchtigt, etwa Straßenbahn, Bus, Fußgänger oder eine Einfahrt. Es muss nicht verboten geparkt sein.
* **Ohne Behinderung** geht es bei Fahrzeugen ohne Kennzeichen und in der Abschleppzone.
* **Bezahlen** muss der Zulassungsbesitzer, auch wenn ihn kein Verschulden trifft. Wurde das Auto gestohlen, bezahlt der Dieb.
* **Wer nicht abholt,** verliert nach sechs Monaten das Eigentum, in manchen Fällen nach zwei Monaten.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 89 und 89a StVO, die meistzitierten und die neuesten Rechtssätze gelesen.

* **VwGH Ra 2026/02/0034** (`ECLI:AT:VWGH:2026:RA2026020034.L01`): Es »genügt bereits die begründete Besorgnis einer Hinderung des Verkehrs«. Behindert worden sein muss niemand.
* **VwGH Ra 2019/02/0192** (`ECLI:AT:VWGH:2020:RA2019020192.L02`): Das Abschleppen setzt nicht voraus, »dass das Fahrzeug rechtswidrig abgestellt war«.
* **VwGH Ra 2019/02/0192** (`ECLI:AT:VWGH:2020:RA2019020192.L04`): »Die Rechtmäßigkeit einer Abschleppung stellt eine wesentliche Voraussetzung für die Rechtmäßigkeit einer Kostenvorschreibung nach § 89a Abs 7 StVO dar.«
* **VwGH 2009/02/0273** (Dokumentnummer `JWR_2009020273_20090911X02`): Auf dem Behindertenparkplatz kommt es »nur auf das unberechtigte Abstellen des Fahrzeuges« an.
* **VwGH 2013/02/0091** (Dokumentnummer `JWR_2013020091_20140627X01`): Für die Kosten »gilt das Verursachungsprinzip und es kommt daher auf das Verschulden nicht an«.
* **VwGH Ra 2024/02/0118** (`ECLI:AT:VWGH:2025:RA2024020118.L01`): Die Behörde trägt die Kosten, wenn beim Abstellen »nach allgemeiner menschlicher Erfahrung das Eintreten einer Verkehrsbeeinträchtigung nicht vorausgesehen werden kann«.
* **VwGH 2009/02/0377** (Dokumentnummer `JWR_2009020377_20131015X01`): Wer sich darauf beruft, dass beim Abstellen noch kein Grund zum Abschleppen vorlag, muss das »durch geeignete Beweise« zeigen.
* **OGH 1Ob6/97g** (Dokumentnummer `JJR_19970515_OGH0002_0010OB00006_97G0000_004`): Das Eigentum geht nur über, »wenn eine gültige, den Mindesterfordernissen des § 89a Abs 5 StVO genügende Übernahmsaufforderung erfolgte und die ab rechtmäßiger Zustellung zu rechnende Abholfrist ungenützt verstrichen ist«.
* **OGH 2Ob162/72** (Dokumentnummer `JJR_19730118_OGH0002_0020OB00162_7200000_007`): Vor dem Aufstellen des Pannendreiecks bleibt dem Lenker »eine geringe Zeitspanne«, um zu prüfen, ob das Auto wieder anspringt.

## Befunde

* **Halteverbot nachträglich aufgestellt** (`stvo_kosten`): Wer erlaubt geparkt hat und das kommende Verbot weder kannte noch voraussehen konnte, zahlt nicht. Dann trägt die Kosten der Rechtsträger, dessen Organ abschleppen ließ. Auch sein Eigentum bleibt ihm. War es voraussehbar, ist das Ergebnis `offen`.
* **Zu Unrecht abgeschleppt** (`stvo_kosten`): Dann darf die Behörde keine Kosten vorschreiben.
* **Drei Jahre** (`stvo_kostenbescheid`): Danach darf die Behörde die Kosten nicht mehr vorschreiben.
* **Zwei Monate in der Abschleppzone** (`stvo_eigentum`): Die kürzere Abholfrist gilt nach dem Wortlaut nicht nur für Autos ohne Kennzeichen, sondern auch für jedes Fahrzeug, das aus einer Abschleppzone entfernt wurde.
* **Pannendreieck** (`stvo_warneinrichtung`): § 89 Abs 2 verlangt es nur für mehrspurige Fahrzeuge auf der Freilandstraße, und zwar an unübersichtlichen Straßenstellen (etwa Kurven und Kuppen), bei schlechter Sicht wegen des Wetters, bei Dämmerung oder Dunkelheit.

## Auslegung

* **„im letzten Satz des Abs. 2 genannten Gegenstand“** (Abs 5): Der letzte Satz des Abs 2 umfasst lit a und lit b. Das Modell nimmt den Satz beim Wort. Beeinträchtigt das Fahrzeug zugleich den Verkehr nach dem ersten Satz, sagt das Gesetz nicht, welche Frist gilt; auf der Zustellung muss die Frist stehen.
* **Nicht gewusst, aber voraussehbar** (Abs 6 und 7): Nach dem Wortlaut schadet nur, dass der Inhaber den kommenden Grund kannte. Der VwGH sieht den Schutz aber nur für Lagen vor, in denen die Beeinträchtigung nach allgemeiner menschlicher Erfahrung nicht vorauszusehen war (2009/02/0377, Ra 2024/02/0118). Wer nichts wusste, es aber voraussehen konnte, bekommt daher `offen`. Beim Eigentum (Abs 6) gilt derselbe Wortlaut; das Modell antwortet gleich.
* **Schon das Abstellen genügt** bei den Fällen, die das Gesetz so formuliert: Behindertenparkplatz ohne Ausweis (so der VwGH), Schutzweg, Radfahrerüberfahrt und Buszone (Folgerung aus dem gleichen Wortlaut).
* **Fristende am freien Tag:** Ob die Frist dann bis zum nächsten Werktag läuft, ist `offen`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Fristen, die vor dem Jahr 2000 geendet haben, beantwortet es danach mit `offen`.

## Nicht modelliert

* @nicht-modelliert p89/abs1/satz5: Schranken müssen gut erkennbar sein; ohne eigene Rechnung.
* @nicht-modelliert p89/abs2/satz2: Wo das Pannendreieck stehen muss; „entsprechende Entfernung“ ohne Zahl.
* @nicht-modelliert p89a/abs3/satz2: Verweis auf § 44b; siehe `StVO.Verkehrsverordnung`.
* @nicht-modelliert p89a/abs4: Verständigung der Polizei und Auskunft.
* @nicht-modelliert p89a/abs5/satz2: Zustellung an Unbekannte; siehe die Module zum Zustellgesetz.
* @nicht-modelliert p89a/abs7/satz2, p89a/abs7/satz3: Bezahlung bei der Abholung oder mit Bescheid; ändert nicht, wer zahlt.
* @nicht-modelliert p89a/abs7a: Tarife; Verordnung der Gemeinde oder Behörde.
* @nicht-modelliert p89a/abs8/satz1, p89a/abs8/satz3: Fundrecht bleibt unberührt; Bescheid über Entsorgungskosten.
* Technische Sperren (Parkkralle): § 100 Abs 3a. Privates Abschleppen von Privatgrund: Zivilrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89, 89a StVO, VwGH Ra 2026/02/0034, Ra 2019/02/0192, 2009/02/0273, 2013/02/0091, Ra 2024/02/0118, OGH 1Ob6/97g | `stvo_warneinrichtung`, `stvo_kennzeichnung`, `stvo_abschleppen`, `stvo_weitere_lagen`, `stvo_kosten`, `stvo_kostenbescheid`, `stvo_eigentum`, `stvo_eigentum_bleibt`, `stvo_frist_vor_2000`, `stvo_entsorgung`

namespace AustrianLawLean.StVO.Abschleppen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Pannendreieck und Kennzeichnung (§ 89, § 89a Abs 1) -/

/-- § 89 Abs 2 Satz 1: Muss der Lenker nach dem Liegenbleiben eine Warneinrichtung (Pannendreieck) aufstellen? `nurKurz`: Er prüft noch die geringe Zeitspanne, ob das Fahrzeug wieder anspringt (OGH 2Ob162/72).
    * @key p89/abs2/satz1 -/
def warneinrichtungNoetig (mehrspurig freilandstrasse : Bool) (unuebersichtlich schlechteSichtOderDunkel nurKurz : Wertung) : Wertung :=
  und (ofBool (mehrspurig && freilandstrasse)) (und (oder unuebersichtlich schlechteSichtOderDunkel) (nicht nurKurz))

/-- § 89a Abs 1: Hat der Lenker seine Pflicht erfüllt? Er muss Steine und Keile vor der Weiterfahrt wegräumen und ein liegengebliebenes Fahrzeug, das im Weg steht, ehestens von der Fahrbahn bringen lassen.
    * @key p89a/abs1/satz1
    * @key p89a/abs1/satz2 -/
def raeumpflichtErfuellt (keileBenuetzt keileEntfernt stehtImWeg : Bool) (ehestensEntfernt : Wertung) : Wertung :=
  und (ofBool (!keileBenuetzt || keileEntfernt)) (oder (ofBool (!stehtImWeg)) ehestensEntfernt)

/-- Befund: Auf der Freilandstraße bei Dunkelheit muss das Pannendreieck stehen, im Ortsgebiet verlangt es § 89 nicht. -/
theorem stvo_warneinrichtung :
    warneinrichtungNoetig true true nein ja nein = ja ∧ warneinrichtungNoetig true true ja nein nein = ja ∧ warneinrichtungNoetig true true nein nein nein = nein ∧ warneinrichtungNoetig true false ja ja nein = nein ∧ warneinrichtungNoetig false true ja ja nein = nein ∧ warneinrichtungNoetig true true ja ja ja = nein ∧
    raeumpflichtErfuellt true false false ja = nein ∧ raeumpflichtErfuellt true true false nein = ja ∧ raeumpflichtErfuellt false false true nein = nein ∧ raeumpflichtErfuellt false false true ja = ja ∧ raeumpflichtErfuellt false false false nein = ja := by
  decide

/-- Lichter an einem Hindernis. -/
inductive Licht where
  /-- Rot für den, der links vorbeifährt, weiß für den, der rechts vorbeifährt. -/
  | rotUndWeiss
  | gelb
  deriving DecidableEq, Repr

/-- Was zur Kennzeichnung nötig ist. -/
inductive Kennzeichnung where
  /-- Nichts: Es liegt am Rand, gefährdet und behindert niemanden und ist bei schlechter Sicht erkennbar. -/
  | keine
  /-- Nur das Gefahrenzeichen „Andere Gefahren“. -/
  | gefahrenzeichen
  | gefahrenzeichenUndLicht (l : Licht)
  deriving DecidableEq, Repr

/-- § 89 Abs 1 Satz 1 bis 4: Wie ist ein Gegenstand auf der Straße zu kennzeichnen? `lichtNoetig`: Dämmerung, Dunkelheit, Nebel oder schlechtes Wetter.
    * @key p89/abs1/satz1
    * @key p89/abs1/satz2
    * @key p89/abs1/satz3
    * @key p89/abs1/satz4 -/
def kennzeichnung (harmlosAmRandUndErkennbar lichtNoetig beiderseitsVorbei : Bool) : Kennzeichnung :=
  if harmlosAmRandUndErkennbar then .keine
  else if lichtNoetig then .gefahrenzeichenUndLicht (if beiderseitsVorbei then .gelb else .rotUndWeiss)
  else .gefahrenzeichen

/-- Befund: Der Schutthaufen in der Fahrbahn braucht am Tag ein Gefahrenzeichen, nachts auch Licht. -/
theorem stvo_kennzeichnung :
    kennzeichnung true true false = .keine ∧ kennzeichnung false false false = .gefahrenzeichen ∧ kennzeichnung false true true = .gefahrenzeichenUndLicht .gelb ∧ kennzeichnung false true false = .gefahrenzeichenUndLicht .rotUndWeiss := by
  decide

/-! ## Wann abgeschleppt wird (§ 89a Abs 2 bis 3) -/

/-- Wo das Fahrzeug steht oder wen es stört. `besorgnis`: Es besteht die begründete Besorgnis, dass jemand behindert wird. -/
inductive Lage where
  /-- Straßenbahn oder anderes Schienenfahrzeug (lit a). -/
  | schienenfahrzeug (besorgnis : Wertung)
  /-- Linienbus, auch an Haltestelle, Garage oder Busspur (lit b). -/
  | linienbus (besorgnis : Wertung)
  /-- Anderer Lenker: vorbeifahren, wegfahren, zur Ladezone oder Einfahrt fahren (lit c). -/
  | andererLenkerOderEinfahrt (besorgnis : Wertung)
  /-- Behindertenparkplatz; ob ein gültiger Ausweis im Auto liegt; ob ein Berechtigter am Zufahren gehindert ist (lit d). -/
  | behindertenparkplatz (ausweis : Bool) (besorgnis : Wertung)
  /-- Fußgänger, Kinderwagen oder Rollstuhl am Gehsteig: erheblich behindert (lit e). -/
  | gehsteig (erheblich : Wertung)
  /-- Radfahrer auf Radweg oder Radfahrstreifen (lit f). -/
  | radweg (besorgnis : Wertung)
  /-- Schutzweg, Radfahrerüberfahrt oder entgegen § 24 Abs 1 lit l (lit g). -/
  | schutzwegOderUeberfahrt
  /-- Buszone; ob das Fahrzeug selbst ein Omnibus ist (lit h). -/
  | buszone (istOmnibus : Bool)
  /-- Standplatz für Taxi oder Fiaker (lit i). -/
  | taxistandplatz (besorgnis : Wertung)
  /-- Andere Beeinträchtigung; die Aufzählung ist nicht abschließend. -/
  | andere (besorgnis : Wertung)
  deriving DecidableEq, Repr

/-- § 89a Abs 2 Satz 1 und Abs 2a: Ist der Verkehr beeinträchtigt?
    * @key p89a/abs2a/satz1
    * @key p89a/abs2a/lita
    * @key p89a/abs2a/litb
    * @key p89a/abs2a/litc
    * @key p89a/abs2a/litd
    * @key p89a/abs2a/lite
    * @key p89a/abs2a/litf
    * @key p89a/abs2a/litg
    * @key p89a/abs2a/lith
    * @key p89a/abs2a/liti -/
def beeintraechtigt : Lage → Wertung
  | .schienenfahrzeug b | .linienbus b | .andererLenkerOderEinfahrt b | .gehsteig b | .radweg b | .taxistandplatz b | .andere b => b
  | .behindertenparkplatz ausweis b => oder (ofBool (!ausweis)) b
  | .schutzwegOderUeberfahrt => ja
  | .buszone omnibus => ofBool (!omnibus)

/-- Weshalb abgeschleppt werden soll. -/
inductive Grund where
  | beeintraechtigung (l : Lage)
  /-- Vermutlich weggeworfen, oder Auto oder Anhänger ohne Kennzeichen (Abs 2 lit a). -/
  | weggeworfenOderOhneKennzeichen
  /-- Im Halte- und Parkverbot mit Tafel „Abschleppzone“, das aus Gründen der Sicherheit besteht (Abs 2 lit b). -/
  | abschleppzone
  deriving DecidableEq, Repr

/-- Wer abschleppen lässt. -/
inductive Veranlasser where
  | behoerde
  /-- Polizei, Straßenerhalter, Feuerwehr, Bus- oder Bahnunternehmen. -/
  | anderesOrgan
  /-- Privater, etwa der Besitzer der Einfahrt. -/
  | privater
  deriving DecidableEq, Repr

/-- § 89a Abs 2 und 3 Satz 1: Darf das Fahrzeug von der Straße entfernt werden? Andere Stellen als die Behörde dürfen es nur, wenn es unaufschiebbar ist.
    * @key p89a/abs2/satz1
    * @key p89a/abs2/satz2
    * @key p89a/abs2/lita
    * @key p89a/abs2/litb
    * @key p89a/abs3/satz1 -/
def entfernungErlaubt (g : Grund) (v : Veranlasser) (unaufschiebbar : Wertung) : Wertung :=
  let grund := match g with
    | .beeintraechtigung l => beeintraechtigt l
    | .weggeworfenOderOhneKennzeichen | .abschleppzone => ja
  match v with
  | .behoerde => grund
  | .anderesOrgan => und grund unaufschiebbar
  | .privater => nein

/-- Befund: Vor der Einfahrt genügt die begründete Besorgnis. Am Behindertenparkplatz ohne Ausweis wird abgeschleppt, auch wenn gerade niemand kommt. Der Besitzer der Einfahrt darf nach § 89a nicht selbst abschleppen lassen. -/
theorem stvo_abschleppen :
    entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) .behoerde nein = ja ∧ entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt nein)) .behoerde ja = nein ∧ entfernungErlaubt (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) .privater ja = nein ∧
    entfernungErlaubt (.beeintraechtigung (.behindertenparkplatz false nein)) .behoerde nein = ja ∧ entfernungErlaubt (.beeintraechtigung (.behindertenparkplatz true nein)) .behoerde nein = nein ∧ entfernungErlaubt (.beeintraechtigung (.behindertenparkplatz true ja)) .behoerde nein = ja ∧
    entfernungErlaubt (.beeintraechtigung (.schienenfahrzeug ja)) .anderesOrgan ja = ja ∧ entfernungErlaubt (.beeintraechtigung (.schienenfahrzeug ja)) .anderesOrgan nein = nein := by
  decide

/-- Befund: Auf Schutzweg und Buszone reicht das Abstellen, am Gehsteig muss die Behinderung erheblich sein. Ohne Kennzeichen und in der Abschleppzone braucht es keine Behinderung. -/
theorem stvo_weitere_lagen :
    beeintraechtigt .schutzwegOderUeberfahrt = ja ∧ beeintraechtigt (.buszone false) = ja ∧ beeintraechtigt (.buszone true) = nein ∧ beeintraechtigt (.gehsteig nein) = nein ∧ beeintraechtigt (.gehsteig ja) = ja ∧ beeintraechtigt (.radweg offen) = offen ∧
    beeintraechtigt (.linienbus ja) = ja ∧ beeintraechtigt (.taxistandplatz nein) = nein ∧ beeintraechtigt (.andere ja) = ja ∧ entfernungErlaubt .weggeworfenOderOhneKennzeichen .behoerde nein = ja ∧ entfernungErlaubt .abschleppzone .behoerde nein = ja := by
  decide

/-! ## Kosten und Eigentum (§ 89a Abs 5 bis 8) -/

/-- Die Lage, als das Fahrzeug abgestellt wurde. -/
structure Abstellen where
  /-- Schon damals lag ein Grund zum Abschleppen vor. -/
  grundSchonDamals : Wertung
  /-- Der Inhaber wusste, dass ein Grund bevorsteht, etwa durch eine Ankündigung. -/
  wussteDavon : Wertung
  /-- Nach allgemeiner menschlicher Erfahrung war beim Abstellen vorauszusehen, dass es zu einem Grund kommt. -/
  vorhersehbar : Wertung
  /-- Das Abstellen war von Anfang an gesetzwidrig. -/
  vonAnfangGesetzwidrig : Wertung
  deriving DecidableEq, Repr

/-- § 89a Abs 6 Satz 2, Abs 7 Satz 5: Ist der Inhaber geschützt, weil er beim Abstellen nichts falsch gemacht hat? War der Grund nur voraussehbar, ist es `offen`.
    * @key p89a/abs6/satz2
    * @key p89a/abs6/lita
    * @key p89a/abs6/litb -/
def geschuetzt (a : Abstellen) : Wertung := und (nicht a.grundSchonDamals) (und (und (nicht a.wussteDavon) (oder (nicht a.vorhersehbar) offen)) (nicht a.vonAnfangGesetzwidrig))

/-- Wer das Abschleppen und Aufbewahren bezahlt. -/
inductive Zahler where
  /-- Wer beim Abstellen Inhaber war, bei zugelassenen Fahrzeugen der Zulassungsbesitzer. -/
  | inhaberOderZulassungsbesitzer
  /-- Wer das Fahrzeug widerrechtlich entzogen hat. -/
  | dieb
  /-- Der Rechtsträger, dessen Organ das Entfernen veranlasst hat. -/
  | rechtstraeger
  /-- Dem Inhaber dürfen keine Kosten vorgeschrieben werden, weil das Entfernen rechtswidrig war. -/
  | keineVorschreibung
  | offen
  deriving DecidableEq, Repr

/-- § 89a Abs 7 Satz 1, 4 und 5: Wer zahlt? Auf ein Verschulden kommt es nicht an (VwGH 2013/02/0091).
    * @key p89a/abs7/satz1
    * @key p89a/abs7/satz4
    * @key p89a/abs7/satz5 -/
def zahler (rechtmaessigEntfernt : Wertung) (a : Abstellen) (entzogen : Bool) : Zahler :=
  match rechtmaessigEntfernt, geschuetzt a with
  | .nein, _ => .keineVorschreibung
  | .offen, _ => .offen
  | .ja, .ja => .rechtstraeger
  | .ja, .offen => .offen
  | .ja, .nein => if entzogen then .dieb else .inhaberOderZulassungsbesitzer

/-- Befund: Der Falschparker zahlt, beim Diebstahl der Dieb. Wer erlaubt geparkt hat, bevor die Halteverbotstafel kam, zahlt nicht, außer er wusste davon. Konnte er es voraussehen, ist es offen. -/
theorem stvo_kosten :
    zahler ja ⟨ja, nein, nein, ja⟩ false = .inhaberOderZulassungsbesitzer ∧ zahler ja ⟨ja, nein, nein, ja⟩ true = .dieb ∧ zahler ja ⟨nein, nein, nein, nein⟩ false = .rechtstraeger ∧ zahler ja ⟨nein, ja, nein, nein⟩ false = .inhaberOderZulassungsbesitzer ∧ zahler ja ⟨nein, nein, ja, nein⟩ false = .offen ∧ zahler ja ⟨nein, ja, ja, nein⟩ false = .inhaberOderZulassungsbesitzer ∧ zahler ja ⟨nein, nein, nein, ja⟩ false = .inhaberOderZulassungsbesitzer ∧
    zahler nein ⟨ja, nein, nein, ja⟩ false = .keineVorschreibung ∧ zahler ja ⟨ja, nein, nein, nein⟩ false = .inhaberOderZulassungsbesitzer ∧ zahler ja ⟨nein, offen, nein, nein⟩ false = .offen ∧ zahler offen ⟨ja, nein, nein, ja⟩ false = .offen := by
  decide

/-- Ist die Frist, die rechnerisch am Tag `ende` abläuft, am Tag `tag` noch offen? Endet sie vor dem Jahr 2000, ist das Ergebnis danach `offen`, weil die freien Tage vor 2000 nicht belegt sind. -/
def fristLaeuft (ende tag : Datum) : Wertung :=
  if tag.le ende then ja else if ende.jahr < 2000 then offen else Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende tag

/-- § 89a Abs 7 Satz 6: Darf die Behörde die Kosten an diesem Tag noch vorschreiben? Nicht mehr, wenn drei Jahre seit dem Entfernen abgelaufen sind.
    * @key p89a/abs7/satz6 -/
def kostenbescheidZulaessig (entferntAm tag : Datum) : Wertung := fristLaeuft (entferntAm.plusJahre 3) tag

/-- Befund: Am 2. März 2026 abgeschleppt: Der Bescheid ist bis Freitag, 2. März 2029 möglich. -/
theorem stvo_kostenbescheid :
    kostenbescheidZulaessig ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ = ja ∧ kostenbescheidZulaessig ⟨2026, 3, 2⟩ ⟨2029, 3, 3⟩ = nein := by
  decide +kernel

/-- § 89a Abs 5 Satz 1: Wie viele Monate bleiben zum Abholen, gerechnet ab der Zustellung der Aufforderung? Die Behörde muss sie binnen einer Woche nach dem Entfernen erlassen.
    * @key p89a/abs5/satz1 -/
def abholfristMonate : Grund → Nat
  | .beeintraechtigung _ => 6
  | .weggeworfenOderOhneKennzeichen | .abschleppzone => 2

/-- § 89a Abs 6: Gehört das Fahrzeug am Tag `heute` dem Straßenerhalter? Nur nach rechtmäßigem Entfernen, gültiger Aufforderung und Ablauf der Frist, und nicht, wenn der Inhaber geschützt ist.
    * @key p89a/abs6/satz1 -/
def eigentumVerloren (g : Grund) (rechtmaessigEntfernt : Wertung) (zugestelltAm : Option Datum) (abgeholtAm : Option Datum) (a : Abstellen) (heute : Datum) : Wertung :=
  match zugestelltAm with
  | none => nein
  | some z =>
    let stichtag := match abgeholtAm with
      | some d => if d.le heute then d else heute
      | none => heute
    und rechtmaessigEntfernt (und (nicht (geschuetzt a)) (nicht (fristLaeuft (z.plusMonate (abholfristMonate g)) stichtag)))

/-- Befund: Zugestellt am 2. März 2026: Das Auto aus der Einfahrt ist nach dem 2. September verloren, das aus der Abschleppzone schon nach dem 4. Mai. -/
theorem stvo_eigentum :
    eigentumVerloren (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) ja (some ⟨2026, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨2026, 9, 2⟩ = nein ∧ eigentumVerloren (.beeintraechtigung (.andererLenkerOderEinfahrt ja)) ja (some ⟨2026, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨2026, 9, 3⟩ = ja ∧
    eigentumVerloren .abschleppzone ja (some ⟨2026, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨2026, 5, 2⟩ = nein ∧ eigentumVerloren .abschleppzone ja (some ⟨2026, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨2026, 5, 4⟩ = offen ∧ eigentumVerloren .weggeworfenOderOhneKennzeichen ja (some ⟨2026, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨2026, 5, 5⟩ = ja := by
  decide +kernel

/-- Befund: Ohne gültige Aufforderung, nach rechtzeitiger Abholung oder wenn der Inhaber geschützt ist, bleibt das Eigentum. -/
theorem stvo_eigentum_bleibt :
    eigentumVerloren .abschleppzone ja none none ⟨ja, nein, nein, ja⟩ ⟨2027, 5, 4⟩ = nein ∧ eigentumVerloren .abschleppzone ja (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) ⟨ja, nein, nein, ja⟩ ⟨2026, 9, 1⟩ = nein ∧ eigentumVerloren .abschleppzone ja (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 1⟩) ⟨ja, nein, nein, ja⟩ ⟨2026, 8, 3⟩ = ja ∧
    eigentumVerloren .abschleppzone ja (some ⟨2026, 3, 2⟩) none ⟨nein, nein, nein, nein⟩ ⟨2026, 9, 1⟩ = nein ∧ eigentumVerloren .abschleppzone nein (some ⟨2026, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨2026, 9, 1⟩ = nein := by
  decide +kernel

/-- Grenze des Modells: Endete die Frist vor dem Jahr 2000, antwortet es danach mit `offen`, nie mit einem falschen Nein. -/
theorem stvo_frist_vor_2000 :
    kostenbescheidZulaessig ⟨1996, 12, 31⟩ ⟨1999, 12, 31⟩ = ja ∧ kostenbescheidZulaessig ⟨1996, 12, 31⟩ ⟨2000, 1, 1⟩ = offen ∧ kostenbescheidZulaessig ⟨1997, 1, 1⟩ ⟨2000, 1, 1⟩ = ja ∧ kostenbescheidZulaessig ⟨1997, 1, 3⟩ ⟨2000, 1, 4⟩ = nein ∧
    eigentumVerloren .abschleppzone ja (some ⟨1998, 3, 2⟩) none ⟨ja, nein, nein, ja⟩ ⟨1999, 3, 20⟩ = offen := by
  decide +kernel

/-- § 89a Abs 8 Satz 2 und 4: Was zahlt der letzte Eigentümer (bei Kraftfahrzeugen der letzte Zulassungsbesitzer) für die Entsorgung? Die Kosten weniger den Erlös, in Cent.
    * @key p89a/abs8/satz2
    * @key p89a/abs8/satz4 -/
def entsorgungskosten (kosten erloes : Nat) : Nat := kosten - erloes

/-- Beispiel: 300 Euro Kosten, 80 Euro Schrottwert: 220 Euro. -/
theorem stvo_entsorgung : entsorgungskosten 30000 8000 = 22000 ∧ entsorgungskosten 5000 8000 = 0 := by decide

end AustrianLawLean.StVO.Abschleppen
