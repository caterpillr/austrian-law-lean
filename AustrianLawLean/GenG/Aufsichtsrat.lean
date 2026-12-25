import AustrianLawLean.GenG.Vorstand
import AustrianLawLean.GenG.Rechnungswesen
import AustrianLawLean.GmbHG.Aufsichtsrat29
import AustrianLawLean.GmbHG.Aufsichtsrat30h

/-!
# Der Aufsichtsrat der Genossenschaft: Pflicht, Wahl, Sitzungen, Prüfungsausschuss, Aufgaben (§§ 24 bis 25 GenG)

Fassung: RIS, Genossenschaftsgesetz (Gesetzesnummer `10001680`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 24 (`NOR40194119`), § 24a (`NOR12019885`), § 24b (`NOR12039222`), § 24c (`NOR40181432`), § 24d (`NOR40098050`),
§ 24e (`NOR40167766`), § 25 (`NOR12019886`), § 94f (`NOR40167767`), § 94h (`NOR40181433`), § 94i (`NOR40194120`).

* **Ab 40 Arbeitnehmern** braucht die Genossenschaft einen Aufsichtsrat mit drei Mitgliedern, oder mit mehr, wenn der Vertrag es sagt. Kleinere können einen vorsehen.
* **Gezählt** wird zum 1. Jänner. Sind es mindestens 40, gilt das drei Jahre, auch wenn die Zahl inzwischen sinkt. Sind es weniger, wird jedes Jahr neu gezählt.
* **Gewählt** werden können Mitglieder und Personen, die einem Organ eines Mitglieds angehören, aber niemand aus dem Vorstand.
* **Fehlt der Pflicht-Aufsichtsrat,** setzt das Gericht drei Monate Frist und bestellt dann selbst.
* **Beschlüsse** brauchen mehr Ja- als Nein-Stimmen, und die Hälfte der Mitglieder muss an der Sitzung teilnehmen.
* **Er überwacht den Vorstand,** kann Berichte verlangen, Vorstandsmitglieder vorläufig von ihren Befugnissen entbinden und muss bei Bedarf die Generalversammlung einberufen.

Zum Vergleich mit früher dient § 24 (`NOR40078738`, `NOR40098048`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 24 bis 25 (Justiz, VwGH, VfGH). 6 Ob 3/05t und 5 Ob 490/97p sind in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0120042** (6 Ob 3/05t): Ein freiwilliger Aufsichtsrat kann auch weniger als drei Mitglieder haben (`zahlGenuegt`). Das Gericht zählt dabei die Sätze, auf die § 24 Abs 3 verweist: den dritten und vierten, nicht den zweiten.
* **OGH RS0059472 und RS0059484:** Die Funktion endet mit der Mitgliedschaft. Nur Menschen können Mitglied des Aufsichtsrats sein.
* **OGH RS0059545, RS0059550 und RS0059553** (6 Ob 27/94): Ein Mitglied des Aufsichtsrats kann vorübergehend im Vorstand einspringen, auch wenn der Aufsichtsrat dadurch beschlussunfähig wird. Dann muss die Bestellung befristet sein. Sein Amt im Aufsichtsrat ruht (`einspringenImVorstand`, `darfAmtAusueben`).
* **OGH RS0059541** (9 ObA 76/94): Wie der Aufsichtsrat arbeitet, regelte damals nur der Vertrag. Seit Oktober 2008 steht es in § 24c.
* **OGH RS0059570** (7 Ob 704/87): Der Aufsichtsrat führt Prozesse nur gegen Vorstandsmitglieder, die noch im Amt sind (`prozessvertretung`).
* **OGH RS0036495** (3 Ob 579/52): Klagt ein Vorstandsmitglied die Genossenschaft, vertritt sie nicht der Aufsichtsrat. Können die übrigen Vorstandsmitglieder sie allein nicht vertreten, braucht sie einen Kurator.

**Materialien** (Auslegungshilfe): ErläutRV 467 BlgNR XXIII. GP zu §§ 24 bis 24e (URÄG 2008).

## Befunde

* **Ein Verweis zeigt seit 2018 auf die falschen Sätze** (`geng_freiwillig_verweis`): Für den freiwilligen Aufsichtsrat gilt nach § 24 Abs 3 „Abs. 1 dritter und vierter Satz entsprechend“. Bis Ende 2017 waren das die Regeln, wer gewählt und wie jemand abberufen wird. Am 1. Jänner 2018 kam davor ein neuer dritter Satz dazu, die Quote für Frauen und Männer.
  Seither meint der Verweis die Quote und die Wahl. Die Abberufung ist jetzt der fünfte Satz und wird nicht mehr erfasst. Die Quote kann beim freiwilligen Aufsichtsrat nie greifen, denn sie verlangt mehr als 1 000 Arbeitnehmer.
* **Wer im Jänner 40 Leute beschäftigt, braucht drei Jahre lang einen Aufsichtsrat** (`geng_feststellung`), auch wenn es im Februar nur noch 30 sind.
* **Der Aufsichtsrat vertritt die Genossenschaft nur gegen amtierende Vorstandsmitglieder** (`geng_prozesse`). Gegen ein früheres Mitglied klagt der heutige Vorstand.

## Spannungen

### Freiwilliger Aufsichtsrat: Abberufung seit 2018
**Art:** Novelle

**Wortlaut:** § 24 Abs 3 GenG verweist für den freiwilligen Aufsichtsrat auf „Abs. 1 dritter und vierter Satz entsprechend“ (`NOR40194119`). Seit 2018 sind das die Quote und die Wahl, nicht mehr die Abberufung.

**Rechtsprechung:** Der OGH hat den Verweis 2005 wörtlich gelesen (6 Ob 3/05t, RS0120042), aber zu einer anderen Frage und zur früheren Fassung.

**Modell:** Dass der Gesetzgeber die jederzeitige Abberufung streichen wollte, ist nicht zu erkennen. `jederzeitAbberufbar` antwortet seit 2018 mit `offen`.

## Auslegung

* **§ 24 Abs 1 Satz 2:** Drei Mitglieder sind ohne andere Zahl im Vertrag genau drei. Arbeitnehmervertreter (§ 110 ArbVG) kommen dazu und zählen hier nicht mit.
* **§ 24 Abs 1 Satz 3:** Die Quote verweist auf § 86 Abs 7 bis 9 AktG und wird mit `GmbHG.Aufsichtsrat29` gerechnet. Sie gilt für Wahlen seit 2018 (§ 94i).
* **§ 24 Abs 1 Satz 4:** Vor Oktober 2008 mussten Mitglieder „aus ihrer Mitte“ gewählt werden. Ob das auch jemanden aus dem Organ eines Mitglieds zuließ, bleibt `offen`.
* **§ 24 Abs 2:** Sinkt oder steigt die Zahl unter dem Jahr, ändert das bis zur nächsten Zählung nichts. Für das Jahr nach einer Zählung unter 40 sagt das Gesetz es nicht ausdrücklich; das Modell nimmt es an.
* **§ 24c Abs 3:** Lässt der Vertrag eine Abstimmung ohne Sitzung zu, widerspricht aber ein Mitglied, stehen Satz 1 und Satz 2 gegeneinander: `offen`.
* **§ 24c Abs 4:** Bei Gleichstand gibt es keine einfache Mehrheit. Ob der Vertrag dem Vorsitz dann die Entscheidung geben kann, ist nicht gerechnet.
* **§ 24c Abs 6 Z 3:** Der kleine Aufsichtsrat ersetzt den Prüfungsausschuss nur bei „fünffach großen“ Genossenschaften. Ist eine solche zugleich von öffentlichem Interesse, bleibt es `offen`.
* **§ 24d Abs 3:** Wie bei der GmbH ist offen, ob „vierteljährlich“ jedes Quartal meint oder höchstens drei Monate Abstand.
* **§ 24e Abs 3:** Die Liste sagt, was in einer Genossenschaft mit Pflicht-Aufsichtsrat seine Zustimmung braucht. Fehlt eine Betragsgrenze, die festzusetzen wäre, sind nach der Rechtsprechung zur GmbH alle diese Geschäfte zustimmungspflichtig (RS0059893, hier übertragen).
* **§ 24e Abs 6:** Das Gesetz nennt das Verschulden nicht. Das Modell verlangt es wie beim Vorstand: Ein Vorstandsmitglied haftet nach RS0023923 »auch nur für sein Verschulden«. Für den Aufsichtsrat ist das hier übertragen.

## Zeitlicher Bereich

§ 24 ist ab 1991 gerechnet, die Wählbarkeit in der heutigen Form ab Oktober 2008, die Quote ab 2018. §§ 24c bis 24e gelten seit 1. Oktober 2008. Ein Datum haben daraus `oftGenugGetagt`, `vorlaeufigEntbunden` und `zustimmungNoetig` (davor kein Ergebnis); die übrigen Funktionen geben nur den heutigen Text wieder und sagen nichts über die Zeit davor. §§ 24a, 24b und 25 sind ohne Datum gerechnet, sie gelten seit 1991 oder länger. Der Prüfungsausschuss ist für Abschlussstichtage ab 31. Dezember 2024 gerechnet, weil die Beträge des § 221 UGB seither gelten.
**Pandemie:** Waren Sitzungen bis 30. April 2020 nicht möglich, verletzte das § 24d Abs 3 nicht (§ 2 Abs 5 des Gesellschaftsrechtlichen COVID-19-Gesetzes). Das entschuldigt nur Sitzungen, die zwischen 1. März und 30. April 2020 fällig waren; ob sie wegen COVID-19 nicht möglich waren, ist eine Wertung (`oftGenugGetagt`). Frühere und spätere Lücken bleiben ein Verstoß.

## Nicht modelliert

* @nicht-modelliert p24c/abs6/z2/satz1: Zusätzlicher Bericht des Prüfers; welche Teile der Verordnung (EU) 537/2014 gelten, rechnet `GenG.Rechnungswesen.verordnungGilt`.
* @nicht-modelliert p94f/t1/satz1, p94f/t1/satz2: Übergang auf die Fassung 2015, die erst für Geschäftsjahre ab 2016 gilt; `zustimmungNoetig` kennt nur den Tag des Geschäfts.
* @nicht-modelliert p94h/t1/satz1, p94h/t1/satz2, p94h/t1/satz3: Übergang zur Fassung 2016 (Prüfungsausschuss, Prüfer).
* Die Arbeitnehmervertreter im Aufsichtsrat (§ 110 ArbVG), Zustimmungen nach § 28 BWG, die Vergütung des Aufsichtsrats (sagt das GenG nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 bis 25, 94h und 94i GenG, OGH RS0120042, RS0059472, RS0059545, RS0059550, RS0059553, RS0059570, RS0036495, RS0023923 (Aufsichtsratspflicht, Zählung, Wahl, Quote, Gericht, Sitzungen, Beschlüsse, Prüfungsausschuss, zustimmungspflichtige Geschäfte, Prozesse, Haftung) | `geng_feststellung`, `geng_aufsichtsrat_zahl`, `geng_aufsichtsrat_waehlbar`, `geng_freiwillig_verweis`, `geng_gericht_bestellt`, `geng_aufsichtsrat_beschluss`, `geng_pruefungsausschuss`, `geng_zustimmung`, `geng_prozesse`

namespace AustrianLawLean.GenG.Aufsichtsrat

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Aenderung (erlaubtWenn)
open AustrianLawLean.GenG.Vorstand (Bezug)
open AustrianLawLean.GenG.Rechnungswesen (seit)
open AustrianLawLean.GenG.Genossenschaft (aufsichtsratspflicht)
open AustrianLawLean.UGB.Rechnungslegung (Merkmale)
open AustrianLawLean.UGB.RechnungslegungFristen (rechtzeitigBis)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.GmbHG.Aufsichtsrat29 (Besetzung30 quoteAnwendbar30 quoteErfuellt30 wahlNichtig30 naechsteFeststellung29 uebersteigtNachFeststellung29)
open AustrianLawLean.GmbHG.Ausschuesse30g (Funktion30g vorsitzOderFinanzexperte30g fuenffachGrossWirksam30g)
open AustrianLawLean.GmbHG.Aufsichtsrat30h (Verlangende30i Zusammenkunft30i einberufungspflicht30i sitzungRechtzeitig30i selbsteinberufungWortlaut30i vierteljaehrlich30i sitzungstage30i imVierteljahr30i Verlangender30j Gegenstand30j berichtsverlangen30j ueberGrenze30j
  ausserhalbDesGewoehnlichen30j zweiGrenzen30j Aufgabe30j Ausuebender30j ausuebungDurchAndere30j)

/-! ## Pflicht und Zählung (§ 24 Abs 1 Satz 1, Abs 2) -/

/-- **§ 24 Abs 1 Satz 1 und Abs 2:** Braucht die Genossenschaft im Jahr `jahr` einen Aufsichtsrat? `beschaeftigte` sagt für jedes Jahr, wie viele Arbeitnehmer sie zum 1. Jänner dauernd beschäftigt, `erste` ist das Jahr der ersten Zählung. Davor kein Ergebnis.
    * @key p24/abs1/satz1
    * @key p24/abs2/satz1
    * @key p24/abs2/satz3
    * @key p24/abs2/satz4 -/
def pflichtImJahr (erste : Nat) (beschaeftigte : Nat → Nat) (jahr : Nat) : Option Bool :=
  if erste < 1991 then none else uebersteigtNachFeststellung29 erste (fun j => aufsichtsratspflicht (beschaeftigte j)) jahr

/-- **§ 24 Abs 2 Satz 2 und 4:** In welchem Jahr ist nach einer Zählung im Jahr `jahr` wieder zu zählen?
    * @key p24/abs2/satz2
    * @key p24/abs2/satz4 -/
def naechsteZaehlung (beschaeftigteAm1Jaenner jahr : Nat) : Nat := naechsteFeststellung29 (fun _ => aufsichtsratspflicht beschaeftigteAm1Jaenner) jahr

/-- **§ 24 Abs 2 Satz 2:** Hat der Vorstand das Ergebnis „im Monat Jänner“ des Zähljahrs dem Firmenbuchgericht mitgeteilt? Nur nötig, wenn es mindestens 40 sind (sonst `nichtGeregelt`). Vor dem Zähljahr und vor 1991 kein Ergebnis.
    * @key p24/abs2/satz2 -/
def mitteilungRechtzeitig (beschaeftigteAm1Jaenner jahr : Nat) (mitteilung : KalenderTag) : Option Ausgang :=
  if jahr < 1991 || Datum.lt mitteilung.1 ⟨jahr, 1, 1⟩ then none
  else some (if aufsichtsratspflicht beschaeftigteAm1Jaenner then erlaubtWenn (rechtzeitigBis ⟨jahr, 1, 31⟩ mitteilung.1) else .nichtGeregelt)

/-! ## Zahl der Mitglieder, Wahl und Abberufung (§ 24 Abs 1 und 3) -/

/-- Woher der Aufsichtsrat kommt. -/
inductive Art where
  /-- Vom Gesetz verlangt (ab 40 Arbeitnehmern). -/
  | pflicht
  /-- Nur im Vertrag vorgesehen. -/
  | freiwillig
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1 Satz 2, OGH RS0120042:** Passt die Zahl der gewählten Mitglieder? `vertrag` ist die Zahl aus dem Genossenschaftsvertrag.
    * @key p24/abs1/satz2
    * @key p24/abs3/satz1 -/
def zahlGenuegt (a : Art) (vertrag : Option Nat) (mitglieder : Nat) : Wertung :=
  match a, vertrag with
  | .pflicht, v => ofBool (decide (mitglieder = Nat.max 3 (v.getD 3)))
  | .freiwillig, some v => ofBool (decide (0 < mitglieder) && decide (mitglieder = v))
  | .freiwillig, none => if mitglieder = 0 then .nein else .offen

/-- Beginn der Fassung, die Personen aus Organen von Mitgliedern zulässt, und der §§ 24c bis 24e. -/
def neufassungAb : Datum := ⟨2008, 10, 1⟩

/-- **§ 24 Abs 1 Satz 4, § 24c Abs 6 Z 1 Satz 2, OGH RS0059484:** Kann die Person in den Aufsichtsrat gewählt werden, soweit es auf § 24 ankommt? Der Vertrag kann mehr verlangen. Anders als beim Vorstand genügt jedes Organ eines Mitglieds, etwa dessen Aufsichtsrat. Der Finanzexperte des Prüfungsausschusses muss kein Mitglied sein. Vor 1991 kein Ergebnis.
    * @key p24/abs1/satz4
    * @key p24c/abs6/z1/satz2 -/
def waehlbar (tag : KalenderTag) (natuerlichePerson imVorstand alsFinanzexperte : Bool) (b : Bezug) : Option Ausgang :=
  seit ⟨1991, 1, 1⟩ tag (
    if !natuerlichePerson || imVorstand then .ausgeschlossen
    else match b with
      | .mitglied => .besteht
      | .vertretungsbefugtesOrgan | .anderesOrgan => if Datum.le neufassungAb tag.1 then .besteht else .offen
      | .keiner => if alsFinanzexperte && Datum.le neufassungAb tag.1 then .besteht else .ausgeschlossen)

/-- **§ 24 Abs 1 Satz 3 mit § 86 Abs 7 bis 9 AktG und § 94i:** Ist die Wahl nichtig, weil zu wenige Frauen oder Männer im Aufsichtsrat sind? Die Quote gilt bei dauernd mehr als 1 000 Arbeitnehmern und mindestens sechs gewählten Mitgliedern, für Wahlen seit 2018.
    `getrennt`: Gewählte und Arbeitnehmervertreter erfüllen sie getrennt, weil eine Seite rechtzeitig widersprochen hat. Dann kommt es für diese Wahl nur auf die Gewählten an.
    * @key p24/abs1/satz3
    * @key p94i/t1/satz1 -/
def quoteMachtNichtig (wahl : KalenderTag) (mehrAls1000 belegschaftJe20Prozent getrennt : Wertung) (gewaehlte arbeitnehmervertreter : Besetzung30) : Option Ausgang :=
  if Datum.lt wahl.1 ⟨2018, 1, 1⟩ then some .nichtGeregelt
  else do
    let gemeinsam ← quoteErfuellt30 .nein gewaehlte arbeitnehmervertreter
    let allein ← quoteErfuellt30 .ja gewaehlte ⟨0, 0, 0⟩
    let erfuellt : Wertung := match getrennt with
      | .ja => allein
      | .nein => gemeinsam
      | .offen => if gemeinsam = allein then allein else .offen
    pure (wahlNichtig30 (quoteAnwendbar30 mehrAls1000 gewaehlte.mitglieder belegschaftJe20Prozent) erfuellt)

/-- **§ 94i Satz 2:** Muss die Quote beachtet werden, wenn ein vor 2018 gewähltes Ersatzmitglied nachrückt? Wer schon im Amt ist, bleibt es unabhängig davon.
    * @key p94i/t1/satz2 -/
def quoteBeiAltemMandat (ersatzmitgliedRuecktNach : Bool) : Ausgang := if ersatzmitgliedRuecktNach then .besteht else .nichtGeregelt

/-- Die Regeln in § 24 Abs 1, auf die Abs 3 verweisen kann. -/
inductive Regel where
  | pflichtAb40
  | dreiMitglieder
  | quote
  | wahl
  | abberufung
  deriving DecidableEq, Repr

/-- Die Sätze des § 24 Abs 1 in ihrer Reihenfolge am Tag `tag`. Seit 2018 steht die Quote als dritter Satz dazwischen.
    * @key p24/abs1/satz3 -/
def saetzeAbs1 (tag : KalenderTag) : List Regel :=
  if Datum.lt tag.1 ⟨2018, 1, 1⟩ then [.pflichtAb40, .dreiMitglieder, .wahl, .abberufung] else [.pflichtAb40, .dreiMitglieder, .quote, .wahl, .abberufung]

/-- **§ 24 Abs 3 Satz 2:** Auf welche Regeln verweist „Abs. 1 dritter und vierter Satz“ am Tag `tag`?
    * @key p24/abs3/satz2 -/
def verweisFuerFreiwillige (tag : KalenderTag) : List Regel := ((saetzeAbs1 tag).drop 2).take 2

/-- **§ 24 Abs 1 Satz 5 und Abs 3 Satz 2:** Kann die Generalversammlung ein Mitglied jederzeit abberufen? Vor 1991 kein Ergebnis.
    * @key p24/abs1/satz5
    * @key p24/abs3/satz2 -/
def jederzeitAbberufbar (tag : KalenderTag) (a : Art) : Option Ausgang :=
  seit ⟨1991, 1, 1⟩ tag (match a with
    | .pflicht => .besteht
    | .freiwillig => if (verweisFuerFreiwillige tag).contains .abberufung then .besteht else .offen)

/-- **OGH RS0059545 und RS0059550:** Kann der Aufsichtsrat eines seiner Mitglieder vorübergehend in den Vorstand schicken? Wird er dadurch beschlussunfähig, muss die Bestellung befristet sein. Sonst lässt der Rechtssatz offen, ob eine Frist nötig ist. -/
def einspringenImVorstand (wirdBeschlussunfaehig befristet : Bool) : Ausgang :=
  if befristet then .besteht else if wirdBeschlussunfaehig then .ausgeschlossen else .offen

/-- **OGH RS0059553:** Darf ein Mitglied sein Amt im Aufsichtsrat ausüben, während es im Vorstand einspringt? Es bleibt Mitglied, das Amt ruht aber. -/
def darfAmtAusueben (springtImVorstandEin : Bool) : Ausgang := if springtImVorstandEin then .ausgeschlossen else .besteht

/-! ## Gericht und Veröffentlichung (§§ 24a, 24b) -/

/-- Was das Firmenbuchgericht tun muss. -/
inductive Gerichtsschritt where
  | nichts
  /-- Drei Monate Frist setzen, um so viele Mitglieder zu wählen. -/
  | fristDreiMonate (fehlende : Nat)
  /-- So viele Mitglieder selbst ernennen, bis gewählt wird. -/
  | ernennen (fehlende : Nat)
  deriving DecidableEq, Repr

/-- **§ 24a:** Was tut das Firmenbuchgericht, wenn in einer Genossenschaft mit Aufsichtsratspflicht Mitglieder fehlen? Bis zur Zahl drei handelt es von selbst, darüber nur, wenn ein Genossenschafter es beantragt.
    * @key p24a/abs1
    * @key p24a/abs2 -/
def gerichtsschritt (a : Art) (vertrag : Option Nat) (mitglieder : Nat) (antragEinesGenossenschafters fristVerstrichen : Bool) : Gerichtsschritt :=
  let soll := if antragEinesGenossenschafters then Nat.max 3 (vertrag.getD 3) else 3
  if a = .freiwillig || decide (soll ≤ mitglieder) then .nichts else if fristVerstrichen then .ernennen (soll - mitglieder) else .fristDreiMonate (soll - mitglieder)

/-- **§ 24b:** Was der Vorstand bei einem Wechsel im Aufsichtsrat unverzüglich tun muss. -/
inductive Schritt24b where
  /-- In den Blättern veröffentlichen, die der Vertrag bestimmt (§ 5 Z 11). -/
  | veroeffentlichen
  /-- Die Veröffentlichung zum Firmenbuch einreichen. -/
  | einreichen
  /-- Name und Geburtsdatum angeben (§ 5b). -/
  | nameUndGeburtsdatum
  deriving DecidableEq, Repr

/-- **§ 24b:** Was fehlt noch nach einer Wahl oder Abberufung?
    * @key p24b/t1/satz1
    * @key p24b/t1/satz2 -/
def fehlendeSchritte (neubestellungOderAbberufung : Bool) (erledigt : List Schritt24b) : List Schritt24b :=
  if neubestellungOderAbberufung then [.veroeffentlichen, .einreichen, .nameUndGeburtsdatum].filter fun s => !erledigt.contains s else []

/-! ## Innere Ordnung (§ 24c Abs 1 bis 5 und 7) -/

/-- **§ 24c Abs 1:** Wer wählt Vorsitz und Stellvertretung? -/
inductive Waehlende where
  | aufsichtsrat
  | generalversammlung
  deriving DecidableEq, Repr

/-- **§ 24c Abs 1:** Der Aufsichtsrat wählt selbst, wenn der Vertrag es nicht der Generalversammlung gibt.
    * @key p24c/abs1 -/
def waehltVorsitz (vertragSiehtGeneralversammlungVor : Bool) : Waehlende := if vertragSiehtGeneralversammlungVor then .generalversammlung else .aufsichtsrat

/-- **§ 24c Abs 1:** Ist der Vorsitz vollständig besetzt? Es braucht einen Vorsitzenden und mindestens einen Stellvertreter.
    * @key p24c/abs1 -/
def vorsitzVollstaendig (vorsitzende stellvertretende : Nat) : Bool := decide (vorsitzende = 1) && decide (1 ≤ stellvertretende)

/-- **§ 24c Abs 2:** Ist die Niederschrift in Ordnung?
    * @key p24c/abs2 -/
def niederschriftOk (angefertigt vomVorsitzUnterzeichnet vonStellvertretungUnterzeichnet : Bool) : Bool := angefertigt && (vomVorsitzUnterzeichnet || vonStellvertretungUnterzeichnet)

/-- **§ 24c Abs 3:** Darf der Aufsichtsrat ohne Sitzung abstimmen, etwa schriftlich im Umlauf? Nur wenn niemand widerspricht. Mehr Widersprechende als Mitglieder: kein Ergebnis.
    * @key p24c/abs3/satz1
    * @key p24c/abs3/satz2 -/
def ohneSitzung (vertragLaesstZu : Bool) (mitglieder widersprechende : Nat) : Option Ausgang :=
  if mitglieder < widersprechende then none else some (if widersprechende = 0 then .besteht else if vertragLaesstZu then .offen else .ausgeschlossen)

/-- **§ 24c Abs 4 Satz 3 und 4, Abs 7 Satz 2:** Ist die Sitzung beschlussfähig? Mindestens die Hälfte der Mitglieder muss teilnehmen. `hoehereZahl`: von Vertrag, Generalversammlung oder Aufsichtsrat festgesetzt. Wer sich vertreten lässt, zählt nicht mit.
    Mehr Teilnehmende und Vertretene als Mitglieder: kein Ergebnis.
    * @key p24c/abs4/satz3
    * @key p24c/abs4/satz4
    * @key p24c/abs7/satz2 -/
def beschlussfaehig (mitglieder teilnehmende vertretene : Nat) (hoehereZahl : Option Nat) : Option Bool :=
  if mitglieder = 0 || mitglieder < teilnehmende + vertretene then none else some (decide (mitglieder ≤ 2 * teilnehmende) && decide (hoehereZahl.getD 0 ≤ teilnehmende))

/-- **§ 24c Abs 4 Satz 1 und 2:** Ist der Beschluss angenommen? Jedes Mitglied hat eine Stimme; Enthaltungen sind keine abgegebenen Stimmen.
    * @key p24c/abs4/satz1
    * @key p24c/abs4/satz2 -/
def angenommen (ja nein : Nat) : Bool := decide (nein < ja)

/-- **§ 24c Abs 5:** Darf ein Ausschuss aus der Mitte des Aufsichtsrats das tun?
    * @key p24c/abs5 -/
inductive Ausschussaufgabe where
  | vorbereiten
  | ausfuehrungUeberwachen
  /-- An Stelle des Aufsichtsrats entscheiden. -/
  | entscheiden
  deriving DecidableEq, Repr

/-- **§ 24c Abs 5:** Einem Ausschuss kann alles davon übertragen werden, wenn alle seine Mitglieder dem Aufsichtsrat angehören.
    * @key p24c/abs5 -/
def ausschussDarf (alleAusDemAufsichtsrat : Bool) (_ : Ausschussaufgabe) : Ausgang := if alleAusDemAufsichtsrat then .besteht else .ausgeschlossen

/-- **§ 24c Abs 7:** Darf jemand anderer die Aufgabe eines Mitglieds übernehmen? Nur ein anderes Mitglied, nur für eine einzelne Sitzung, nur schriftlich und nur, wenn der Vertrag es zulässt. Den Vorsitz kann niemand übertragen.
    * @key p24c/abs7/satz1
    * @key p24c/abs7/satz2
    * @key p24c/abs7/satz3 -/
def durchAndere (aufgabe : Aufgabe30j) (wer : Ausuebender30j) (vertragLaesstZu schriftlich : Bool) : Ausgang := ausuebungDurchAndere30j aufgabe wer vertragLaesstZu schriftlich

/-! ## Prüfungsausschuss (§ 24c Abs 6) -/

/-- **§ 24c Abs 6 Satz 1 und Z 3:** Braucht die Genossenschaft einen Prüfungsausschuss? `oeffentlichesInteresse`: § 189a Z 1 lit a oder d UGB. Fünffach groß heißt: große Genossenschaft mit mehr als 125 Millionen Euro Bilanzsumme oder mehr als 250 Millionen Euro Umsatz.
    `erfuelltAufgabenSelbst`: Der Aufsichtsrat ist wie ein Prüfungsausschuss zusammengesetzt und nimmt dessen Aufgaben wahr. Vor dem Stichtag 31. Dezember 2024 kein Ergebnis.
    * @key p24c/abs6/satz1
    * @key p24c/abs6/z3 -/
def pruefungsausschussNoetig (abschlussstichtag : KalenderTag) (oeffentlichesInteresse bisherFuenffachGross : Bool) (vorjahr jahr : Merkmale) (aufsichtsratsmitglieder : Nat) (erfuelltAufgabenSelbst : Wertung) : Option Ausgang :=
  let gross := fuenffachGrossWirksam30g bisherFuenffachGross vorjahr jahr
  let ersatz := und (ofBool (gross && decide (aufsichtsratsmitglieder ≤ 4))) erfuelltAufgabenSelbst
  seit ⟨2024, 12, 31⟩ abschlussstichtag (
    if !oeffentlichesInteresse && !gross then .nichtGeregelt
    else match ersatz with
      | .nein => .besteht
      | .offen => .offen
      | .ja => if oeffentlichesInteresse then .offen else .nichtGeregelt)

/-- Was jemanden mit der Genossenschaft verbindet, ohne dass er dort Vorstand, leitender Angestellter oder Prüfer war. -/
inductive Naehe where
  /-- Er ist nur Mitglied. -/
  | mitgliedschaft
  /-- Er hat etwa einen Kredit bei ihr. Das nennen nur die Erläuterungen. -/
  | geschaeftsbeziehung
  /-- Etwas anderes; `befangen` sagt, ob es ihn abhängig oder befangen macht. -/
  | anderes (befangen : Wertung)
  deriving DecidableEq, Repr

/-- **§ 24c Abs 6 Z 1 Satz 3 und 4:** Darf die Person am Tag `tag` Finanzexperte oder Vorsitzende des Prüfungsausschusses werden? Drei Jahre lang nicht, wer im Vorstand, leitender Angestellter oder Prüfer war. Dass sie Mitglied ist, schadet nicht.
    * @key p24c/abs6/z1/satz3
    * @key p24c/abs6/z1/satz4 -/
def finanzexperteAusgeschlossen (tag : KalenderTag) (funktionen : List Funktion30g) (n : Naehe) : Option Ausgang :=
  vorsitzOderFinanzexperte30g .nein funktionen tag.1 (match n with
    | .mitgliedschaft => .nein
    | .geschaeftsbeziehung => .nein
    | .anderes w => w)

/-- Was dem Prüfungsausschuss fehlen kann. -/
inductive Mangel where
  | keinFinanzexperte
  | branchenkenntnisFehlt
  | zuWenigeSitzungen
  /-- Der Prüfer war bei der Sitzung über den Jahresabschluss nicht dabei. -/
  | prueferNichtBeigezogen
  deriving DecidableEq, Repr

/-- **§ 24c Abs 6 Z 1 und Z 2 Satz 2:** Was fehlt dem Prüfungsausschuss? Verlangt sind ein Finanzexperte, gemeinsame Kenntnis der Branche, zwei Sitzungen im Geschäftsjahr und der Prüfer bei den Sitzungen zum Jahresabschluss.
    * @key p24c/abs6/z1/satz1
    * @key p24c/abs6/z1/satz5
    * @key p24c/abs6/z1/satz6
    * @key p24c/abs6/z2/satz2 -/
def maengel (finanzexperte branchenkenntnis : Bool) (sitzungen : Nat) (prueferBeigezogen : Bool) : List Mangel :=
  (if finanzexperte then [] else [.keinFinanzexperte]) ++ (if branchenkenntnis then [] else [.branchenkenntnisFehlt]) ++ (if 2 ≤ sitzungen then [] else [.zuWenigeSitzungen]) ++ (if prueferBeigezogen then [] else [.prueferNichtBeigezogen])

/-- Die Aufgaben des Prüfungsausschusses. -/
inductive Pruefaufgabe where
  /-- Überwacht die Rechnungslegung und gibt Empfehlungen. @key p24c/abs6/z4/lita -/
  | rechnungslegung
  /-- Überwacht Kontroll-, Revisions- und Risikosystem. @key p24c/abs6/z4/litb -/
  | kontrollsysteme
  /-- Überwacht die Abschlussprüfung. @key p24c/abs6/z4/litc -/
  | abschlusspruefung
  /-- Berichtet dem Aufsichtsrat über das Ergebnis der Prüfung. @key p24c/abs6/z4/litd -/
  | berichtUeberPruefung
  /-- Prüft Jahresabschluss, Gewinnverteilung und Lagebericht. @key p24c/abs6/z4/lite -/
  | jahresabschluss
  /-- Prüft Konzernabschluss und Konzernlagebericht. @key p24c/abs6/z4/litf -/
  | konzernabschluss
  deriving DecidableEq, Repr

/-- **§ 24c Abs 6 Z 4:** Welche Aufgaben hat der Prüfungsausschuss? Den Konzernabschluss prüft er nur, wenn es einen gibt.
    * @key p24c/abs6/z4/satz1 -/
def pruefaufgaben (konzernabschluss : Bool) : List Pruefaufgabe :=
  [.rechnungslegung, .kontrollsysteme, .abschlusspruefung, .berichtUeberPruefung, .jahresabschluss] ++ (if konzernabschluss then [.konzernabschluss] else [])

/-! ## Einberufung (§ 24d) -/

/-- **§ 24d Abs 1 Satz 1:** Muss der Vorsitz den Aufsichtsrat unverzüglich einberufen? Schon ein einzelnes Mitglied kann es verlangen, wenn es Zweck und Gründe nennt. Wie bei der GmbH ist offen, ob einige von mehreren Vorstandsmitgliedern „der Vorstand“ sind.
    * @key p24d/abs1/satz1 -/
def mussEinberufen (v : Verlangende30i) (mitglieder vorstandsmitglieder : Nat) (zweckUndGruende : Bool) : Option Ausgang := einberufungspflicht30i v mitglieder vorstandsmitglieder zweckUndGruende

/-- **§ 24d Abs 1 Satz 2:** Findet die Sitzung binnen zwei Wochen nach der Einberufung statt?
    * @key p24d/abs1/satz2 -/
def sitzungRechtzeitig (einberufung sitzung : KalenderTag) : Option Wertung := sitzungRechtzeitig30i (argKalender .offen) einberufung.1.toTag sitzung.1.toTag

/-- **§ 24d Abs 2:** Können die, die es verlangt haben, selbst einberufen, wenn nichts geschieht? Dafür braucht es zwei Mitglieder oder den Vorstand, und sie müssen den Sachverhalt mitteilen.
    * @key p24d/abs2 -/
def selbstEinberufen (v : Verlangende30i) (mitglieder vorstandsmitglieder : Nat) (nichtEntsprochen : Wertung) (sachverhaltMitgeteilt : Bool) : Option Ausgang :=
  selbsteinberufungWortlaut30i v mitglieder vorstandsmitglieder nichtEntsprochen sachverhaltMitgeteilt

/-- **§ 2 Abs 5 des Gesellschaftsrechtlichen COVID-19-Gesetzes:** War eine Sitzung, die spätestens am Tag `faellig` stattfinden musste, in der Zeit fällig, für die das Gesetz eine Lücke entschuldigt? Es nennt den 30. April 2020 als Ende. Vor März 2020 kann COVID-19 keine Sitzung verhindert haben. -/
def pandemieZeit (faellig : Datum) : Bool := Datum.le ⟨2020, 3, 1⟩ faellig && Datum.le faellig ⟨2020, 4, 30⟩

/-- Liegt zwischen zwei Tagen höchstens ein Vierteljahr? War die Sitzung dazwischen in der Pandemiezeit fällig, zählt sie, als hätte sie am letzten möglichen Tag stattgefunden. -/
def abstandEntschuldigt (vorher nachher : Datum) : Bool :=
  let faellig := vorher.plusMonate 3
  Datum.le nachher faellig || (pandemieZeit faellig && Datum.le nachher (faellig.plusMonate 3))

/-- **§ 24d Abs 3 mit § 2 Abs 5 des Gesellschaftsrechtlichen COVID-19-Gesetzes:** Wurde vierteljährlich getagt, wenn die Sitzungen von März und April 2020 entschuldigt sind? Beide Lesarten von ‚vierteljährlich‘ wie bei `vierteljaehrlich30i`: `ja`, wenn beide erfüllt sind, `nein`, wenn keine, sonst `offen`. -/
def vierteljaehrlichEntschuldigt (beginn : Datum) (sitzungen : List Zusammenkunft30i) : Wertung :=
  let tage := sitzungstage30i beginn sitzungen
  let jedesQuartal := [0, 1, 2, 3].all fun k => tage.any (imVierteljahr30i beginn k) || pandemieZeit (beginn.plusMonate (3 * k + 3)).vortag
  let abstaende := ((beginn :: tage).zip (tage ++ [beginn.plusMonate 12])).all fun p => abstandEntschuldigt p.1 p.2
  if jedesQuartal && abstaende then .ja else if jedesQuartal || abstaende then .offen else .nein

/-- **§ 24d Abs 3:** Hat der Aufsichtsrat im Geschäftsjahr, das am Tag `beginn` beginnt, oft genug getagt? Mindestens vierteljährlich, aber nur beim Pflicht-Aufsichtsrat (sonst `nichtGeregelt`). Vor Oktober 2008 kein Ergebnis.
    `unmoeglich`: Sitzungen waren wegen COVID-19 bis 30. April 2020 nicht möglich. Das entschuldigt nur Sitzungen, die im März oder April 2020 fällig waren.
    * @key p24d/abs3 -/
def oftGenugGetagt (a : Art) (beginn : KalenderTag) (sitzungen : List Zusammenkunft30i) (unmoeglich : Wertung) : Option Ausgang :=
  if Datum.lt beginn.1 neufassungAb then none
  else if a = .freiwillig then some .nichtGeregelt
  else (vierteljaehrlich30i beginn.1 sitzungen).map fun streng =>
    let entschuldigt := vierteljaehrlichEntschuldigt beginn.1 sitzungen
    erlaubtWenn (match unmoeglich with
      | .ja => entschuldigt
      | .nein => streng
      | .offen => if streng = entschuldigt then streng else .offen)

/-! ## Aufgaben und Rechte (§ 24e Abs 1, 2, 4 und 5) -/

/-- **§ 24e Abs 1 Satz 2 bis 4:** Muss der Vorstand den verlangten Bericht erstatten? Ein einzelnes Mitglied kann nur einen Bericht an den ganzen Aufsichtsrat verlangen. Lehnt der Vorstand ab, braucht es ein zweites Mitglied, außer der Vorsitz verlangt ihn.
    * @key p24e/abs1/satz2
    * @key p24e/abs1/satz3
    * @key p24e/abs1/satz4 -/
def bericht (wer : Verlangender30j) (g : Gegenstand30j) (anDenGanzenAufsichtsrat abgelehnt : Bool) (mitglieder unterstuetzende : Nat) : Option Ausgang := berichtsverlangen30j wer g anDenGanzenAufsichtsrat abgelehnt mitglieder unterstuetzende

/-- Wer die Bücher und das Vermögen prüfen will. -/
inductive Pruefende where
  | aufsichtsrat
  /-- So viele vom Aufsichtsrat betraute Mitglieder. -/
  | betrauteMitglieder (anzahl : Nat)
  /-- Betraute Sachverständige; `bestimmteAufgabe`: für bestimmte Aufgaben. -/
  | sachverstaendige (bestimmteAufgabe : Bool)
  /-- Ein Mitglied auf eigene Faust. -/
  | ohneAuftrag
  deriving DecidableEq, Repr

/-- **§ 24e Abs 1 Satz 5:** Darf er Bücher, Kasse und Waren einsehen und prüfen? Betrauen kann der Aufsichtsrat damit „zwei oder mehrere Mitglieder“ oder Sachverständige für bestimmte Aufgaben. Ob ein einzelnes Mitglied genügt, sagt der Text nicht.
    * @key p24e/abs1/satz5 -/
def einsicht : Pruefende → Ausgang
  | .aufsichtsrat => .besteht
  | .betrauteMitglieder n => if 2 ≤ n then .besteht else .offen
  | .sachverstaendige b => if b then .besteht else .offen
  | .ohneAuftrag => .nichtGeregelt

/-- Was der Aufsichtsrat tun kann oder tun muss. -/
inductive Aufgabe where
  /-- Die Geschäftsführung überwachen. @key p24e/abs1/satz1 -/
  | ueberwachen
  /-- Jahresrechnung, Bilanz und Gewinnverteilung prüfen und der Generalversammlung jedes Jahr berichten. @key p24e/abs4 -/
  | rechnungPruefenUndBerichten
  /-- Eine Generalversammlung einberufen; `imInteresse`: Es ist im Interesse der Genossenschaft erforderlich. @key p24e/abs5 -/
  | generalversammlungEinberufen (imInteresse : Wertung)
  /-- Nach einer vorläufigen Entbindung die Generalversammlung unverzüglich einberufen. @key p24e/abs2/satz2 -/
  | nachEntbindungEinberufen (generalversammlungBeruftAb : Bool)
  deriving DecidableEq, Repr

/-- **§ 24e Abs 1, 2, 4 und 5:** Ist der Aufsichtsrat dazu verpflichtet? -/
def verpflichtet : Aufgabe → Ausgang
  | .ueberwachen => .besteht
  | .rechnungPruefenUndBerichten => .besteht
  | .generalversammlungEinberufen w => folgeWenn w
  | .nachEntbindungEinberufen b => folgeWenn (ofBool b)

/-- **§ 24e Abs 2 Satz 1:** Ist ein Vorstandsmitglied vorläufig entbunden? Es genügt, dass der Aufsichtsrat es für nötig hält. Das gilt, bis die Generalversammlung entscheidet. Vor Oktober 2008 kein Ergebnis.
    * @key p24e/abs2/satz1 -/
def vorlaeufigEntbunden (tag : KalenderTag) (vomAufsichtsratEntbunden generalversammlungHatEntschieden : Bool) : Option Bool :=
  seit neufassungAb tag (vomAufsichtsratEntbunden && !generalversammlungHatEntschieden)

/-! ## Geschäfte mit Zustimmung (§ 24e Abs 3) -/

/-- Betragsgrenzen in Cent aus dem Vertrag oder vom Aufsichtsrat; `none`: keine festgesetzt. -/
structure Grenzen where
  /-- Z 1: Beteiligungen, Unternehmen und Betriebe. -/
  beteiligung : Option Nat
  /-- Z 2: Liegenschaften. -/
  liegenschaft : Option Nat
  /-- Z 4: Investitionen, einzeln und im Geschäftsjahr. -/
  investitionEinzeln : Option Nat
  investitionImJahr : Option Nat
  /-- Z 5: Aufnahme von Anleihen und Krediten, einzeln und im Geschäftsjahr. -/
  kreditaufnahmeEinzeln : Option Nat
  kreditaufnahmeImJahr : Option Nat
  /-- Z 6: Gewährung von Darlehen und Krediten. -/
  kreditvergabe : Option Nat
  deriving DecidableEq, Repr

/-- **§ 24e Abs 3 letzter Satz:** Sind alle Grenzen festgesetzt, die festzusetzen sind (Z 4, 5 und 6)?
    * @key p24e/abs3/s1 -/
def Grenzen.vollstaendig (g : Grenzen) : Bool :=
  g.investitionEinzeln.isSome && g.investitionImJahr.isSome && g.kreditaufnahmeEinzeln.isSome && g.kreditaufnahmeImJahr.isSome && g.kreditvergabe.isSome

/-- Ein Geschäft; Beträge in Cent. `gewoehnlich`: Es gehört zum gewöhnlichen Geschäftsbetrieb. -/
inductive Geschaeft where
  /-- Beteiligungen kaufen oder verkaufen, Unternehmen oder Betriebe kaufen, verkaufen oder stilllegen. @key p24e/abs3/z1 -/
  | beteiligungOderBetrieb (betrag : Nat)
  /-- Liegenschaften kaufen, verkaufen oder belasten. @key p24e/abs3/z2 -/
  | liegenschaft (gewoehnlich : Wertung) (betrag : Nat)
  /-- Zweigniederlassung errichten oder schließen. @key p24e/abs3/z3 -/
  | zweigniederlassung
  /-- Investition, mit der Summe des Geschäftsjahrs. @key p24e/abs3/z4 -/
  | investition (betrag imJahr : Nat)
  /-- Anleihe, Darlehen oder Kredit aufnehmen. @key p24e/abs3/z5 -/
  | kreditaufnahme (betrag imJahr : Nat)
  /-- Darlehen oder Kredit gewähren. @key p24e/abs3/z6 -/
  | kreditvergabe (gewoehnlich : Wertung) (betrag : Nat)
  /-- Geschäftszweig oder Produktionsart aufnehmen oder aufgeben. @key p24e/abs3/z7 -/
  | geschaeftszweig
  /-- Allgemeine Grundsätze der Geschäftspolitik festlegen. @key p24e/abs3/z8 -/
  | geschaeftspolitik
  /-- Grundsätze für Gewinnbeteiligung und Pensionszusagen an leitende Angestellte. @key p24e/abs3/z9 -/
  | gewinnbeteiligung
  /-- Prokura erteilen. @key p24e/abs3/z10 -/
  | prokura
  /-- Geschäftsleiter einer Bank bestellen; `durchVorstand`: Der Vertrag gibt das dem Vorstand. @key p24e/abs3/z11 -/
  | geschaeftsleiterBestellen (durchVorstand : Bool)
  /-- Vertrag mit einem Mitglied des Aufsichtsrats oder einem Unternehmen, an dem es erheblich interessiert ist, über eine Leistung gegen Entgelt. `zweckgeschaeft`: Es gehört zu den Zweckgeschäften der Genossenschaft oder zur Tätigkeit im Aufsichtsrat. @key p24e/abs3/z12/satz1 @key p24e/abs3/z12/satz2 -/
  | vertragMitAufsichtsratsmitglied (zweckgeschaeft : Bool) (entgeltNichtBlossGeringfuegig : Wertung)
  /-- Der Prüfer oder ein Mitglied seines Teams übernimmt eine leitende Stellung. `verboten`: Das UGB untersagt es ganz (§ 271c). @key p24e/abs3/z13 -/
  | prueferWirdLeitend (binnenZweiJahren verboten : Wertung)
  | anderes
  deriving DecidableEq, Repr

/-- **§ 24e Abs 3 Satz 2 und letzter Satz:** Erfasst die Liste das Geschäft?
    * @key p24e/abs3/satz2
    * @key p24e/abs3/s1 -/
def aufDerListe (g : Grenzen) : Geschaeft → Ausgang
  | .beteiligungOderBetrieb b => ueberGrenze30j g.beteiligung b
  | .liegenschaft w b => ausserhalbDesGewoehnlichen30j w (ueberGrenze30j g.liegenschaft b)
  | .investition b s => zweiGrenzen30j true g.investitionEinzeln g.investitionImJahr b s
  | .kreditaufnahme b s => zweiGrenzen30j true g.kreditaufnahmeEinzeln g.kreditaufnahmeImJahr b s
  | .kreditvergabe w b => ausserhalbDesGewoehnlichen30j w (ueberGrenze30j g.kreditvergabe b)
  | .zweigniederlassung | .geschaeftszweig | .geschaeftspolitik | .gewinnbeteiligung | .prokura => .besteht
  | .geschaeftsleiterBestellen d => folgeWenn (ofBool d)
  | .vertragMitAufsichtsratsmitglied z e => folgeWenn (und (ofBool (!z)) e)
  | .prueferWirdLeitend b v => folgeWenn (und b (nicht v))
  | .anderes => .nichtGeregelt

/-- **§ 24e Abs 3:** Braucht das Geschäft die Zustimmung des Aufsichtsrats? `angeordnet`: Vertrag, Generalversammlung oder Aufsichtsrat verlangen sie für diese Art von Geschäft. Sonst gilt die Liste, aber nur beim Pflicht-Aufsichtsrat. Vor Oktober 2008 kein Ergebnis.
    Die Regel wirkt nur intern (`GenG.Vorstand.internGrenzeWirkt`).
    * @key p24e/abs3/satz1
    * @key p24e/abs3/satz2 -/
def zustimmungNoetig (tag : KalenderTag) (a : Art) (angeordnet : Bool) (g : Grenzen) (x : Geschaeft) : Option Ausgang :=
  seit neufassungAb tag (if angeordnet then .besteht else if a = .freiwillig then .nichtGeregelt else aufDerListe g x)

/-! ## Haftung und Prozesse (§ 24e Abs 6, § 25) -/

/-- **§ 24e Abs 6:** Haften Mitglieder des Aufsichtsrats für einen Schaden? Er muss daraus entstanden sein, dass sie ihre Pflichten verletzt haben.
    * @key p24e/abs6 -/
def haftet (pflichtVerletzt verschulden schadenDaraus : Wertung) : Ausgang := folgeWenn (und pflichtVerletzt (und verschulden schadenDaraus))

/-- Ein Prozess zwischen der Genossenschaft und einem Mitglied ihrer Organe. -/
inductive Prozess where
  /-- Die Genossenschaft klagt ein Vorstandsmitglied. -/
  | gegenVorstandsmitglied (nochImAmt beschlussDerGeneralversammlung : Bool)
  /-- Ein Vorstandsmitglied klagt die Genossenschaft. `uebrigeKoennenVertreten`: Die anderen Vorstandsmitglieder können sie ohne es vertreten. -/
  | vomVorstandsmitglied (uebrigeKoennenVertreten : Bool)
  /-- Die Genossenschaft führt einen Prozess gegen ein Mitglied des Aufsichtsrats. -/
  | gegenAufsichtsratsmitglied
  deriving DecidableEq, Repr

/-- Wer die Genossenschaft im Prozess vertritt. -/
inductive Vertreter where
  | aufsichtsrat
  | vorstand
  /-- Bevollmächtigte, die die Generalversammlung wählt. -/
  | gewaehlteBevollmaechtigte
  | kurator
  /-- Gesetz und gelesene Rechtsprechung sagen es nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 25 Abs 1 und 2, OGH RS0059570 und RS0036495:** Wer vertritt die Genossenschaft?
    * @key p25/abs1
    * @key p25/abs2 -/
def prozessvertretung : Prozess → Vertreter
  | .gegenVorstandsmitglied true true => .aufsichtsrat
  | .gegenVorstandsmitglied true false => .offen
  | .gegenVorstandsmitglied false _ => .vorstand
  | .vomVorstandsmitglied true => .offen
  | .vomVorstandsmitglied false => .kurator
  | .gegenAufsichtsratsmitglied => .gewaehlteBevollmaechtigte

/-- **§ 25 Abs 3:** Darf jemand auf eigene Kosten einem Prozess der Genossenschaft gegen Mitglieder von Vorstand oder Aufsichtsrat beitreten?
    * @key p25/abs3 -/
def beitrittZumProzess (genossenschafter : Bool) : Ausgang := folgeWenn (ofBool genossenschafter)

/-! ## Sätze -/

/-- 45 Arbeitnehmer im Jahr 2024, danach nur noch 30. -/
def geschrumpft (jahr : Nat) : Nat := if jahr ≤ 2024 then 45 else 30

/-- **§ 24 Abs 2:** Wer 2024 mit 45 Leuten gezählt hat, braucht bis Ende 2026 einen Aufsichtsrat, auch wenn es ab 2025 nur noch 30 sind. Erst 2027 wird wieder gezählt. Danach zählt man jedes Jahr. -/
theorem geng_feststellung :
    pflichtImJahr 2024 geschrumpft 2026 = some true ∧ pflichtImJahr 2024 geschrumpft 2027 = some false ∧ pflichtImJahr 2025 geschrumpft 2025 = some false ∧ pflichtImJahr 2025 geschrumpft 2024 = none ∧
    pflichtImJahr 1990 geschrumpft 2026 = none ∧ pflichtImJahr 1991 geschrumpft 1991 = some true ∧
    naechsteZaehlung 40 2024 = 2027 ∧ naechsteZaehlung 39 2024 = 2025 := by
  decide

/-- **§ 24 Abs 2 Satz 2:** Die Mitteilung ans Gericht muss im Jänner geschehen. Der 31. Jänner 2027 ist ein Sonntag, da genügt noch der Montag. Ebenso 2026, da ist der 31. Jänner ein Samstag. -/
theorem geng_mitteilung :
    mitteilungRechtzeitig 40 2025 (kt 2025 1 31) = some .besteht ∧ mitteilungRechtzeitig 40 2025 (kt 2025 2 3) = some .ausgeschlossen ∧ mitteilungRechtzeitig 40 2027 (kt 2027 2 1) = some .besteht ∧ mitteilungRechtzeitig 40 2026 (kt 2026 2 2) = some .besteht ∧ mitteilungRechtzeitig 40 2026 (kt 2026 2 3) = some .ausgeschlossen ∧ mitteilungRechtzeitig 40 2027 (kt 2027 2 2) = some .ausgeschlossen ∧
    mitteilungRechtzeitig 39 2025 (kt 2025 1 31) = some .nichtGeregelt ∧ mitteilungRechtzeitig 40 1990 (kt 1990 1 31) = none ∧ mitteilungRechtzeitig 40 1991 (kt 1991 1 31) = some .besteht ∧ mitteilungRechtzeitig 40 2025 (kt 2024 12 31) = none ∧ mitteilungRechtzeitig 40 2025 (kt 2025 1 1) = some .besteht := by
  decide +kernel

/-- **§ 24 Abs 1 und 3, OGH RS0120042:** Ein Pflicht-Aufsichtsrat hat drei Mitglieder oder die höhere Zahl aus dem Vertrag. Beim freiwilligen kann der Vertrag auch zwei vorsehen. -/
theorem geng_aufsichtsrat_zahl :
    zahlGenuegt .pflicht none 3 = .ja ∧ zahlGenuegt .pflicht none 2 = .nein ∧ zahlGenuegt .pflicht none 4 = .nein ∧ zahlGenuegt .pflicht (some 5) 5 = .ja ∧ zahlGenuegt .pflicht (some 5) 3 = .nein ∧ zahlGenuegt .pflicht (some 2) 2 = .nein ∧
    zahlGenuegt .pflicht (some 2) 3 = .ja ∧
    zahlGenuegt .freiwillig (some 2) 2 = .ja ∧ zahlGenuegt .freiwillig (some 1) 1 = .ja ∧ zahlGenuegt .freiwillig (some 2) 3 = .nein ∧ zahlGenuegt .freiwillig none 2 = .offen ∧ zahlGenuegt .freiwillig none 0 = .nein ∧ zahlGenuegt .freiwillig (some 0) 0 = .nein := by
  decide

/-- **§ 24 Abs 1 Satz 4:** Auch wer im Aufsichtsrat eines Mitglieds sitzt, ist wählbar (seit Oktober 2008), in den Vorstand dagegen nicht. Wer im Vorstand ist, ist ausgeschlossen. Außenstehende können nur als Finanzexperten gewählt werden. -/
theorem geng_aufsichtsrat_waehlbar :
    waehlbar (kt 2026 3 2) true false false .mitglied = some .besteht ∧ waehlbar (kt 2026 3 2) true false false .anderesOrgan = some .besteht ∧ waehlbar (kt 2026 3 2) true false false .vertretungsbefugtesOrgan = some .besteht ∧
    Vorstand.waehlbar (kt 2026 3 2) true .anderesOrgan = some .ausgeschlossen ∧
    waehlbar (kt 2026 3 2) true true false .mitglied = some .ausgeschlossen ∧ waehlbar (kt 2026 3 2) false false false .mitglied = some .ausgeschlossen ∧
    waehlbar (kt 2026 3 2) true false false .keiner = some .ausgeschlossen ∧ waehlbar (kt 2026 3 2) true false true .keiner = some .besteht ∧
    waehlbar (kt 2008 9 30) true false false .anderesOrgan = some .offen ∧ waehlbar (kt 2008 10 1) true false false .anderesOrgan = some .besteht ∧ waehlbar (kt 2008 9 30) true false true .keiner = some .ausgeschlossen ∧ waehlbar (kt 2008 10 1) true false true .keiner = some .besteht ∧
    waehlbar (kt 1990 12 31) true false false .mitglied = none ∧ waehlbar (kt 1991 1 1) true false false .mitglied = some .besteht := by
  decide

/-- **§ 24 Abs 1 Satz 3, § 94i:** Mit mehr als 1 000 Arbeitnehmern braucht es bei sechs Gewählten mindestens zwei Frauen und zwei Männer. Eine Wahl, die das verfehlt, ist nichtig, wenn sie seit 2018 stattfand. Bei fünf Gewählten gilt die Quote nicht. Wird sie getrennt erfüllt, schadet es dieser Wahl nicht, wenn die Arbeitnehmerseite sie verfehlt. -/
theorem geng_quote :
    quoteMachtNichtig (kt 2026 3 2) .ja .ja .nein ⟨6, 1, 5⟩ ⟨0, 0, 0⟩ = some .besteht ∧ quoteMachtNichtig (kt 2026 3 2) .ja .ja .nein ⟨6, 2, 4⟩ ⟨0, 0, 0⟩ = some .nichtGeregelt ∧
    quoteMachtNichtig (kt 2026 3 2) .ja .ja .nein ⟨5, 0, 5⟩ ⟨0, 0, 0⟩ = some .nichtGeregelt ∧ quoteMachtNichtig (kt 2026 3 2) .nein .ja .nein ⟨6, 1, 5⟩ ⟨0, 0, 0⟩ = some .nichtGeregelt ∧ quoteMachtNichtig (kt 2026 3 2) .ja .nein .nein ⟨6, 1, 5⟩ ⟨0, 0, 0⟩ = some .nichtGeregelt ∧
    quoteMachtNichtig (kt 2026 3 2) .ja .ja .nein ⟨6, 1, 5⟩ ⟨3, 2, 1⟩ = some .nichtGeregelt ∧ quoteMachtNichtig (kt 2026 3 2) .ja .ja .ja ⟨6, 1, 5⟩ ⟨3, 2, 1⟩ = some .besteht ∧
    quoteMachtNichtig (kt 2026 3 2) .ja .ja .ja ⟨6, 2, 4⟩ ⟨3, 0, 3⟩ = some .nichtGeregelt ∧ quoteMachtNichtig (kt 2026 3 2) .ja .ja .nein ⟨6, 2, 4⟩ ⟨3, 0, 3⟩ = some .besteht ∧
    quoteMachtNichtig (kt 2026 3 2) .ja .ja .offen ⟨6, 2, 4⟩ ⟨3, 0, 3⟩ = some .offen ∧ quoteMachtNichtig (kt 2026 3 2) .ja .ja .offen ⟨6, 1, 5⟩ ⟨3, 0, 3⟩ = some .besteht ∧
    quoteMachtNichtig (kt 2017 12 31) .ja .ja .nein ⟨6, 1, 5⟩ ⟨0, 0, 0⟩ = some .nichtGeregelt ∧ quoteMachtNichtig (kt 2018 1 1) .ja .ja .nein ⟨6, 1, 5⟩ ⟨0, 0, 0⟩ = some .besteht ∧
    quoteBeiAltemMandat true = .besteht ∧ quoteBeiAltemMandat false = .nichtGeregelt := by
  decide

/-- **§ 24 Abs 3:** Bis Ende 2017 verwies das Gesetz für den freiwilligen Aufsichtsrat auf Wahl und Abberufung, seit 2018 wörtlich auf Quote und Wahl. Ob ein Mitglied noch jederzeit abberufen werden kann, ist seither offen. Beim Pflicht-Aufsichtsrat ist es klar. -/
theorem geng_freiwillig_verweis :
    verweisFuerFreiwillige (kt 2017 12 31) = [.wahl, .abberufung] ∧ verweisFuerFreiwillige (kt 2018 1 1) = [.quote, .wahl] ∧
    jederzeitAbberufbar (kt 2017 12 31) .freiwillig = some .besteht ∧ jederzeitAbberufbar (kt 2018 1 1) .freiwillig = some .offen ∧ jederzeitAbberufbar (kt 2026 3 2) .pflicht = some .besteht ∧
    jederzeitAbberufbar (kt 1990 12 31) .pflicht = none ∧ jederzeitAbberufbar (kt 1991 1 1) .pflicht = some .besteht ∧
    (saetzeAbs1 (kt 2017 12 31)).length = 4 ∧ saetzeAbs1 (kt 2018 1 1) = [.pflichtAb40, .dreiMitglieder, .quote, .wahl, .abberufung] ∧ (saetzeAbs1 (kt 2017 12 31)).take 2 = [.pflichtAb40, .dreiMitglieder] := by
  decide

/-- **OGH 6 Ob 27/94:** Wer aus dem Aufsichtsrat im Vorstand einspringt, übt sein Amt im Aufsichtsrat so lange nicht aus. Wird der Aufsichtsrat dadurch beschlussunfähig, geht es nur befristet. -/
theorem geng_einspringen :
    einspringenImVorstand true true = .besteht ∧ einspringenImVorstand true false = .ausgeschlossen ∧ einspringenImVorstand false false = .offen ∧ einspringenImVorstand false true = .besteht ∧
    darfAmtAusueben true = .ausgeschlossen ∧ darfAmtAusueben false = .besteht := by
  decide

/-- **§ 24a:** Ein Mitglied fehlt auf drei: Das Gericht setzt von selbst drei Monate Frist und ernennt danach. Verlangt der Vertrag fünf und sind drei da, geschieht nur auf Antrag etwas. -/
theorem geng_gericht_bestellt :
    gerichtsschritt .pflicht none 2 false false = .fristDreiMonate 1 ∧ gerichtsschritt .pflicht none 2 false true = .ernennen 1 ∧ gerichtsschritt .pflicht none 3 false false = .nichts ∧
    gerichtsschritt .pflicht (some 5) 3 false false = .nichts ∧ gerichtsschritt .pflicht (some 5) 3 true false = .fristDreiMonate 2 ∧ gerichtsschritt .pflicht (some 5) 2 false false = .fristDreiMonate 1 ∧ gerichtsschritt .pflicht (some 5) 3 true true = .ernennen 2 ∧
    gerichtsschritt .pflicht none 0 true false = .fristDreiMonate 3 ∧ gerichtsschritt .pflicht (some 2) 2 true false = .fristDreiMonate 1 ∧ gerichtsschritt .freiwillig (some 3) 0 true true = .nichts := by
  decide

/-- **§ 24b:** Nach einer Wahl muss der Vorstand veröffentlichen, einreichen und Namen und Geburtsdatum nennen. -/
theorem geng_wechsel_veroeffentlichen :
    fehlendeSchritte true [] = [.veroeffentlichen, .einreichen, .nameUndGeburtsdatum] ∧ fehlendeSchritte true [.veroeffentlichen] = [.einreichen, .nameUndGeburtsdatum] ∧ fehlendeSchritte false [] = [] := by
  decide

/-- **§ 24c Abs 1 bis 3, 5 und 7:** Vorsitz, Niederschrift, Abstimmung im Umlauf, Ausschüsse und Vertretung in einer Sitzung. -/
theorem geng_innere_ordnung :
    waehltVorsitz false = .aufsichtsrat ∧ waehltVorsitz true = .generalversammlung ∧ vorsitzVollstaendig 1 1 = true ∧ vorsitzVollstaendig 1 0 = false ∧ vorsitzVollstaendig 0 1 = false ∧ vorsitzVollstaendig 1 2 = true ∧
    niederschriftOk true true false = true ∧ niederschriftOk true false true = true ∧ niederschriftOk true false false = false ∧ niederschriftOk false true true = false ∧
    ohneSitzung false 3 0 = some .besteht ∧ ohneSitzung false 3 1 = some .ausgeschlossen ∧ ohneSitzung true 3 1 = some .offen ∧ ohneSitzung false 3 3 = some .ausgeschlossen ∧ ohneSitzung false 3 4 = none ∧
    ausschussDarf true .entscheiden = .besteht ∧ ausschussDarf false .vorbereiten = .ausgeschlossen ∧
    durchAndere .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied true true = .besteht ∧ durchAndere .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied true false = .ausgeschlossen ∧
    durchAndere .obliegenheitInEinerSitzung .anderesAufsichtsratsmitglied false true = .ausgeschlossen ∧ durchAndere .obliegenheitInEinerSitzung .nichtmitglied true true = .ausgeschlossen ∧ durchAndere .vorsitz .anderesAufsichtsratsmitglied true true = .ausgeschlossen := by
  decide

/-- **§ 24c Abs 4 und 7:** Von sechs Mitgliedern müssen drei teilnehmen. Wer sich vertreten lässt, zählt nicht. Bei Gleichstand ist ein Antrag nicht angenommen. -/
theorem geng_aufsichtsrat_beschluss :
    beschlussfaehig 6 3 0 none = some true ∧ beschlussfaehig 6 2 0 none = some false ∧ beschlussfaehig 6 2 1 none = some false ∧ beschlussfaehig 5 2 0 none = some false ∧ beschlussfaehig 5 3 0 none = some true ∧
    beschlussfaehig 6 3 0 (some 4) = some false ∧ beschlussfaehig 6 4 0 (some 4) = some true ∧ beschlussfaehig 6 4 3 none = none ∧ beschlussfaehig 6 4 2 none = some true ∧ beschlussfaehig 0 0 0 none = none ∧ beschlussfaehig 1 1 0 none = some true ∧
    angenommen 2 1 = true ∧ angenommen 2 2 = false ∧ angenommen 1 0 = true ∧ angenommen 0 0 = false := by
  decide

/-- Bilanzsumme und Umsatz in Euro, dazu die Arbeitnehmer. -/
def groesse (bilanzsumme umsatz arbeitnehmer : Nat) : Merkmale := { bilanzsumme, umsatz, arbeitnehmer, investmentOderBeteiligung := false, oeffentlichesInteresse := false }

/-- **§ 24c Abs 6:** Eine Genossenschaft mit 130 Millionen Euro Bilanzsumme und 300 Arbeitnehmern braucht einen Prüfungsausschuss, außer ihr Aufsichtsrat hat höchstens vier Mitglieder und erfüllt dessen Aufgaben selbst. -/
theorem geng_pruefungsausschuss :
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 130000000 60000000 300) (groesse 130000000 60000000 300) 6 .ja = some .besteht ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 130000000 60000000 300) (groesse 130000000 60000000 300) 4 .ja = some .nichtGeregelt ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 130000000 60000000 300) (groesse 130000000 60000000 300) 5 .ja = some .besteht ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 130000000 60000000 300) (groesse 130000000 60000000 300) 4 .offen = some .offen ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 130000000 60000000 300) (groesse 130000000 60000000 300) 4 .nein = some .besteht ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 120000000 60000000 300) (groesse 120000000 60000000 300) 6 .nein = some .nichtGeregelt ∧
    pruefungsausschussNoetig (kt 2025 12 31) false true (groesse 120000000 60000000 300) (groesse 130000000 60000000 300) 6 .nein = some .besteht ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 120000000 60000000 300) (groesse 130000000 60000000 300) 6 .nein = some .nichtGeregelt ∧
    pruefungsausschussNoetig (kt 2025 12 31) false false (groesse 130000000 60000000 300) (groesse 120000000 60000000 300) 6 .nein = some .nichtGeregelt ∧
    pruefungsausschussNoetig (kt 2025 12 31) true false (groesse 1 1 1) (groesse 1 1 1) 3 .ja = some .besteht ∧
    pruefungsausschussNoetig (kt 2025 12 31) true false (groesse 130000000 60000000 300) (groesse 130000000 60000000 300) 4 .ja = some .offen ∧
    pruefungsausschussNoetig (kt 2024 12 30) true false (groesse 1 1 1) (groesse 1 1 1) 3 .ja = none ∧ pruefungsausschussNoetig (kt 2024 12 31) true false (groesse 1 1 1) (groesse 1 1 1) 3 .ja = some .besteht := by
  decide

/-- **§ 24c Abs 6 Z 1:** Wer bis Mitte 2024 im Vorstand war, kann erst Mitte 2027 Finanzexperte werden. Dass jemand Mitglied ist oder einen Kredit bei der Genossenschaft hat, schadet nicht. -/
theorem geng_finanzexperte :
    finanzexperteAusgeschlossen (kt 2026 3 2) [⟨.vorstandsmitglied, ⟨2015, 1, 1⟩, .endeteAm ⟨2024, 6, 30⟩⟩] .mitgliedschaft = some .ausgeschlossen ∧
    finanzexperteAusgeschlossen (kt 2027 6 29) [⟨.vorstandsmitglied, ⟨2015, 1, 1⟩, .endeteAm ⟨2024, 6, 30⟩⟩] .mitgliedschaft = some .ausgeschlossen ∧
    finanzexperteAusgeschlossen (kt 2027 6 30) [⟨.vorstandsmitglied, ⟨2015, 1, 1⟩, .endeteAm ⟨2024, 6, 30⟩⟩] .mitgliedschaft = some .offen ∧
    finanzexperteAusgeschlossen (kt 2027 7 1) [⟨.vorstandsmitglied, ⟨2015, 1, 1⟩, .endeteAm ⟨2024, 6, 30⟩⟩] .mitgliedschaft = some .nichtGeregelt ∧
    finanzexperteAusgeschlossen (kt 2026 3 2) [⟨.geschaeftsfuehrer, ⟨2015, 1, 1⟩, .endeteAm ⟨2024, 6, 30⟩⟩] .mitgliedschaft = some .nichtGeregelt ∧ finanzexperteAusgeschlossen (kt 2026 3 2) [] .mitgliedschaft = some .nichtGeregelt ∧ finanzexperteAusgeschlossen (kt 2026 3 2) [] .geschaeftsbeziehung = some .nichtGeregelt ∧
    finanzexperteAusgeschlossen (kt 2026 3 2) [] (.anderes .ja) = some .ausgeschlossen ∧ finanzexperteAusgeschlossen (kt 2026 3 2) [] (.anderes .offen) = some .offen := by
  decide

/-- **§ 24c Abs 6 Z 1, 2 und 4:** Ohne Finanzexperten und mit nur einer Sitzung im Jahr fehlt zweierlei. Den Konzernabschluss prüft der Ausschuss nur, wenn es einen gibt. -/
theorem geng_pruefungsausschuss_arbeit :
    maengel true true 2 true = [] ∧ maengel false true 1 true = [.keinFinanzexperte, .zuWenigeSitzungen] ∧ maengel true false 2 false = [.branchenkenntnisFehlt, .prueferNichtBeigezogen] ∧
    pruefaufgaben false = [.rechnungslegung, .kontrollsysteme, .abschlusspruefung, .berichtUeberPruefung, .jahresabschluss] ∧ pruefaufgaben true = pruefaufgaben false ++ [.konzernabschluss] := by
  decide

/-- **§ 24d Abs 1 und 2:** Ein einzelnes Mitglied kann verlangen, dass der Vorsitz einberuft. Selbst einberufen können erst zwei. Die Sitzung muss binnen zwei Wochen stattfinden. -/
theorem geng_einberufung :
    mussEinberufen (.aufsichtsratsmitglieder 1) 3 2 true = some .besteht ∧ mussEinberufen (.aufsichtsratsmitglieder 1) 3 2 false = some .nichtGeregelt ∧ mussEinberufen (.geschaeftsfuehrer 2) 3 2 true = some .besteht ∧ mussEinberufen (.geschaeftsfuehrer 1) 3 2 true = some .offen ∧
    mussEinberufen (.geschaeftsfuehrer 3) 3 2 true = none ∧
    selbstEinberufen (.aufsichtsratsmitglieder 1) 3 2 .ja true = some .nichtGeregelt ∧ selbstEinberufen (.aufsichtsratsmitglieder 2) 3 2 .ja true = some .besteht ∧ selbstEinberufen (.aufsichtsratsmitglieder 2) 3 2 .ja false = some .nichtGeregelt ∧
    selbstEinberufen (.geschaeftsfuehrer 2) 3 2 .ja true = some .besteht ∧ selbstEinberufen (.geschaeftsfuehrer 3) 3 2 .ja true = none ∧
    sitzungRechtzeitig (kt 2026 3 2) (kt 2026 3 16) = some .ja ∧ sitzungRechtzeitig (kt 2026 3 2) (kt 2026 3 17) = some .nein ∧ sitzungRechtzeitig (kt 2026 3 2) (kt 2026 3 1) = none ∧ sitzungRechtzeitig (kt 2026 3 20) (kt 2026 4 7) = some .offen := by
  decide +kernel

/-- **§ 24d Abs 3:** Eine Sitzung in jedem Quartal genügt. Zwei im Jahr genügen nicht. -/
theorem geng_sitzungen :
    oftGenugGetagt .pflicht (kt 2026 1 1) [⟨⟨2026, 3, 10⟩, .sitzung⟩, ⟨⟨2026, 6, 9⟩, .sitzung⟩, ⟨⟨2026, 9, 8⟩, .sitzung⟩, ⟨⟨2026, 12, 7⟩, .sitzung⟩] .nein = some .besteht ∧
    oftGenugGetagt .pflicht (kt 2026 1 1) [⟨⟨2026, 3, 10⟩, .sitzung⟩, ⟨⟨2026, 9, 8⟩, .sitzung⟩] .nein = some .ausgeschlossen ∧ oftGenugGetagt .pflicht (kt 2026 1 1) [⟨⟨2026, 3, 10⟩, .sitzung⟩, ⟨⟨2026, 9, 8⟩, .sitzung⟩] .ja = some .ausgeschlossen ∧
    oftGenugGetagt .freiwillig (kt 2026 1 1) [] .nein = some .nichtGeregelt ∧ oftGenugGetagt .freiwillig (kt 2008 9 30) [] .nein = none ∧
    oftGenugGetagt .pflicht (kt 2008 9 30) [] .nein = none ∧ oftGenugGetagt .pflicht (kt 2008 10 1) [] .nein = some .ausgeschlossen := by
  decide +kernel

/-- **§ 2 Abs 5 des Gesellschaftsrechtlichen COVID-19-Gesetzes:** Fiel im Jahr 2020 nur die Sitzung des ersten Quartals aus, ist das kein Verstoß, wenn sie wegen COVID-19 nicht möglich war. Fehlen auch frühere oder spätere Sitzungen, bleibt es ein Verstoß. -/
theorem geng_sitzungen_pandemie :
    (let ab2 : List Zusammenkunft30i := [⟨⟨2020, 6, 9⟩, .sitzung⟩, ⟨⟨2020, 9, 8⟩, .sitzung⟩, ⟨⟨2020, 12, 7⟩, .sitzung⟩]
     oftGenugGetagt .pflicht (kt 2020 1 1) ab2 .ja = some .besteht ∧ oftGenugGetagt .pflicht (kt 2020 1 1) ab2 .nein = some .ausgeschlossen ∧ oftGenugGetagt .pflicht (kt 2020 1 1) ab2 .offen = some .offen) ∧
    oftGenugGetagt .pflicht (kt 2020 1 1) [⟨⟨2020, 9, 8⟩, .sitzung⟩] .ja = some .ausgeschlossen ∧ oftGenugGetagt .pflicht (kt 2020 1 1) [⟨⟨2020, 9, 8⟩, .sitzung⟩] .offen = some .ausgeschlossen ∧
    oftGenugGetagt .pflicht (kt 2019 3 2) [] .ja = some .ausgeschlossen ∧ oftGenugGetagt .pflicht (kt 2020 4 30) [] .ja = some .ausgeschlossen ∧
    oftGenugGetagt .pflicht (kt 2020 1 1) [⟨⟨2020, 7, 2⟩, .sitzung⟩, ⟨⟨2020, 10, 1⟩, .sitzung⟩] .ja = some .ausgeschlossen ∧
    oftGenugGetagt .pflicht (kt 2020 1 1) [⟨⟨2020, 6, 9⟩, .sitzung⟩, ⟨⟨2020, 9, 30⟩, .sitzung⟩, ⟨⟨2020, 12, 7⟩, .sitzung⟩] .ja = some .offen ∧
    pandemieZeit ⟨2020, 2, 29⟩ = false ∧ pandemieZeit ⟨2020, 3, 1⟩ = true ∧ pandemieZeit ⟨2020, 4, 30⟩ = true ∧ pandemieZeit ⟨2020, 5, 1⟩ = false ∧
    abstandEntschuldigt ⟨2020, 1, 1⟩ ⟨2020, 7, 1⟩ = true ∧ abstandEntschuldigt ⟨2020, 1, 1⟩ ⟨2020, 7, 2⟩ = false ∧ abstandEntschuldigt ⟨2020, 5, 5⟩ ⟨2020, 8, 5⟩ = true ∧ abstandEntschuldigt ⟨2020, 5, 5⟩ ⟨2020, 8, 6⟩ = false := by
  decide +kernel

/-- **§ 24d Abs 3:** Fehlt die Sitzung in einem einzelnen Quartal, ist das außerhalb der Pandemie nie sicher erlaubt. Endet das Quartal am 30. April 2020, ist die Lücke entschuldigt, endet es am 31. Mai 2020, bleibt es offen. -/
theorem geng_sitzungen_quartale :
    vierteljaehrlichEntschuldigt ⟨2026, 1, 1⟩ [⟨⟨2026, 3, 1⟩, .sitzung⟩, ⟨⟨2026, 6, 1⟩, .sitzung⟩, ⟨⟨2026, 9, 1⟩, .sitzung⟩, ⟨⟨2026, 10, 1⟩, .sitzung⟩] = .ja ∧
    vierteljaehrlichEntschuldigt ⟨2026, 1, 1⟩ [⟨⟨2026, 4, 1⟩, .sitzung⟩, ⟨⟨2026, 6, 30⟩, .sitzung⟩, ⟨⟨2026, 9, 30⟩, .sitzung⟩, ⟨⟨2026, 12, 30⟩, .sitzung⟩] = .offen ∧
    vierteljaehrlichEntschuldigt ⟨2026, 1, 1⟩ [⟨⟨2026, 3, 31⟩, .sitzung⟩, ⟨⟨2026, 7, 1⟩, .sitzung⟩, ⟨⟨2026, 9, 30⟩, .sitzung⟩, ⟨⟨2026, 12, 30⟩, .sitzung⟩] = .nein ∧
    vierteljaehrlichEntschuldigt ⟨2026, 1, 1⟩ [⟨⟨2026, 3, 1⟩, .sitzung⟩, ⟨⟨2026, 6, 30⟩, .sitzung⟩, ⟨⟨2026, 10, 1⟩, .sitzung⟩, ⟨⟨2026, 12, 30⟩, .sitzung⟩] = .nein ∧
    vierteljaehrlichEntschuldigt ⟨2026, 1, 1⟩ [⟨⟨2026, 3, 1⟩, .sitzung⟩, ⟨⟨2026, 6, 1⟩, .sitzung⟩, ⟨⟨2026, 9, 1⟩, .sitzung⟩] = .nein ∧
    vierteljaehrlichEntschuldigt ⟨2019, 5, 1⟩ [⟨⟨2019, 7, 1⟩, .sitzung⟩, ⟨⟨2019, 10, 1⟩, .sitzung⟩, ⟨⟨2020, 1, 1⟩, .sitzung⟩] = .ja ∧
    vierteljaehrlichEntschuldigt ⟨2019, 6, 1⟩ [⟨⟨2019, 7, 1⟩, .sitzung⟩, ⟨⟨2019, 10, 1⟩, .sitzung⟩, ⟨⟨2020, 1, 1⟩, .sitzung⟩] = .offen := by
  decide +kernel

/-- **§ 24e Abs 1, 2, 4 und 5:** Lehnt der Vorstand den Bericht ab, braucht ein einzelnes Mitglied Unterstützung, der Vorsitz nicht. Bücher prüfen zwei beauftragte Mitglieder. Eine vorläufige Entbindung gilt, bis die Generalversammlung entscheidet. -/
theorem geng_ueberwachung :
    bericht .einzelnesMitglied .angelegenheitDerGesellschaft true false 3 0 = some .besteht ∧ bericht .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 0 = some .ausgeschlossen ∧ bericht .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 1 = some .besteht ∧
    bericht .einzelnesMitglied .angelegenheitDerGesellschaft false false 3 0 = some .ausgeschlossen ∧ bericht .vorsitzender .beziehungZuKonzernunternehmen true true 3 0 = some .besteht ∧ bericht .einzelnesMitglied .angelegenheitDerGesellschaft true true 3 3 = none ∧
    einsicht .aufsichtsrat = .besteht ∧ einsicht (.betrauteMitglieder 2) = .besteht ∧ einsicht (.betrauteMitglieder 1) = .offen ∧ einsicht (.sachverstaendige true) = .besteht ∧ einsicht (.sachverstaendige false) = .offen ∧ einsicht .ohneAuftrag = .nichtGeregelt ∧
    verpflichtet .ueberwachen = .besteht ∧ verpflichtet .rechnungPruefenUndBerichten = .besteht ∧ verpflichtet (.generalversammlungEinberufen .ja) = .besteht ∧ verpflichtet (.generalversammlungEinberufen .nein) = .nichtGeregelt ∧
    verpflichtet (.nachEntbindungEinberufen true) = .besteht ∧ verpflichtet (.nachEntbindungEinberufen false) = .nichtGeregelt ∧
    vorlaeufigEntbunden (kt 2026 3 2) true false = some true ∧ vorlaeufigEntbunden (kt 2026 3 2) true true = some false ∧ vorlaeufigEntbunden (kt 2026 3 2) false false = some false ∧
    vorlaeufigEntbunden (kt 2008 9 30) true false = none ∧ vorlaeufigEntbunden (kt 2008 10 1) true false = some true := by
  decide

/-- Beispielgrenzen: 100.000 Euro für Beteiligungen, 200.000 für Liegenschaften, 50.000 und 300.000 für Investitionen, 80.000 und 400.000 für Kredite, 10.000 für gewährte Darlehen. -/
def beispielgrenzen : Grenzen := ⟨some 10000000, some 20000000, some 5000000, some 30000000, some 8000000, some 40000000, some 1000000⟩

/-- Keine Grenze festgesetzt. -/
def keineGrenzen : Grenzen := ⟨none, none, none, none, none, none, none⟩

/-- **§ 24e Abs 3:** Prokura braucht immer die Zustimmung, ein Grundstückskauf über der Grenze nur, wenn er nicht zum gewöhnlichen Geschäft gehört. Ohne Grenzen brauchen alle Investitionen die Zustimmung. Beim freiwilligen Aufsichtsrat gilt nur, was angeordnet ist. -/
theorem geng_zustimmung :
    zustimmungNoetig (kt 2026 3 2) .pflicht false beispielgrenzen .prokura = some .besteht ∧ zustimmungNoetig (kt 2026 3 2) .freiwillig false beispielgrenzen .prokura = some .nichtGeregelt ∧ zustimmungNoetig (kt 2026 3 2) .freiwillig true beispielgrenzen .anderes = some .besteht ∧
    zustimmungNoetig (kt 2026 3 2) .pflicht false beispielgrenzen .anderes = some .nichtGeregelt ∧ zustimmungNoetig (kt 2008 9 30) .pflicht false beispielgrenzen .prokura = none ∧ zustimmungNoetig (kt 2008 10 1) .pflicht false beispielgrenzen .prokura = some .besteht ∧
    aufDerListe beispielgrenzen (.liegenschaft .nein 20000001) = .besteht ∧ aufDerListe beispielgrenzen (.liegenschaft .nein 20000000) = .nichtGeregelt ∧ aufDerListe beispielgrenzen (.liegenschaft .ja 20000001) = .nichtGeregelt ∧
    aufDerListe beispielgrenzen (.beteiligungOderBetrieb 10000001) = .besteht ∧ aufDerListe beispielgrenzen (.beteiligungOderBetrieb 10000000) = .nichtGeregelt ∧
    aufDerListe beispielgrenzen (.investition 5000001 30000001) = .besteht ∧ aufDerListe beispielgrenzen (.investition 5000000 30000000) = .nichtGeregelt ∧ aufDerListe beispielgrenzen (.investition 5000001 30000000) = .offen ∧ aufDerListe keineGrenzen (.investition 100 100) = .besteht ∧
    aufDerListe beispielgrenzen (.kreditaufnahme 8000001 40000001) = .besteht ∧ aufDerListe beispielgrenzen (.kreditaufnahme 8000000 40000000) = .nichtGeregelt ∧ aufDerListe keineGrenzen (.kreditaufnahme 100 100) = .besteht ∧
    aufDerListe beispielgrenzen (.kreditvergabe .nein 1000001) = .besteht ∧ aufDerListe beispielgrenzen (.kreditvergabe .nein 1000000) = .nichtGeregelt ∧ aufDerListe beispielgrenzen (.kreditvergabe .ja 1000001) = .nichtGeregelt := by
  decide

/-- **§ 24e Abs 3 Z 3, 7 bis 9 und 11 bis 13, letzter Satz:** Verträge mit Mitgliedern des Aufsichtsrats brauchen die Zustimmung, wenn sie nicht zu den Zweckgeschäften gehören und mehr als geringfügig bezahlt werden. Für Investitionen und Kredite sind Grenzen festzusetzen. -/
theorem geng_zustimmung_personen :
    [Geschaeft.zweigniederlassung, .geschaeftszweig, .geschaeftspolitik, .gewinnbeteiligung].all (fun x => aufDerListe beispielgrenzen x == .besteht) = true ∧
    aufDerListe keineGrenzen (.geschaeftsleiterBestellen true) = .besteht ∧ aufDerListe keineGrenzen (.geschaeftsleiterBestellen false) = .nichtGeregelt ∧
    aufDerListe keineGrenzen (.vertragMitAufsichtsratsmitglied false .ja) = .besteht ∧ aufDerListe keineGrenzen (.vertragMitAufsichtsratsmitglied true .ja) = .nichtGeregelt ∧ aufDerListe keineGrenzen (.vertragMitAufsichtsratsmitglied false .nein) = .nichtGeregelt ∧
    aufDerListe keineGrenzen (.prueferWirdLeitend .ja .nein) = .besteht ∧ aufDerListe keineGrenzen (.prueferWirdLeitend .ja .ja) = .nichtGeregelt ∧ aufDerListe keineGrenzen (.prueferWirdLeitend .nein .nein) = .nichtGeregelt ∧
    beispielgrenzen.vollstaendig = true ∧ keineGrenzen.vollstaendig = false ∧ { beispielgrenzen with beteiligung := none, liegenschaft := none }.vollstaendig = true ∧
    { beispielgrenzen with investitionEinzeln := none }.vollstaendig = false ∧ { beispielgrenzen with investitionImJahr := none }.vollstaendig = false ∧ { beispielgrenzen with kreditaufnahmeEinzeln := none }.vollstaendig = false ∧
    { beispielgrenzen with kreditaufnahmeImJahr := none }.vollstaendig = false ∧ { beispielgrenzen with kreditvergabe := none }.vollstaendig = false := by
  decide

/-- **§ 24e Abs 6 und § 25:** Gegen ein amtierendes Vorstandsmitglied führt der Aufsichtsrat den Prozess, den die Generalversammlung beschlossen hat, gegen ein früheres der Vorstand. Gegen Mitglieder des Aufsichtsrats vertreten gewählte Bevollmächtigte. Jeder Genossenschafter kann beitreten. -/
theorem geng_prozesse :
    prozessvertretung (.gegenVorstandsmitglied true true) = .aufsichtsrat ∧ prozessvertretung (.gegenVorstandsmitglied true false) = .offen ∧ prozessvertretung (.gegenVorstandsmitglied false true) = .vorstand ∧ prozessvertretung (.gegenVorstandsmitglied false false) = .vorstand ∧
    prozessvertretung (.vomVorstandsmitglied false) = .kurator ∧ prozessvertretung (.vomVorstandsmitglied true) = .offen ∧ prozessvertretung .gegenAufsichtsratsmitglied = .gewaehlteBevollmaechtigte ∧
    beitrittZumProzess true = .besteht ∧ beitrittZumProzess false = .nichtGeregelt ∧
    haftet .ja .ja .ja = .besteht ∧ haftet .nein .ja .ja = .nichtGeregelt ∧ haftet .ja .nein .ja = .nichtGeregelt ∧ haftet .ja .ja .nein = .nichtGeregelt ∧ haftet .ja .offen .ja = .offen := by
  decide

end AustrianLawLean.GenG.Aufsichtsrat
