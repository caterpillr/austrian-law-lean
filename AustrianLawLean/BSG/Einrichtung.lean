import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Blutspendeeinrichtungen: Bewilligung, ärztliche Leitung und Anwesenheit eines Arztes (§§ 6, 7, 10, 11a, 14, 28, 28a BSG 1999)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Blutsicherheitsgesetz 1999 (BSG 1999), Gesetzesnummer `10011145`:
§ 6 (`NOR40061665`), § 7 (`NOR40217467`), § 10 (`NOR40061667`), § 11a (`NOR40111105`), § 14 (`NOR40068876`), § 28 (`NOR12143086`), § 28a (`NOR40061672`), § 29 (`NOR40217469`).

Frühere Fassung, gelesen am 25. Dezember 2026: § 7 bis 31. Juli 2019 (`NOR40061666` ab 31. Dezember 2004, `NOR40068875`): Abs 6 und 7
verlangten in jedem Fall einen Arzt, die Ausnahme für mobile Einrichtungen gab es nicht.

Zitat (RIS, geltende Fassung):
* **§ 6 Abs 1 BSG 1999:** „Blut und Blutbestandteile dürfen nur in Blutspendeeinrichtungen, die eine Bewilligung gemäß § 14 dieses
  Bundesgesetzes aufweisen, gewonnen werden.“
* **§ 7 Abs 3 BSG 1999:** „Der ärztliche Leiter und dessen Stellvertreter müssen 1. zur selbständigen Ausübung des ärztlichen Berufes
  in Österreich berechtigt sein, 2. die ihren Aufgaben entsprechenden besonderen Kenntnisse und Fertigkeiten aufweisen und 3. eine
  mindestens zweijährige Tätigkeit in einer Blutspendeeinrichtung absolviert haben.“
* **§ 7 Abs 6 BSG 1999:** „Der Betrieb einer Blutspendeeinrichtung ist nur in Anwesenheit eines zur selbständigen Berufsausübung in
  Österreich berechtigten Arztes, der die hiefür entsprechenden Kenntnisse und Fertigkeiten aufweist, zulässig. Abweichend davon sind
  Vollblutspenden in mobilen Blutspendeeinrichtungen auch ohne Anwesenheit eines Arztes nach Vorgaben eines hiefür qualifizierten und
  zur selbstständigen Berufsausübung in Österreich berechtigten Arztes in Anwesenheit eines hiefür qualifizierten Angehörigen des
  gehobenen Dienstes für Gesundheits- und Krankenpflege (Gesundheits- und Krankenpflegegesetz – GuKG, BGBl. I Nr. 108/1997) zulässig,
  sofern eine unmittelbare Rückfrage bei einem entsprechend ausgebildeten Arzt möglich ist.“
* **§ 7 Abs 7 BSG 1999:** „Die Gewinnung von Blut und von Blutbestandteilen hat unter Beachtung der in den Berufsgesetzen für
  Angehörige von Gesundheitsberufen vorgesehenen Regelungen durch einen zur selbständigen Berufsausübung in Österreich berechtigten
  Arzt zu erfolgen.“ „Abweichend davon kann die Gewinnung von Vollblutspenden in mobilen Blutspendeeinrichtungen auch ohne
  Anwesenheit eines Arztes nach Vorgaben eines hiefür qualifizierten und zur selbstständigen Berufsausübung in Österreich
  berechtigten Arztes durch einen hiefür qualifizierten Angehörigen des gehobenen Dienstes für Gesundheits- und Krankenpflege
  erfolgen.“
* **§ 14 Abs 6 BSG 1999:** „spätestens aber ein Jahr nach Einlangen des Antrages den Bescheid zu erlassen“.
* **§ 28a BSG 1999:** „Personen, die im Zeitpunkt des In-Kraft-Tretens dieses Bundesgesetzes in der Fassung des Bundesgesetzes
  BGBl. I Nr. 168/2004 die Qualifikation eines Leiters einer Blutspendeeinrichtung aufweisen, sind berechtigt, diese Funktion weiterhin
  auszuüben.“

## Rechtsprechung

Suchweg am 25. Dezember 2026: Suchworte ‚Blutsicherheitsgesetz‘ und ‚Blutspendeeinrichtung‘ bei `Justiz`, `Vwgh`, `Vfgh`, `Lvwg` und
`Bvwg` (Rechtssätze bzw. Texte), Norm ‚BSG 1999 § 7‘ beim `Vwgh` (keine Treffer). Die Treffer (LVwG Wien VGW-001/062/8778/2017 und
VGW-001/009/15465/2019/E zum Eigenblut, § 6 Abs 1; BVwG W217 2298757-1 zum GTelG) betreffen keine der hier gelesenen Fragen.

## Geltungsbeginn

§ 29 Abs 1: Das Gesetz ist auf Sachverhalte nach dem 10. März 1999 anzuwenden. § 7 Abs 6 und 7 mit der Ausnahme für mobile
Einrichtungen gilt seit 1. August 2019 (§ 29 Abs 8); die Fassung davor seit 31. Dezember 2004, ältere sind nicht gelesen.
§ 11a gilt seit 22. Jänner 2010 (§ 29 Abs 6, drei Monate nach der Kundmachung). Funktionen mit Stichtag geben davor `none`.

**Frühjahr 2020:** § 2 Abs 1 Z 2 COVID-19-VwBG (BGBl. I Nr. 16/2020) rechnete den 22. März bis 30. April 2020 nicht in Entscheidungsfristen ein und
verlängerte sie außerdem um höchstens sechs Wochen. Berührt das
Jahr des § 14 Abs 6 die Zeit vom 22. März bis 30. April 2020, ist ein sonst verspäteter Bescheid bis zu diesem Ende `offen` (`bescheid_2020`).

## Befunde

* Ohne Arzt darf nur eine **mobile** Einrichtung und nur für **Vollblut** arbeiten, mit anwesender Pflegeperson, ärztlichen Vorgaben
  und möglicher Rückfrage (`ohne_arzt_gdw`). Die Gewinnung durch die Pflegeperson (Abs 7) verlangt die Rückfrage nach dem Wortlaut nicht.
* Vor dem 1. August 2019 gab es die Ausnahme nicht (`ohne_arzt_vor_2019`).
* Die Frist für den Bescheid über die Betriebsbewilligung ist offen, wenn ihr rechnerisches Ende auf einen freien Tag fällt
  (`bescheid_feiertag`).

## Nicht modelliert

* § 11a Abs 1 Satz 2 (Nachweis auf Verlangen), Abs 2 Satz 2 und 3 (Vergewisserung und Verantwortung des Auftraggebers), Abs 4
  (Verantwortlichkeit bleibt) und der zweite Halbsatz des Abs 5: Dass der Auftragnehmer einer Inspektion unterliegt, folgt aus dem
  Gesetz und ist kein Mangel des Vertrags.
* § 6 Abs 2 bis 4 (Ausstattung, Fortbildung, Notfallausrüstung) und § 10 Abs 2 (Inhalt der Qualitätssicherung): Sachanforderungen
  ohne Zahl oder Frist.
* § 7 Abs 1 (Bestellung des Leiters), Abs 4 (Verantwortung), Abs 5 (Erreichbarkeit).
* § 14 Abs 2, 4, 5, 7 und 8, § 15 (Unterlagen), § 16 (nachträgliche Auflagen), § 17 (ein Inhaberwechsel berührt die Bewilligung
  nicht; der Nachfolger meldet ihn unverzüglich).
* Die Zulässigkeit der Aufgabenübertragung an die Pflege nach dem GuKG: Eingabe `pflegeQualifiziert`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 14 BSG 1999: Bewilligung, ärztliche Leitung und ärztliche Anwesenheit, Bescheidfrist | `ohne_arzt_gdw`, `bescheid_feiertag`

namespace AustrianLawLean.BSG.Einrichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)

/-- § 29 Abs 1: Anwendung auf Sachverhalte nach dem 10. März 1999. -/
def anwendbarNach : Datum := { jahr := 1999, monat := 3, tag := 10 }

/-- Beginn der ältesten gelesenen Fassung von § 7 (31. Dezember 2004). -/
def paragraph7Ab : Datum := { jahr := 2004, monat := 12, tag := 31 }

/-- § 29 Abs 8: § 7 Abs 6 und 7 in der Fassung BGBl. I Nr. 92/2019 gelten seit 1. August 2019. -/
def mobilAusnahmeAb : Datum := { jahr := 2019, monat := 8, tag := 1 }

/-- § 6 Abs 1 und § 14 Abs 3: ob die Bewilligungsvoraussetzung erfüllt ist. Gewinnung nur mit Betriebsbewilligung; eine Änderung, die sich auf den Gesundheitsschutz des Spenders oder
die Beschaffenheit des Blutes auswirken kann, braucht ebenfalls eine Bewilligung. `bewilligt` ist die Betriebsbewilligung,
`aenderungKannWirken` die Wertung zur Änderung (`nein`, wenn es keine gibt), `aenderungBewilligt` die Bewilligung der Änderung. -/
def bewilligungGedeckt (bewilligt : Bool) (aenderungKannWirken : Wertung) (aenderungBewilligt : Bool) : Wertung :=
  if !bewilligt then .nein
  else if aenderungBewilligt then .ja
  else match aenderungKannWirken with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- Die Voraussetzungen des § 7 Abs 3 für den Leiter und den Stellvertreter. -/
structure Arzt where
  /-- Z 1: zur selbständigen Ausübung des ärztlichen Berufes in Österreich berechtigt. -/
  selbstaendigBerechtigt : Bool
  /-- Z 2: die den Aufgaben entsprechenden besonderen Kenntnisse und Fertigkeiten. -/
  kenntnisse : Wertung := .offen
  /-- Z 3: Dauer der Tätigkeit in einer Blutspendeeinrichtung in vollen Monaten. -/
  taetigkeitMonate : Nat
  /-- § 28a: Qualifikation eines Leiters bereits am 31. Dezember 2004. Nur für den Leiter. -/
  leiterQualifiziert2004 : Bool
  deriving DecidableEq, Repr

/-- Ob eine Person die Funktion des Leiters ausüben darf. § 28a lässt Altqualifizierte die Funktion „weiterhin“ ausüben; ob er auch
eine fehlende Berufsberechtigung ersetzt, sagt er nicht (`offen`). -/
def alsLeiterGeeignet (a : Arzt) : Wertung :=
  if a.leiterQualifiziert2004 then (if a.selbstaendigBerechtigt then .ja else .offen)
  else if !a.selbstaendigBerechtigt || decide (a.taetigkeitMonate < 24) then .nein
  else a.kenntnisse

/-- Ob eine Person Stellvertreter sein darf (§ 7 Abs 3). § 28a nennt nur den Leiter: Für den Stellvertreter gilt die Altqualifikation
nicht als Ersatz der Voraussetzungen (Lesart, sie bleibt `offen`, wenn die Voraussetzungen nicht vorliegen). -/
def alsStellvertreterGeeignet (a : Arzt) : Wertung :=
  let abs3 : Wertung :=
    if !a.selbstaendigBerechtigt || decide (a.taetigkeitMonate < 24) then .nein else a.kenntnisse
  if a.leiterQualifiziert2004 then (if abs3 == .ja then .ja else .offen) else abs3

/-- Wer in der Einrichtung anwesend ist und wie sie beschaffen ist. -/
structure Anwesenheit where
  /-- Ein zur selbständigen Berufsausübung berechtigter Arzt mit den entsprechenden Kenntnissen ist anwesend. -/
  arztAnwesend : Bool
  /-- Mobile Blutspendeeinrichtung. -/
  mobil : Bool
  /-- Es geht um Vollblutspenden. -/
  vollblut : Bool
  /-- Qualifizierte Angehörige des gehobenen Dienstes für Gesundheits- und Krankenpflege anwesend. -/
  pflegeQualifiziert : Bool
  /-- Vorgaben eines qualifizierten, selbständig berechtigten Arztes liegen vor. -/
  aerztlicheVorgaben : Bool
  /-- Unmittelbare Rückfrage bei einem entsprechend ausgebildeten Arzt ist möglich. -/
  rueckfrageMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 6 Satz 2: die Ausnahme für mobile Einrichtungen. -/
def mobileAusnahme (a : Anwesenheit) : Bool :=
  a.mobil && a.vollblut && a.pflegeQualifiziert && a.aerztlicheVorgaben && a.rueckfrageMoeglich

/-- § 7 Abs 6: ob die Anwesenheitsvoraussetzung für den Betrieb erfüllt ist (andere Voraussetzungen wie die Bewilligung prüft sie nicht); `none` vor der gelesenen Fassung. Vor dem 1. August 2019 nur mit Arzt. -/
def anwesenheitGewahrt (stichtag : Datum) (a : Anwesenheit) : Option Bool :=
  if Datum.lt stichtag paragraph7Ab then none
  else some (a.arztAnwesend || (Datum.le mobilAusnahmeAb stichtag && mobileAusnahme a))

/-- § 7 Abs 7 Satz 2: ob dessen Voraussetzungen für die Gewinnung durch eine Pflegeperson (statt durch einen Arzt) vorliegen. Der
Wortlaut nennt die Rückfrage hier nicht; ob der Betrieb ohne Arzt zulässig ist, richtet sich nach Abs 6 (`anwesenheitGewahrt`). `none` vor der gelesenen Fassung. -/
def pflegeGewinnungGedeckt (stichtag : Datum) (a : Anwesenheit) : Option Bool :=
  if Datum.lt stichtag paragraph7Ab then none
  else some (Datum.le mobilAusnahmeAb stichtag && a.mobil && a.vollblut && a.pflegeQualifiziert && a.aerztlicheVorgaben)

/-- § 28: Am 1. Jänner 1999 anhängige Anträge auf Bewilligung einer Plasmapheresestelle gelten als Anträge auf eine
Blutspendeeinrichtung; die Frist des § 14 Abs 6 läuft ab diesem Tag neu. -/
def inkrafttreten : Datum := { jahr := 1999, monat := 1, tag := 1 }

/-- Beginn der Frist des § 14 Abs 6. `plasmapherese` ist ein nach § 28 übergeleiteter Antrag. `none`, wenn der Antrag vor 1999
eingebracht und nicht übergeleitet ist. -/
def fristbeginn (einlangen : Datum) (plasmapherese : Bool) : Option Datum :=
  if Datum.lt einlangen inkrafttreten then (if plasmapherese then some inkrafttreten else none)
  else some einlangen

/-- Ob ein Bescheid am Tag `bescheid` innerhalb eines Jahres ab `einlangen` erlassen ist (§ 14 Abs 6). Fällt das rechnerische Ende auf
einen freien Tag, ist zwischen dem Tag und dem nächsten Werktag `offen` (Höchstfrist der Behörde); ebenso bis zum verlängerten Ende, wenn die
Frist das Frühjahr 2020 berührt. -/
def bescheidRechtzeitig (einlangen : Datum) (plasmapherese : Bool) (bescheid : Datum) : Option Wertung :=
  (fristbeginn einlangen plasmapherese).map fun b => behoerdenfrist b (b.plusJahre 1) bescheid

/-! ## § 11a: Vertrag über Laboruntersuchungen -/

/-- Ein Mangel des Vertrags nach § 11a. -/
inductive Vertragsmangel where
  | nichtSchriftlich
  | nichtAufliegend
  | verantwortlichkeitenUnklar
  | keinKontrollrecht
  | auftragnehmerOhneBewilligung
  | weitergabeOhneGenehmigung
  deriving DecidableEq, Repr

/-- Der Vertrag über die Laboruntersuchung der Spendereignung. -/
structure Laborvertrag where
  schriftlich : Bool
  /-- Original oder Kopie liegt ständig in der Blutspendeeinrichtung auf. -/
  aufliegend : Bool
  /-- Abs 2 Satz 1: Verantwortlichkeiten klar festgelegt. -/
  verantwortlichkeitenKlar : Wertung := .offen
  /-- Abs 3: Kontrollrecht des Auftraggebers eingeräumt. -/
  kontrollrecht : Bool
  /-- Abs 5: Betriebsbewilligung nach § 63 Abs 1 AMG oder eines anderen EWR-Staates. -/
  auftragnehmerBewilligt : Bool
  /-- Abs 6: Arbeit ohne schriftliche Genehmigung an Dritte weitergegeben. -/
  weitergabeOhneGenehmigung : Bool
  deriving DecidableEq, Repr

/-- § 11a gilt seit 22. Jänner 2010 (§ 29 Abs 6). -/
def paragraph11aAb : Datum := { jahr := 2010, monat := 1, tag := 22 }

/-- Die feststehenden Mängel; `none` vor § 11a. Eine offene Wertung zu den Verantwortlichkeiten ist kein feststehender Mangel. -/
def festgestellteVertragsmaengel (stichtag : Datum) (v : Laborvertrag) : Option (List Vertragsmangel) :=
  if Datum.lt stichtag paragraph11aAb then none
  else some (
    (if v.schriftlich then [] else [.nichtSchriftlich]) ++
    (if v.aufliegend then [] else [.nichtAufliegend]) ++
    (if v.verantwortlichkeitenKlar == .nein then [.verantwortlichkeitenUnklar] else []) ++
    (if v.kontrollrecht then [] else [.keinKontrollrecht]) ++
    (if v.auftragnehmerBewilligt then [] else [.auftragnehmerOhneBewilligung]) ++
    (if v.weitergabeOhneGenehmigung then [.weitergabeOhneGenehmigung] else []))

/-- Ein Vertrag ohne Mangel. -/
def musterVertrag : Laborvertrag :=
  { schriftlich := true, aufliegend := true, verantwortlichkeitenKlar := .ja, kontrollrecht := true,
    auftragnehmerBewilligt := true, weitergabeOhneGenehmigung := false }

/-- § 10 Abs 1 Satz 2: Die Bestandteile des Qualitätssicherungssystems sind mindestens einmal jährlich oder bei Bedarf auf den neuesten
Stand zu bringen; seit 31. Dezember 2004. Zwei Lesarten zum Jahr (zwölf Monate oder Kalenderjahr): innerhalb von zwölf Monaten `ja`,
nach dem Ende des folgenden Kalenderjahres `nein`, dazwischen `offen`. `bedarf` ist der Bedarf an einer früheren Änderung seit der
letzten Aktualisierung. `none` auch für einen Stichtag vor der letzten Aktualisierung. -/
def qsAktuell (stichtag letzte : Datum) (bedarf : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph7Ab || Datum.lt stichtag letzte then none
  else
    let jahr : Wertung :=
      if Datum.le stichtag (letzte.plusJahre 1) then .ja
      else if letzte.jahr + 1 < stichtag.jahr then .nein
      else .offen
    some (jahr.und bedarf.nicht)

/-! ## Sätze -/

/-- Ohne Arzt ist der Betrieb ab August 2019 genau dann zulässig, wenn die Ausnahme für mobile Einrichtungen greift. -/
theorem ohne_arzt_gdw (s : Datum) (a : Anwesenheit) (hs : Datum.lt s paragraph7Ab = false)
    (h2 : Datum.le mobilAusnahmeAb s = true) (h : a.arztAnwesend = false) :
    anwesenheitGewahrt s a = some (mobileAusnahme a) := by
  simp [anwesenheitGewahrt, hs, h2, h]

/-- Vor dem 1. August 2019 war der Betrieb ohne Arzt nie zulässig. -/
theorem ohne_arzt_vor_2019 (s : Datum) (a : Anwesenheit) (hs : Datum.lt s paragraph7Ab = false)
    (h2 : Datum.le mobilAusnahmeAb s = false) (h : a.arztAnwesend = false) : anwesenheitGewahrt s a = some false := by
  simp [anwesenheitGewahrt, hs, h2, h]

/-- Die mobile Vollblutspende mit Pflegeperson, ärztlichen Vorgaben und Rückfrage: am 1. August 2019 zulässig, am Tag davor nicht. -/
theorem bsg_mobil_grenze :
    anwesenheitGewahrt ⟨2019, 8, 1⟩ ⟨false, true, true, true, true, true⟩ = some true ∧
    anwesenheitGewahrt ⟨2019, 7, 31⟩ ⟨false, true, true, true, true, true⟩ = some false ∧
    anwesenheitGewahrt ⟨2004, 12, 30⟩ ⟨true, false, true, false, false, false⟩ = none := by decide

/-- Fehlt eine der fünf Voraussetzungen, ist der Betrieb ohne Arzt unzulässig (mobil, Vollblut, Pflege, Vorgaben, Rückfrage). -/
theorem mobil_alle_noetig :
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, false, true, true, true, true⟩ = some false ∧
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, false, true, true, true⟩ = some false ∧
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, true, false, true, true⟩ = some false ∧
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, true, true, false, true⟩ = some false ∧
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, false⟩ = some false := by decide

/-- Die Gewinnung durch die Pflege verlangt keine Rückfrage (§ 7 Abs 7), der Betrieb schon (Abs 6). -/
theorem rueckfrage_nur_beim_betrieb :
    pflegeGewinnungGedeckt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, false⟩ = some true ∧
    anwesenheitGewahrt ⟨2026, 12, 25⟩ ⟨false, true, true, true, true, false⟩ = some false := by decide

/-- Die Zwei-Jahres-Grenze: 23 Monate genügen nicht, 24 genügen (§ 7 Abs 3 Z 3). -/
theorem leiter_monatsgrenze :
    alsLeiterGeeignet ⟨true, .ja, 23, false⟩ = .nein ∧ alsLeiterGeeignet ⟨true, .ja, 24, false⟩ = .ja ∧
    alsLeiterGeeignet ⟨false, .ja, 120, false⟩ = .nein ∧ alsLeiterGeeignet ⟨true, .offen, 24, false⟩ = .offen := by decide

/-- Die Altqualifikation von 2004 trägt den Leiter, für den Stellvertreter bleibt sie offen (§ 28a). -/
theorem alt_leiter :
    alsLeiterGeeignet ⟨true, .ja, 0, true⟩ = .ja ∧ alsLeiterGeeignet ⟨false, .nein, 0, true⟩ = .offen ∧ alsStellvertreterGeeignet ⟨true, .ja, 0, true⟩ = .offen ∧
    alsStellvertreterGeeignet ⟨true, .ja, 24, false⟩ = .ja ∧ alsStellvertreterGeeignet ⟨true, .ja, 23, false⟩ = .nein := by decide

/-- Ohne Bewilligung keine Gewinnung; eine wirkende Änderung ohne Bewilligung verbietet sie, eine offene Wirkung bleibt offen. -/
theorem bsg_bewilligung_faelle :
    bewilligungGedeckt false .nein true = .nein ∧ bewilligungGedeckt true .nein false = .ja ∧
    bewilligungGedeckt true .ja false = .nein ∧ bewilligungGedeckt true .ja true = .ja ∧
    bewilligungGedeckt true .offen false = .offen := by decide

/-- § 14 Abs 6: Das Jahr ab 24. Dezember 2025 endet am 24. Dezember 2026, danach ist es offen bis zum nächsten Werktag (§ 33 Abs 2 AVG:
der 25. und 26. sind Feiertage, der 27. ein Sonntag). -/
theorem bescheid_feiertag :
    bescheidRechtzeitig ⟨2025, 12, 24⟩ false ⟨2026, 12, 24⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2025, 12, 24⟩ false ⟨2026, 12, 28⟩ = some .offen ∧
    bescheidRechtzeitig ⟨2025, 12, 24⟩ false ⟨2026, 12, 29⟩ = some .nein := by decide +kernel

/-- Antrag vom 23. April 2019: Das Jahr endet am 23. April 2020 und berührt das Frühjahr 2020; bis zum 14. Juli 2020 ist offen, ob der Bescheid
rechtzeitig ist, danach ist er verspätet. Das Jahr ab dem 4. Mai 2020 ist nicht berührt. -/
theorem bescheid_2020 :
    bescheidRechtzeitig ⟨2019, 4, 23⟩ false ⟨2020, 4, 23⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2019, 4, 23⟩ false ⟨2020, 7, 14⟩ = some .offen ∧
    bescheidRechtzeitig ⟨2019, 4, 23⟩ false ⟨2020, 7, 15⟩ = some .nein ∧
    bescheidRechtzeitig ⟨2020, 5, 4⟩ false ⟨2021, 5, 5⟩ = some .nein := by decide +kernel

/-- § 28: Der übergeleitete Antrag von 1998 beginnt 1999 neu; ein anderer Antrag von 1998 hat keine Frist im Modell. -/
theorem plasmapherese_neubeginn :
    fristbeginn ⟨1998, 6, 1⟩ true = some ⟨1999, 1, 1⟩ ∧ fristbeginn ⟨1998, 6, 1⟩ false = none ∧
    fristbeginn ⟨1999, 1, 1⟩ false = some ⟨1999, 1, 1⟩ := by decide

/-- Der Mustervertrag hat keinen Mangel; fehlt das Kontrollrecht, nennt das Ergebnis genau diesen; davor gibt es § 11a nicht. -/
theorem vertrag_grenze :
    festgestellteVertragsmaengel ⟨2010, 1, 22⟩ musterVertrag = some [] ∧
    festgestellteVertragsmaengel ⟨2010, 1, 22⟩ { musterVertrag with kontrollrecht := false } = some [.keinKontrollrecht] ∧
    festgestellteVertragsmaengel ⟨2010, 1, 21⟩ musterVertrag = none ∧
    festgestellteVertragsmaengel ⟨2026, 1, 1⟩ ⟨false, false, .nein, false, false, true⟩ =
      some [.nichtSchriftlich, .nichtAufliegend, .verantwortlichkeitenUnklar, .keinKontrollrecht,
        .auftragnehmerOhneBewilligung, .weitergabeOhneGenehmigung] ∧
    festgestellteVertragsmaengel ⟨2026, 1, 1⟩ { musterVertrag with verantwortlichkeitenKlar := .offen } = some [] := by decide

/-- Grenzen des Stichtags: am Tag der letzten Aktualisierung aktuell, davor und vor der gelesenen Fassung keine Antwort. -/
theorem bsg_qs_stichtag :
    qsAktuell ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ .nein = some .ja ∧ qsAktuell ⟨2026, 2, 28⟩ ⟨2026, 3, 1⟩ .nein = none ∧
      qsAktuell ⟨2004, 12, 31⟩ ⟨2004, 12, 1⟩ .nein = some .ja ∧ qsAktuell ⟨2004, 12, 30⟩ ⟨2004, 12, 1⟩ .nein = none := by
  decide

/-- Aktualisierung des Qualitätssystems: bis zum Jahrestag ja, bis Ende des Folgejahres offen, danach nein; ein Bedarf verlangt sie sofort. -/
theorem qs_grenze :
    qsAktuell ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ .nein = some .ja ∧ qsAktuell ⟨2026, 3, 2⟩ ⟨2025, 3, 1⟩ .nein = some .offen ∧
    qsAktuell ⟨2026, 12, 31⟩ ⟨2025, 3, 1⟩ .nein = some .offen ∧ qsAktuell ⟨2027, 1, 1⟩ ⟨2025, 3, 1⟩ .nein = some .nein ∧
    qsAktuell ⟨2025, 4, 1⟩ ⟨2025, 3, 1⟩ .ja = some .nein ∧ qsAktuell ⟨2025, 4, 1⟩ ⟨2025, 3, 1⟩ .offen = some .offen := by decide

end AustrianLawLean.BSG.Einrichtung
