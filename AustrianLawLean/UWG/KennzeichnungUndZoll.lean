import AustrianLawLean.UWG.VertriebUndAuszeichnungen

/-!
# Kennzeichnung von Waren, Geoblocking, Zoll (§§ 32, 33, 33d, 35 bis 37 UWG)

Fassung: RIS, UWG (Gesetzesnummer `10002665`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 32 (`NOR40009466`), § 33 (`NOR40248263`), § 33d (`NOR40212417`), § 35 (`NOR40218110`), § 36 (`NOR40218111`), § 37 (`NOR40218112`), § 41 (`NOR12033614`), § 42 (`NOR40248264`), § 43 (`NOR12041223`), § 44 (`NOR40279750`), § 45 (`NOR40279751`), § 46 (`NOR40245465`), Art. 4 (`NOR12161818`). Dazu § 371c GewO 1994 (Gesetzesnummer `10007517`, `NOR40194342`).

* **Was auf der Packung stehen muss,** kann die Ministerin mit Verordnung festlegen: Hersteller, Menge, Beschaffenheit, Pflege, Herkunft. Bei Dienstleistungen auch den Preis.
* **Wer sich nicht daran hält,** zahlt bis zu 2.900 Euro und muss die Ware richtig kennzeichnen. Geht das nicht, verfällt sie.
* **Geoblocking,** also Kunden aus anderen EU-Staaten ohne Grund auszusperren, kostet ebenso bis zu 2.900 Euro. Kleine und mittlere Betriebe werden bei leichten Fällen zuerst beraten.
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
* **Ohne Verordnung kein Zurückhalten** (`uwg_zoll_zurueckhalten`): § 36 verlangt nähere Regeln in einer Verordnung. Laut Anmerkung im RIS gibt es keine.
* **Wer nach der Beratung alles richtigstellt, wird wegen Geoblocking nicht bestraft** (`uwg_geoblocking`), aber nur als kleiner oder mittlerer Betrieb.

## Auslegung

* **§ 35 und § 36 „nach Maßgabe näherer, mit Verordnung zu erlassender Bestimmungen“:** Das Modell verlangt, dass es eine solche Verordnung gibt.
* **§ 32 Abs 2 Z 2 lit d:** Leistungen, für die die Gewerbeordnung gilt, sind beim Preis ausgenommen.
* **§ 33d Abs 2 mit § 371c GewO:** Beraten statt strafen gilt, wenn die Sache wenig wiegt und die Schuld leicht ist. Die Ausnahmen in § 371c Abs 3 bis 5 nennt § 33d nicht. Liegt eine davon vor, antwortet das Modell `offen`. Unabhängig davon gibt es die allgemeine Beratung nach § 33a VStG, auch für große Betriebe.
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
* @nicht-modelliert 10007517/p371c/abs3-5: Wann eine Übertretung als geringfügig gilt und wann Beraten ausgeschlossen ist; das ist die Eingabe `ausnahme371c`.
* Welche Angaben eine bestimmte Verordnung verlangt, etwa für Textilien oder Schuhe.
* Was die Verordnung (EU) 2018/302 über Geoblocking im Einzelnen verbietet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32, 33, 33d, 35, 36, 37, 42 Abs 3 UWG, § 371c GewO, OGH RS0104603, RS0104605, RS0066689 (Kennzeichnung durch Verordnung, Nachholen oder Verfall, Beschlagnahme, Geoblocking mit Beratung, Zurückhalten durch das Zollamt) | `uwg_was_kennzeichnen`, `uwg_kennzeichnung_verfall`, `uwg_beschlagnahme`, `uwg_marktueberwachung_uebergang`, `uwg_geoblocking`, `uwg_zoll_zurueckhalten`, `uwg_zoll_mangel_behoben`

namespace AustrianLawLean.UWG.KennzeichnungUndZoll

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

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
  /-- Bestimmte Mengeneinheiten. -/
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

/-- § 33 Abs 2, 3 und 5: Was muss oder kann mit falsch gekennzeichneter Ware geschehen? `bestraft`: Jemand ist wegen der Kennzeichnung bestraft. `verfuegbar`: Er kann über die Ware verfügen. `nichtVerfolgbar`: Niemand kann verfolgt oder verurteilt werden. `fuerHandel`: Die Ware ist für den geschäftlichen Verkehr bestimmt. `behebbar`: Man kann sie richtigstellen, notfalls an der Verpackung.
    * @key 10002665/p33/abs2-3
    * @key 10002665/p33/abs5/satz1 -/
def warenfolge (bestraft verfuegbar nichtVerfolgbar fuerHandel : Bool) (behebbar : Wertung) : Warenfolge :=
  if (bestraft && verfuegbar) || (!bestraft && nichtVerfolgbar && fuerHandel) then
    match behebbar with | .ja => .richtigstellen | .nein => .verfall | .offen => .offen
  else .keine

/-- Fehlt das Etikett, wird es angebracht. Geht das nicht, verfällt die Ware. Ist der Verantwortliche nicht greifbar, geht beides trotzdem, aber nur bei Handelsware. Ware, die der Bestrafte schon verkauft hat, bleibt beim Käufer. -/
theorem uwg_kennzeichnung_verfall :
    warenfolge true true false true .ja = .richtigstellen ∧ warenfolge true true false true .nein = .verfall ∧ warenfolge true false false true .nein = .keine ∧ warenfolge false false true true .nein = .verfall ∧ warenfolge false false true false .nein = .keine ∧ warenfolge false true false true .nein = .keine ∧ warenfolge true true false false .offen = .offen ∧ warenfolge true false true true .nein = .keine := by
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
    * @key 10002665/p42/abs3
    * @key 10002665/p33/abs1 -/
def neueMarktueberwachung (anhaengigSeit : Datum) : Bool := Datum.le ⟨2023, 4, 28⟩ anhaengigSeit

/-- Der erste Tag der neuen Regeln und der Tag davor. -/
theorem uwg_marktueberwachung_uebergang : neueMarktueberwachung ⟨2023, 4, 28⟩ = true ∧ neueMarktueberwachung ⟨2023, 4, 27⟩ = false := by
  decide

/-! ## Geoblocking (§ 33d) -/

/-- Ein Betrieb, der gegen das Verbot von Geoblocking verstoßen hat. -/
structure Geoblocking where
  /-- Er verstößt gegen Art 3 bis 5 der Verordnung (EU) 2018/302. -/
  verstoss : Wertung
  /-- Er ist ein kleiner oder mittlerer Betrieb nach der Empfehlung 2003/361/EG. -/
  kleinOderMittel : Bool
  /-- Das geschützte Rechtsgut wiegt wenig, und es ist wenig beeinträchtigt. -/
  geringfuegig : Wertung
  /-- Das Verschulden ist leicht. -/
  leichtesVerschulden : Wertung
  /-- Ein Fall des § 371c Abs 3 oder 5 GewO, etwa eine Beratung in den letzten drei Jahren. -/
  ausnahme371c : Wertung
  deriving DecidableEq, Repr

/-- § 33d Abs 2 mit § 371c Abs 1 GewO: Muss die Behörde zuerst beraten und eine Frist setzen?
    * @key 10002665/p33d/abs2
    * @key 10007517/p371c/abs1/satz1 -/
def Geoblocking.zuerstBeraten (g : Geoblocking) : Wertung :=
  let nach1 := und g.verstoss (und (ofBool g.kleinOderMittel) (und g.geringfuegig g.leichtesVerschulden))
  if g.ausnahme371c = .nein then nach1 else und nach1 .offen

/-- § 33d Abs 1 und § 371c Abs 2 GewO: Darf er bestraft werden? `rechtzeitigBehoben`: Er hat innerhalb der gesetzten Frist alles in Ordnung gebracht; das zählt nur, wenn zuerst zu beraten war.
    * @key 10002665/p33d/abs1
    * @key 10007517/p371c/abs2 -/
def Geoblocking.strafbar (g : Geoblocking) (rechtzeitigBehoben : Bool) : Wertung :=
  if rechtzeitigBehoben then und g.verstoss (nicht g.zuerstBeraten) else und g.verstoss (nicht (und g.zuerstBeraten .offen))

/-- Ein kleiner Webshop, der deutsche Kunden ohne Grund umleitet, mit leichter Schuld. -/
def kleinerWebshop : Geoblocking := ⟨.ja, true, .ja, .ja, .nein⟩

/-- Stellt der kleine Webshop es nach der Beratung rechtzeitig ab, ist er nicht strafbar. Ein Konzern ist es auch dann. Wurde der Webshop schon einmal beraten, ist es offen. Behebt er nichts, hängt es davon ab, ob er schon beraten wurde und die Frist vorbei ist. -/
theorem uwg_geoblocking :
    let konzern := { kleinerWebshop with kleinOderMittel := false }
    kleinerWebshop.zuerstBeraten = .ja ∧ kleinerWebshop.strafbar true = .nein ∧ konzern.zuerstBeraten = .nein ∧ konzern.strafbar true = .ja ∧ konzern.strafbar false = .ja ∧ kleinerWebshop.strafbar false = .offen ∧
    { kleinerWebshop with ausnahme371c := .ja }.zuerstBeraten = .offen ∧ { konzern with ausnahme371c := .ja }.zuerstBeraten = .nein ∧ { kleinerWebshop with leichtesVerschulden := .nein }.strafbar true = .ja ∧ { kleinerWebshop with geringfuegig := .nein }.strafbar true = .ja ∧ { kleinerWebshop with verstoss := .nein }.zuerstBeraten = .nein ∧ { konzern with verstoss := .nein }.strafbar false = .nein ∧ { konzern with verstoss := .nein }.strafbar true = .nein := by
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
