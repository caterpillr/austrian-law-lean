import AustrianLawLean.GSpG.Begriffe
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Verwaltungsstrafen, § 168 StGB und Einziehung (§§ 52, 53, 54 GSpG, § 168 StGB)

Fassung: RIS, geltende Fassung am 30. Dezember 2026 (nach BGBl. I Nr. 128/2026). GSpG § 52
(`NOR40282754`), § 53 (`NOR40124347`), § 54 (`NOR40282760`), § 60 (`NOR40282768`); StGB § 168
(`NOR12029714`); VStG § 1 (`NOR40147705`).

Zitate:
* **§ 52 Abs 1 GSpG** (Auszug): „Es begeht eine Verwaltungsübertretung und ist von der Behörde in den
  Fällen der Z 1 mit einer Geldstrafe von bis zu 60 000 Euro und in den Fällen der Z 2 bis 11 mit bis
  zu 22 000 Euro zu bestrafen, 1. wer zur Teilnahme vom Inland aus verbotene Ausspielungen im Sinne
  des § 2 Abs. 4 veranstaltet, organisiert oder unternehmerisch zugänglich macht oder sich als
  Unternehmer im Sinne des § 2 Abs. 2 daran beteiligt; 2. wer gewerbsmäßig ohne Berechtigung
  Spielanteile eines von diesem Bundesgesetz erfassten Glücksspieles […] veräußert oder an andere
  überlässt; […] 6. wer die Teilnahme an verbotenen Ausspielungen im Sinne des § 2 Abs. 4 –
  insbesondere durch die Vermittlung der Spielteilnahme, das Bereithalten von anderen
  Eingriffsgegenständen als Glücksspielautomaten oder die unternehmerische Schaltung von
  Internet-Links – fördert oder ermöglicht; 7. wer technische Hilfsmittel (z. B. eine entsprechend
  geeignete Fernbedienung) bereit hält, mit sich führt oder einsetzt, die geeignet sind, sich selbst
  oder anderen einen unlauteren Spielvorteil zu verschaffen oder den Spielablauf zu beeinflussen; […]
  9. wer verbotene Ausspielungen (§ 2 Abs. 4) im Inland bewirbt oder deren Bewerbung ermöglicht, oder
  den Besuch einer ausländischen, in Mitgliedstaaten der EU oder des EWR gelegenen Spielbank im Inland
  bewirbt oder dessen Bewerbung ermöglicht, es sei denn, es liegt eine Bewilligung gemäß § 31e Abs. 1
  vor; 10. wer bei der Durchführung von Ausspielungen Trinkgelder direkt annimmt.“ (bis 28. Dezember
  2026: Z 9 nur verbotene Ausspielungen, Ausnahme Bewilligung nach § 56 Abs 2; Z 10 Weiterleitung durch
  Kreditinstitute, Z 11 Trinkgelder)
* **§ 52 Abs 2 GSpG:** „Bei Übertretung des Abs. 1 Z 1 mit bis zu drei Glücksspielautomaten oder
  anderen Eingriffsgegenständen ist für jeden Glücksspielautomaten oder anderen Eingriffsgegenstand
  eine Geldstrafe in der Höhe von 1 000 Euro bis zu 10 000 Euro, im Falle der erstmaligen und
  weiteren Wiederholung von 3 000 Euro bis zu 30 000 Euro, bei Übertretung mit mehr als drei
  Glücksspielautomaten oder anderen Eingriffsgegenständen für jeden Glücksspielautomaten oder
  anderen Eingriffsgegenstand eine Geldstrafe von 3 000 Euro bis zu 30 000 Euro, im Falle der
  erstmaligen und weiteren Wiederholung von 6 000 Euro bis zu 60 000 Euro zu verhängen. Bei
  Übertretung des Abs. 1 Z 1 mit Online-Glücksspielen im Sinne des § 13 Abs. 1 erster Satz ist eine
  Geldstrafe bis zu 1 000 000 Euro zu verhängen.“ (letzter Satz seit 29. Dezember 2026)
* **§ 52 Abs 3 GSpG:** „Ist durch eine Tat sowohl der Tatbestand der Verwaltungsübertretung nach § 52
  als auch der Tatbestand des § 168 StGB verwirklicht, so ist nur nach den Verwaltungsstrafbestimmungen
  des § 52 zu bestrafen.“
* **§ 52 Abs 4 Satz 2 GSpG:** „Gegenstände, mit deren Hilfe eine verbotene Ausspielung im Sinne des §
  2 Abs. 4 durchgeführt oder auf andere Weise in das Glücksspielmonopol des Bundes eingegriffen wird,
  unterliegen, sofern sie nicht gemäß § 54 einzuziehen sind, dem Verfall.“
* **§ 52 Abs 5 GSpG** (seit 29. Dezember 2026): „Zu Geldstrafen wegen Verwaltungsübertretungen nach
  Abs. 1 Z 1 sind Ersatzfreiheitsstrafen bis zu sechs Wochen zu verhängen. Eine Ersatzfreiheitsstrafe
  von kumuliert mehr als sechs Monaten ist nicht zulässig.“ Davor stand hier die Strafe für den
  Teilnehmer an elektronischen Lotterien ohne Konzession (7 500 Euro bei Vorsatz, sonst 1 500 Euro).
* **§ 1 Abs 2 VStG:** „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn,
  dass das zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger
  wäre.“
* **§ 53 Abs 1 GSpG** (Auszug): „Die Behörde kann die Beschlagnahme der Glücksspielautomaten, der
  sonstigen Eingriffsgegenstände und der technischen Hilfsmittel anordnen, und zwar sowohl wenn der
  Verfall als auch wenn die Einziehung vorgesehen ist, wenn 1. der Verdacht besteht, dass a) mit
  Glücksspielautomaten oder sonstigen Eingriffsgegenständen, mit denen in das Glücksspielmonopol des
  Bundes eingegriffen wird, fortgesetzt gegen eine oder mehrere Bestimmungen des § 52 Abs. 1
  verstoßen wird, oder b) durch die Verwendung technischer Hilfsmittel gegen § 52 Abs. 1 Z 7 verstoßen
  wird oder 2. fortgesetzt oder wiederholt mit Glücksspielautomaten oder sonstigen
  Eingriffsgegenständen gemäß Z 1 lit. a gegen eine oder mehrere Bestimmungen des § 52 Abs. 1
  verstoßen wird oder 3. fortgesetzt oder wiederholt durch die Verwendung technischer Hilfsmittel
  gegen § 52 Abs. 1 Z 7 verstoßen wird.“
* **§ 54 Abs 1 GSpG:** „Gegenstände, mit denen gegen eine oder mehrere Bestimmungen des § 52 Abs. 1
  verstoßen wird, sind zur Verhinderung weiterer Verwaltungsübertretungen gemäß einer oder mehrerer
  Bestimmungen des § 52 Abs. 1 einzuziehen, es sei denn der Verstoß war geringfügig.“
* **§ 54 Abs 3 GSpG:** „Eingezogene Gegenstände sind nach Rechtskraft des Einziehungsbescheides binnen
  Jahresfrist von der Behörde nachweislich zu vernichten. Geld, das sich in Gegenständen befindet oder
  befunden hat (gesonderte Verwahrung), mit denen gegen eine oder mehrere Bestimmungen des § 52 Abs. 1
  verstoßen wurde oder die mit diesen Gegenständen funktional verbunden gewesen sind, ist, allenfalls
  mittels gesonderten Bescheids, zum Bundesschatz einzuziehen.“
* **§ 60 Abs 61 Satz 1 GSpG:** „§ 54 in der Fassung des Bundesgesetzes BGBl. I Nr. 128/2026 ist
  erstmalig auf Sachverhalte (§ 52 Abs. 1) anzuwenden, die nach dem 31. Dezember 2026 liegen.“
* **§ 168 StGB:** „(1) Wer ein Spiel, bei dem Gewinn und Verlust ausschließlich oder vorwiegend vom
  Zufall abhängen oder das ausdrücklich verboten ist, veranstaltet oder eine zur Abhaltung eines
  solchen Spieles veranstaltete Zusammenkunft fördert, um aus dieser Veranstaltung oder Zusammenkunft
  sich oder einem anderen einen Vermögensvorteil zuzuwenden, ist mit Freiheitsstrafe bis zu sechs
  Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen, es sei denn, daß bloß zu
  gemeinnützigen Zwecken oder bloß zum Zeitvertreib und um geringe Beträge gespielt wird. (2) Wer sich
  gewerbsmäßig an einem solchen Spiel beteiligt, ist mit Freiheitsstrafe bis zu sechs Monaten oder
  mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §52"` (Vwgh: 692 Treffer, Justiz: 2, Vfgh: 0), `"GSpG §1"`, `"GSpG §2"`,
5. Dezember 2026; gelesen wurden die ersten Rechtssätze.
* **VwGH Ra 2024/12/0057 (ECLI:AT:VWGH:2026:RA2024120057.L02 und .L03; Stammrechtssatz Ra 2016/17/0173):** »Mit dem vierten Tatbild des § 52 Abs 1 Z 1 GSpG ist eine Person gemeint, die nicht Veranstalter ist,
  sondern sich nur in irgendeiner Weise an der Veranstaltung unternehmerisch im Sinn des § 2 Abs 2
  GSpG beteiligt.« Auch das entgeltliche Überlassen von Räumlichkeiten kann es erfüllen, setzt aber
  Feststellungen zur subjektiven Tatseite voraus (Kenntnisstand des Überlassers). Das Modell hat das
  als Parameter `unternehmerischeBeteiligung` und `subjektivVorwerfbar`; die Frage der Vorwerfbarkeit
  selbst beantwortet es nicht.
* **VwGH Ra 2025/12/0008 (ECLI:AT:VWGH:2026:RA2025120008.L01):** Es kommt nicht darauf an, dass der
  Empfänger der Unterstützungsleistung der Veranstalter ist; ausschlaggebend ist die unternehmerische
  Beteiligung im Sinn des § 2 Abs 2.
* **VwGH Ra 2017/17/0313 (ECLI:AT:VWGH:2017:RA2017170313.L03):** Seit der Neufassung des § 52 Abs 3 durch
  BGBl I Nr 13/2014 (ab 1. März 2014) kommt Feststellungen über mögliche Einsatzhöhen für spätere
  Deliktszeiträume in der Regel keine Bedeutung mehr zu; der Vorrang der Verwaltungsstrafe gilt also
  unabhängig von der Einsatzhöhe.
* **VwGH Ra 2015/09/0068 (ECLI:AT:VWGH:2016:RA2015090068.L01; abgefragt `ris.py judikatur "GSpG §52 Abs3"`,
  16 Treffer, gelesen):** Für Taten vor dem 1. März 2014 war bei möglichen Höchsteinsätzen über 10 Euro nur
  § 168 StGB gegeben, keine Verwaltungsübertretung; § 52 Abs 1 und 3 idF BGBl I Nr 13/2014 ist auch nicht
  über das Günstigkeitsprinzip (§ 1 Abs 2 VStG) anwendbar. Das Modell gilt nur für Taten ab dieser Fassung.
* **OGH RS0135233 (ECLI:AT:OGH0002:2024:RS0135233, 1 Ob 77/24s):** »Strafbestimmungen des
  Glücksspielgesetzes, die die Einhaltung der Regelungen dieses Gesetzes absichern sollen, bezwecken
  nicht den Schutz der (Vermögens-)Interessen einzelner Spieler.« (Amtshaftung; hier nur Quelle, das
  Zivilrecht ist nicht modelliert.)

## Befunde

* **Vorrang der Verwaltungsstrafe (`abs3_vorrang`, `gericht_nur_ohne_verwaltungsuebertretung`):**
  Verwirklicht eine Tat § 52 GSpG und § 168 StGB, wird nur nach § 52 bestraft (Abs 3). Eine gerichtliche
  Strafbarkeit nach § 168 StGB bleibt daher nur, wo § 52 nicht verwirklicht ist. Der Automat im
  Wirtshaus (verbotene Ausspielung) ist damit Verwaltungsunrecht, die private Pokerrunde
  (kein Unternehmer, kein § 52) kann bei Gewinnabsicht des Veranstalters und ohne die Ausnahmen des
  § 168 Abs 1 ein Fall für § 168 StGB sein.
* **Pro Gerät höchstens 60 000 Euro (`rahmen_pro_geraet_hoechstens_abs1`):** Der Höchstbetrag des § 52
  Abs 2 je Gerät übersteigt den Höchstbetrag des Abs 1 Z 1 nie; bei mehreren Geräten wird er je Gerät
  verhängt (`wiederholung_nie_milder`, `mehr_als_drei_geraete_nie_milder_je_geraet`).
* **Spieler seit 29. Dezember 2026 nicht mehr in § 52 (`teilnehmer_nach_novelle`):** Der Teilnehmer an
  elektronischen Lotterien ohne Konzession wird nur noch bestraft, wenn Tat **und** Entscheidung vor dem
  29. Dezember 2026 liegen (§ 1 Abs 2 VStG: das spätere Recht ist günstiger). Der Teilnehmer am
  Wirtshausautomaten war nie erfasst; das Modell antwortet dort `none` („nicht in § 52 genannt“, nicht
  „straflos“).
* **Online-Glücksspiel (`online_rahmen`):** Seit 29. Dezember 2026 bis zu 1 000 000 Euro statt der
  Höchststrafe des Abs 1 Z 1 von 60 000 Euro.
* **Werbung (`werbung_nur_fuer_verbotene_oder_spielbank`):** Z 9 setzt eine verbotene Ausspielung
  voraus oder, seit 29. Dezember 2026, die Werbung für den Besuch einer Spielbank in der EU oder im
  EWR ohne Bewilligung nach § 31e Abs 1.

**Annahmen:** Täterschaft und Verschulden (§§ 5, 7 VStG), Vorsatz und die Frage der unternehmerischen
Beteiligung sind Parameter. „Wiederholung“ heißt im Modell ein einfacher Bool für „erstmalige und
weitere Wiederholung“. Der Gesamtrahmen ist die Summe je Gerät (nach dem Wortlaut „für jeden“); die
Kumulation nach § 22 VStG ist nicht geprüft.

## Nicht modelliert

* Die Ziffern 3, 4, 5 und Trinkgelder (bis 28. Dezember 2026 Z 11, seither Z 10; die frühere Z 10,
  Weiterleitung durch Kreditinstitute, entfällt) des § 52 Abs 1 (mit dem Höchstbetrag in
  `hoechststrafeEuro`, aber ohne Tatbestandsprüfung), Verjährung und Verfahren (`VStG.Verjaehrung`),
  Zuständigkeit (Behörde), die Umrechnung in Ersatzfreiheitsstrafe (nur die Höchstdauer),
  Verwirklichung im Ausland (§ 52 Abs 4 Satz 1).
* Bewilligungen nach § 56 Abs 2 aF bis 30. Juni 2027 (§ 60 Abs 58) nur als Parameter `bewilligung`.
  Der Übergang von früher beschlagnahmten Gegenständen und Geld ins Eigentum des Bundes mit 1. Jänner
  2030 (§ 60 Abs 61 Satz 2 und 3).
* Beschlagnahme im Einzelnen (§ 53 Abs 2 bis 4: vorläufige Beschlagnahme durch Organe der öffentlichen
  Aufsicht, Vierwochenfrist), das Verfahren der Einziehung (§ 54 Abs 2), Verfall im Verfahren (§ 52
  Abs 4), Lesart von „geringfügig“, Ausnahmen für Landesausspielungen.
* § 168 StGB: die Wertungen „gemeinnützige Zwecke“, „Zeitvertreib und geringe Beträge“ und
  Gewerbsmäßigkeit sind Parameter; § 168 Abs 2 (gewerbsmäßige Beteiligung) ist nur als Strafdrohung
  geführt, ebenso die Strafzumessung (Tagessatz).
* Gewinne und Steuer: Das Gesetz zum Einkommen (EStG) und die Glücksspielabgaben (§§ 57 ff GSpG)
  fehlen. Der RIS-Wortlaut dazu wurde nicht ausgewertet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53, 54 GSpG, § 168 StGB, VwGH Ra 2024/12/0057, OGH RS0135233 | `abs3_vorrang`, `gericht_nur_ohne_verwaltungsuebertretung`, `rahmen_pro_geraet_hoechstens_abs1`, `wiederholung_nie_milder`, `teilnehmer_nach_novelle`, `online_rahmen`, `geld_beispiele`

namespace AustrianLawLean.GSpG.Strafen

open Begriffe StGB.AllgemeinerTeil Grundlagen

/-- Wie sich die Person an der Ausspielung betätigt (§ 52 Abs 1 Z 1). -/
inductive Handlung where
  /-- Veranstalten, organisieren oder unternehmerisch zugänglich machen. -/
  | veranstaltenOderZugaenglichMachen
  /-- Als Unternehmer im Sinn des § 2 Abs 2 daran beteiligt (vierter Tatbild, VwGH). -/
  | unternehmerischeBeteiligung
  /-- Etwas anderes (kein Tatbild der Z 1). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 52 Abs 1 Z 1: verbotene Ausspielung im Sinn des § 2 Abs 4, Teilnahme vom Inland aus, und eines
    der Tatbilder. Die Beteiligung braucht außerdem die subjektive Vorwerfbarkeit (VwGH Ra 2024/12/0057;
    bei Veranstalten ist sie hier mitgedacht). -/
def z1Erfuellt (e : Einordnung) (vomInlandAus : Bool) (h : Handlung) (subjektivVorwerfbar : Bool) :
    Bool :=
  decide (e = .verboteneAusspielung) && vomInlandAus &&
    match h with
    | .veranstaltenOderZugaenglichMachen => true
    | .unternehmerischeBeteiligung => subjektivVorwerfbar
    | .sonstiges => false

/-- § 52 idF BGBl. I Nr. 128/2026: in Kraft seit 29. Dezember 2026 (§ 60 Abs 53). -/
def novelle2026 (tag : Datum) : Bool := Datum.le ⟨2026, 12, 29⟩ tag

/-- § 52 Abs 1 Z 9: Werbung im Inland für eine verbotene Ausspielung; seit 29. Dezember 2026 auch für
    den Besuch einer Spielbank in der EU oder im EWR (`besuchSpielbankEuEwr`). `bewilligung`: eine
    Bewilligung nach § 31e Abs 1 (davor § 56 Abs 2, diese bis 30. Juni 2027 ausübbar) liegt vor. -/
def z9Erfuellt (tatTag : Datum) (e : Einordnung) (imInland besuchSpielbankEuEwr bewilligung : Bool) :
    Bool :=
  (decide (e = .verboteneAusspielung) || (novelle2026 tatTag && besuchSpielbankEuEwr))
    && imInland && !bewilligung

/-- § 52 Abs 1: die Tatbestände, die das Modell benennt (Z 8 aufgehoben). -/
inductive Ziffer where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z9 | z10 | z11
  deriving DecidableEq, Repr

/-- § 52 Abs 1 Satz 1: Höchststrafe in Euro: 60 000 für Z 1, 22 000 für Z 2 bis 11. Seit 29. Dezember 2026
    steht Trinkgelder unter Z 10, die Z 11 gibt es nicht mehr; der Betrag bleibt gleich. -/
def hoechststrafeEuro : Ziffer → Nat
  | .z1 => 60000
  | _ => 22000

/-- § 52 Abs 2: Geldstrafe je Gerät (mindestens, höchstens) in Euro, bei Übertretung des Abs 1 Z 1
    mit `anzahl` Glücksspielautomaten oder anderen Eingriffsgegenständen; `wiederholung`: erstmalige
    und weitere Wiederholung. -/
def rahmenProGeraet (anzahl : Nat) (wiederholung : Bool) : Nat × Nat :=
  if anzahl ≤ 3 then
    if wiederholung then (3000, 30000) else (1000, 10000)
  else
    if wiederholung then (6000, 60000) else (3000, 30000)

/-- § 52 Abs 2: Gesamtrahmen als Summe über alle Geräte („für jeden“). -/
def rahmenGesamt (anzahl : Nat) (wiederholung : Bool) : Nat × Nat :=
  (anzahl * (rahmenProGeraet anzahl wiederholung).1, anzahl * (rahmenProGeraet anzahl wiederholung).2)

/-- § 52 Abs 2 letzter Satz: Höchststrafe in Euro für Z 1 mit Online-Glücksspiel (§ 13 Abs 1 Satz 1) am
    Tag der Tat. Bis 28. Dezember 2026 galt die Höchststrafe des Abs 1 Z 1. -/
def hoechststrafeOnlineEuro (tatTag : Datum) : Nat :=
  if novelle2026 tatTag then 1000000 else hoechststrafeEuro .z1

/-- § 52 Abs 5 (seit 29. Dezember 2026): Höchstdauer der Ersatzfreiheitsstrafe in Wochen für Z 1.
    `none` vor der Novelle (dann die allgemeine Regel des VStG, nicht modelliert). Kumuliert höchstens
    sechs Monate. -/
def ersatzfreiheitsstrafeHoechstWochen (tatTag : Datum) : Option Nat :=
  if novelle2026 tatTag then some 6 else none

/-- Die Teilnahme als Spieler (§ 52 Abs 5 in der Fassung bis 28. Dezember 2026). -/
inductive Teilnahme where
  /-- Elektronische Lotterie ohne Konzession, Einsätze vom Inland aus. -/
  | elektronischeLotterieOhneKonzession (vorsaetzlich : Bool)
  /-- Teilnahme an einer sonstigen verbotenen Ausspielung (etwa am Wirtshausautomaten). -/
  | sonstigeVerboteneAusspielung
  deriving DecidableEq, Repr

/-- Höchststrafe für den Teilnehmer in Euro nach Tatzeit und Zeit der Entscheidung erster Instanz. Die
    Strafe ist seit 29. Dezember 2026 weggefallen; wegen § 1 Abs 2 VStG trifft sie auch ältere Taten
    nicht mehr, über die erst danach entschieden wird. `none`: § 52 nennt keine Strafe; das heißt nicht
    „straflos“ (Landesrecht ist nicht geprüft). -/
def teilnehmerHoechststrafe (tatTag entscheidungsTag : Datum) (t : Teilnahme) : Option Nat :=
  if novelle2026 tatTag || novelle2026 entscheidungsTag then none
  else match t with
    | .elektronischeLotterieOhneKonzession true => some 7500
    | .elektronischeLotterieOhneKonzession false => some 1500
    | .sonstigeVerboteneAusspielung => none

/-- Folge, wenn eine Tat § 52 GSpG und § 168 StGB berührt (§ 52 Abs 3). -/
inductive Folge where
  /-- Nur Verwaltungsstrafe nach § 52. -/
  | nurVerwaltungsstrafe
  /-- Nur § 168 StGB (gerichtliche Strafe); § 52 ist nicht verwirklicht. -/
  | nurGerichtlich
  /-- Weder § 52 GSpG noch § 168 StGB sind verwirklicht; andere Normen sind nicht geprüft. -/
  | keinTatbestandDieserNormen
  deriving DecidableEq, Repr

/-- § 52 Abs 3: Ist sowohl § 52 als auch § 168 StGB verwirklicht, wird nur nach § 52 bestraft. -/
def folge (verwaltungsuebertretung stgb168 : Bool) : Folge :=
  if verwaltungsuebertretung then .nurVerwaltungsstrafe
  else if stgb168 then .nurGerichtlich
  else .keinTatbestandDieserNormen

/-- § 168 StGB Abs 1: Tatbestand des Veranstaltens. -/
structure Veranstaltung168 where
  /-- Spiel, bei dem Gewinn und Verlust ausschließlich oder vorwiegend vom Zufall abhängen, oder
      das ausdrücklich verboten ist. -/
  zufallOderVerboten : Bool
  /-- Veranstalten oder Fördern einer Zusammenkunft. -/
  veranstaltetOderFoerdert : Bool
  /-- Absicht, sich oder einem anderen einen Vermögensvorteil zuzuwenden. -/
  vermoegensvorteil : Bool
  /-- Ausnahme: bloß zu gemeinnützigen Zwecken. -/
  gemeinnuetzig : Bool := false
  /-- Ausnahme: bloß zum Zeitvertreib und um geringe Beträge. -/
  zeitvertreibGeringeBetraege : Bool := false
  deriving DecidableEq, Repr

/-- § 168 Abs 1 StGB. -/
def Veranstaltung168.erfuellt (v : Veranstaltung168) : Bool :=
  v.zufallOderVerboten && v.veranstaltetOderFoerdert && v.vermoegensvorteil &&
    !v.gemeinnuetzig && !v.zeitvertreibGeringeBetraege

/-- § 168 Abs 1 und 2 StGB: Freiheitsstrafe bis zu sechs Monaten (oder Geldstrafe bis zu 360
    Tagessätzen), daher ein Vergehen nach § 17 StGB. -/
def strafdrohung168 : Strafdrohung := .freiheitsstrafeMonate 0 6

/-- Beispiele: Der Wirtshausautomat, die Pokerrunde mit Gewinnabsicht und die harmlose Runde. -/
theorem fall_beispiele :
    -- Wirtshausautomat: Verwaltungsübertretung nach Z 1, Rahmen nach Abs 2 (1 Gerät, erstmals)
    z1Erfuellt automatImWirtshaus.einordnung true .veranstaltenOderZugaenglichMachen false = true ∧
    rahmenProGeraet 1 false = (1000, 10000) ∧
    -- Pokerrunde unter Freunden: kein § 52, aber § 168 StGB bei Gewinnabsicht
    z1Erfuellt pokerrunde.einordnung true .veranstaltenOderZugaenglichMachen false = false ∧
    ({ zufallOderVerboten := true, veranstaltetOderFoerdert := true, vermoegensvorteil := true }
      : Veranstaltung168).erfuellt = true ∧
    folge false true = .nurGerichtlich ∧
    -- nur zum Zeitvertreib um geringe Beträge: weder noch
    ({ zufallOderVerboten := true, veranstaltetOderFoerdert := true, vermoegensvorteil := true,
       zeitvertreibGeringeBetraege := true } : Veranstaltung168).erfuellt = false ∧
    folge false false = .keinTatbestandDieserNormen := by
  decide

/-- Befund (§ 52 Abs 3): Der Vorrang der Verwaltungsstrafe. Trifft beides zu, gilt nur § 52. -/
theorem abs3_vorrang (stgb168 : Bool) : folge true stgb168 = .nurVerwaltungsstrafe := by
  simp [folge]

/-- Befund: Eine gerichtliche Strafe nach § 168 StGB bleibt nur, wo keine Verwaltungsübertretung nach
    § 52 vorliegt. -/
theorem gericht_nur_ohne_verwaltungsuebertretung (v s : Bool) (h : folge v s = .nurGerichtlich) :
    v = false := by
  cases v <;> simp [folge] at h ⊢

/-- Befund: § 168 StGB ist ein Vergehen (Freiheitsstrafe höchstens sechs Monate). -/
theorem stgb168_vergehen : deliktsart true strafdrohung168 = .vergehen := by decide

/-- Befund: Der Höchstbetrag je Gerät nach Abs 2 überschreitet nie den Höchstbetrag des Abs 1 Z 1. -/
theorem rahmen_pro_geraet_hoechstens_abs1 (n : Nat) (w : Bool) :
    (rahmenProGeraet n w).2 ≤ hoechststrafeEuro .z1 := by
  unfold rahmenProGeraet hoechststrafeEuro
  split <;> split <;> decide

/-- Befund: Die Wiederholung ist nie milder (Mindest- und Höchststrafe je Gerät steigen oder bleiben). -/
theorem wiederholung_nie_milder (n : Nat) :
    (rahmenProGeraet n false).1 ≤ (rahmenProGeraet n true).1 ∧
    (rahmenProGeraet n false).2 ≤ (rahmenProGeraet n true).2 := by
  unfold rahmenProGeraet
  split <;> decide

/-- Befund: Mit mehr als drei Geräten ist die Strafe je Gerät nie milder als mit höchstens dreien. -/
theorem mehr_als_drei_geraete_nie_milder_je_geraet (n m : Nat) (hn : n ≤ 3) (hm : 3 < m) (w : Bool) :
    (rahmenProGeraet n w).1 ≤ (rahmenProGeraet m w).1 ∧
    (rahmenProGeraet n w).2 ≤ (rahmenProGeraet m w).2 := by
  have h1 : ¬ m ≤ 3 := by omega
  unfold rahmenProGeraet
  simp only [hn, h1, ite_true, ite_false]
  cases w <;> decide

/-- Beispiele für den Gesamtrahmen: drei Automaten erstmals, vier Automaten bei Wiederholung. -/
theorem rahmen_gesamt_beispiele :
    rahmenGesamt 3 false = (3000, 30000) ∧ rahmenGesamt 4 true = (24000, 240000) := by
  decide

/-- Befund: Der Teilnehmer am Wirtshausautomaten wird nie erfasst; bei elektronischen Lotterien ohne
    Konzession gilt 7 500 (Vorsatz) oder 1 500 Euro, wenn Tat und Entscheidung vor dem 29. Dezember 2026
    liegen. -/
theorem teilnehmer_automat_nicht_in_abs5 :
    teilnehmerHoechststrafe ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .sonstigeVerboteneAusspielung = none ∧
    teilnehmerHoechststrafe ⟨2026, 1, 1⟩ ⟨2026, 12, 28⟩ (.elektronischeLotterieOhneKonzession true)
      = some 7500 ∧
    teilnehmerHoechststrafe ⟨2026, 1, 1⟩ ⟨2026, 12, 28⟩ (.elektronischeLotterieOhneKonzession false)
      = some 1500 := by
  decide

/-- Befund: Nach der Novelle trifft die Teilnehmerstrafe niemanden mehr, auch nicht bei alten Taten, über
    die erst ab 29. Dezember 2026 entschieden wird. -/
theorem teilnehmer_nach_novelle :
    teilnehmerHoechststrafe ⟨2026, 1, 1⟩ ⟨2026, 12, 29⟩ (.elektronischeLotterieOhneKonzession true) = none ∧
    teilnehmerHoechststrafe ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ (.elektronischeLotterieOhneKonzession true) = none := by
  decide

/-- Befund (§ 52 Abs 2 letzter Satz, Abs 5): Online bis 1 000 000 Euro ab 29. Dezember 2026 und
    Ersatzfreiheitsstrafe bis sechs Wochen; davor 60 000 Euro. -/
theorem online_rahmen :
    hoechststrafeOnlineEuro ⟨2026, 12, 28⟩ = 60000 ∧
    hoechststrafeOnlineEuro ⟨2026, 12, 29⟩ = 1000000 ∧
    ersatzfreiheitsstrafeHoechstWochen ⟨2026, 12, 28⟩ = none ∧
    ersatzfreiheitsstrafeHoechstWochen ⟨2026, 12, 29⟩ = some 6 := by
  decide

/-- Befund: Z 9 (Werbung) setzt eine verbotene Ausspielung voraus oder, seit 29. Dezember 2026, die
    Werbung für den Besuch einer Spielbank in der EU oder im EWR. -/
theorem werbung_nur_fuer_verbotene_oder_spielbank (t : Datum) (e : Einordnung) (i s b : Bool)
    (h : z9Erfuellt t e i s b = true) :
    e = .verboteneAusspielung ∨ (novelle2026 t = true ∧ s = true) := by
  unfold z9Erfuellt at h
  simp at h
  rcases h.1.1 with h1 | h1
  · exact .inl h1
  · exact .inr h1

/-- Beispiele für Z 9: Werbung für den Automaten ist strafbar, mit Bewilligung nicht, und für eine
    erlaubte Ausspielung nicht; Werbung für den Besuch einer Spielbank in der EU ist seit 29. Dezember
    2026 ohne Bewilligung strafbar. -/
theorem werbung_beispiele :
    z9Erfuellt ⟨2026, 1, 1⟩ .verboteneAusspielung true false false = true ∧
    z9Erfuellt ⟨2026, 1, 1⟩ .verboteneAusspielung true false true = false ∧
    z9Erfuellt ⟨2026, 1, 1⟩ .erlaubteAusspielung true false false = false ∧
    z9Erfuellt ⟨2026, 12, 28⟩ .erlaubteAusspielung true true false = false ∧
    z9Erfuellt ⟨2026, 12, 29⟩ .erlaubteAusspielung true true false = true ∧
    z9Erfuellt ⟨2026, 12, 29⟩ .erlaubteAusspielung true true true = false := by
  decide

/-- Beispiele für die Beteiligung (VwGH): Vermieter des Lokals ohne Kenntnis ist nicht erfasst, mit
    Anhaltspunkten schon. -/
theorem beteiligung_beispiele :
    z1Erfuellt .verboteneAusspielung true .unternehmerischeBeteiligung false = false ∧
    z1Erfuellt .verboteneAusspielung true .unternehmerischeBeteiligung true = true ∧
    z1Erfuellt .verboteneAusspielung false .veranstaltenOderZugaenglichMachen false = false := by
  decide

/-! ## Beschlagnahme und Einziehung (§§ 53, 54) -/

/-- Was mit einem Gegenstand (Automat, Eingriffsgegenstand) geschieht. -/
inductive Gegenstandsfolge where
  /-- § 54 Abs 1: Der Gegenstand ist einzuziehen (Bescheid, Vernichtung binnen Jahresfrist nach
      Rechtskraft, § 54 Abs 3). -/
  | einziehung
  /-- § 52 Abs 4 Satz 2: Verfall, wenn nicht einzuziehen. -/
  | verfall
  /-- Keine dieser Folgen nach dem Modell. -/
  | keine
  deriving DecidableEq, Repr

/-- § 54 Abs 1 und § 52 Abs 4 Satz 2: Wird mit dem Gegenstand gegen § 52 Abs 1 verstoßen, ist er
    einzuziehen, es sei denn, der Verstoß war geringfügig; dann (und bei Hilfe zu einer verbotenen
    Ausspielung oder Eingriff in das Monopol) bleibt der Verfall. -/
def gegenstandsfolge (verstossGegenAbs1 geringfuegig eingriffOderHilfe : Bool) : Gegenstandsfolge :=
  if verstossGegenAbs1 && !geringfuegig then .einziehung
  else if eingriffOderHilfe then .verfall
  else .keine

/-- § 53 Abs 1: Die Behörde kann beschlagnahmen bei Verdacht fortgesetzten Verstoßes mit Automaten
    (Z 1 lit a), bei Verdacht der Verwendung technischer Hilfsmittel (Z 1 lit b) oder bei
    fortgesetztem oder wiederholtem Verstoß (Z 2 und 3). -/
def beschlagnahmeMoeglich (verdachtFortgesetztMitGeraeten verdachtHilfsmittelZ7
    fortgesetztOderWiederholt : Bool) : Bool :=
  verdachtFortgesetztMitGeraeten || verdachtHilfsmittelZ7 || fortgesetztOderWiederholt

/-- § 54 Abs 3 Satz 2: Geld in (oder mit) dem Gegenstand, mit dem gegen § 52 Abs 1 verstoßen wurde, ist
    zum Bundesschatz einzuziehen; nach § 60 Abs 61 für Sachverhalte nach dem 31. Dezember 2026. `false`
    heißt nur, dass diese Regel nicht greift. -/
def geldEinziehen (sachverhaltsTag : Datum) (verstossGegenAbs1 geldImGegenstand : Bool) : Bool :=
  Datum.le ⟨2027, 1, 1⟩ sachverhaltsTag && verstossGegenAbs1 && geldImGegenstand

theorem geld_beispiele :
    geldEinziehen ⟨2026, 12, 31⟩ true true = false ∧
    geldEinziehen ⟨2027, 1, 1⟩ true true = true ∧
    geldEinziehen ⟨2027, 1, 1⟩ false true = false ∧
    geldEinziehen ⟨2027, 1, 1⟩ true false = false := by
  decide

/-- Beispiele (Nicht-Leerheit) für beide Ausgänge der Beschlagnahme und alle Gegenstandsfolgen. -/
theorem gegenstand_beispiele :
    gegenstandsfolge true false true = .einziehung ∧
    gegenstandsfolge true true true = .verfall ∧
    gegenstandsfolge false false false = .keine ∧
    beschlagnahmeMoeglich true false false = true ∧
    beschlagnahmeMoeglich false false false = false := by
  decide

/-- Befund: Die Einziehung ist zwingend (muss), außer bei geringfügigem Verstoß: Wo ein Verstoß nicht
    geringfügig ist, ist der Gegenstand immer einzuziehen. -/
theorem einziehung_zwingend (e : Bool) :
    gegenstandsfolge true false e = .einziehung := by
  simp [gegenstandsfolge]

end AustrianLawLean.GSpG.Strafen
