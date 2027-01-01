import AustrianLawLean.ASVG.Verwirkung88
import AustrianLawLean.ASVG.Ruhen89
import AustrianLawLean.ASVG.Entziehung99

/-!
# Beamten-Kranken- und Unfallversicherung: Verwirkung, Ruhen, Übertragung, Entziehung, Erlöschen (§§ 34, 35, 38 bis 41 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 34 (`NOR12095504`), § 35 (`NOR40264447`), § 38 (`NOR12095508`), § 39 (`NOR12095509`), § 40 (`NOR12095510`), § 41 (`NOR40114673`).
Ergänzend gelesen: §§ 107, 109 bis 111 B-KUVG (Versehrtenrente als vorläufige Rente, Versehrtengeld).

Zitate:
* **§ 34 Abs 1:** „derentwegen sie zu einer mehr als einjährigen Freiheitsstrafe rechtskräftig verurteilt worden sind, steht kein Anspruch auf Geldleistungen aus dem betreffenden Versicherungsfall zu.“
* **§ 35 Abs 1 Satz 3:** „Geldleistungen mit Ausnahme der Versehrtenrenten (§§ 101 bis 106 und 108) und der Hinterbliebenenrenten (§§ 112 bis 116) ruhen überdies, solange sich die anspruchsberechtigte Person im Ausland aufhält.“
* **§ 35 Abs 2 Z 2:** „der Auslandsaufenthalt auf dienstlichem Auftrag beruht oder in einem Kalenderjahr zwei Monate nicht überschreitet.“
* **§ 35 Abs 4 Satz 1:** „eine Rente in der halben Höhe der ruhenden Rente.“
* **§ 38 Abs 3 Satz 1:** „Die nicht auf Geldleistungen gerichteten Ansprüche können weder übertragen noch verpfändet werden.“
* **§ 40 Abs 3:** „Die Entziehung der Leistung wird mit Ablauf des Kalendermonates wirksam, der auf die Zustellung des Bescheides folgt.“
* **§ 41 Satz 1:** „mit der Vollendung des 18. Lebensjahres bei Waisenrenten und Kinderzuschüssen sowie nach Ablauf der Dauer, für die eine Rente zuerkannt wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §35"` beim OGH und beim VwGH: keine Treffer (nur Rechtssätze). §§ 34, 38, 40 und 41 nicht abgefragt.
* **OGH RS0108630 (ECLI:AT:OGH0002:1997:RS0108630):** »Während der Dauer der unwiderrufenen Unterbrechung des Strafvollzuges nach §§ 166, 99 StVG ruhen die Leistungen aus der Krankenversicherung gemäß § 89 Abs 1 Z 1 ASVG nicht.« Der Satz betrifft das ASVG; im B-KUVG ist das Ruhen bei Unterbrechung deshalb `offen` (Analogie).

## Spannungen

### Vorläufige Versehrtenrente im Ausland (§ 35 Abs 1 Satz 3)
**Art** Ergänzung. **Wortlaut** ausgenommen sind die Versehrtenrenten mit der Klammer „§§ 101 bis 106 und 108“; § 107 (vorläufige Versehrtenrente) steht nicht darin. **Rechtsprechung** keine gefunden. **Modell** bei der vorläufigen Rente offen.

**Weitere Wortlautfragen**
* § 34 steht unter der Überschrift „aus der Unfallversicherung“, Abs 1 nennt nur „Geldleistungen aus dem betreffenden Versicherungsfall“. Für Geldleistungen der Krankenversicherung antwortet das Modell offen.
* Anders als § 88 Abs 3 ASVG ersetzt § 34 das Strafurteil nicht, wenn keines gefällt werden kann. Ohne rechtskräftige Verurteilung tritt die Verwirkung nicht ein.
* § 35 Abs 2 Z 2 betrifft nur „Rentenansprüche“; Versehrten- und Hinterbliebenenrenten ruhen im Ausland schon nach Abs 1 Satz 3 nicht. Neben den vorläufigen Renten bleibt damit wenig Anwendungsbereich.
* § 40 Abs 3 kennt anders als § 37 Abs 3 und § 99 Abs 3 ASVG keine Unterscheidung nach dem Grund: Die Entziehung wirkt stets mit Ende des Folgemonats der Zustellung.

## Annahmen

* Die Zustimmung zum Auslandsaufenthalt nach § 35 Abs 3 Z 2 „ist zu erteilen“, wenn das öffentliche Interesse bescheinigt ist oder die Leistung nach § 31 PG 1965 ins Ausland überwiesen wird. Lit a und b sind als Alternativen gelesen (Lesart: die eine betrifft Aktive, die andere Empfänger von Ruhebezügen).
* Bei § 38 Abs 1 Z 2 bleibt die Höhe nach § 291b EO ungerechnet.

## Nicht modelliert

* Der Anteil an Beiträgen der Angehörigen bei Ruhen (§ 35 Abs 4): nur die Rente der Höhe nach.
* Die Exekutionsordnung selbst (§ 39) und die Grenzen des § 291b EO.
* Bemessung von Zeit und Umfang der Entziehung nach Familien-, Einkommens- und Vermögensverhältnissen (§ 40 Abs 2 Satz 2, Ermessen).

## Mutationsprüfung

70 gültige Mutanten, alle getötet; `entziehungWirkt` hat keinen Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34, 35, 38 bis 41 B-KUVG (Verwirkung, Ruhen bei Haft und Ausland, Übertragung, Entziehung, Erlöschen) | `bkuvg_verwirkung_braucht_urteil`, `bkuvg_haft_ruhen`, `bkuvg_ausland_renten`, `bkuvg_entziehung_folgemonat`

namespace AustrianLawLean.BKUVG.Ruhen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verwirkung (§ 34) -/

/-- Welche Geldleistung aus dem Versicherungsfall. -/
inductive Zweig where
  | unfallversicherung
  | krankenversicherung
  deriving DecidableEq, Repr

/-- § 34 Abs 1: Besteht kein Anspruch auf die Leistung? `sach`: Sachleistung. `vorsatzTat`, `veranlasst`: eine vorsätzliche gerichtlich strafbare Handlung hat den Versicherungsfall veranlasst.
    `urteil`: Monate der rechtskräftig verhängten Freiheitsstrafe wegen dieser Handlung, `none` ohne rechtskräftige Verurteilung. Nur Geldleistungen; ob auch Geldleistungen der Krankenversicherung
    erfasst sind, ist offen (Überschrift „Unfallversicherung“).
    @key p34/abs1 -/
def verwirkt (zweig : Zweig) (sach : Bool) (vorsatzTat veranlasst : Wertung) (urteil : Option Nat) : Wertung :=
  if sach then nein
  else
    let tat := und (und vorsatzTat veranlasst) (ofBool (match urteil with | some m => decide (12 < m) | none => false))
    match zweig with
    | .unfallversicherung => tat
    | .krankenversicherung => und tat offen

/-- § 34 Abs 2 Satz 1: Gebühren die Hinterbliebenenrenten trotz Verwirkung? Im Inland wohnende, bedürftige Angehörige, Unterhalt mangels anderer Versorgung vorwiegend vom Versicherten, keine durch
    rechtskräftiges Strafurteil festgestellte Beteiligung, und die übrigen Voraussetzungen.
    @key p34/abs2/satz1 -/
def angehoerigeTrotzVerwirkung (imInland : Bool) (beduerftig vorwiegendUnterhalten : Wertung) (beteiligungFestgestellt : Bool) (uebrigeVoraussetzungen : Wertung) : Wertung :=
  und (ASVG.Verwirkung88.angehoerigeBeguenstigt imInland beduerftig vorwiegendUnterhalten beteiligungFestgestellt) uebrigeVoraussetzungen

/-- § 34 Abs 2 Satz 1 letzter Halbsatz: Zu Lebzeiten des Versehrten übersteigt die Hinterbliebenenrente die verwirkte Leistung nicht; ohne laufende Verwirkung nichts aus diesem Absatz.
    @key p34/abs2/satz1 -/
def renteZuLebzeiten (verwirkungLaeuft : Bool) (hinterbliebenenrente verwirkteLeistung : Nat) : Nat :=
  ASVG.Verwirkung88.renteZuLebzeiten verwirkungLaeuft hinterbliebenenrente verwirkteLeistung

/-- § 34 Abs 2 Satz 2: Die Ansprüche der Hinterbliebenen nach dem Tod bleiben unberührt: Nach dem Tod gilt die Kürzung nicht.
    @key p34/abs2/satz2 -/
def renteNachTod (hinterbliebenenrente : Nat) (versehrterTot : Bool) (verwirkungLaeuft : Bool) (verwirkteLeistung : Nat) : Nat :=
  if versehrterTot then hinterbliebenenrente else renteZuLebzeiten verwirkungLaeuft hinterbliebenenrente verwirkteLeistung

/-! ## Ruhen bei Haft (§ 35 Abs 1, 2 Z 1, 2a) -/

/-- § 35 Abs 1 Satz 1 und 2, Abs 2 Z 1 und Abs 2a: Ruht der Anspruch wegen Anhaltung? `uv`: Unfall- statt Krankenversicherung, `laufendeRente`: Rente, `hausarrest`: elektronisch überwacht oder
    nach § 173a StPO, `unterbrochen`: unwiderrufene Unterbrechung des Strafvollzugs (offen, Analogie zu OGH RS0108630).
    @key p35/abs1/satz1
    @key p35/abs1/satz2
    @key p35/abs2/satz1
    @key p35/abs2/z1
    @key p35/abs2a -/
def ruhtBeiHaft (uv laufendeRente : Bool) (haft : ASVG.Ruhen89.Haft) (hausarrest unterbrochen : Bool) (beginn letzterTag : Datum) : Wertung :=
  let r := ASVG.Ruhen89.haftRuht (if uv then .uv else .kv) laufendeRente haft hausarrest false beginn letzterTag
  if unterbrochen && r then offen else ofBool r

/-! ## Ruhen im Ausland (§ 35 Abs 1 Satz 3, Abs 2 Z 2, Abs 3, Abs 6) -/

/-- Art der Leistung beim Aufenthalt im Ausland. -/
inductive Leistung where
  | geld
  /-- Versehrtenrente nach §§ 101 bis 106 und 108. -/
  | versehrtenrente
  /-- Vorläufige Versehrtenrente (§ 107), in der Klammer des Gesetzes nicht genannt. -/
  | vorlaeufigeRente
  | hinterbliebenenrente
  | sach
  deriving DecidableEq, Repr

/-- § 35 Abs 3 Z 2 Satz 2: Die Zustimmung ist zu erteilen, wenn das öffentliche Interesse bescheinigt ist oder die Leistung nach § 31 PG 1965 oder Gleichartigem ins Ausland überwiesen wird
    (Lesart: Alternativen).
    @key p35/abs3/z2/satz2
    @key p35/abs3/z2/lita
    @key p35/abs3/z2/litb -/
def zustimmungZuErteilen (oeffentlichesInteresseBescheinigt pensionInsAusland : Wertung) : Wertung := oder oeffentlichesInteresseBescheinigt pensionInsAusland

/-- § 35 Abs 1 Satz 3, Abs 2 Z 2, Abs 3, Abs 6: Ruht die Leistung wegen des Auslandsaufenthalts? `grenzort` zählt als Inland; `dienstlich`, `hoechstensZweiMonate` nur für Renten;
    `andereRegel`: Übereinkommen oder Verordnung; `zustimmung`: die Anstalt hat zugestimmt (oder musste, Abs 3 Z 2).
    @key p35/abs1/satz3
    @key p35/abs2/z2
    @key p35/abs3/satz1
    @key p35/abs3/z1
    @key p35/abs3/z2/satz1
    @key p35/abs6 -/
def auslandRuht (art : Leistung) (imAusland grenzort : Bool) (dienstlich hoechstensZweiMonate andereRegel zustimmung : Wertung) : Wertung :=
  if !imAusland || grenzort then nein
  else
    let ausnahme := oder andereRegel zustimmung
    match art with
    | .geld => nicht ausnahme
    | .versehrtenrente => nein
    | .hinterbliebenenrente => nein
    | .sach => nein
    | .vorlaeufigeRente => und offen (nicht (oder ausnahme (oder dienstlich hoechstensZweiMonate)))

/-! ## Angehörige bei ruhender Rente (§ 35 Abs 4 und 5) -/

/-- § 35 Abs 4 Satz 1 und Abs 5: Gebührt dem Angehörigen die halbe Rente? Nur wenn die ruhende Rente eine aus der Unfallversicherung ist; er hält sich im Inland auf, hätte beim Tod durch den
    Dienstunfall eine Hinterbliebenenrente, und seine Beteiligung an der Tat ist nicht rechtskräftig festgestellt.
    @key p35/abs4/satz1
    @key p35/abs5 -/
def angehoerigenRenteBerechtigt (renteAusUvRuht imInland hinterbliebenenAnspruchImTodesfall beteiligungFestgestellt : Bool) : Bool :=
  renteAusUvRuht && ASVG.Ruhen89.angehoerigenRenteBerechtigt imInland hinterbliebenenAnspruchImTodesfall beteiligungFestgestellt

/-- § 35 Abs 4 Satz 1: Die Höhe ist die halbe ruhende Rente (Cent, ohne Rundung).
    @key p35/abs4/satz1 -/
def angehoerigenRenteHoehe (ruhendeRente : Nat) : Rat := (ruhendeRente : Rat) / 2

/-- § 35 Abs 4 Satz 2: Der Anspruch kommt zuerst dem Ehegatten, dann den Kindern zu. `some true`: Ehegatte, `some false`: Kinder.
    @key p35/abs4/satz2 -/
def angehoerigenEmpfaenger (ehegatte kinder : Bool) : Option Bool := if ehegatte then some true else if kinder then some false else none

/-! ## Übertragung und Verpfändung (§ 38) -/

/-- § 38: Wirkung von Übertragung oder Verpfändung. `none`, wenn das Gesetz nichts regelt (Anwartschaften, die § 38 anders als § 98 ASVG nicht nennt).
    @key p38/abs1/satz1
    @key p38/abs1/z1
    @key p38/abs1/z2
    @key p38/abs2
    @key p38/abs3/satz1
    @key p38/abs3/satz2 -/
def uebertragung (g : ASVG.Entziehung99.Gegenstand) (z : ASVG.Entziehung99.Zweck) (verpfaendung zustimmung : Bool) : Option ASVG.Entziehung99.Wirkung :=
  if g = .anwartschaft then none else some (ASVG.Entziehung99.uebertragungWirksam g z verpfaendung zustimmung)

/-! ## Entziehung (§ 40) -/

/-- § 40 Abs 1: Muss eine laufende Leistung entzogen werden? Nur laufende Leistungen der Unfallversicherung (sonst offen), wenn die Voraussetzungen weg sind und der Anspruch nicht nach § 41 erlischt.
    @key p40/abs1 -/
def entziehungNoetig (uvLaufend : Bool) (voraussetzungenWeg : Wertung) (erlischtVonSelbst : Bool) : Wertung :=
  if uvLaufend then ASVG.Entziehung99.entziehungNoetig voraussetzungenWeg erlischtVonSelbst else offen

/-- § 40 Abs 2 Satz 1: Kann die Leistung auf Zeit entzogen werden? Wenn sich der Berechtigte nach Hinweis auf die Folgen einer Nachuntersuchung oder Beobachtung entzieht; ob entzogen wird, ist Ermessen.
    @key p40/abs2/satz1
    @nicht-modelliert p40/abs2/satz2: Bedachtnahme auf Familie, Einkommen, Vermögen und Aufwand beim Ausmaß der Entziehung, Ermessen ohne Rechengröße
    @nicht-modelliert p39/t1: Verweis auf die Exekutionsordnung; Folge ist, dass die Pfändbarkeit dort (§§ 290 ff EO) zu prüfen ist, hier nicht gerechnet -/
def entziehungAufZeitMoeglich (hinweis entzogen : Bool) : Bool := hinweis && entzogen

/-- § 40 Abs 3: Letzter Tag der Leistung: Ende des Kalendermonats, der auf die Zustellung des Bescheids folgt.
    @key p40/abs3 -/
def entziehungWirkt (zustellung : Datum) : Datum := ASVG.Entziehung99.folgemonatsende zustellung

/-! ## Erlöschen (§ 41) -/

/-- Der Wegfallgrund nach § 41 Satz 1. -/
inductive Wegfall where
  | tod
  /-- Verheiratung der rentenberechtigten Witwe oder des Witwers. -/
  | verheiratungWitwe
  /-- Eingetragene Partnerschaft der rentenberechtigten hinterbliebenen eingetragenen Partnerin oder des Partners. -/
  | partnerschaftHinterbliebene
  | verschollenheitsannahmeWeg
  /-- 18. Geburtstag bei Waisenrenten und Kinderzuschüssen. -/
  | achtzehnWaiseOderKinderzuschuss
  | befristungAbgelaufen
  /-- Wegfall sonstiger Voraussetzungen: nicht in § 41 genannt. -/
  | sonstigeVoraussetzungen
  deriving DecidableEq, Repr

/-- § 41 Satz 1: Erlischt der Anspruch auf eine laufende Leistung der Unfallversicherung ohne weiteres Verfahren?
    @key p41/t1/satz1 -/
def erlischt (w : Wegfall) : Bool := w != .sonstigeVoraussetzungen

/-- § 41 Satz 2: Im Wegfallmonat gebührt der Anteil nach Tagen bei einheitlich 30 Tagen (Cent, ohne Rundung).
    @key p41/t1/satz2 -/
def anteilImWegfallmonat (monatsbetrag tage : Nat) : Rat := ASVG.Entziehung99.anteilImWegfallsmonat monatsbetrag tage

/-! ## Sätze und Beispiele -/

/-- Verwirkt wird nur mit rechtskräftiger Verurteilung zu mehr als einem Jahr; zwölf Monate reichen nicht, Sachleistungen bleiben. -/
theorem bkuvg_verwirkung_braucht_urteil :
    verwirkt .unfallversicherung false ja ja (some 13) = ja ∧ verwirkt .unfallversicherung false ja ja (some 12) = nein ∧
    verwirkt .unfallversicherung false ja ja none = nein ∧ verwirkt .unfallversicherung false nein ja (some 24) = nein ∧
    verwirkt .unfallversicherung false ja nein (some 24) = nein ∧ verwirkt .unfallversicherung false ja offen (some 24) = offen ∧
    verwirkt .unfallversicherung true ja ja (some 24) = nein ∧ verwirkt .krankenversicherung false ja ja (some 24) = offen ∧
    verwirkt .krankenversicherung false ja ja none = nein := by decide

theorem bkuvg_verwirkung_angehoerige_beispiele :
    angehoerigeTrotzVerwirkung true ja ja false ja = ja ∧ angehoerigeTrotzVerwirkung false ja ja false ja = nein ∧
    angehoerigeTrotzVerwirkung true nein ja false ja = nein ∧ angehoerigeTrotzVerwirkung true ja nein false ja = nein ∧
    angehoerigeTrotzVerwirkung true ja ja true ja = nein ∧ angehoerigeTrotzVerwirkung true ja ja false offen = offen ∧
    renteZuLebzeiten true 80000 60000 = 60000 ∧ renteZuLebzeiten true 50000 60000 = 50000 ∧ renteZuLebzeiten false 50000 60000 = 0 ∧
    renteNachTod 80000 true true 60000 = 80000 ∧ renteNachTod 80000 false true 60000 = 60000 ∧ renteNachTod 80000 false false 60000 = 0 := by decide

/-- Strafhaft lässt die Leistungen ruhen, Untersuchungshaft nur in der Krankenversicherung; eine Rente ruht bei bis zu einem Monat nicht und im Hausarrest nichts. -/
theorem bkuvg_haft_ruhen :
    ruhtBeiHaft false false .freiheitsstrafe false false ⟨2027, 1, 10⟩ ⟨2027, 1, 12⟩ = ja ∧
    ruhtBeiHaft true false .untersuchungshaft false false ⟨2027, 1, 10⟩ ⟨2027, 9, 1⟩ = nein ∧
    ruhtBeiHaft false false .untersuchungshaft false false ⟨2027, 1, 10⟩ ⟨2027, 1, 11⟩ = ja ∧
    ruhtBeiHaft true true .freiheitsstrafe false false ⟨2027, 1, 10⟩ ⟨2027, 2, 9⟩ = nein ∧
    ruhtBeiHaft true true .freiheitsstrafe false false ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = ja ∧
    ruhtBeiHaft true false .freiheitsstrafe true false ⟨2027, 1, 10⟩ ⟨2027, 9, 1⟩ = nein ∧
    ruhtBeiHaft false false .anstaltNachAbs1 false false ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = ja ∧
    ruhtBeiHaft false false .forensisch21Abs1 false false ⟨2027, 1, 10⟩ ⟨2027, 9, 1⟩ = nein ∧
    ruhtBeiHaft false false .freiheitsstrafe false true ⟨2027, 1, 10⟩ ⟨2027, 9, 1⟩ = offen ∧
    ruhtBeiHaft false false .untersuchungshaft true false ⟨2027, 1, 10⟩ ⟨2027, 9, 1⟩ = nein := by decide +kernel

/-- Versehrten- und Hinterbliebenenrenten ruhen im Ausland nicht, andere Geldleistungen schon, außer Übereinkommen oder Zustimmung. -/
theorem bkuvg_ausland_renten :
    auslandRuht .geld true false nein nein nein nein = ja ∧ auslandRuht .geld true true nein nein nein nein = nein ∧
    auslandRuht .geld false false nein nein nein nein = nein ∧ auslandRuht .geld true false ja ja nein nein = ja ∧
    auslandRuht .geld true false nein nein ja nein = nein ∧ auslandRuht .geld true false nein nein nein ja = nein ∧
    auslandRuht .geld true false nein nein offen nein = offen ∧
    auslandRuht .versehrtenrente true false nein nein nein nein = nein ∧ auslandRuht .hinterbliebenenrente true false nein nein nein nein = nein ∧
    auslandRuht .sach true false nein nein nein nein = nein ∧ auslandRuht .vorlaeufigeRente true false nein nein nein nein = offen ∧
    auslandRuht .vorlaeufigeRente true false ja nein nein nein = nein ∧ auslandRuht .vorlaeufigeRente true false nein ja nein nein = nein ∧
    auslandRuht .vorlaeufigeRente true false nein nein ja nein = nein ∧
    zustimmungZuErteilen ja nein = ja ∧ zustimmungZuErteilen nein ja = ja ∧ zustimmungZuErteilen nein nein = nein ∧ zustimmungZuErteilen offen nein = offen := by decide

theorem bkuvg_angehoerigenRente_beispiele :
    angehoerigenRenteBerechtigt true true true false = true ∧ angehoerigenRenteBerechtigt false true true false = false ∧
    angehoerigenRenteBerechtigt true false true false = false ∧ angehoerigenRenteBerechtigt true true false false = false ∧
    angehoerigenRenteBerechtigt true true true true = false ∧ angehoerigenEmpfaenger true true = some true ∧
    angehoerigenEmpfaenger false true = some false ∧ angehoerigenEmpfaenger false false = none := by decide

theorem bkuvg_angehoerigenRente_hoehe : angehoerigenRenteHoehe 100000 = 50000 ∧ angehoerigenRenteHoehe 100001 = 100001 / 2 := by
  refine ⟨?_, ?_⟩ <;> decide +kernel

theorem bkuvg_uebertragung_beispiele :
    uebertragung .geldleistung .vorschussDeckung false false = some .wirksam ∧
    uebertragung .geldleistung .unterhalt false false = some .inGrenzen291bEO ∧
    uebertragung .geldleistung .sonstiger false true = some .wirksam ∧ uebertragung .geldleistung .sonstiger true true = some .unwirksam ∧
    uebertragung .geldleistung .sonstiger false false = some .unwirksam ∧ uebertragung .sachleistung .vorschussDeckung false true = some .unwirksam ∧
    uebertragung .bestattungsTeilersatz .vorschussDeckung false false = some .wirksam ∧
    uebertragung .bestattungsTeilersatz .unterhalt false true = some .unwirksam ∧ uebertragung .anwartschaft .vorschussDeckung false true = none := by decide

/-- Die Entziehung wirkt immer erst mit Ende des Folgemonats der Zustellung; die Voraussetzungen müssen weg sein und § 41 geht vor. -/
theorem bkuvg_entziehung_folgemonat :
    entziehungWirkt ⟨2027, 1, 10⟩ = ⟨2027, 2, 28⟩ ∧ entziehungWirkt ⟨2027, 12, 31⟩ = ⟨2028, 1, 31⟩ ∧
    entziehungNoetig true ja false = ja ∧ entziehungNoetig true ja true = nein ∧ entziehungNoetig true nein false = nein ∧
    entziehungNoetig false ja false = offen ∧
    entziehungAufZeitMoeglich true true = true ∧ entziehungAufZeitMoeglich false true = false ∧ entziehungAufZeitMoeglich true false = false := by decide +kernel

theorem bkuvg_erloeschen_beispiele :
    erlischt .tod = true ∧ erlischt .verheiratungWitwe = true ∧ erlischt .partnerschaftHinterbliebene = true ∧ erlischt .verschollenheitsannahmeWeg = true ∧
    erlischt .achtzehnWaiseOderKinderzuschuss = true ∧ erlischt .befristungAbgelaufen = true ∧ erlischt .sonstigeVoraussetzungen = false := by decide

theorem bkuvg_anteil_beispiele : anteilImWegfallmonat 3000 15 = 1500 ∧ anteilImWegfallmonat 3000 31 = 3000 := by
  refine ⟨?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.BKUVG.Ruhen
