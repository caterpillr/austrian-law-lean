import AustrianLawLean.UWG.VertriebUndAuszeichnungen

/-!
# Kennzeichnung von Waren, Geoblocking, Zoll (§§ 32, 33, 33d, 35 bis 37 UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 32 (`NOR40009466`), § 33 (`NOR40248263`), § 33d (`NOR40212417`), § 35 (`NOR40218110`), § 36 (`NOR40218111`), § 37 (`NOR40218112`), § 41 (`NOR12033614`), § 42 (`NOR40248264`), § 43 (`NOR12041223`), § 44 (`NOR40279750`), § 45 (`NOR40279751`), § 46 (`NOR40245465`), Art. 4 (`NOR12161818`). Dazu § 371c GewO 1994 (Gesetzesnummer `10007517`, `NOR40194342`) und § 33a VStG (Gesetzesnummer `10005770`, `NOR40205663`).

* **Was auf der Packung stehen muss,** kann die Ministerin mit Verordnung festlegen: Hersteller, Menge, Beschaffenheit, Pflege, Herkunft. Bei Dienstleistungen, für die die Gewerbeordnung nicht gilt, auch den Preis.
* **Wer sich nicht daran hält,** zahlt bis zu 2.900 Euro und muss die Ware richtig kennzeichnen. Geht das nicht, verfällt sie.
* **Geoblocking,** also Kunden aus anderen EU-Staaten ohne Grund auszusperren, kostet ebenso bis zu 2.900 Euro. In leichten Fällen muss die Behörde zuerst beraten und eine Frist setzen. Das gilt für kleine und für große Betriebe.
* **Der Zoll** kann falsch gekennzeichnete Waren zurückhalten, bis der Fehler behoben ist.

Wer nach § 33 strafbar ist und wer klagen kann, rechnet `UWG.VertriebUndAuszeichnungen`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm: Zu §§ 32, 33d und 35 bis 38 sind alle Treffer gelesen (Justiz, VwGH, VfGH). Zu §§ 33d und 35 bis 37 gibt es keine.

* **OGH RS0104603:** Ein Verstoß gegen eine Verordnung nach § 32 »bedeutet nicht nur eine Verwaltungsübertretung (§ 33 Abs 1 UWG), sondern begründet auch einen Unterlassungsanspruch«.
* **OGH RS0104605:** Dafür genügt »der (objektive) Verstoß«. Ein Verschulden braucht es nicht.
* **OGH RS0062909, RS0066689:** Lebensmittelkennzeichnung, die auf dem Lebensmittelgesetz beruht, stützt sich nicht mehr auf § 32. § 34 Abs 3 gilt dafür nicht.
* **OGH RS0072697:** Nach der Schuhkennzeichenverordnung waren bloße Händler nicht verantwortlich. § 32 Abs 3 erlaubt das.
* **VfGH B 364/66:** »örtlich« meint bei der Herkunft einen bestimmten Teil der Erdoberfläche.

## Befunde

* **Den Preis kann eine Verordnung nach § 32 nur bei manchen Leistungen und beim Grundpreis von Lebensmitteln verlangen** (`uwg_was_kennzeichnen`).
* **Erst nachkleben, dann erst wegnehmen** (`uwg_kennzeichnung_verfall`): Der Verfall kommt nur, wenn man die Kennzeichnung nicht nachholen oder die falsche nicht entfernen kann.
* **Beschwerde hilft nicht sofort** (`uwg_beschlagnahme`): Gegen die Beschlagnahme kann man sich beschweren, die Ware bleibt inzwischen weg.
* **Ohne Verordnung kein Zurückhalten nach §§ 35 und 36 UWG** (`uwg_zoll_zurueckhalten`): Beide verlangen nähere Regeln in einer Verordnung. Zu § 36 gibt es laut Anmerkung im RIS keine. Andere Vorschriften, etwa der EU, bleiben unberührt.
* **Wer nach der Beratung alles richtigstellt, wird wegen Geoblocking nicht bestraft** (`uwg_geoblocking`), wenn die Sache wenig wiegt und die Schuld gering ist. Für kleine und mittlere Betriebe folgt das aus § 371c GewO, für große aus § 33a VStG.

## Auslegung

* **§ 35 und § 36 „nach Maßgabe näherer, mit Verordnung zu erlassender Bestimmungen“:** Das Modell verlangt, dass es eine solche Verordnung gibt.
* **§ 32 Abs 2 Z 2 lit d:** Leistungen, für die die Gewerbeordnung gilt, sind beim Preis ausgenommen.
* **§ 33d Abs 2 mit § 371c GewO:** Beraten statt strafen gilt, wenn die Sache wenig wiegt und die Schuld leicht ist. Die Ausnahmen in § 371c Abs 3 bis 5 nennt § 33d nicht. Liegt eine davon vor, antwortet das Modell `offen`.
* **Große Betriebe:** § 33a VStG gilt, „soweit die Verwaltungsvorschriften nicht anderes bestimmen“. § 33d Abs 2 regelt nur kleine und mittlere Betriebe und sagt zu den anderen nichts. Das Modell liest das nicht als Ausschluss und wendet auf sie § 33a VStG an. Rechtsprechung dazu ist nicht gefunden.
* **§ 33a Abs 5 VStG bei Geoblocking:** § 33d verlangt keinen Vorsatz und droht nicht mit dem Entzug einer Berechtigung. In Frage kommt vor allem Z 2: schon einmal beraten oder bestraft.
* **§ 33 Abs 5:** Ist niemand strafbar oder greifbar, kann die Behörde trotzdem über die Ware verfügen. Das gilt nur für Ware, die für den Handel bestimmt ist.

## Zeitlicher Bereich

* § 32 gilt so seit 1. September 2000, § 33 seit 28. April 2023, § 33d seit 29. Dezember 2018, §§ 35 bis 37 seit 1. Juli 2020 (vorher: „Zollämter“). Ältere Fassungen sind nicht gerechnet.
* Verfahren nach § 33, die am 28. April 2023 schon liefen, führt die Bezirksverwaltungsbehörde zu Ende (§ 42 Abs 3).

## Nicht modelliert

* @nicht-modelliert 10002665/p32/abs3, 10002665/p32/abs4: Wie eine Verordnung die Angaben im Einzelnen regeln kann.
* @nicht-modelliert 10002665/p33/abs1a: Zuständigkeit des Bundesamts für Eich- und Vermessungswesen; Verweise auf die EU-Marktüberwachung.
* @nicht-modelliert 10002665/p36/abs2: Wie die Behörde eine falsche Bezeichnung entfernt; § 33 Abs 3 bis 6 gelten entsprechend.
* @nicht-modelliert 10002665/p37/abs3, 10002665/p37/abs4: Verständigung zwischen den Behörden; Zollstrafen bleiben daneben möglich.
* @nicht-modelliert 10002665/p41: Vergeltung bei schlechter Behandlung österreichischer Waren im Ausland; es braucht eine Verordnung der Bundesregierung.
* @nicht-modelliert 10002665/p42/abs1-2: Übergang für Klagen und Fristen aus der Zeit vor dem 23. Juli 1999.
* @nicht-modelliert 10002665/p43: Zuständige Ministerien und Anhörung der Kammern.
* @nicht-modelliert 10002665/p44/abs1-9, 10002665/p44/abs11-14: Inkrafttreten; die Tage stehen in den Modulen, die sie brauchen.
* @nicht-modelliert 10002665/p45/t1, 10002665/p45/z1-6, 10002665/art4: Welche EU-Richtlinien umgesetzt sind.
* @nicht-modelliert 10002665/p46: Sprachliche Gleichbehandlung.
* @nicht-modelliert 10007517/p371c/abs1/satz2: Die Aufforderung der Behörde gilt als Verfolgungshandlung.
* @nicht-modelliert 10005770/p33a/abs3-4: Wann eine Beeinträchtigung jedenfalls nicht gering ist oder als gering gilt; das steckt in der Eingabe `geringfuegig`.
* @nicht-modelliert 10007517/p371c/abs3-5: Wann eine Übertretung als geringfügig gilt und wann Beraten ausgeschlossen ist; das ist die Eingabe `ausnahme371c`.
* Welche Angaben eine bestimmte Verordnung verlangt, etwa für Textilien oder Schuhe.
* Was die Verordnung (EU) 2018/302 über Geoblocking im Einzelnen verbietet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 33, 33d, 35, 36, 37, 42 Abs 3 UWG, § 371c GewO, § 33a VStG, OGH RS0104603, RS0104605, RS0066689 (Kennzeichnung durch Verordnung, Nachholen oder Verfall, Beschlagnahme, Geoblocking mit Beratung, Zurückhalten durch das Zollamt) | `uwg_was_kennzeichnen`, `uwg_kennzeichnung_verfall`, `uwg_beschlagnahme`, `uwg_marktueberwachung_uebergang`, `uwg_kennzeichnung_strafe`, `uwg_geoblocking`, `uwg_zoll_zurueckhalten`, `uwg_zoll_mangel_behoben`

namespace AustrianLawLean.UWG.KennzeichnungUndZoll

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.UWG.VertriebUndAuszeichnungen (Beteiligter verwaltungsstrafbar)

/-! ## Was eine Verordnung verlangen kann (§ 32) -/

/-- Wofür die Verordnung gilt. -/
inductive Gegenstand where
  /-- Eine Ware, die kein Lebensmittel ist. -/
  | ware
  /-- Lebensmittel, Verzehrprodukt oder Zusatzstoff (Abs 6). -/
  | lebensmittel
  /-- Eine Dienstleistung. `gewerbeordnung`: Ihr Anbieten unterliegt der Gewerbeordnung. -/
  | dienstleistung (gewerbeordnung : Bool)
  deriving DecidableEq, Repr

/-- Was die Verordnung vorschreiben soll. -/
inductive Vorgabe where
  /-- Bestimmte Mengen (Waren) oder Mengeneinheiten (Dienstleistungen, Lebensmittel). -/
  | mengeneinheiten
  /-- Bestimmte Verpackungen oder ein Verhältnis zwischen Packungsgröße und Füllmenge. -/
  | verpackung
  /-- Angabe von Name und Sitz des Erzeugers, Händlers oder Dienstleisters. -/
  | name
  /-- Angabe der Menge. -/
  | menge
  /-- Angabe der Beschaffenheit. -/
  | beschaffenheit
  /-- Angabe, wie man die Ware richtig gebraucht und pflegt. -/
  | pflege
  /-- Angabe der örtlichen Herkunft. -/
  | herkunft
  /-- Angabe des Preises. -/
  | preis
  /-- Angabe des Preises je Kilo, Liter oder anderer Einheit. -/
  | grundpreis
  /-- Bestimmte Bezeichnungen vorschreiben, zulassen oder verbieten. -/
  | bezeichnung
  deriving DecidableEq, Repr

/-- Alle Vorgaben, für Sätze. -/
def vorgaben : List Vorgabe := [.mengeneinheiten, .verpackung, .name, .menge, .beschaffenheit, .pflege, .herkunft, .preis, .grundpreis, .bezeichnung]

/-- § 32 Abs 1, 2, 5 und 6: Kann eine Verordnung nach § 32 das vorschreiben? `false` heißt: nicht auf Grund des § 32. Andere Gesetze, etwa das Preisauszeichnungsgesetz, können es erlauben.
    * @key 10002665/p32/abs1-2
    * @key 10002665/p32/abs5-6 -/
def verordnungMoeglich : Gegenstand → Vorgabe → Bool
  | .ware, v => decide (v ∉ [.preis, .grundpreis])
  | .lebensmittel, v => decide (v ∈ [.mengeneinheiten, .grundpreis])
  | .dienstleistung gewO, v => decide (v ∈ [.mengeneinheiten, .name, .menge, .beschaffenheit, .bezeichnung]) || (decide (v ∈ [.preis, .grundpreis]) && !gewO)

/-- Auf einem Pullover kann die Verordnung Pflegehinweise und Herkunft verlangen, aber nicht den Preis. Bei Lebensmitteln geht nur zweierlei. Bei Leistungen außerhalb der Gewerbeordnung geht auch der Preis. -/
theorem uwg_was_kennzeichnen :
    vorgaben.filter (verordnungMoeglich .ware) = [.mengeneinheiten, .verpackung, .name, .menge, .beschaffenheit, .pflege, .herkunft, .bezeichnung] ∧ vorgaben.filter (verordnungMoeglich .lebensmittel) = [.mengeneinheiten, .grundpreis] ∧
    vorgaben.filter (verordnungMoeglich (.dienstleistung true)) = [.mengeneinheiten, .name, .menge, .beschaffenheit, .bezeichnung] ∧ vorgaben.filter (verordnungMoeglich (.dienstleistung false)) = [.mengeneinheiten, .name, .menge, .beschaffenheit, .preis, .grundpreis, .bezeichnung] := by
  decide

/-! ## Folgen für die Ware (§ 33 Abs 2 bis 6) -/

/-- Was mit der Ware geschieht. -/
inductive Warenfolge where
  /-- Die fehlende Kennzeichnung anbringen oder die falsche entfernen, auf Kosten des Bestraften. -/
  | richtigstellen
  /-- Die Ware verfällt. -/
  | verfall
  /-- Nichts nach § 33. -/
  | keine
  /-- Hängt davon ab, ob man die Ware richtigstellen kann. -/
  | offen
  deriving DecidableEq, Repr

/-- Wen die Behörde wegen der falschen Kennzeichnung belangt. -/
inductive Lage where
  /-- Jemand ist bestraft. `verfuegbar`: Er kann über die Ware verfügen. -/
  | bestraft (verfuegbar : Bool)
  /-- Niemand kann verfolgt oder verurteilt werden. `fuerHandel`: Die Ware ist für den geschäftlichen Verkehr bestimmt. -/
  | nichtVerfolgbar (fuerHandel : Bool)
  /-- Das Verfahren läuft noch, oder niemand hat verstoßen. -/
  | keineStrafe
  deriving DecidableEq, Repr

/-- § 33 Abs 2, 3 und 5: Was geschieht mit falsch gekennzeichneter Ware, und muss die Behörde das anordnen (`true`) oder darf sie es nur (`false`)? Nach einer Strafe „ist“ darauf zu erkennen (Abs 2), ohne sie „können“ die Verfügungen getroffen werden (Abs 5). `behebbar`: Man kann die Ware richtigstellen, notfalls an der Verpackung.
    * @key 10002665/p33/abs2-3
    * @key 10002665/p33/abs5/satz1 -/
def Lage.warenfolge (l : Lage) (behebbar : Wertung) : Warenfolge × Bool :=
  let folge : Warenfolge := match behebbar with | .ja => .richtigstellen | .nein => .verfall | .offen => .offen
  match l with
  | .bestraft true => (folge, true)
  | .nichtVerfolgbar true => (folge, false)
  | _ => (.keine, false)

/-- Fehlt das Etikett, muss es nach der Strafe angebracht werden. Geht das nicht, verfällt die Ware. Ist der Verantwortliche nicht greifbar, darf die Behörde beides trotzdem anordnen, aber nur bei Handelsware. Ware, die der Bestrafte schon verkauft hat, bleibt beim Käufer. -/
theorem uwg_kennzeichnung_verfall :
    (Lage.bestraft true).warenfolge .ja = (.richtigstellen, true) ∧ (Lage.bestraft true).warenfolge .nein = (.verfall, true) ∧ (Lage.bestraft true).warenfolge .offen = (.offen, true) ∧ (Lage.bestraft false).warenfolge .nein = (.keine, false) ∧ (Lage.nichtVerfolgbar true).warenfolge .nein = (.verfall, false) ∧ (Lage.nichtVerfolgbar true).warenfolge .ja = (.richtigstellen, false) ∧ (Lage.nichtVerfolgbar false).warenfolge .nein = (.keine, false) ∧ Lage.keineStrafe.warenfolge .nein = (.keine, false) := by
  decide

/-- § 33 Abs 4: Kann die Behörde die Ware schon während des Verfahrens beschlagnahmen? `vorschriftswidrig`: Sie entspricht der Verordnung nicht, und damit wurde die Übertretung begangen. `sicherung`: Es dient dazu, Richtigstellen oder Verfall zu sichern.
    * @key 10002665/p33/abs4 -/
def beschlagnahmeMoeglich (vorschriftswidrig sicherung : Wertung) : Ausgang := folgeWenn (und vorschriftswidrig sicherung)

/-- § 33 Abs 5 Satz 2 und Abs 6: Ein Beteiligter beschwert sich. Ist die Beschwerde möglich, und hält sie die Verfügung auf? `beschlagnahme`: Sie richtet sich gegen die Beschlagnahme. Sonst sagt § 33 dazu nichts, und es bleibt beim allgemeinen Verfahrensrecht.
    * @key 10002665/p33/abs5/satz2
    * @key 10002665/p33/abs6 -/
def beschwerde (beteiligt beschlagnahme : Bool) : Ausgang × Ausgang :=
  (if beteiligt then .besteht else .nichtGeregelt, if beschlagnahme then .ausgeschlossen else .nichtGeregelt)

/-- Die Behörde nimmt die Pullover ohne Etikett mit. Der Händler kann sich beschweren, bekommt sie aber nicht sofort zurück. -/
theorem uwg_beschlagnahme :
    beschlagnahmeMoeglich .ja .ja = .besteht ∧ beschlagnahmeMoeglich .nein .ja = .nichtGeregelt ∧ beschlagnahmeMoeglich .ja .nein = .nichtGeregelt ∧ beschwerde true true = (.besteht, .ausgeschlossen) ∧ beschwerde true false = (.besteht, .nichtGeregelt) ∧ beschwerde false true = (.nichtGeregelt, .ausgeschlossen) := by
  decide

/-- § 42 Abs 3: Gelten für ein Verfahren nach § 33, das an diesem Tag anhängig wurde, die Regeln über die Marktüberwachung (Abs 1 und 1a in der Fassung vom 28. April 2023)? Sonst führt es die Bezirksverwaltungsbehörde weiter.
    * @key 10002665/p42/abs3 -/
def neueMarktueberwachung (anhaengigSeit : Datum) : Bool := Datum.le ⟨2023, 4, 28⟩ anhaengigSeit

/-- Der erste Tag der neuen Regeln und der Tag davor. -/
theorem uwg_marktueberwachung_uebergang : neueMarktueberwachung ⟨2023, 4, 28⟩ = true ∧ neueMarktueberwachung ⟨2023, 4, 27⟩ = false := by
  decide

/-- § 33 Abs 1: Ist er strafbar? `gegenVerordnung` (Z 1): Er hat gegen eine Verordnung nach § 32 verstoßen. `gegenMarktpflicht` (Z 2): Er hat Pflichten oder Anordnungen der EU-Marktüberwachung nach der Verordnung (EU) 2019/1020 missachtet. `gerichtlich` und `b` wie bei `VertriebUndAuszeichnungen.verwaltungsstrafbar`; dort steht auch die Höchststrafe.
    * @key 10002665/p33/abs1 -/
def kennzeichnungStrafbar (gegenVerordnung gegenMarktpflicht gerichtlich : Wertung) (b : Beteiligter) : Wertung := verwaltungsstrafbar (oder gegenVerordnung gegenMarktpflicht) gerichtlich b

/-- Wer Pullover ohne das vorgeschriebene Etikett verkauft, ist strafbar, ebenso, wer eine Anordnung der Marktüberwachung missachtet. Wer die Verordnung einhält, nicht. -/
theorem uwg_kennzeichnung_strafe :
    kennzeichnungStrafbar .ja .nein .nein .taeter = .ja ∧ kennzeichnungStrafbar .nein .ja .nein .taeter = .ja ∧ kennzeichnungStrafbar .nein .nein .nein .taeter = .nein ∧ kennzeichnungStrafbar .ja .nein .ja .taeter = .nein ∧ kennzeichnungStrafbar .ja .nein .nein .unbeteiligt = .nein := by
  decide

/-! ## Geoblocking (§ 33d) -/

/-- § 33a Abs 5 VStG: Ist die Beratung ausgeschlossen? `vorsatzNoetig` (Z 1): Strafbar ist nur Vorsatz. `schonBeraten` (Z 2): in den letzten drei Jahren deswegen beraten, oder es gibt eine einschlägige, noch nicht getilgte Strafe. `sicherung` (Z 3): Die Tat gibt Anlass zu vorgesehenen einstweiligen Zwangs- und Sicherungsmaßnahmen. `entzug` (Z 4): Das Gesetz sieht dafür den Entzug von Berechtigungen vor.
    * @key 10005770/p33a/abs5 -/
def beratungAusgeschlossen (vorsatzNoetig schonBeraten sicherung entzug : Wertung) : Wertung := oder vorsatzNoetig (oder schonBeraten (oder sicherung entzug))

/-- Ein Betrieb, der gegen das Verbot von Geoblocking verstoßen hat. -/
structure Geoblocking where
  /-- Er verstößt gegen Art 3 bis 5 der Verordnung (EU) 2018/302. -/
  verstoss : Wertung
  /-- Er ist ein kleiner oder mittlerer Betrieb nach der Empfehlung 2003/361/EG. -/
  kleinOderMittel : Bool
  /-- Das geschützte Rechtsgut wiegt wenig, und es ist wenig beeinträchtigt. -/
  geringfuegig : Wertung
  /-- Das Verschulden ist leicht (§ 371c GewO) oder gering (§ 33a VStG). -/
  leichtesVerschulden : Wertung
  /-- Ein Fall des § 371c Abs 3 oder 5 GewO, etwa eine Beratung in den letzten drei Jahren. -/
  ausnahme371c : Wertung
  /-- Ein Fall des § 33a Abs 5 VStG (`beratungAusgeschlossen`); zählt nur bei großen Betrieben. -/
  ausnahme33a : Wertung
  deriving DecidableEq, Repr

/-- § 33d Abs 2 mit § 371c Abs 1 GewO, für große Betriebe § 33a Abs 1 VStG: Muss die Behörde zuerst beraten und eine Frist setzen?
    * @key 10002665/p33d/abs2
    * @key 10005770/p33a/abs1
    * @key 10007517/p371c/abs1/satz1 -/
def Geoblocking.zuerstBeraten (g : Geoblocking) : Wertung :=
  let leicht := und g.verstoss (und g.geringfuegig g.leichtesVerschulden)
  if g.kleinOderMittel then (if g.ausnahme371c = .nein then leicht else und leicht .offen) else und leicht (nicht g.ausnahme33a)

/-- § 33d Abs 1 mit § 371c Abs 2 GewO oder § 33a Abs 2 VStG: Darf er bestraft werden? `rechtzeitigBehoben`: Er hat innerhalb der gesetzten Frist alles in Ordnung gebracht; das zählt nur, wenn zuerst zu beraten war.
    * @key 10002665/p33d/abs1
    * @key 10007517/p371c/abs2
    * @key 10005770/p33a/abs2 -/
def Geoblocking.strafbar (g : Geoblocking) (rechtzeitigBehoben : Bool) : Wertung :=
  if rechtzeitigBehoben then und g.verstoss (nicht g.zuerstBeraten) else und g.verstoss (nicht (und g.zuerstBeraten .offen))

/-- Ein kleiner Webshop, der deutsche Kunden ohne Grund umleitet, mit leichter Schuld. -/
def kleinerWebshop : Geoblocking := ⟨.ja, true, .ja, .ja, .nein, .nein⟩

/-- Stellt der kleine Webshop es nach der Beratung rechtzeitig ab, ist er nicht strafbar. Für einen Konzern gilt bei leichten Fällen dasselbe, außer er wurde deswegen schon beraten oder bestraft. Beim kleinen Webshop ist es dann offen. Behebt er nichts, hängt es davon ab, ob er schon beraten wurde und die Frist vorbei ist. -/
theorem uwg_geoblocking :
    let konzern := { kleinerWebshop with kleinOderMittel := false }
    kleinerWebshop.zuerstBeraten = .ja ∧ kleinerWebshop.strafbar true = .nein ∧ konzern.zuerstBeraten = .ja ∧ konzern.strafbar true = .nein ∧ konzern.strafbar false = .offen ∧ kleinerWebshop.strafbar false = .offen ∧
    { kleinerWebshop with ausnahme371c := .ja }.zuerstBeraten = .offen ∧ { konzern with ausnahme33a := beratungAusgeschlossen .nein .ja .nein .nein }.strafbar true = .ja ∧ { konzern with ausnahme33a := beratungAusgeschlossen .nein .nein .nein .nein }.strafbar true = .nein ∧ beratungAusgeschlossen .ja .nein .nein .nein = .ja ∧ beratungAusgeschlossen .nein .nein .ja .nein = .ja ∧ beratungAusgeschlossen .nein .nein .nein .ja = .ja ∧ { konzern with leichtesVerschulden := .nein }.strafbar true = .ja ∧ { konzern with leichtesVerschulden := .nein }.strafbar false = .ja ∧ { konzern with ausnahme371c := .ja }.zuerstBeraten = .ja ∧ { kleinerWebshop with ausnahme33a := .ja }.zuerstBeraten = .ja ∧ { kleinerWebshop with leichtesVerschulden := .nein }.strafbar true = .ja ∧ { kleinerWebshop with geringfuegig := .nein }.strafbar true = .ja ∧ { kleinerWebshop with verstoss := .nein }.zuerstBeraten = .nein ∧ { konzern with verstoss := .nein }.strafbar false = .nein ∧ { konzern with verstoss := .nein }.strafbar true = .nein := by
  decide

/-! ## Zoll (§§ 35 bis 37) -/

/-- Warum das Zollamt die Ware zurückhalten will. -/
inductive Zollgrund where
  /-- § 35: Die Ware entspricht einer Verordnung nach § 32 nicht. -/
  | verordnung
  /-- § 36: Auf der Ware oder Verpackung steht Falsches über Herkunft oder Beschaffenheit. -/
  | falscheAngabe
  /-- Etwas anderes, etwa Zweifel am Wert. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 35, § 36 Abs 1: Kann das Zollamt die Ware bei Einfuhr oder Ausfuhr zurückhalten? `naehereRegeln`: Es gibt die Verordnung, die das im Einzelnen regelt. `liegtVor`: Der Grund liegt vor.
    * @key 10002665/p35
    * @key 10002665/p36/abs1 -/
def zurueckhalten (g : Zollgrund) (naehereRegeln : Bool) (liegtVor : Wertung) : Ausgang :=
  if g = .anderer || !naehereRegeln then .nichtGeregelt else folgeWenn liegtVor

/-- „Made in Austria“ auf Ware aus einem anderen Land: Das Zollamt könnte sie nach § 36 zurückhalten, aber nur, wenn es die Verordnung dazu gibt. -/
theorem uwg_zoll_zurueckhalten :
    zurueckhalten .falscheAngabe true .ja = .besteht ∧ zurueckhalten .falscheAngabe false .ja = .nichtGeregelt ∧ zurueckhalten .verordnung true .ja = .besteht ∧ zurueckhalten .verordnung true .nein = .nichtGeregelt ∧ zurueckhalten .anderer true .ja = .nichtGeregelt := by
  decide

/-- Was nach dem Zurückhalten geschieht (§ 37). -/
inductive Zollfolge where
  /-- Die Frist läuft noch. -/
  | abwarten
  /-- Das Zollamt gibt die Ware frei. -/
  | freigeben
  /-- Es verständigt die Bezirksverwaltungsbehörde. -/
  | anzeigen
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 2: Was muss das Zollamt an diesem Tag tun? `fristBis`: letzter Tag der angemessenen Frist, um den Mangel zu beheben. `behobenAm`: der Tag, an dem das geschehen ist.
    * @key 10002665/p37/abs1-2 -/
def zollfolge (fristBis : Datum) (behobenAm : Option Datum) (tag : Datum) : Zollfolge :=
  if behobenAm.any (fun b => Datum.le b tag && Datum.le b fristBis) then .freigeben
  else if Datum.le tag fristBis then .abwarten
  else .anzeigen

/-- Die Frist läuft bis 11. Dezember 2026. Wer die Etiketten spätestens an diesem Tag austauscht, bekommt die Ware. Am 12. Dezember geht die Anzeige hinaus. -/
theorem uwg_zoll_mangel_behoben :
    let frist : Datum := ⟨2026, 12, 11⟩
    zollfolge frist (some ⟨2026, 12, 11⟩) ⟨2026, 12, 11⟩ = .freigeben ∧ zollfolge frist (some ⟨2026, 12, 12⟩) ⟨2026, 12, 12⟩ = .anzeigen ∧ zollfolge frist none ⟨2026, 12, 11⟩ = .abwarten ∧ zollfolge frist none ⟨2026, 12, 12⟩ = .anzeigen ∧ zollfolge frist (some ⟨2026, 12, 9⟩) ⟨2026, 12, 8⟩ = .abwarten ∧ zollfolge frist (some ⟨2026, 12, 9⟩) ⟨2026, 12, 14⟩ = .freigeben := by
  decide

end AustrianLawLean.UWG.KennzeichnungUndZoll
