import AustrianLawLean.FinStrG.Beschlagnahme
import AustrianLawLean.FinStrG.Zeugen
import AustrianLawLean.StPO.DatenAmtshilfe
import AustrianLawLean.ZPO.Urkundenbeweis292

/-!
# Beweise im Finanzstrafverfahren (§§ 98, 100, 101, 114 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 98 `NOR40268529`, § 100 `NOR40254861`, § 101 `NOR12043131`, § 114 `NOR40088725`.

* **§ 98 Abs 1:** Beweismittel ist „alles“, „was zur Feststellung des maßgebenden Sachverhalts geeignet und nach der Lage des einzelnen Falles zweckdienlich ist“, „unbeschadet des Abs. 4“. **Abs 2:** Offenkundiges und gesetzlich Vermutetes „bedürfen keines Beweises“.
* **§ 98 Abs 3:** Freie Überzeugung; „bleiben Zweifel bestehen, so darf die Tatsache nicht zum Nachteil des Beschuldigten oder der Nebenbeteiligten als erwiesen angenommen werden“.
* **§ 98 Abs 4:** „Beweismittel, die unter Verletzung der Bestimmungen des § 84 Abs. 4 erster und letzter Satz, des § 89 Abs. 3, 4, 8 oder 9, des § 103 lit. a bis c oder des § 106 Abs. 2 gewonnen wurden, dürfen zur Fällung des Erkenntnisses (der Strafverfügung) zum Nachteil des Beschuldigten oder der Nebenbeteiligten nicht herangezogen werden.“ In Kraft seit 1. Jänner 1986 (`NOR12043128`), bis 26. Juni 2008 mit Verweis auf „§ 84 Abs. 2 erster und letzter Satz“, seither auf Abs 4 (`NOR40099543`).
* **§ 99 Abs 6 letzter Satz** (seit 2016, `NOR40173959`): Stellt das Bundesfinanzgericht fest, dass eine Anordnung an eine Bank unzulässig war, „unterliegen die dadurch erlangten Auskünfte dem Verwertungsverbot im Sinne des § 98 Abs. 4“.
* **§ 98 Abs 5** (seit 15. August 2015, `NOR40173958`): Kriminalpolizei, Staatsanwaltschaften und Gerichte dürfen Daten aus dem Verfahren nach der StPO „unter den Bedingungen des § 76 Abs. 4 StPO“ übermitteln, soweit sie „für die Durchführung eines Finanzstrafverfahrens erforderlich sind“.
* **§ 100:** Die Organe dürfen niemanden „zur Begehung, Fortsetzung oder Vollendung eines Finanzvergehens“ verleiten und niemanden „durch insgeheim bestellte Personen zu Geständnissen“ verlocken, „die sodann der Finanzstrafbehörde hinterbracht werden“. Seit 22. Juli 2023: „Von der Verfolgung einer Person wegen des Finanzvergehens, zu deren Begehung sie entgegen dieser Bestimmung verleitet wurde, hat die Finanzstrafbehörde abzusehen.“ (davor `NOR12043130`).
* **§ 101:** Die Beweiskraft von Urkunden richtet sich nach „§§ 292 bis 294, 296, 310 und 311 ZPO“.
* **§ 114 Abs 2:** Beweisanträgen „ist stattzugeben, falls dies im Interesse der Wahrheitsfindung notwendig erscheint“; eine Ablehnung ist „samt Gründen zu verkünden und protokollarisch festzuhalten“, ein „abgesondertes Rechtsmittel“ ist nicht zulässig. **Abs 3:** Von Beweisaufnahmen, „die eine spätere Wiederholung nicht zulassen“, darf der Beschuldigte nie ausgeschlossen werden, von anderen nur, „wenn besondere Umstände gegen ihre Beteiligung sprechen“. Seit 1. Jänner 2008 (davor `NOR12043144`): Von Beweisaufnahmen, von denen sie nicht ausgeschlossen sind, „sind sie zu verständigen“. **Abs 4:** Die vernommene Person bekommt auf Verlangen eine Ausfertigung der Niederschrift.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm beim VwGH: § 98 (386 Treffer, dazu nach Absätzen Abs 1 (52), Abs 2 (5), Abs 4 (27)), § 100 (keiner), § 101 (4), § 114 (147, dazu Abs 1 (32), Abs 2 (17), Abs 3 (4), Abs 4 (keiner)); beim VfGH § 98 (4), §§ 100, 101, 114 (keiner); bei der Justiz zu allen vier keiner. Volltext: »FinStrG UND "§ 98 Abs. 4"« (VwGH 25), »FinStrG UND "§ 98 Abs 4"« (Justiz 2), »FinStrG UND verleitet« (VwGH 12). Gelesen sind die Rechtssätze zu den Absätzen und die unten genannten Stellen. Die Trefferzahlen zählen Rechtssätze und Entscheidungstexte zusammen. Die Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **OGH 15 Os 3/92** (2. Juli 1992): Das Verbot ist auf »ausdrücklich und taxativ aufgezählte Verstöße« beschränkt und gilt nur zum Nachteil des Beschuldigten.
* **VwGH 90/14/0238** (ECLI:AT:VWGH:1991:1990140238.X06): § 98 Abs 4 »verbietet es nicht, dem Verwertungsverbot unterliegende Beweisergebnisse zur Beschaffung weiterer Beweismittel heranzuziehen«.
* **VwGH 90/14/0088** (ECLI:AT:VWGH:1991:1990140088.X03): Auf § 93 (Durchsuchung) nimmt § 98 Abs 4 »nicht Bezug«; im Fall war die Durchsuchung rechtmäßig angeordnet.
* **VwGH 96/15/0225** (ECLI:AT:VWGH:1997:1996150225.X08): Unterlagen zur Information eines Parteienvertreters, die beschlagnahmt werden durften, weil dieser selbst verdächtig war, dürfen »trotz der Beschlagnahme nicht zum Nachteil des Klienten herangezogen werden«, außer bei einem »Zusammenwirken von Parteienvertreter und Klient«. **96/15/0267** (X01): ebenso für Bankdaten, die beim Anwalt der Bank gefunden wurden.
* **VwGH 2001/15/0224** (24. Juni 2004): Die Verletzung der Belehrungspflicht nach § 106 Abs 1 begründet kein Verbot der Beweisverwertung; im Fall stützte sich der Bescheid außerdem nicht auf die Aussage.
* **VwGH 95/16/0156** (16. November 1995): Die Aussage eines Dritten, der als Zeuge vernommen wurde und vielleicht als Verdächtiger zu hören gewesen wäre, durfte gegen den Beschuldigten verwertet werden. Ob sie gegen den Vernommenen selbst verwertbar wäre, war nicht zu entscheiden.
* **VwGH 90/16/0156** (ECLI:AT:VWGH:1992:1990160156.X08): Dem Abgabenrecht ist »nur auf dem Gebiete des Finanzstrafrechtes ein Beweisverwertungsverbot bekannt«.
* **VwGH 98/16/0389** (ECLI:AT:VWGH:1999:1998160389.X01): »Nicht der Beschuldigte hat nachzuweisen, dass er keine strafbare Handlung begangen hat«. **2009/16/0190** (X02): Bei einer Schätzung trägt die Behörde »anders als im Abgabenverfahren« die Beweislast. **VfGH B 34/78** (ECLI:AT:VFGH:1982:B34.1978): Die Ergebnisse des Abgabenverfahrens zu übernehmen und dem Beschuldigten den Gegenbeweis aufzulasten, ist denkunmöglich.
* **VwGH 86/16/0199** (ECLI:AT:VWGH:1987:1986160199.X02): Beweisanträge »dürfen nur dann abgelehnt werden, wenn die Beweistatsachen als wahr unterstellt werden, es auf sie nicht ankommt oder das Beweismittel« »untauglich ist«. **97/15/0167** (X04): Ein bloßer »Erkundungsbeweis« ist unzulässig. **91/14/0232** (X02): Die Berufung auf einen ganzen Akt ist kein taugliches Beweisanbot.
* **VwGH 2012/16/0111** (ECLI:AT:VWGH:2013:2012160111.X02): Die »Unmittelbarkeit der Beweisaufnahme« ist »nicht zwingend«.
* **VwGH Ra 2022/16/0040** (ECLI:AT:VWGH:2022:RA2022160040.L02): Die Vermutung der Richtigkeit einer öffentlichen Urkunde »ist widerlegbar«.

## Befunde

* **Drohungen führen zum Verwertungsverbot, Versprechungen und Täuschungen nach dem Wortlaut nicht** (`verbot_ohne_satz_2`): § 84 Abs 4 Satz 2 verbietet alles zusammen, § 98 Abs 4 nennt aber nur den ersten und den letzten Satz.
* **Ein verbotener Beweis darf auf die Spur zu weiteren Beweisen führen** (`keine_fernwirkung`), nicht aber selbst die Verurteilung tragen.
* **Wer zur Tat verleitet wurde, wird seit 22. Juli 2023 deswegen nicht verfolgt.** Für verlockte Geständnisse sieht das Gesetz keine Folge vor (`finstrg_verleitung_beispiele`).
* **Verweisfehler Anfang 2008:** Am 1. Jänner 2008 wanderte das Verbot von Zwang von § 84 Abs 2 in Abs 4 (`NOR40088721`), § 98 Abs 4 verwies bis 26. Juni 2008 weiter auf Abs 2, der nun vom Verteidiger handelte (`verweis_auf_84_anfang_2008`). Der Fehler ist behoben.

## Auslegung

* **Versprechungen und Vorspiegelungen (§ 84 Abs 4 Satz 2):** Lesart 1 (`vomVerbotErfasst`): kein Verwertungsverbot, die Aufzählung ist nach dem OGH taxativ. Lesart 2 (`vomVerbotErfasstWeit`): Wer durch Täuschung zu einer Äußerung bewogen wird, antwortet nicht frei; Satz 2 führt nur Satz 1 aus. Beispiel: Der Beamte sagt fälschlich, der Komplize habe gestanden. Drohungen und Zwangsmittel sieht das Modell schon als Zwang nach Satz 1.
* **1. Jänner bis 26. Juni 2008:** Lesart 1: Der Verweis galt wörtlich für das Recht auf den Verteidiger. Lesart 2: Gemeint war weiter das Verbot von Zwang. Das Modell sagt für beides `offen`.
* **Der Beschuldigte wurde selbst als Zeuge vernommen:** § 98 Abs 4 nennt diesen Fehler nicht (Lesart 1: verwertbar). Lesart 2: Unter Zeugenpflicht und mit dem Hinweis auf die Strafbarkeit einer falschen Aussage antwortet er nicht frei; das verbietet § 84 Abs 4 Satz 1, den § 98 Abs 4 nennt. Gegen ihn selbst ist seine Aussage deshalb `offen`; das gilt ebenso für Nebenbeteiligte.
* **Verlocktes Geständnis (§ 100):** § 98 Abs 4 nennt § 100 nicht. Die Materialien zur Novelle 2023 berufen sich auf den EGMR, nach dem durch Verleitung erlangte Beweise auszuschließen sind oder ein Verfahren mit ähnlichen Folgen nötig ist. Ob ein Verwertungsverbot unmittelbar aus Art 6 EMRK folgt, bleibt `offen`.
* **Verleitung nur zur Fortsetzung oder Vollendung:** § 100 Satz 1 verbietet auch sie, Satz 2 nennt nur die „Begehung“. Lesart 1: Die Verfolgung geht weiter. Lesart 2: Auch wer fortsetzt oder vollendet, begeht. `verfolgungUnterbleibt` bleibt `offen`.
* **Verleitung vor 22. Juli 2023:** Das Gesetz nannte keine Folge; `offen`, weil der EGMR eine verlangte (23. Oktober 2014, 54648/09, Furcht gegen Deutschland, nach ErläutRV 2086 BlgNR XXVII. GP).

## Zeitlicher Bereich

* `vomVerbotErfasst` nennt seine Grenztage (1986, 2008, 2016). Der Tag ist jener, an dem der Beweis gewonnen und verwendet wird; liegen dazwischen Gesetzesänderungen, ist die Funktion nicht gedacht. Funktionen ohne Tag gelten seit 1. Jänner 1976 unverändert.

## Nicht modelliert

* Die Beweiswürdigung selbst, das Beweismaß im Abgabenverfahren (VwGH Ra 2020/13/0096), Verwertungsverbote aus anderen Gesetzen. Für Handys und Computer seit 2026 gilt daneben § 92f (`Datentraeger.alsBeweisVerwertbar`; dort ist das Ergebnis von hier die Eingabe `anderesVerbot`).
* Ob eine gesetzliche Vermutung widerlegt werden kann. Gegen den Ausschluss von einer Beweisaufnahme ist „ein abgesondertes Rechtsmittel nicht zulässig“ (§ 114 Abs 3 letzter Satz); wie der Ausgeschlossene vom Ergebnis erfährt (Satz 3), prüft das Modell nicht. Inhalt der Niederschrift (§ 87 Abs 3 bis 6 und § 88 BAO). Beiziehung eines Dolmetschers (`Verfahrensgrundsaetze.uebersetzungshilfe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98, 100, 101, 114 FinStrG (Beweismittel, Zweifel, Verwertungsverbot, Tatprovokation, Urkunden, Beweisanträge, Teilnahme), OGH 15 Os 3/92, VwGH 90/14/0238, 96/15/0225, 2001/15/0224, 86/16/0199 | `keine_fernwirkung`, `verbot_ohne_satz_2`, `finstrg_im_zweifel`, `finstrg_verleitung_beispiele`, `finstrg_beweisantrag_beispiele`

namespace AustrianLawLean.FinStrG.Beweise

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Überzeugung und Zweifel (§ 98 Abs 2 und 3) -/

/-- Warum eine Tatsache keinen Beweis braucht, oder dass sie einen braucht (§ 98 Abs 2). -/
inductive Tatsachenart where
  /-- Bei der Behörde offenkundig. -/
  | offenkundig
  /-- Das Gesetz stellt eine Vermutung für sie auf. -/
  | vermutet
  /-- Jede andere Tatsache. -/
  | andere
  deriving DecidableEq, Repr

/-- § 98 Abs 2: Muss die Tatsache bewiesen werden? -/
def beweisbeduerftig : Tatsachenart → Bool
  | .offenkundig | .vermutet => false
  | .andere => true

/-- Ergebnis der freien Beweiswürdigung (§ 98 Abs 3). -/
inductive Ueberzeugung where
  | erwiesen
  | widerlegt
  /-- Es „bleiben Zweifel bestehen“. -/
  | zweifel
  deriving DecidableEq, Repr

/-- § 98 Abs 3: Darf die Behörde von der Tatsache ausgehen? `zumNachteil`: Die Tatsache belastet den Beschuldigten oder einen Nebenbeteiligten. Zweifel gehen nie zu seinen Lasten; im Zweifel ist daher von der Tatsache auszugehen, die ihn entlastet. -/
def zugrundeZuLegen (zumNachteil : Bool) : Ueberzeugung → Bool
  | .erwiesen => true
  | .widerlegt => false
  | .zweifel => !zumNachteil

/-- Beispiele: Im Zweifel zählt das Belastende nicht und das Entlastende schon. Offenkundiges und Vermutetes braucht keinen Beweis. -/
theorem finstrg_im_zweifel :
    zugrundeZuLegen true .erwiesen = true ∧ zugrundeZuLegen true .zweifel = false ∧ zugrundeZuLegen true .widerlegt = false ∧ zugrundeZuLegen false .zweifel = true ∧ zugrundeZuLegen false .widerlegt = false ∧
    beweisbeduerftig .offenkundig = false ∧ beweisbeduerftig .vermutet = false ∧ beweisbeduerftig .andere = true := by
  decide

/-! ## Das Verwertungsverbot (§ 98 Abs 4) -/

/-- Gegen welche Vorschrift bei der Gewinnung des Beweises verstoßen wurde. -/
inductive Regelverstoss where
  /-- Beschuldigter oder Nebenbeteiligter wurde zur Antwort gezwungen (§ 84 Abs 4 Satz 1), auch durch Zwangsmittel oder Drohungen (Satz 2). -/
  | beschuldigterGezwungen
  /-- Er wurde durch Versprechungen oder Vorspiegelungen bewogen (§ 84 Abs 4 Satz 2). -/
  | versprechenOderVorspiegelung
  /-- Unterstellende oder unzulässig vorhaltende Frage an ihn (§ 84 Abs 4 Satz 3 und 4). -/
  | unzulaessigeFrage
  /-- Er wurde durch Zwangsstrafen zur Herausgabe von Tatgegenständen oder Beweismitteln verhalten (§ 84 Abs 4 letzter Satz). -/
  | zwangsstrafeFuerHerausgabe
  /-- Das Recht auf den Verteidiger bei der Vernehmung wurde verletzt (§ 84 Abs 2). -/
  | verteidigerUebergangen
  /-- Beschlagnahme gegen § 89 Abs 3, 4, 8 oder 9 (Verschwiegenheit, Verteidigung, Bankgeheimnis, Briefe und Post). -/
  | geschuetzteUnterlage
  /-- Anderer Fehler der Beschlagnahme, etwa kein Bescheid (§ 89 Abs 1, 2, 5). -/
  | andererBeschlagnahmefehler
  /-- Rechtswidrige Hausdurchsuchung oder Personendurchsuchung (§ 93). -/
  | durchsuchung
  /-- Als Zeuge vernommen, wer nach § 103 lit a bis c nicht vernommen werden darf. -/
  | zeugeLitAbisC
  /-- Als Zeuge vernommen, wer Nebenbeteiligter (§ 103 lit d) oder Beschuldigter ist; `eigeneAussage`: Verwendet werden soll sie gegen die vernommene Person selbst, nicht gegen einen anderen. -/
  | beteiligterAlsZeuge (eigeneAussage : Bool)
  /-- Der Zeuge wurde nicht oder falsch belehrt (§ 106 Abs 1). -/
  | zeugeNichtBelehrt
  /-- Der Zeuge wurde anders als durch Zwangsstrafen zur Antwort gezwungen (§ 106 Abs 2). -/
  | zeugeGezwungen
  /-- Das Bundesfinanzgericht hat die Anordnung des Auskunftsersuchens an die Bank für unzulässig erklärt (§ 99 Abs 6 letzter Satz). -/
  | bankanordnungUnzulaessig
  /-- Verleitung zur Tat oder durch geheime Helfer verlocktes Geständnis (§ 100). -/
  | verleitung
  deriving DecidableEq, Repr

/-- § 98 Abs 4 und § 99 Abs 6: Löst der Verstoß das Verwertungsverbot aus? Vor 1986 `offen` (kein Verbot im Gesetz, ältere Rechtslage nicht verglichen); 1. Jänner bis 26. Juni 2008 `offen`, soweit der Verweis auf § 84 nicht mehr passte; vor 2016 `offen` bei Bankauskünften, weil es die Anordnung noch nicht gab. -/
def vomVerbotErfasst (tag : Datum) (v : Regelverstoss) : Wertung :=
  if !seit .verwertungsverbot1986 tag then .offen else match v with
  | .beschuldigterGezwungen | .zwangsstrafeFuerHerausgabe => if verweisPasst then .ja else .offen
  | .verteidigerUebergangen => if verweisPasst then .nein else .offen
  | .geschuetzteUnterlage | .zeugeLitAbisC | .zeugeGezwungen => .ja
  | .bankanordnungUnzulaessig => if seit .grobeFahrlaessigkeit2016 tag then .ja else .offen
  | .verleitung | .beteiligterAlsZeuge true => .offen
  | .versprechenOderVorspiegelung | .unzulaessigeFrage | .andererBeschlagnahmefehler | .durchsuchung | .beteiligterAlsZeuge false | .zeugeNichtBelehrt => .nein
where
  /-- Traf der Verweis in § 98 Abs 4 das Verbot von Zwang? Nicht zwischen 1. Jänner und 26. Juni 2008. -/
  verweisPasst : Bool := !seit .auslieferung2008 tag || seit .verweis2008 tag

/-- Gegenlesart: § 84 Abs 4 Satz 2 führt nur aus, was Satz 1 verbietet; auch Versprechungen und Vorspiegelungen lösen das Verbot aus. -/
def vomVerbotErfasstWeit (tag : Datum) : Regelverstoss → Wertung
  | .versprechenOderVorspiegelung => vomVerbotErfasst tag .beschuldigterGezwungen
  | v => vomVerbotErfasst tag v

/-- Beispiele zu jedem genannten und zu jedem nicht genannten Verstoß. -/
theorem finstrg_verwertungsverbot_beispiele :
    let e := vomVerbotErfasst ⟨2026, 3, 2⟩
    e .beschuldigterGezwungen = .ja ∧ e .zwangsstrafeFuerHerausgabe = .ja ∧ e .geschuetzteUnterlage = .ja ∧ e .zeugeLitAbisC = .ja ∧ e .zeugeGezwungen = .ja ∧ e .bankanordnungUnzulaessig = .ja ∧
    e .versprechenOderVorspiegelung = .nein ∧ e .unzulaessigeFrage = .nein ∧ e .verteidigerUebergangen = .nein ∧ e .andererBeschlagnahmefehler = .nein ∧ e .durchsuchung = .nein ∧ e (.beteiligterAlsZeuge false) = .nein ∧ e (.beteiligterAlsZeuge true) = .offen ∧ e .zeugeNichtBelehrt = .nein ∧ e .verleitung = .offen := by
  decide +kernel

/-- **Befund:** Wo sich die Lesarten trennen: beim Geständnis nach einer Täuschung. Bei Zwang stimmen sie überein. -/
theorem verbot_ohne_satz_2 :
    let t : Datum := ⟨2026, 3, 2⟩
    vomVerbotErfasst t .versprechenOderVorspiegelung = .nein ∧ vomVerbotErfasstWeit t .versprechenOderVorspiegelung = .ja ∧ vomVerbotErfasstWeit t .beschuldigterGezwungen = .ja ∧ vomVerbotErfasstWeit t .zeugeNichtBelehrt = .nein := by
  decide +kernel

/-- **Befund:** Von 1. Jänner bis 26. Juni 2008 zeigte der Verweis auf den falschen Absatz. Grenztage auch für 1986 und 2016. -/
theorem verweis_auf_84_anfang_2008 :
    vomVerbotErfasst ⟨2007, 12, 31⟩ .beschuldigterGezwungen = .ja ∧ vomVerbotErfasst ⟨2008, 1, 1⟩ .beschuldigterGezwungen = .offen ∧ vomVerbotErfasst ⟨2008, 6, 26⟩ .zwangsstrafeFuerHerausgabe = .offen ∧ vomVerbotErfasst ⟨2008, 6, 27⟩ .zwangsstrafeFuerHerausgabe = .ja ∧
    vomVerbotErfasst ⟨2008, 6, 26⟩ .verteidigerUebergangen = .offen ∧ vomVerbotErfasst ⟨2008, 6, 27⟩ .verteidigerUebergangen = .nein ∧ vomVerbotErfasst ⟨2008, 3, 3⟩ .zeugeGezwungen = .ja ∧
    vomVerbotErfasst ⟨1985, 12, 31⟩ .zeugeGezwungen = .offen ∧ vomVerbotErfasst ⟨1986, 1, 1⟩ .zeugeGezwungen = .ja ∧ vomVerbotErfasst ⟨2015, 12, 31⟩ .bankanordnungUnzulaessig = .offen ∧ vomVerbotErfasst ⟨2016, 1, 1⟩ .bankanordnungUnzulaessig = .ja := by
  decide +kernel

/-- Wofür der Beweis verwendet werden soll. -/
inductive Verwendung where
  /-- Für das Erkenntnis oder die Strafverfügung, zum Nachteil des Beschuldigten oder eines Nebenbeteiligten. -/
  | gegenBeschuldigten
  /-- Zu seinen Gunsten. -/
  | zuGunsten
  /-- Um weitere Beweise zu finden. -/
  | weitereErmittlung
  /-- Für die Festsetzung der Abgabe. -/
  | abgabenverfahren
  /-- Gegen den Klienten, obwohl die Unterlage zur Information seines Parteienvertreters hergestellt wurde und bei diesem nur beschlagnahmt werden durfte, weil er selbst verdächtig war; `zusammenwirken`: Beide haben bei der Tat zusammengewirkt (VwGH 96/15/0225). -/
  | gegenKlienten (zusammenwirken : Wertung)
  deriving DecidableEq, Repr

/-- § 98 Abs 4 mit OGH 15 Os 3/92, VwGH 90/14/0238, 90/16/0156 und 96/15/0225: Darf der Beweis so verwendet werden? `verstoesse`: alle Verstöße bei seiner Gewinnung. -/
def verwertbar (tag : Datum) (verstoesse : List Regelverstoss) : Verwendung → Wertung
  | .zuGunsten | .weitereErmittlung | .abgabenverfahren => .ja
  | .gegenBeschuldigten => frei
  | .gegenKlienten z => Wertung.und z frei
where
  /-- Kein Verstoß löst das Verbot aus. -/
  frei : Wertung := Wertung.nicht (verstoesse.foldr (fun v w => Wertung.oder (vomVerbotErfasst tag v) w) .nein)

/-- Beispiele zur Verwertung. -/
theorem finstrg_verwertbar_beispiele :
    let v := verwertbar ⟨2026, 3, 2⟩
    v [] .gegenBeschuldigten = .ja ∧ v [.beschuldigterGezwungen] .gegenBeschuldigten = .nein ∧ v [.zeugeNichtBelehrt] .gegenBeschuldigten = .ja ∧ v [.zeugeNichtBelehrt, .zeugeGezwungen] .gegenBeschuldigten = .nein ∧ v [.verleitung] .gegenBeschuldigten = .offen ∧
    v [.beschuldigterGezwungen] .zuGunsten = .ja ∧ v [.beschuldigterGezwungen] .abgabenverfahren = .ja ∧ v [] (.gegenKlienten .nein) = .nein ∧ v [] (.gegenKlienten .ja) = .ja ∧ v [.zeugeGezwungen] (.gegenKlienten .ja) = .nein ∧ v [] (.gegenKlienten .offen) = .offen := by
  decide +kernel

/-- **Satz (VwGH 90/14/0238):** Was auch immer bei der Gewinnung falsch lief: § 98 Abs 4 hindert die Behörde nicht, dem Hinweis nachzugehen. -/
theorem keine_fernwirkung (tag : Datum) (vs : List Regelverstoss) : verwertbar tag vs .weitereErmittlung = .ja := rfl

/-- § 98 Abs 1 mit Abs 4: Kommt das Beweismittel gegen den Beschuldigten in Betracht? -/
def beweismittelZulaessig (tag : Datum) (geeignet zweckdienlich : Wertung) (verstoesse : List Regelverstoss) : Wertung :=
  Wertung.und geeignet (Wertung.und zweckdienlich (verwertbar tag verstoesse .gegenBeschuldigten))

/-- **Brücken zu § 89 und § 103:** Der Verstoß folgt aus den Funktionen, die die Vorschrift abbilden: der Schriftverkehr aus der Kanzlei einer unverdächtigen Steuerberaterin, die Bankunterlage bei bloßer Fahrlässigkeit, der verschlossene Brief ohne Hausdurchsuchung, die Aussage des Beamten trotz Geheimhaltungspflicht. -/
theorem finstrg_beweismittel_beispiele :
    let t : Datum := ⟨2026, 3, 2⟩
    let b := fun v => beweismittelZulaessig t .ja .ja v
    b [] = .ja ∧ beweismittelZulaessig t .nein .ja [] = .nein ∧ beweismittelZulaessig t .ja .nein [] = .nein ∧
    Beschlagnahme.schutzLaesstZu t Beschlagnahme.musterKanzlei = .nein ∧ Beschlagnahme.bankgeheimnisLaesstZu t { Beschlagnahme.musterBank with vorsaetzlich := false } = .nein ∧ Beschlagnahme.sendungLaesstZu .andere .verschlossen = .nein ∧ b [.geschuetzteUnterlage] = .nein ∧
    Zeugen.verbotLitAbisC { Zeugen.musterZeugin with geheimhaltung := .ja } = .ja ∧ b [.zeugeLitAbisC] = .nein ∧ Zeugen.verbotLitAbisC { Zeugen.musterZeugin with nebenbeteiligt := true } = .nein ∧ b [.beteiligterAlsZeuge false] = .ja ∧ b [.beteiligterAlsZeuge true] = .offen := by
  decide +kernel

/-! ## Daten aus dem Strafverfahren nach der StPO (§ 98 Abs 5) -/

/-- § 98 Abs 5: Dürfen Kriminalpolizei, Staatsanwaltschaft oder Gericht der Finanzstrafbehörde Daten übermitteln, die nach der StPO erlangt wurden? § 98 Abs 5 ist die ausdrückliche gesetzliche Ermächtigung, die § 76 Abs 4 StPO verlangt; die übrigen Bedingungen prüft `StPO.DatenAmtshilfe.uebermittlungDarf`. Was dort nur mangels Ermächtigung nicht geregelt ist, wird hier deshalb `ja`.
    `none` vor 15. August 2015 (Abs 5 gab es noch nicht; ob eine andere Bestimmung ermächtigte, ist nicht geprüft). -/
def datenAusStpo (tag : Datum) (erforderlich : Wertung) (beweisverwendungZulaessig : Bool) (ausserhalbZustaendigkeit geheimhaltungUeberwiegt ermittlungenGefaehrdet : Wertung) : Option Wertung :=
  if !seit .datenAusStpo2015 tag then none
  else some <| Wertung.und erforderlich <| match StPO.DatenAmtshilfe.uebermittlungDarf true beweisverwendungZulaessig ausserhalbZustaendigkeit geheimhaltungUeberwiegt ermittlungenGefaehrdet with
    | .ausgeschlossen => .nein
    | .offen => .offen
    | _ => .ja

/-- Beispiele zu jeder Bedingung, Grenztag 15. August 2015. -/
theorem finstrg_daten_aus_stpo_beispiele :
    let d := datenAusStpo ⟨2026, 3, 2⟩
    d .ja true .nein .nein .nein = some .ja ∧ d .nein true .nein .nein .nein = some .nein ∧ d .ja false .nein .nein .nein = some .nein ∧ d .ja true .ja .nein .nein = some .nein ∧ d .ja true .nein .ja .nein = some .nein ∧ d .ja true .nein .nein .ja = some .nein ∧
    d .ja true .nein .offen .nein = some .offen ∧ datenAusStpo ⟨2015, 8, 14⟩ .ja true .nein .nein .nein = none ∧ datenAusStpo ⟨2015, 8, 15⟩ .ja true .nein .nein .nein = some .ja := by
  decide +kernel

/-! ## Verleitung zur Tat (§ 100) -/

/-- Was mit der Person geschehen ist. -/
inductive Einwirkung where
  /-- Zur Begehung des Finanzvergehens verleitet. -/
  | begehung
  /-- Nur zur Fortsetzung oder Vollendung einer schon begonnenen Tat verleitet. -/
  | fortsetzungOderVollendung
  /-- Durch insgeheim bestellte Personen zu einem Geständnis verlockt, das der Finanzstrafbehörde hinterbracht wurde. -/
  | gestaendnis
  /-- Nur beobachtet. -/
  | beobachtung
  deriving DecidableEq, Repr

/-- § 100 Satz 1: War das verboten? `organ`: Gehandelt hat ein Organ einer Dienststelle nach §§ 80, 81 oder jemand in dessen Auftrag; `zurUeberfuehrung`: um Verdachtsgründe zu gewinnen oder die Person zu überführen. -/
def verleitungVerboten (organ zurUeberfuehrung : Bool) : Einwirkung → Bool
  | .beobachtung => false
  | _ => organ && zurUeberfuehrung

/-- § 100 Satz 2: Hat die Finanzstrafbehörde von der Verfolgung dieser Tat abzusehen? Vor 22. Juli 2023 nannte das Gesetz keine Folge (`offen`). -/
def verfolgungUnterbleibt (tag : Datum) (organ zurUeberfuehrung : Bool) (e : Einwirkung) : Wertung :=
  if !verleitungVerboten organ zurUeberfuehrung e then .nein else match e with
  | .begehung => if seit .verjaehrung2023 tag then .ja else .offen
  | .fortsetzungOderVollendung => .offen
  | .gestaendnis | .beobachtung => .nein

/-- Beispiele zu jeder Einwirkung, Grenztag 22. Juli 2023. -/
theorem finstrg_verleitung_beispiele :
    let u := verfolgungUnterbleibt ⟨2026, 3, 2⟩
    u true true .begehung = .ja ∧ u false true .begehung = .nein ∧ u true false .begehung = .nein ∧ u true true .fortsetzungOderVollendung = .offen ∧ u true true .gestaendnis = .nein ∧ u true true .beobachtung = .nein ∧
    verleitungVerboten true true .gestaendnis = true ∧ verleitungVerboten true true .fortsetzungOderVollendung = true ∧ verleitungVerboten true true .beobachtung = false ∧
    verfolgungUnterbleibt ⟨2023, 7, 21⟩ true true .begehung = .offen ∧ verfolgungUnterbleibt ⟨2023, 7, 22⟩ true true .begehung = .ja := by
  decide +kernel

/-! ## Urkunden (§ 101) -/

/-- **Brücke zur ZPO:** Die Niederschrift einer Behörde beweist, was sie bezeugt; der Gegenbeweis ist zulässig. Eine unterschriebene Privaturkunde beweist nur, dass die Erklärung vom Aussteller stammt, nicht, dass sie stimmt (so auch VwGH 90/15/0124, zur BAO). -/
theorem finstrg_urkunden_wie_zpo :
    ZPO.Urkundenbeweis292.vollerBeweis .imGeltungsgebiet .behoerde .bezeugt true true .offen = .besteht ∧ ZPO.Urkundenbeweis292.gegenbeweisZulaessig .unrichtigeBeurkundung = .besteht ∧ ZPO.Urkundenbeweis292.gegenbeweisZulaessig .unrichtigeTatsache = .besteht ∧
    ZPO.Urkundenbeweis292.privaturkundeBeweist true false .richtigkeitDesInhalts = .nichtGeregelt := by
  decide

/-! ## Beweisanträge (§ 114 Abs 1 und 2) -/

/-- Ein Beweisantrag des Beschuldigten oder eines Nebenbeteiligten. -/
structure Beweisantrag where
  /-- Die Behörde nimmt die Tatsache ohnehin als wahr an. -/
  alsWahrUnterstellt : Bool
  /-- Auf die Tatsache kommt es an. -/
  erheblich : Wertung
  /-- Das Beweismittel ist tauglich, ohne die Beweiswürdigung vorwegzunehmen. -/
  tauglich : Wertung
  /-- Der Antrag soll erst herausfinden, ob es etwas zu beweisen gibt (Erkundungsbeweis). -/
  erkundung : Bool
  deriving DecidableEq, Repr

/-- § 114 Abs 2 Satz 2 mit VwGH 86/16/0199 und 97/15/0167: Muss die Finanzstrafbehörde den Beweis aufnehmen? -/
def stattzugeben (a : Beweisantrag) : Wertung := Wertung.und (Wertung.ofBool (!a.alsWahrUnterstellt && !a.erkundung)) (Wertung.und a.erheblich a.tauglich)

/-- § 114 Abs 2 Satz 3: Ist die Ablehnung in der richtigen Form ergangen? -/
def ablehnungFormgerecht (verkuendet begruendet protokolliert : Bool) : Bool := verkuendet && begruendet && protokolliert

/-- Beispiele zu Beweisanträgen. -/
theorem finstrg_beweisantrag_beispiele :
    stattzugeben ⟨false, .ja, .ja, false⟩ = .ja ∧ stattzugeben ⟨true, .ja, .ja, false⟩ = .nein ∧ stattzugeben ⟨false, .nein, .ja, false⟩ = .nein ∧ stattzugeben ⟨false, .ja, .nein, false⟩ = .nein ∧ stattzugeben ⟨false, .ja, .ja, true⟩ = .nein ∧ stattzugeben ⟨false, .ja, .offen, false⟩ = .offen ∧
    ablehnungFormgerecht true true true = true ∧ ablehnungFormgerecht false true true = false ∧ ablehnungFormgerecht true false true = false ∧ ablehnungFormgerecht true true false = false := by
  decide

/-! ## Dabei sein (§ 114 Abs 3 und 4) -/

/-- § 114 Abs 3 Satz 1 und 2: Dürfen der Beschuldigte und die Nebenbeteiligten von einer Beweisaufnahme ausgeschlossen werden? `wiederholbar`: Sie lässt sich später wiederholen; `besondereUmstaende`: Besondere Umstände sprechen gegen die Beteiligung. -/
def ausschlussErlaubt (wiederholbar besondereUmstaende : Wertung) : Wertung := Wertung.und wiederholbar besondereUmstaende

/-- Was der Beschuldigte zur Beweisaufnahme bekommt. -/
inductive Teilhabe where
  /-- Er ist zu verständigen und darf dabei sein (seit 2008). -/
  | verstaendigungUndTeilnahme
  /-- Er darf dabei sein; von einer Verständigung sprach das Gesetz noch nicht. -/
  | teilnahme
  /-- Er ist ausgeschlossen, muss aber vor Abschluss des Untersuchungsverfahrens Beweise und Ergebnis kennenlernen und sich äußern können. -/
  | spaetereKenntnis
  /-- Es ist offen, ob er ausgeschlossen werden darf. -/
  | offen
  deriving DecidableEq, Repr

/-- § 114 Abs 3: Was steht ihm zu? `ausgeschlossen`: Die Behörde will ihn ausschließen; ein unerlaubter Ausschluss zählt nicht. -/
def teilhabe (tag : Datum) (ausgeschlossen : Bool) (wiederholbar besondereUmstaende : Wertung) : Teilhabe :=
  match (if ausgeschlossen then ausschlussErlaubt wiederholbar besondereUmstaende else .nein) with
  | .ja => .spaetereKenntnis
  | .offen => .offen
  | .nein => if seit .auslieferung2008 tag then .verstaendigungUndTeilnahme else .teilnahme

/-- Beispiele zur Teilnahme: Vom einmaligen Beweis darf niemand ausgeschlossen werden. Grenztag 1. Jänner 2008. -/
theorem finstrg_teilhabe_beispiele :
    let t := teilhabe ⟨2026, 3, 2⟩
    t false .ja .ja = .verstaendigungUndTeilnahme ∧ t true .ja .ja = .spaetereKenntnis ∧ t true .nein .ja = .verstaendigungUndTeilnahme ∧ t true .ja .nein = .verstaendigungUndTeilnahme ∧ t true .ja .offen = .offen ∧
    teilhabe ⟨2007, 12, 31⟩ false .ja .nein = .teilnahme ∧ teilhabe ⟨2008, 1, 1⟩ false .ja .nein = .verstaendigungUndTeilnahme := by
  decide +kernel

/-- § 114 Abs 4 Satz 2: Bekommt die vernommene Person eine Ausfertigung der Niederschrift? `rechtzeitigVerlangt`: spätestens unmittelbar nach Beginn der Beweisaufnahme; `erschwerung`: Besondere Umstände lassen befürchten, dass die Ausfolgung die Untersuchung erschwert. -/
def ausfertigung (rechtzeitigVerlangt : Bool) (erschwerung : Wertung) : Wertung := Wertung.und (Wertung.ofBool rechtzeitigVerlangt) (Wertung.nicht erschwerung)

/-- Beispiele zur Ausfertigung: Wer erst am Ende fragt, hat keinen Anspruch nach diesem Satz. -/
theorem finstrg_ausfertigung_beispiele : ausfertigung true .nein = .ja ∧ ausfertigung false .nein = .nein ∧ ausfertigung true .ja = .nein ∧ ausfertigung true .offen = .offen := by
  decide

end AustrianLawLean.FinStrG.Beweise
