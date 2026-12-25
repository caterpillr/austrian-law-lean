import AustrianLawLean.KartG.Geldbusse
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Entscheidungen des Kartellgerichts durchsetzen (§§ 34, 35 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 34 (`NOR40236040`). § 35 steht im Modul `KartG.Geldbusse`, hier werden seine übrigen Teile gerechnet.

* **Exekution:** Rechtskräftige Beschlüsse, einstweilige Verfügungen und Vergleiche kann man vollstrecken lassen. Bei Missbrauch kann das auch der unmittelbar betroffene Unternehmer, der selbst nicht Antragsteller war.
* **Zwangsgeld:** Wer einen Auftrag nicht befolgt, zahlt für jeden Tag des Verzugs bis zu 5 % seines Tagesumsatzes.
* **Zwei Schritte:** Zuerst setzt das Gericht den Betrag je Tag fest, am Ende die endgültige Höhe. Hat das Unternehmen inzwischen gefolgt, kann das Gericht weniger festsetzen.

Den Höchstbetrag je Tag und die Fünfjahresfrist rechnet `KartG.Geldbusse`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 34 und 35 (Justiz, VwGH, VfGH). 16 Ok 3/07 ist im Volltext gelesen, 16 Ok 4/20 in dem Teil zu § 34.

* **OGH RS0133539** (16 Ok 4/20): Weil auch andere betroffene Unternehmer Exekution führen können, muss der Auftrag nicht auf den Antragsteller eingeschränkt werden.
* **OGH RS0122096** (16 Ok 3/07): Auf Antrag einer Amtspartei hat das Kartellgericht »bei Vorliegen der Voraussetzungen zwingend ein Zwangsgeld zu verhängen«.
* **OGH RS0122094:** Das Verfahren ist »zweistufig ausgestaltet«.
* **OGH RS0122097:** Das Zwangsgeld ist keine Strafe, sondern ein »(Beuge-)Mittel zur Vollstreckung«. »Entsprechend dem auch präventiven Charakter des Zwangsgeldes soll damit gegenwärtiges oder künftiges Verhalten sanktioniert werden.«
* **OGH 16 Ok 3/07, Punkt 3.3 und 3.6:** Die endgültige Höhe kann »nach herrschender Auffassung« »auch mit „Null" festgesetzt werden«. Der Betrag je Tag ist nicht selbständig anfechtbar, die endgültige Höhe schon.

**Materialien** (Auslegungshilfe): ErläutRV 951 BlgNR XXVII. GP zu §§ 34 und 35.

## Befunde

* **Eine einstweilige Verfügung ist sofort vollstreckbar,** ein Beschluss erst mit Rechtskraft (`kartg_exekutionstitel`).
* **Kein Zwangsgeld gegen die Bank, die ihre Anteile nicht verkauft** (`kartg_zwangsgeld_wofuer`): Der Auftrag nach § 19 Abs 3 steht nicht in der Liste des § 35. Möglich sind die Exekution und eine Geldbuße bis 1 % des Umsatzes (`kartg_auftrag_an_bank`).
* **Wer schon alles erfüllt hat, bekommt kein neues Zwangsgeld** (`kartg_zwangsgeld_erfuellt`): Es soll zwingen, nicht strafen. Eine Geldbuße bleibt möglich.
* **Spät folgen lohnt sich noch** (`kartg_zwangsgeld_endgueltig`): Nur dann kann der Betrag sinken, sogar auf null.

## Auslegung

* **§ 35 Abs 1:** Zu den neuen Fällen der Hausdurchsuchung gibt es keine Übergangsregel. Das Modell stellt auf den Tag der Entscheidung ab.
* **§ 35 Abs 1, schon erfüllt:** Zwangsgelder setzt das Gericht fest, „um ihn beziehungsweise sie zu zwingen“. Ist die Pflicht ganz erfüllt und nichts mehr zu erzwingen, antwortet das Modell `nichtGeregelt`. Das folgt aus dem Zweck und aus RS0122097; entschieden ist der Fall nicht. War das Zwangsgeld schon vorher festgesetzt, bestimmt das Gericht nur noch die endgültige Höhe (§ 35 Abs 2).
* **§ 34 Abs 1:** Ein noch nicht rechtskräftiger Beschluss ist in der Liste nicht genannt, das Modell antwortet `nichtGeregelt`.

## Zeitlicher Bereich

* § 35 Abs 1 lit c: bis 28. Februar 2013 Auskünfte nach § 11a WettbG, danach leer, seit 1. Mai 2017 der Zugang zu elektronischen Beweismitteln. Lit d gilt seit 10. September 2021 (§ 86 Abs 3, 5 und 11).

## Nicht modelliert

* @nicht-modelliert p34/abs3: Welches Bezirksgericht für die Exekution zuständig ist, richtet sich nach JN und EO; der Antragsteller hat die Wahl.
* Was ein Unternehmer nach § 11a WettbG aussagen muss, rechnet `WettbG.Ermittlung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 35 KartG, OGH RS0133539, RS0122096, RS0122094, RS0122097, 16 Ok 3/07 (Exekutionstitel, Exekution durch Betroffene, Zwangsgeld, endgültige Höhe) | `kartg_exekutionstitel`, `kartg_exekution_wer`, `kartg_zwangsgeld_wofuer`, `kartg_zwangsgeld_erfuellt`, `kartg_zwangsgeld_frueher`, `kartg_auftrag_an_bank`, `kartg_zwangsgeld_endgueltig`, `kartg_zwangsgeld_nie_mehr`

namespace AustrianLawLean.KartG.Vollstreckung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.KartG.Geldbusse (zwangsgeldHoechstCent hoechstbetragCent)

/-! ## Exekution (§ 34) -/

/-- Worauf sich die Exekution stützen soll. -/
inductive Titel where
  /-- Einstweilige Verfügung des Kartellgerichts. -/
  | einstweiligeVerfuegung
  /-- Beschluss des Kartellgerichts oder des Kartellobergerichts. -/
  | beschluss (rechtskraeftig : Bool)
  /-- Vergleich vor einem dieser Gerichte. -/
  | vergleich
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Ist das ein Exekutionstitel?
    * @key p34/abs1 -/
def Titel.vollstreckbar : Titel → Ausgang
  | .einstweiligeVerfuegung | .vergleich => .besteht
  | .beschluss rechtskraeftig => folgeWenn (ofBool rechtskraeftig)

/-- Die einstweilige Verfügung kann sofort vollstreckt werden, der Beschluss erst, wenn er rechtskräftig ist. -/
theorem kartg_exekutionstitel :
    Titel.einstweiligeVerfuegung.vollstreckbar = .besteht ∧ Titel.vergleich.vollstreckbar = .besteht ∧ (Titel.beschluss true).vollstreckbar = .besteht ∧ (Titel.beschluss false).vollstreckbar = .nichtGeregelt := by
  decide

/-- § 34 Abs 2: Kann dieser Unternehmer Exekution beantragen? `antragsteller`: Er hat das Verfahren vor dem Kartellgericht beantragt. `missbrauchAbgestellt`: Der Beschluss stellt einen Verstoß gegen § 5 oder § 6 ab. `unmittelbarBetroffen`: Der Missbrauch trifft ihn unmittelbar.
    * @key p34/abs2 -/
def exekutionsantrag (antragsteller missbrauchAbgestellt : Bool) (unmittelbarBetroffen : Wertung) : Ausgang :=
  folgeWenn (oder (ofBool antragsteller) (und (ofBool missbrauchAbgestellt) unmittelbarBetroffen))

/-- Ein Händler, dem der Marktbeherrscher die Lieferung verweigert, kann den Beschluss vollstrecken lassen, auch wenn ein anderer das Verfahren geführt hat. Bei einem Kartell gilt das nicht. -/
theorem kartg_exekution_wer :
    exekutionsantrag false true .ja = .besteht ∧ exekutionsantrag false true .nein = .nichtGeregelt ∧ exekutionsantrag false false .ja = .nichtGeregelt ∧ exekutionsantrag true false .nein = .besteht ∧ exekutionsantrag false true .offen = .offen := by
  decide

/-! ## Zwangsgeld (§ 35) -/

/-- Was mit dem Zwangsgeld durchgesetzt werden soll. -/
inductive Pflicht where
  /-- Lit a: Abstellungsentscheidung (§ 26). -/
  | abstellung
  /-- Lit a: Auftrag nach § 16. -/
  | nachtraeglicheMassnahme
  /-- Lit a: einstweilige Verfügung (§ 48). -/
  | einstweiligeVerfuegung
  /-- Lit b: verbindliche Zusage (§ 27). -/
  | zusage
  /-- Lit c: Zugang zu elektronischen Beweismitteln bei einer Hausdurchsuchung. -/
  | elektronischeBeweise
  /-- Lit d: Amtshandlungen bei einer Hausdurchsuchung dulden. -/
  | hausdurchsuchungDulden
  /-- Lit c in der Fassung bis 28. Februar 2013: Auskünfte nach § 11a Abs 3 WettbG. -/
  | auskunft
  /-- Auftrag an den Erwerber von Anteilen nach § 19 Abs 3. -/
  | auftragAnErwerber
  deriving DecidableEq, Repr

/-- § 35 Abs 1: Muss das Kartellgericht ein Zwangsgeld festsetzen? `antragAmtspartei`: Nur Amtsparteien können es beantragen (§ 36 Abs 2). `erledigt`: Die Pflicht ist am Tag der Entscheidung ganz erfüllt, es gibt nichts mehr zu erzwingen. Wer eine dauernde Pflicht nur gerade einhält, hat sie nicht erledigt. `none`: Das Gesetz galt am Tag der Entscheidung noch nicht.
    * @key p35/abs1/satz1, p35/abs1/lita, p35/abs1/litb, p35/abs1/litc, p35/abs1/litd -/
def Pflicht.zwangsgeld (p : Pflicht) (entscheidung : KalenderTag) (antragAmtspartei : Bool) (erledigt : Wertung) : Option Ausgang :=
  if entscheidung.val.lt (kt 2006 1 1).val then none else
  let inListe : Bool := match p with
    | .abstellung | .nachtraeglicheMassnahme | .einstweiligeVerfuegung | .zusage => true
    | .elektronischeBeweise => (kt 2017 5 1).val.le entscheidung.val
    | .hausdurchsuchungDulden => (kt 2021 9 10).val.le entscheidung.val
    | .auskunft => entscheidung.val.lt (kt 2013 3 1).val
    | .auftragAnErwerber => false
  some (folgeWenn (und (ofBool (inListe && antragAmtspartei)) (nicht erledigt)))

/-- Befolgt ein Unternehmen eine Abstellung, eine Auflage nach § 16, eine einstweilige Verfügung oder seine Zusage nicht, setzt das Gericht auf Antrag einer Amtspartei ein Zwangsgeld fest. Dasselbe gilt, wenn es eine Hausdurchsuchung behindert. Für den Auftrag an eine Bank nach § 19 gilt es nicht. -/
theorem kartg_zwangsgeld_wofuer :
    ([.abstellung, .nachtraeglicheMassnahme, .einstweiligeVerfuegung, .zusage, .elektronischeBeweise, .hausdurchsuchungDulden, .auskunft, .auftragAnErwerber] : List Pflicht).map (·.zwangsgeld (kt 2026 12 25) true .nein) =
      [some .besteht, some .besteht, some .besteht, some .besteht, some .besteht, some .besteht, some .nichtGeregelt, some .nichtGeregelt] ∧
    Pflicht.abstellung.zwangsgeld (kt 2026 12 25) false .nein = some .nichtGeregelt ∧ Pflicht.abstellung.zwangsgeld (kt 2006 1 1) true .nein = some .besteht ∧ Pflicht.abstellung.zwangsgeld (kt 2005 12 31) true .nein = none := by
  decide

/-- Hat das Unternehmen den Vertrag schon geändert, bevor das Gericht entscheidet, gibt es nichts mehr zu erzwingen und das Gericht setzt kein Zwangsgeld mehr fest. Ist strittig, ob der Auftrag erfüllt ist, bleibt es offen. -/
theorem kartg_zwangsgeld_erfuellt :
    Pflicht.abstellung.zwangsgeld (kt 2026 12 25) true .ja = some .nichtGeregelt ∧ Pflicht.abstellung.zwangsgeld (kt 2026 12 25) true .nein = some .besteht ∧ Pflicht.abstellung.zwangsgeld (kt 2026 12 25) true .offen = some .offen ∧ Pflicht.auftragAnErwerber.zwangsgeld (kt 2026 12 25) true .offen = some .nichtGeregelt := by
  decide

/-- Zwangsgelder bei Hausdurchsuchungen kamen in zwei Schritten: am 1. Mai 2017 für elektronische Beweise, am 10. September 2021 für alle Amtshandlungen. Für Auskünfte gab es sie bis 28. Februar 2013. -/
theorem kartg_zwangsgeld_frueher :
    Pflicht.elektronischeBeweise.zwangsgeld (kt 2017 4 30) true .nein = some .nichtGeregelt ∧ Pflicht.elektronischeBeweise.zwangsgeld (kt 2017 5 1) true .nein = some .besteht ∧
    Pflicht.hausdurchsuchungDulden.zwangsgeld (kt 2021 9 9) true .nein = some .nichtGeregelt ∧ Pflicht.hausdurchsuchungDulden.zwangsgeld (kt 2021 9 10) true .nein = some .besteht ∧
    Pflicht.auskunft.zwangsgeld (kt 2013 2 28) true .nein = some .besteht ∧ Pflicht.auskunft.zwangsgeld (kt 2013 3 1) true .nein = some .nichtGeregelt := by
  decide

/-- Eine Bank mit 1 Milliarde Euro Umsatz verkauft ihre Anteile trotz Auftrags nicht. Ein Zwangsgeld sieht § 35 nicht vor. Möglich ist eine Geldbuße bis 10 Millionen Euro, das ist 1 %. -/
theorem kartg_auftrag_an_bank :
    Pflicht.auftragAnErwerber.zwangsgeld (kt 2026 12 25) true .nein = some .nichtGeregelt ∧ (Titel.beschluss true).vollstreckbar = .besteht ∧ hoechstbetragCent .entscheidungNichtBefolgt 100000000000 = 1000000000 := by
  decide

/-- § 35 Abs 2 Satz 1: Kann das Kartellgericht am Ende diesen Betrag festsetzen? `ursprungCent`: der Betrag, der sich aus der ersten Entscheidung ergibt. `nachgekommen`: Das Unternehmen hat die Pflicht inzwischen erfüllt. Die Fünfjahresfrist prüft `Geldbusse.endgueltigFestsetzbar`.
    * @key p35/abs2/satz1 -/
def endgueltigMoeglich (ursprungCent : Nat) (nachgekommen : Bool) (betragCent : Nat) : Ausgang :=
  if ursprungCent < betragCent then .ausgeschlossen
  else if betragCent = ursprungCent then .besteht
  else if nachgekommen then .besteht else .nichtGeregelt

/-- Ein Unternehmen mit 73 Millionen Euro Jahresumsatz war 30 Tage in Verzug. Das macht höchstens 300 000 Euro. Hat es danach gefolgt, kann das Gericht weniger festsetzen, sogar null. Solange es nicht folgt, sieht das Gesetz keinen Nachlass vor. Mehr geht nie. -/
theorem kartg_zwangsgeld_endgueltig :
    zwangsgeldHoechstCent 7300000000 365 30 = 30000000 ∧ endgueltigMoeglich 30000000 true 0 = .besteht ∧ endgueltigMoeglich 30000000 true 10000000 = .besteht ∧ endgueltigMoeglich 30000000 false 10000000 = .nichtGeregelt ∧ endgueltigMoeglich 30000000 false 30000000 = .besteht ∧ endgueltigMoeglich 30000000 true 30000001 = .ausgeschlossen := by
  decide

/-- Was am Ende festgesetzt werden kann, liegt nie über dem Betrag aus der ersten Entscheidung. -/
theorem kartg_zwangsgeld_nie_mehr (u b : Nat) (n : Bool) (h : endgueltigMoeglich u n b = .besteht) : b ≤ u := by
  unfold endgueltigMoeglich at h
  split at h
  · cases h
  · omega

end AustrianLawLean.KartG.Vollstreckung
