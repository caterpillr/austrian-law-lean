import AustrianLawLean.KHVG.Versicherungssumme
import AustrianLawLean.KHVG.Obliegenheit

/-!
# Versicherungspflicht, Direktanspruch des Geschädigten und Regress (§ 59 KFG; §§ 24, 26, 27, 29 KHVG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. KHVG 1994, Gesetzesnummer 10012323:
§ 24 (`NOR12156063`), § 26 (`NOR12154650`), § 27 (`NOR12154651`), § 29 (`NOR12154653`). KFG 1967 § 59
(`NOR40277036`).

Zitate:
* **§ 59 Abs 1 KFG:** „Eine den Vorschriften des Kraftfahrzeug-Haftpflichtversicherungsgesetzes 1994,
  BGBl. Nr. 651/1994 (KHVG 1994), in der jeweils geltenden Fassung entsprechende
  Kraftfahrzeug-Haftpflichtversicherung, auf die österreichisches Recht anzuwenden ist, muß bei einem
  zum Betrieb dieses Versicherungszweiges in Österreich berechtigten Versicherer bestehen a) für
  Kraftfahrzeuge und Anhänger, die zum Verkehr zugelassen sind (§§ 37 bis 39), b) für Probefahrten
  (§ 45), c) für Überstellungsfahrten (§ 46).“
* **§ 59 Abs 2 KFG** (Auszug): „Fahrzeuge im Besitz des Bundes, der Länder, der Gemeindeverbände, der
  Ortsgemeinden mit mehr als 50 000 Einwohnern, [...] sind von der im Abs. 1 angeführten
  Versicherungspflicht ausgenommen. Diese Fahrzeugbesitzer haben bei Schäden, für die ohne die
  eingeräumte Ausnahme eine Kraftfahrzeug-Haftpflichtversicherung zu bestehen hätte, für Personen, die
  mit ihrem Willen beim Betriebe des Fahrzeuges tätig sind, in gleicher Weise und in gleichem Umfang
  einzutreten wie ein Haftpflichtversicherer [...]. Diese Verpflichtung entfällt, wenn die befreiten
  Fahrzeugbesitzer eine Kraftfahrzeug-Haftpflichtversicherung abgeschlossen haben.“
* **§ 24 Abs 1 KHVG:** „Ist der Versicherer von der Verpflichtung zur Leistung dem Versicherungsnehmer
  gegenüber ganz oder teilweise frei, so bleibt gleichwohl seine Verpflichtung in Ansehung des Dritten
  bestehen.“
* **§ 24 Abs 2 KHVG:** „Ein Umstand, der das Nichtbestehen oder die Beendigung des
  Versicherungsverhältnisses zur Folge hat, wirkt in Ansehung des Dritten erst nach Ablauf von drei
  Monaten, nachdem der Versicherer diesen Umstand gemäß § 61 Abs. 4 KFG 1967 angezeigt hat. Das gleiche
  gilt, wenn das Versicherungsverhältnis durch Zeitablauf endet. Der Lauf der Frist beginnt nicht vor
  der Beendigung des Versicherungsverhältnisses.“
* **§ 24 Abs 3 KHVG:** „Die Leistungspflicht des Versicherers beschränkt sich auf den den Vorschriften
  dieses Bundesgesetzes entsprechenden Umfang. Sie besteht nicht, insoweit ein anderer
  Haftpflichtversicherer zur Leistung verpflichtet ist.“
* **§ 24 Abs 4 und 5 KHVG:** „(4) Soweit der Versicherer den Dritten auf Grund des Abs. 1 oder 2
  befriedigt, geht die Forderung des Dritten gegen den Versicherungsnehmer auf ihn über. Der Übergang
  kann nicht zum Nachteil des Dritten geltend gemacht werden. (5) Die §§ 158c und 158f des
  Versicherungsvertragsgesetzes 1958 sind nicht anzuwenden.“
* **§ 26 KHVG:** „Der geschädigte Dritte kann den ihm zustehenden Schadenersatzanspruch im Rahmen des
  betreffenden Versicherungsvertrages auch gegen den Versicherer geltend machen. Der Versicherer und
  der ersatzpflichtige Versicherte haften als Gesamtschuldner.“
* **§ 27 Abs 1 KHVG:** „Der Schadenersatzanspruch des geschädigten Dritten gegen den Versicherer
  unterliegt der gleichen Verjährung wie der Schadenersatzanspruch gegen den ersatzpflichtigen
  Versicherten. Die Verjährung beginnt mit dem Zeitpunkt, mit dem die Verjährung des
  Schadenersatzanspruches gegen den ersatzpflichtigen Versicherten beginnt, endet jedoch spätestens
  zehn Jahre nach dem Schadenereignis.“
* **§ 27 Abs 2 Satz 1 KHVG:** „Ist der Schadenersatzanspruch des geschädigten Dritten dem Versicherer
  gemeldet worden, so ist die Verjährung bis zur Zustellung einer schriftlichen Erklärung des
  Versicherers, daß er den Schadenersatzanspruch ablehnt, gehemmt.“
* **§ 29 Abs 1 Satz 1 KHVG:** „Der geschädigte Dritte, der seinen Schadenersatzanspruch gegen den
  ersatzpflichtigen Versicherten oder gegen den Versicherer geltend machen will, hat diesem das
  Schadenereignis binnen vier Wochen von dem Zeitpunkt an schriftlich anzuzeigen, zu dem er von der
  Person des Versicherers Kenntnis erhalten hat oder erhalten hätte müssen.“
* **§ 29 Abs 3 Satz 1 KHVG:** „Verletzt der geschädigte Dritte die Pflichten gemäß Abs. 1 und 2, so
  beschränkt sich die Haftung des Versicherers auf den Betrag, den er auch bei gehöriger Erfüllung der
  Pflichten zu leisten gehabt hätte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KHVG §26" --gericht Justiz` (OGH, 7 Treffer) und `"VersVG §158c"`.
* **OGH RS0121052:** »Der Direktanspruch gegen den Haftpflichtversicherer gemäß § 26 KHVG beruht auf
  einem gesetzlichen Schuldbeitritt, der nicht zu einer Rechtsnachfolge im Sinn des § 52 ASGG führt.«
* **OGH RS0130396:** »Ein ausgleichsberechtigter Mitschädiger ist kein ‚geschädigter Dritter‘ iSd § 26
  KHVG. Ihm steht kein Direktanspruch gegen den Haftpflichtversicherer des Ausgleichspflichtigen zu.«
* **OGH RS0134597:** »Wenn zwischen der Halterin des Kfz und der beklagten Versicherung kein
  Versicherungsvertrag iSd § 1 KHVG, sondern (lediglich) eine Betriebshaftpflichtversicherung besteht,
  kann sich der Kläger damit nicht auf das gegenüber dem Kraftfahrzeughaftpflichtversicherer
  bestehende Direktklagerecht nach § 26 KHVG berufen.«
* **OGH RS0097968:** »Die Bindungswirkung des Strafurteils erstreckt sich nicht auf den
  Haftpflichtversicherer, der im Strafprozess kein rechtliches Gehör hatte.« (Nicht modelliert.)
* **OGH RS0080526** (zu § 24 Abs 1 KHVG, Auszug): »Der Dritte erwirbt die Rechte aus § 158 c VersVG
  schon zu einer Zeit, in der die Haftung des Versicherers noch gar nicht entstanden ist, wie etwa bei
  Nichtzahlung der ersten Prämie.« (Zum allgemeinen Regime des VersVG; im KHVG selbst ist § 158c nach
  § 24 Abs 5 nicht anzuwenden, das Modell folgt dem Wortlaut des § 24.)

Zu §§ 27 und 29 (RIS-Webabfrage Justiz, 24. Dezember 2026): Norm „KHVG 1994 §27“ 4 Rechtssätze (RS0080149, RS0065855,
RS0102109, RS0119627), alle zur Hemmung nach Abs 2 bzw. § 12 VersVG, keiner zum Fristende oder zur Zehnjahresgrenze (mit den
Suchworten ‚zehn Jahre‘ 0 Treffer). Norm „KHVG 1994 §29“ 0, „KHVG §29“ 1 Rechtssatz (RS0130909, Verhältnis zur Anzeige nach
§ 18 EKHG), keiner zur Berechnung der vier Wochen.

## Befunde

* **Leistungsfreiheit ändert für den Geschädigten nichts (`leistungsfreiheit_aendert_nichts`):** Wie
  immer der Versicherer im Innenverhältnis von der Leistung frei ist, der Geschädigte erhält vom
  Versicherer dasselbe: den Schaden, höchstens bis zur Versicherungssumme (§ 24 Abs 1, Abs 3).
* **Beendigung wirkt gegenüber dem Geschädigten erst drei Monate nach der Anzeige
  (`schaden_in_nachfrist_gedeckt`, `frist_beginnt_nicht_vor_beendigung`, `ohne_anzeige_bleibt_deckung`):**
  Die Dreimonatsfrist beginnt mit der Anzeige, aber nicht vor der Beendigung (liegt die Beendigung nach
  der Anzeige, laufen die drei Monate erst ab ihr); ohne Anzeige nach § 61 Abs 4 KFG läuft sie nicht und
  der Versicherer bleibt dem Dritten gegenüber verpflichtet.
* **Der Versicherer zahlt nie über die Summe (`zahlung_hoechstens_summe_und_schaden`) und der Rest bleibt
  beim Ersatzpflichtigen (`rest_beim_versicherten`):** Wegen der Gesamtschuld (§ 26 Satz 2) kann der
  Geschädigte den Rest über der Versicherungssumme vom Versicherten verlangen.
* **Regress nur im Rahmen von § 7 und gegen den Verursacher (`regress_hoechstens_deckel`,
  `regress_nie_mehr_als_gezahlt`):** Was der Versicherer an den Dritten zahlt, obwohl er dem
  Versicherungsnehmer gegenüber frei ist, kann er höchstens bis zur Leistungsfreiheit (11 000 Euro je
  Obliegenheit, 22 000 Euro je Versicherungsfall) zurückfordern.
* **Verjährung (`verjaehrung_hoechstens_zehn_jahre`, `verjaehrung_samstag_am_montag`, `verjaehrung_covid_offen`):** Ohne
  Hemmung endet die Verjährung des Anspruchs gegen den Versicherer spätestens mit dem zehnten Jahrestag des Schadenereignisses,
  auch wenn die Frist gegen den Versicherten später endet; ist der Jahrestag ein freier Tag, mit dem nächsten Werktag
  (Annahme 5). Lief die Frist im Frühjahr 2020, ist offen, ob sie sich um bis zu 40 Tage verlängert.
* **Anzeige über das Wochenende (`anzeige_freie_tage`):** Endet die Vierwochenfrist des § 29 Abs 1 an einem freien Tag, genügt
  die Anzeige am nächsten Werktag.

**Annahmen:** (1) Beträge in ganzen Cent, Zeitpunkte als Tagesnummern oder Datum wie in `AVG.Fristen`.
(2) „erst nach Ablauf von drei Monaten“ wird als: bis einschließlich des Tags, an dem drei Monate
nach der Anzeige abgelaufen sind (`plusMonate anzeige 3`), gelesen; tagesgenaue Fristberechnung ist
nicht modelliert (Lesart, keine Rechtsprechung abgefragt). (3) Ob der Versicherte „ersatzpflichtig“ ist
und wie hoch der Schadenersatz ist, geben die Haftungsmodule (`EKHG`, `ABGB`) vor; hier ist der Betrag
ein Parameter. (4) Die Verjährungsfrist gegen den Versicherten wird als Tagesnummer übergeben.
(5) **Freie Tage (Issue #932):** Die Anzeigefrist des § 29 Abs 1 und die Höchstfrist des § 27 Abs 1 rechnet das Modell mit
`Regel.zivilrecht` (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, Belege im Kopf von `Grundlagen.Fristende`) und dem Kalender des § 7 Abs 2
ARG; am Karfreitag bleiben zwei Ergebnisse. Die Nachfrist des § 24 Abs 2 ist ein Zeitablauf, an dem keine Handlung hängt: Sie
bleibt beim rechnerischen Tag (Lesart; Gegenlesart: auch sie endet erst am nächsten Werktag, dann wäre der Dritte an diesem Tag
noch gedeckt). Die Zehnjahresgrenze ist ohne die Hemmung nach § 27 Abs 2 gerechnet (`gehemmtAm` ist getrennt); ob eine
Hemmung (auch eine gegenüber dem Versicherten oder eine Unterbrechung, § 27 Abs 2 letzter Satz) auch diese Grenze
hinausschiebt, rechnet das Modell nicht. Die COVID-Hemmung 2020 ist als offen geführt (`covidLaeuft`). Alle Daten ab dem Jahr 2000; §§ 27 und 29 stehen seit
1. September 1994 in der geltenden Fassung.

## Nicht modelliert

* Die unverzügliche Anzeige der gerichtlichen Geltendmachung gegen den Versicherten (§ 29 Abs 1 Satz 2) und die
  Verpflichtungen des Versicherers binnen drei Monaten (§ 29a).

* Ersatz durch den Verkehrsopfer-Entschädigungsfonds (VOEG), wenn kein Versicherungsschutz besteht:
  Das Modell sagt dann ausdrücklich `keinVersicherungsschutz`, nicht „kein Anspruch“.
* Das Zusammentreffen mehrerer Geschädigter bei erschöpfter Versicherungssumme, Rentenkapitalwert (§ 10),
  die Pflichten des Geschädigten nach § 29 Abs 2 bis 5 (Auskunft, Vergleich, Anerkenntnis), § 28
  (Urteilswirkung), Ausnahmen nach § 24 Abs 3 Satz 2 (anderer Haftpflichtversicherer), die
  Verwaltungsstrafen bei fehlender Versicherung (§ 134 KFG) und § 59 Abs 3 KFG.
* Der Regress bei Beendigung des Versicherungsverhältnisses nach § 24 Abs 2 (der Forderungsübergang
  nach Abs 4 gilt, die Höhe wird hier nur über die Leistungsfreiheit des § 7 begrenzt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 59 KFG, §§ 24, 26, 27, 29 KHVG, OGH RS0121052, RS0130396, RS0134597 | `leistungsfreiheit_aendert_nichts`, `zahlung_hoechstens_summe_und_schaden`, `schaden_in_nachfrist_gedeckt`, `ohne_anzeige_bleibt_deckung`, `regress_hoechstens_deckel`, `verjaehrung_hoechstens_zehn_jahre`, `verjaehrung_samstag_am_montag`, `anzeige_freie_tage`, `verjaehrung_covid_offen`

namespace AustrianLawLean.KHVG.Direktanspruch

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender)

/-! ## Versicherungspflicht (§ 59 KFG) -/

/-- Folge der Prüfung der Versicherungspflicht. -/
inductive Pflicht where
  /-- Es muss eine Kfz-Haftpflichtversicherung bestehen (§ 59 Abs 1 KFG). -/
  | versicherungspflicht
  /-- Befreit nach § 59 Abs 2 KFG, aber mit Eintrittspflicht für die beim Betrieb tätigen Personen,
      solange keine Versicherung abgeschlossen ist. -/
  | befreitMitEintrittspflicht
  /-- Befreit, und die Versicherung wurde freiwillig abgeschlossen: Eintrittspflicht entfällt. -/
  | befreitVersichert
  /-- Weder zugelassen noch Probe- oder Überstellungsfahrt: § 59 Abs 1 KFG verlangt nichts (andere
      Fahrzeuge: nicht modelliert). -/
  | nichtVonAbs1Erfasst
  deriving DecidableEq, Repr

/-- § 59 Abs 1 und 2 KFG: Versicherungspflicht für zugelassene Fahrzeuge, Probefahrten und
    Überstellungsfahrten, außer für befreite Fahrzeugbesitzer (`befreit`; Bund, Länder,
    Gemeindeverbände, Ortsgemeinden über 50 000 Einwohner usw.). -/
def pflicht (zugelassen probefahrt ueberstellung befreit abgeschlossen : Bool) : Pflicht :=
  if !(zugelassen || probefahrt || ueberstellung) then .nichtVonAbs1Erfasst
  else if befreit then (if abgeschlossen then .befreitVersichert else .befreitMitEintrittspflicht)
  else .versicherungspflicht

/-! ## Der Direktanspruch des Geschädigten (§§ 24, 26) -/

/-- Ergebnis des Anspruchs des Geschädigten gegen den Versicherer. „Kein Versicherungsschutz“ ist nicht
    „kein Anspruch“: Der Geschädigte bleibt gegen den Ersatzpflichtigen und gegebenenfalls den
    Entschädigungsfonds anspruchsberechtigt (nicht modelliert). -/
inductive Anspruch where
  /-- Der Versicherer haftet dem Geschädigten bis zu dem Betrag (Cent). -/
  | versichererHaftetBis (betrag : Nat)
  /-- Im Verhältnis zum Geschädigten besteht kein Versicherungsschutz (mehr). -/
  | keinVersicherungsschutz
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Satz 1 und 3: Der Beginn der Dreimonatsfrist ist der spätere der beiden Zeitpunkte:
    die Anzeige nach § 61 Abs 4 KFG und die Beendigung („Der Lauf der Frist beginnt nicht vor der
    Beendigung des Versicherungsverhältnisses“). -/
def fristBeginn (beendetAm anzeige : Datum) : Datum :=
  if beendetAm.toTag ≤ anzeige.toTag then anzeige else beendetAm

/-- § 24 Abs 2: Der Tag, bis zu dem eine Beendigung des Versicherungsverhältnisses dem Dritten
    gegenüber noch nicht wirkt: drei Monate ab dem Beginn der Frist (`fristBeginn`: Anzeige nach
    § 61 Abs 4 KFG, aber nicht vor der Beendigung). Ohne Anzeige (`none`) wirkt die Beendigung nie. -/
def nachfristEnde (beendetAm : Datum) (anzeige : Option Datum) : Option Tag :=
  match anzeige with
  | none => none
  | some a => some (plusMonate (fristBeginn beendetAm a) 3).toTag

/-- Besteht dem Dritten gegenüber am Schadenstag noch Versicherungsschutz? Das ist der Fall, wenn das
    Versicherungsverhältnis nicht beendet ist (`beendetAm = none`), vor der Beendigung oder in der
    Nachfrist des § 24 Abs 2 (Lesart: bis einschließlich zum Fristende, siehe Annahmen). -/
def deckungGegenueberDrittem (beendetAm : Option Datum) (anzeige : Option Datum) (schadenstag : Tag) :
    Bool :=
  match beendetAm with
  | none => true
  | some b => decide (schadenstag < b.toTag) ||
      (match nachfristEnde b anzeige with
       | none => true
       | some ende => decide (schadenstag ≤ ende))

/-- § 24 Abs 1 und 3, § 26: Der Anspruch des Geschädigten gegen den Versicherer: der Schaden bis zur
    Versicherungssumme, sofern dem Dritten gegenüber Versicherungsschutz besteht. Die Leistungsfreiheit
    gegenüber dem Versicherungsnehmer (`leistungsfrei`) spielt keine Rolle (Abs 1). -/
def anspruch (leistungsfrei deckung : Bool) (schaden summe : Nat) : Anspruch :=
  let _ := leistungsfrei
  if deckung then .versichererHaftetBis (min schaden summe) else .keinVersicherungsschutz

/-- Befund (§ 24 Abs 1): Die Leistungsfreiheit gegenüber dem Versicherungsnehmer ändert den Anspruch
    des Geschädigten nicht. -/
theorem leistungsfreiheit_aendert_nichts (l1 l2 d : Bool) (schaden summe : Nat) :
    anspruch l1 d schaden summe = anspruch l2 d schaden summe := rfl

/-- Befund (§ 26, § 24 Abs 3): Der Versicherer haftet nie für mehr als den Schaden und nie für mehr als
    die Versicherungssumme. -/
theorem zahlung_hoechstens_summe_und_schaden (l d : Bool) (schaden summe n : Nat)
    (h : anspruch l d schaden summe = .versichererHaftetBis n) : n ≤ schaden ∧ n ≤ summe := by
  unfold anspruch at h
  split at h
  · cases h; exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · cases h

/-- Gesamtschuld (§ 26 Satz 2): Was der Versicherer zahlt, mindert die Schuld des Versicherten; der Rest
    über der Versicherungssumme bleibt bei ihm. -/
def restBeimVersicherten (schaden gezahlt : Nat) : Nat := schaden - gezahlt

/-- Befund (§ 26): Zahlung des Versicherers und Rest des Ersatzpflichtigen ergeben den Schaden. -/
theorem rest_beim_versicherten (schaden summe : Nat) :
    min schaden summe + restBeimVersicherten schaden (min schaden summe) = schaden := by
  unfold restBeimVersicherten
  omega

/-- Befund (§ 24 Abs 2): Ein Schaden innerhalb der Nachfrist (bis drei Monate nach der Anzeige, aber
    gerechnet erst ab der Beendigung, wenn diese später liegt) ist dem Dritten gegenüber gedeckt. -/
theorem schaden_in_nachfrist_gedeckt (b a : Datum) (t : Tag)
    (h : t ≤ (plusMonate (fristBeginn b a) 3).toTag) :
    deckungGegenueberDrittem (some b) (some a) t = true := by
  simp only [deckungGegenueberDrittem, nachfristEnde]
  by_cases hb : t < b.toTag
  · simp [hb]
  · simp [hb, h]

/-- Befund (§ 24 Abs 2 Satz 3): Die Frist beginnt nicht vor der Beendigung und nicht vor der Anzeige. -/
theorem frist_beginnt_nicht_vor_beendigung (b a : Datum) :
    b.toTag ≤ (fristBeginn b a).toTag ∧ a.toTag ≤ (fristBeginn b a).toTag := by
  by_cases h : b.toTag ≤ a.toTag
  · simp [fristBeginn, h]
  · have h' : a.toTag ≤ b.toTag := Nat.le_of_lt (Nat.lt_of_not_le h)
    simp [fristBeginn, h, h']

/-- Befund (§ 24 Abs 2 Satz 3): Ohne Anzeige beginnt die Frist nicht zu laufen: Der Versicherer bleibt dem
    Dritten gegenüber verpflichtet, wie lange die Beendigung auch zurückliegt. -/
theorem ohne_anzeige_bleibt_deckung (b : Datum) (t : Tag) :
    deckungGegenueberDrittem (some b) none t = true := by
  simp [deckungGegenueberDrittem, nachfristEnde]

/-! ## Regress (§ 24 Abs 4, § 11 Abs 3, § 7) -/

/-- Regress des Versicherers nach § 24 Abs 4: Er geht höchstens in Höhe der Leistungsfreiheit
    (`grenze`, siehe `KHVG.Obliegenheit`) und nie über das Gezahlte vor, und nur gegen einen Versicherten,
    der die Leistungsfreiheit herbeigeführt hat (§ 11 Abs 3, `herbeigefuehrt`). -/
def regress (gezahlt grenze : Nat) (herbeigefuehrt : Bool) : Nat :=
  if Obliegenheit.regressGegen herbeigefuehrt then min gezahlt grenze else 0

/-- Befund (§ 7, § 24 Abs 4): Der Regress übersteigt nie das Gezahlte. -/
theorem regress_nie_mehr_als_gezahlt (g r : Nat) (h : Bool) : regress g r h ≤ g := by
  unfold regress
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Befund (§ 7 Abs 1): Mit der Grenze aus den Verletzungen eines Versicherungsfalls (`gedeckelt`) kann
    der Regress nie mehr als 22 000 Euro betragen. -/
theorem regress_hoechstens_deckel (g : Nat) (einzeln : List Nat) (h : Bool) :
    regress g (Obliegenheit.gedeckelt einzeln) h ≤ 2200000 := by
  unfold regress
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Obliegenheit.regress_hoechstens_22000 einzeln)
  · exact Nat.zero_le _

/-! ## Verjährung (§ 27) und Anzeige des Geschädigten (§ 29) -/

/-- Lief die Zehnjahresfrist in der Zeit vom 22. März bis 30. April 2020, in der § 2 1. COVID-19-JuBG den Fortlauf von Fristen
    zur Anrufung eines Gerichts hemmte? -/
def covidLaeuft (schadenereignis : Datum) : Bool :=
  decide (schadenereignis.toTag < tagNr 2020 4 30 ∧ tagNr 2020 3 21 ≤ (plusJahre schadenereignis 10).toTag)

/-- § 2 1. COVID-19-JuBG: Tage, um die eine seit dem Schadenereignis laufende Frist höchstens länger wird: die Tage vom 22. März
    bis 30. April 2020, die nach dem Schadenereignis liegen (also höchstens 40). -/
def covidHoechstTage (schadenereignis : Datum) : Nat := tagNr 2020 4 30 - max schadenereignis.toTag (tagNr 2020 3 21)

/-- § 27 Abs 1: Ende der Verjährung des Anspruchs gegen den Versicherer: wie gegen den Versicherten (`gegenVersicherten`,
    das schon gerechnete Ende dort), spätestens zehn Jahre nach dem Schadenereignis. Fällt der zehnte Jahrestag auf einen
    Samstag, Sonntag oder Feiertag, endet auch diese Frist erst am nächsten Werktag (Art 5 EuFrÜb, § 903 Satz 3 ABGB,
    `Regel.zivilrecht`; OGH RS0017550 wendet § 903 Satz 3 auf Verjährungsfristen an; **Anwendung** auf die Höchstfrist des § 27,
    keine Entscheidung zum KHVG). Am Karfreitag bleiben zwei Enden. Lief die Frist im Frühjahr 2020 (`covidLaeuft`), ist offen,
    ob die COVID-Hemmung auch diese Höchstfrist verlängert (OGH 4 Ob 199/22a verneint das für § 13 PHG, zu § 27 KHVG ist nichts
    gefunden): Dann reicht das Ende um `covidHoechstTage` weiter. Ein Jahrestag am Samstag, dem 21. März 2020, zählt mit: die
    verschobene Frist lief am 22. März noch (Lesart). Die Hemmung nach § 27 Abs 2 ist nicht eingerechnet. -/
def verjaehrungEnde (gegenVersicherten : Tag) (schadenereignis : Datum) (k : Fristkalender := argKalender) : Ende :=
  let zehn := (plusJahre schadenereignis 10).toTag
  let ohne := k.auswerten fun karfreitagFrei =>
    min gegenVersicherten (Regel.zivilrecht.verschiebe k karfreitagFrei zehn)
  if covidLaeuft schadenereignis then
    Ende.aus ohne.frueh (k.auswerten fun karfreitagFrei =>
      min gegenVersicherten (Regel.zivilrecht.verschiebe k karfreitagFrei (zehn + covidHoechstTage schadenereignis))).spaet
  else ohne

/-- Befund (§ 27 Abs 1): Die Verjährung gegen den Versicherer endet nie nach der Verjährung gegen den Versicherten. -/
theorem verjaehrung_nie_nach_versicherten (g : Tag) (s : Datum) (k : Fristkalender) :
    (verjaehrungEnde g s k).spaet ≤ g := by
  unfold verjaehrungEnde Grundlagen.Fristende.Fristkalender.auswerten
  cases covidLaeuft s <;> cases k.karfreitagNotifiziert <;>
    simp only [Bool.false_eq_true, ite_false, ite_true] <;>
    (try simp only [Grundlagen.Fristende.aus_spaet]) <;> exact Nat.min_le_left _ _

/-- Befund (§ 27 Abs 1): Lief die Frist nicht im Frühjahr 2020, so endet die Verjährung gegen den Versicherer (ohne die Hemmung
    nach § 27 Abs 2) nie nach dem auf den Werktag gerückten zehnten Jahrestag. -/
theorem verjaehrung_hoechstens_zehn_jahre (g : Tag) (s : Datum) (k : Fristkalender) (h : covidLaeuft s = false) :
    (verjaehrungEnde g s k).spaet ≤ (Regel.zivilrecht.ende k (plusJahre s 10).toTag).spaet := by
  unfold verjaehrungEnde Grundlagen.Fristende.Fristkalender.auswerten Grundlagen.Fristende.Regel.ende
  simp only [h, Bool.false_eq_true, ite_false]
  cases k.karfreitagNotifiziert <;> (try simp only [Grundlagen.Fristende.aus_spaet]) <;> exact Nat.min_le_right _ _

/-- Befund (§ 27 Abs 1): Endet die Verjährung gegen den Versicherten bis zum rechnerischen zehnten Jahrestag, so endet die gegen
    den Versicherer in jedem Kalender genau dann: Weder die Verschiebung noch die COVID-Frage ändert dort etwas. -/
theorem verjaehrung_wie_gegen_versicherten (g : Tag) (s : Datum) (k : Fristkalender) (h : g ≤ (plusJahre s 10).toTag) :
    verjaehrungEnde g s k = .am g := by
  have hm : ∀ kf t, (plusJahre s 10).toTag ≤ t → min g (Regel.zivilrecht.verschiebe k kf t) = g := fun kf t ht =>
    Nat.min_eq_left (Nat.le_trans (Nat.le_trans h ht) (Grundlagen.Fristende.verschiebe_nie_frueher _ _ _ _))
  have h0 : ∀ kf, min g (Regel.zivilrecht.verschiebe k kf (plusJahre s 10).toTag) = g := fun kf => hm kf _ (Nat.le_refl _)
  have h40 : ∀ kf, min g (Regel.zivilrecht.verschiebe k kf ((plusJahre s 10).toTag + covidHoechstTage s)) = g := fun kf =>
    hm kf _ (Nat.le_add_right _ _)
  unfold verjaehrungEnde Grundlagen.Fristende.Fristkalender.auswerten
  cases covidLaeuft s <;> cases k.karfreitagNotifiziert <;>
    simp [h0, h40, Grundlagen.Fristende.Ende.aus, Ende.frueh, Ende.spaet]

/-- **Monotonie** außerhalb der COVID-Zeit: Entscheidet man die Notifikation des Karfreitags, verfeinert sich das Ende. -/
theorem verjaehrungEnde_monoton (g : Tag) (s : Datum) (k : Fristkalender) (hc : covidLaeuft s = false) :
    Monoton (fun w : Wertung => verjaehrungEnde g s { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  unfold verjaehrungEnde
  simp only [hc, Bool.false_eq_true, ite_false]
  rcases h with h | h
  · subst h
    cases a'
    · exact (Grundlagen.Fristende.aus_verfeinert _ _).2
    · exact (Grundlagen.Fristende.aus_verfeinert _ _).1
    · exact Or.inl rfl
  · subst h
    exact Or.inl rfl

/-- § 27 Abs 2 Satz 1: Die Verjährung ist gehemmt, wenn der Anspruch dem Versicherer gemeldet wurde und
    ihm noch keine schriftliche Ablehnung zugestellt wurde (`ablehnung`; Tage; am Tag der Zustellung
    ist sie nicht mehr gehemmt). -/
def gehemmtAm (meldung : Tag) (ablehnung : Option Tag) (heute : Tag) : Bool :=
  decide (meldung ≤ heute) && (match ablehnung with
    | none => true
    | some a => decide (heute < a))

/-- § 29 Abs 1 Satz 1: Anzeige des Geschädigten binnen vier Wochen ab dem Tag, an dem er von der Person des Versicherers Kenntnis
    erhalten hat oder erhalten hätte müssen (`kenntnis`). Endet die Frist an einem Samstag, Sonntag oder Feiertag, genügt der
    nächste Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, `Regel.zivilrecht`; Anwendung der allgemeinen Regel, keine Entscheidung zum
    KHVG); `offen` nur beim Karfreitag. Die Schriftform ist vorausgesetzt. -/
def anzeigeGeschaedigter (kenntnis anzeige : Tag) (k : Fristkalender := argKalender) : Wertung :=
  (Regel.zivilrecht.ende k (kenntnis + 28)).rechtzeitig anzeige

/-- **Monotonie:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich die Antwort zur Anzeige. -/
theorem anzeigeGeschaedigter_monoton (kenntnis anzeige : Tag) (k : Fristkalender) :
    Monoton (fun w : Wertung => anzeigeGeschaedigter kenntnis anzeige { k with karfreitagNotifiziert := w }) :=
  Grundlagen.Fristende.rechtzeitig_monoton _ k _ _

/-- § 29 Abs 3 Satz 1: Verletzt der Geschädigte seine Pflichten, haftet der Versicherer nur für den
    Betrag, den er bei gehöriger Erfüllung zu leisten gehabt hätte (`ohnePflichtverletzung`). -/
def haftungNachPflichtverletzung (verlangt ohnePflichtverletzung : Nat) : Nat :=
  min verlangt ohnePflichtverletzung

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang kommt vor) -/

/-- Versicherungspflicht: ein zugelassener Pkw ist pflichtig; ein Fahrzeug einer großen Gemeinde ist
    befreit mit Eintrittspflicht, mit Versicherung nicht; ein nicht zugelassenes Fahrzeug fällt nicht
    unter Abs 1. -/
example : pflicht true false false false false = .versicherungspflicht ∧
    pflicht true false false true false = .befreitMitEintrittspflicht ∧
    pflicht true false false true true = .befreitVersichert ∧
    pflicht false false false false false = .nichtVonAbs1Erfasst ∧
    pflicht false true false false false = .versicherungspflicht := by decide

/-- Anspruch: Schaden 183 000 Euro, Summe 7 790 000 Euro: Versicherer haftet für den ganzen Schaden,
    auch bei Leistungsfreiheit; ohne Deckung dem Dritten gegenüber kein Versicherungsschutz; Schaden
    über der Summe nur bis zur Summe. -/
example : anspruch true true 18300000 779000000 = .versichererHaftetBis 18300000 ∧
    anspruch false true 18300000 779000000 = .versichererHaftetBis 18300000 ∧
    anspruch false false 18300000 779000000 = .keinVersicherungsschutz ∧
    anspruch false true 900000000 779000000 = .versichererHaftetBis 779000000 := by decide

/-- Nachfrist: Beendigung zum 30. September 2026, Anzeige am 1. Oktober 2026: Nachfrist bis 1. Januar
    2027. Schaden am 15. Dezember gedeckt, am 2. Januar nicht; ohne Anzeige immer gedeckt; vor der
    Beendigung gedeckt; ohne Beendigung gedeckt. -/
example :
    deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) (some ⟨2026, 10, 1⟩) (tagNr 2026 12 15) = true ∧
    deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) (some ⟨2026, 10, 1⟩) (tagNr 2027 1 1) = true ∧
    deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) (some ⟨2026, 10, 1⟩) (tagNr 2027 1 2) = false ∧
    deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) none (tagNr 2030 1 1) = true ∧
    deckungGegenueberDrittem (some ⟨2026, 9, 30⟩) (some ⟨2026, 10, 1⟩) (tagNr 2026 9 1) = true ∧
    deckungGegenueberDrittem none none (tagNr 2026 12 15) = true := by decide

/-- Anzeige vor der Beendigung (Anzeige am 1. Jänner 2027, Beendigung am 1. März 2027): Die Frist beginnt
    erst mit der Beendigung und endet am 1. Juni 2027; ein Schaden am 15. Mai ist noch gedeckt, einer am
    2. Juni nicht. -/
example :
    deckungGegenueberDrittem (some ⟨2027, 3, 1⟩) (some ⟨2027, 1, 1⟩) (tagNr 2027 5 15) = true ∧
    deckungGegenueberDrittem (some ⟨2027, 3, 1⟩) (some ⟨2027, 1, 1⟩) (tagNr 2027 6 1) = true ∧
    deckungGegenueberDrittem (some ⟨2027, 3, 1⟩) (some ⟨2027, 1, 1⟩) (tagNr 2027 6 2) = false := by decide

/-- Regress: bezahlt 183 000 Euro, Grenze 11 000 Euro: Regress 11 000 Euro; bezahlt nur 5000 Euro: 5000
    Euro; gegen einen Versicherten ohne Verursachung null. -/
example : regress 18300000 1100000 true = 1100000 ∧ regress 500000 1100000 true = 500000 ∧
    regress 18300000 1100000 false = 0 := by decide

/-- Verjährung und Hemmung: Frist gegen den Versicherten endet nach 30 Jahren, gegen den Versicherer spätestens nach zehn;
    Hemmung ab Meldung bis zur Ablehnung. -/
example : verjaehrungEnde (tagNr 2056 1 1) ⟨2026, 12, 5⟩ = .am (tagNr 2036 12 5) ∧
    verjaehrungEnde (tagNr 2029 12 5) ⟨2026, 12, 5⟩ = .am (tagNr 2029 12 5) ∧
    gehemmtAm 100 none 150 = true ∧ gehemmtAm 100 (some 120) 150 = false ∧
    gehemmtAm 100 (some 120) 110 = true ∧ gehemmtAm 100 none 50 = false ∧
    haftungNachPflichtverletzung 1000000 800000 = 800000 := by decide +kernel

/-- **Zehnter Jahrestag am Samstag:** Schadenereignis am 6. März 2028, der zehnte Jahrestag ist Samstag, der 6. März 2038; die
    Höchstfrist endet am Montag, dem 8. März. -/
theorem verjaehrung_samstag_am_montag :
    verjaehrungEnde (tagNr 2050 1 1) ⟨2028, 3, 6⟩ = .am (tagNr 2038 3 8) := by decide +kernel

/-- **Frist, die im Frühjahr 2020 lief:** Schadenereignis am 10. Jänner 2012, der zehnte Jahrestag ist Montag, der 10. Jänner
    2022. Ob die COVID-Hemmung die Höchstfrist verlängert, ist offen; mit 40 Tagen wäre es Montag, der 21. Februar. -/
theorem verjaehrung_covid_offen :
    verjaehrungEnde (tagNr 2050 1 1) ⟨2012, 1, 10⟩ = .offen (tagNr 2022 1 10) (tagNr 2022 2 21) := by decide +kernel

/-- Schadenereignis im Zeitraum selbst: nur die Tage danach zählen. Am 30. April 2020 ist es keiner, am 29. April einer. -/
example : covidHoechstTage ⟨2020, 4, 29⟩ = 1 ∧ covidLaeuft ⟨2020, 4, 30⟩ = false ∧
    covidHoechstTage ⟨2012, 1, 10⟩ = 40 ∧ covidLaeuft ⟨2010, 3, 21⟩ = true ∧
    covidLaeuft ⟨2010, 3, 20⟩ = false := by decide +kernel

/-- **Anzeige des Geschädigten:** Kenntnis am 30. Jänner 2027, die vier Wochen enden am Samstag, dem 27. Februar: der Montag,
    1. März, genügt, der Dienstag nicht. Kenntnis am 26. Februar 2027: Ende am Karfreitag, 26. März; über Ostern `offen`. -/
theorem anzeige_freie_tage :
    anzeigeGeschaedigter (tagNr 2027 1 30) (tagNr 2027 3 1) = .ja ∧
    anzeigeGeschaedigter (tagNr 2027 1 30) (tagNr 2027 3 2) = .nein ∧
    anzeigeGeschaedigter (tagNr 2027 2 26) (tagNr 2027 3 26) = .ja ∧
    anzeigeGeschaedigter (tagNr 2027 2 26) (tagNr 2027 3 30) = .offen ∧
    anzeigeGeschaedigter (tagNr 2027 2 26) (tagNr 2027 3 31) = .nein := by decide +kernel

/-- Anwendung von `verjaehrung_wie_gegen_versicherten`, `verjaehrung_nie_nach_versicherten` und `verjaehrung_hoechstens_zehn_jahre`. -/
example : (verjaehrungEnde (tagNr 2029 12 5) ⟨2026, 12, 5⟩ argKalender) = .am (tagNr 2029 12 5) ∧
    (verjaehrungEnde (tagNr 2050 1 1) ⟨2028, 3, 6⟩ argKalender).spaet ≤ tagNr 2050 1 1 :=
  ⟨verjaehrung_wie_gegen_versicherten _ _ argKalender (by decide),
   verjaehrung_nie_nach_versicherten _ _ argKalender⟩

example : (verjaehrungEnde (tagNr 2050 1 1) ⟨2028, 3, 6⟩ argKalender).spaet ≤
    (Regel.zivilrecht.ende argKalender (plusJahre ⟨2028, 3, 6⟩ 10).toTag).spaet :=
  verjaehrung_hoechstens_zehn_jahre _ _ argKalender (by decide)

/-- § 29 Abs 1: vier Wochen für die schriftliche Anzeige, ab Kenntnis von der Person des Versicherers. -/
def anzeigeFristWochen : Nat := 4

example : anzeigeFristWochen = 4 := rfl

end AustrianLawLean.KHVG.Direktanspruch
