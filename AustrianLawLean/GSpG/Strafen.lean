import AustrianLawLean.GSpG.Begriffe
import AustrianLawLean.StGB.AllgemeinerTeil

/-!
# Verwaltungsstrafen, § 168 StGB und Einziehung (§§ 52, 53, 54 GSpG, § 168 StGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (`--datum 2028-01-01`: dasselbe Dokument, keine
künftige Fassung kundgemacht). GSpG § 52 (`NOR40217913`), § 53 (`NOR40124347`), § 54
(`NOR40149195`); StGB § 168 (`NOR12029714`).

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
  9. wer verbotene Ausspielungen (§ 2 Abs. 4) im Inland bewirbt oder deren Bewerbung ermöglicht, es
  sei denn es liegt eine Bewilligung gemäß § 56 Abs. 2 vor; […]“
* **§ 52 Abs 2 GSpG:** „Bei Übertretung des Abs. 1 Z 1 mit bis zu drei Glücksspielautomaten oder
  anderen Eingriffsgegenständen ist für jeden Glücksspielautomaten oder anderen Eingriffsgegenstand
  eine Geldstrafe in der Höhe von 1 000 Euro bis zu 10 000 Euro, im Falle der erstmaligen und
  weiteren Wiederholung von 3 000 Euro bis zu 30 000 Euro, bei Übertretung mit mehr als drei
  Glücksspielautomaten oder anderen Eingriffsgegenständen für jeden Glücksspielautomaten oder
  anderen Eingriffsgegenstand eine Geldstrafe von 3 000 Euro bis zu 30 000 Euro, im Falle der
  erstmaligen und weiteren Wiederholung von 6 000 Euro bis zu 60 000 Euro zu verhängen.“
* **§ 52 Abs 3 GSpG:** „Ist durch eine Tat sowohl der Tatbestand der Verwaltungsübertretung nach § 52
  als auch der Tatbestand des § 168 StGB verwirklicht, so ist nur nach den Verwaltungsstrafbestimmungen
  des § 52 zu bestrafen.“
* **§ 52 Abs 4 Satz 2 GSpG:** „Gegenstände, mit deren Hilfe eine verbotene Ausspielung im Sinne des §
  2 Abs. 4 durchgeführt oder auf andere Weise in das Glücksspielmonopol des Bundes eingegriffen wird,
  unterliegen, sofern sie nicht gemäß § 54 einzuziehen sind, dem Verfall.“
* **§ 52 Abs 5 GSpG:** „Die Teilnahme an Elektronischen Lotterien, für die keine Konzession nach diesem
  Bundesgesetz erteilt wurde, ist strafbar, wenn die erforderlichen Einsätze vom Inland aus geleistet
  werden. Der Verstoß gegen dieses Verbot wird bei vorsätzlicher Begehung mit einer Geldstrafe bis zu
  7 500 Euro, ansonsten mit einer Geldstrafe bis zu 1 500 Euro geahndet.“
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
  Jahresfrist von der Behörde nachweislich zu vernichten.“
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
* **VwGH Ra 2024/12/0057 (ECLI:AT:VWGH:2026:RA2024120057.L02 und .L03; Stammrechtssatz Ra 2016/17/0173):**
  „Mit dem vierten Tatbild des § 52 Abs 1 Z 1 GSpG ist eine Person gemeint, die nicht Veranstalter ist,
  sondern sich nur in irgendeiner Weise an der Veranstaltung unternehmerisch im Sinn des § 2 Abs 2
  GSpG beteiligt.“ Auch das entgeltliche Überlassen von Räumlichkeiten kann es erfüllen, setzt aber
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
* **OGH RS0135233 (ECLI:AT:OGH0002:2024:RS0135233, 1 Ob 77/24s):** „Strafbestimmungen des
  Glücksspielgesetzes, die die Einhaltung der Regelungen dieses Gesetzes absichern sollen, bezwecken
  nicht den Schutz der (Vermögens-)Interessen einzelner Spieler.“ (Amtshaftung; hier nur Quelle, das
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
* **Nur Elektronische Lotterien ohne Konzession (`teilnehmer_automat_nicht_in_abs5`):** Der Teilnehmer
  an einer verbotenen Ausspielung mit Automaten wird von § 52 Abs 5 nicht erfasst; das Modell antwortet
  hier „nicht in § 52 genannt“ (`none`), nicht „straflos“.
* **Werbung (`werbung_nur_fuer_verbotene`):** Z 9 setzt eine verbotene Ausspielung voraus; wer für eine
  Konzessionärin wirbt, begeht Z 9 nie.

**Annahmen:** Täterschaft und Verschulden (§§ 5, 7 VStG), Vorsatz und die Frage der unternehmerischen
Beteiligung sind Parameter. „Wiederholung“ heißt im Modell ein einfacher Bool für „erstmalige und
weitere Wiederholung“. Der Gesamtrahmen ist die Summe je Gerät (nach dem Wortlaut „für jeden“); die
Kumulation nach § 22 VStG ist nicht geprüft.

## Nicht modelliert

* Die Ziffern 3, 4, 5, 10 und 11 des § 52 Abs 1 (mit dem Höchstbetrag in `hoechststrafeEuro`, aber ohne
  Tatbestandsprüfung), Verjährung und Verfahren (`VStG.Verjaehrung`), Zuständigkeit (Behörde),
  Ersatzfreiheitsstrafe, Verwirklichung im Ausland (§ 52 Abs 4 Satz 1).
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

namespace AustrianLawLean.GSpG.Strafen

open Begriffe StGB.AllgemeinerTeil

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

/-- § 52 Abs 1 Z 9: Werbung für eine verbotene Ausspielung im Inland, es sei denn, es liegt eine
    Bewilligung nach § 56 Abs 2 vor. -/
def z9Erfuellt (e : Einordnung) (imInland : Bool) (bewilligungNach56Abs2 : Bool) : Bool :=
  decide (e = .verboteneAusspielung) && imInland && !bewilligungNach56Abs2

/-- § 52 Abs 1: die Tatbestände, die das Modell benennt (Z 8 aufgehoben). -/
inductive Ziffer where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z9 | z10 | z11
  deriving DecidableEq, Repr

/-- § 52 Abs 1 Satz 1: Höchststrafe in Euro: 60 000 für Z 1, 22 000 für Z 2 bis 11. -/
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

/-- § 52 Abs 5: Teilnahme als Spieler. -/
inductive Teilnahme where
  /-- Elektronische Lotterie ohne Konzession, Einsätze vom Inland aus. -/
  | elektronischeLotterieOhneKonzession (vorsaetzlich : Bool)
  /-- Teilnahme an einer sonstigen verbotenen Ausspielung (etwa am Wirtshausautomaten). -/
  | sonstigeVerboteneAusspielung
  deriving DecidableEq, Repr

/-- § 52 Abs 5: Höchststrafe für den Teilnehmer in Euro. `none`: § 52 nennt keine Strafe für diese
    Teilnahme; das heißt nicht „straflos“, nur „nicht in § 52 geregelt“ (Landesrecht ist nicht
    geprüft). -/
def teilnehmerHoechststrafe : Teilnahme → Option Nat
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

/-- Befund: Der Teilnehmer am Wirtshausautomaten wird von § 52 Abs 5 nicht erfasst („nicht in § 52
    genannt“, nicht „straflos“); bei elektronischen Lotterien ohne Konzession gilt 7 500 (Vorsatz) oder
    1 500 Euro. -/
theorem teilnehmer_automat_nicht_in_abs5 :
    teilnehmerHoechststrafe .sonstigeVerboteneAusspielung = none ∧
    teilnehmerHoechststrafe (.elektronischeLotterieOhneKonzession true) = some 7500 ∧
    teilnehmerHoechststrafe (.elektronischeLotterieOhneKonzession false) = some 1500 := by
  decide

/-- Befund: Z 9 (Werbung) setzt eine verbotene Ausspielung voraus; für eine Ausspielung mit Konzession
    ist Werbung nie nach Z 9 strafbar. -/
theorem werbung_nur_fuer_verbotene (e : Einordnung) (i b : Bool)
    (h : z9Erfuellt e i b = true) : e = .verboteneAusspielung := by
  unfold z9Erfuellt at h
  simp at h
  exact h.1.1

/-- Beispiele für Z 9: Werbung für den Automaten ist strafbar, mit Bewilligung nach § 56 Abs 2 nicht,
    und für eine erlaubte Ausspielung nie. -/
theorem werbung_beispiele :
    z9Erfuellt .verboteneAusspielung true false = true ∧
    z9Erfuellt .verboteneAusspielung true true = false ∧
    z9Erfuellt .erlaubteAusspielung true false = false := by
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
