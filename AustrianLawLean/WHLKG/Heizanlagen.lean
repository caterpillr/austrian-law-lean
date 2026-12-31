import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Überprüfung von Feuerungsanlagen (§§ 21 bis 24)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 21 (`LWI40012089`), § 22 (`LWI40010923`),
§ 23 (`LWI40012090`), § 24 (`LWI40012091`). Frühere Fassungen vom 5. Juni 2016 bis 18. Dezember 2017 (`LWI40010922`,
`LWI40010924`, `LWI40010925`) wurden verglichen: Die Ausnahmen, Zeitabstände und Fristen, die hier modelliert sind, stimmen
überein (geändert wurden Abschnittsverweise, Prüfpunkte nach § 21 Abs 2 und § 23 Abs 4 alt).

Zitate (wörtlich, gekürzt mit […]):
* **§ 21 Abs 1** (`LWI40012089`): „Von einer Überprüfung und Überwachung ausgenommen sind:“ […] „Anlagen, die nur als
  Ausfallreserve dienen oder nachweislich nicht mehr als 250 Stunden pro Jahr betrieben werden (Betriebsstunden der
  Verbrennungseinrichtung);“ „Raumheizgeräte (z. B. Konvektoren);“
* **§ 21 Abs 3** (`LWI40012089`): „Sie können – ohne Wirkung für den Zeitpunkt der nächsten wiederkehrenden Überprüfung – auch
  bis zu drei Monate nach dem Ablauf des Kalendermonats des Stichtages vorgenommen werden (Überprüfungszeitraum).“
* **§ 22 Abs 1** (`LWI40010923`): „alle fünf Jahre: für Feuerungsanlagen und Blockheizkraftwerke mit einer
  Brennstoffwärmeleistung von 1 MW bis 2 MW;“ „alle drei Jahre: für Feuerungsanlagen und Blockheizkraftwerke mit einer
  Brennstoffwärmeleistung über 2 MW.“
* **§ 23 Abs 1** (`LWI40012090`): „mindestens alle vier Jahre: bei mit Gas befeuerten Feuerungsanlagen und Warmwasserbereitern
  mit einer Nennwärmeleistung unter 26 kW;“ „alle zwei Jahre: bei Feuerungsanlagen mit einer Nennwärmeleistung unter 50 kW und
  Warmwasserbereitern mit einer Nennwärmeleistung ab 26 kW, soweit diese mit standardisierten biogenen oder fossilen
  Brennstoffen betrieben werden;“
* **§ 24 Abs 2** (`LWI40012091`): „Die außerordentliche Überprüfung hat im Fall des Abs. 1 Z 1 innerhalb von vier Wochen nach
  der Änderung, im Fall des Abs. 1 Z 2 unverzüglich zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist der Rechtsstand ab dem 5. Juni 2016 (Inkrafttreten des Gesetzes laut RIS). Für einen Stichtag davor liefert
`pruefplan` „nicht modelliert“. Die Fristen sind Pflichten aus dem Gesetz und keine
Verfahrensfristen; die COVID-19-Regeln zu Verfahrensfristen erfassen sie nicht. Ob Wiener Landesrecht im Frühjahr 2020
Prüffristen verlängert hat, wurde nicht geprüft.

## Rechtsprechung

Am 29. Dezember 2026 abgefragt (Titel des Gesetzes, VwGH, LVwG und VfGH): kein Rechtssatz zu diesem Gesetz verzeichnet.
Dieses Modul trifft keine Rechtsprechungsaussage.

## Lesarten

* **§ 23 Abs 1, Warmwasserbereiter.** Die Aufzählung nennt Warmwasserbereiter neben Feuerungsanlagen: unter 26 kW nur mit Gas
  (Z 1), sonst „ab 26 kW“ (Z 2 und 3). Ein nicht mit Gas befeuerter Warmwasserbereiter unter 26 kW und ein mit
  standardisierten Brennstoffen betriebener Warmwasserbereiter ab 50 kW (er fällt unter Z 2 und als Feuerungsanlage unter
  Z 3 lit b) sind deshalb `offen`.
* **§ 22 Abs 1 letzter Satz.** Weil in Jahren mit umfassender Überprüfung eine einfache „nicht erforderlich“ ist, führt das
  Modell für Anlagen ab 1 MW Brennstoffwärmeleistung beide Abstände nebeneinander.
* **§ 21 Abs 3.** Fällt das Ende des Überprüfungszeitraums auf einen freien Tag, sagt das Gesetz nichts über eine
  Verschiebung; bis zum nächsten Werktag ist das Ergebnis `offen`.

* **Raumheizgeräte.** § 21 Abs 1 nimmt sie von der „Überprüfung und Überwachung“ aus; § 13 Abs 1 spricht zugleich von einer
  außerordentlichen Überprüfung (§ 24) bei Raumheizgeräten. `pruefplan` sagt nur etwas über die erste und die wiederkehrende
  Überprüfung; `ausserordentlich` prüft die Ausnahme nicht.
* **Biogas.** § 2 Z 39 zählt Biogas zu den nicht standardisierten biogenen Brennstoffen; es ist zugleich Gas. Unter 26 kW
  nennen Z 1 (vier Jahre) und Z 3 lit a (jährlich) verschiedene Abstände: `offen`.

## Befunde

* Gasheizkessel unter 26 kW werden mindestens alle vier Jahre, bis unter 50 kW alle zwei, sonst jährlich überprüft
  (`pruefplan_gas_klein`); Blockheizkraftwerke immer jährlich.
* Für nicht mit Gas befeuerte Warmwasserbereiter unter 26 kW und für solche mit standardisiertem Brennstoff ab 50 kW ordnet die
  Aufzählung keinen Abstand eindeutig zu (`warmwasser_lesarten`).
* Für mittelgroße Feuerungsanlagen verlangt § 22a daneben Messungen in kürzeren Abständen; § 22a ist nicht modelliert.

## Nicht modelliert

* § 1 Abs 2 und 3 (Anlagen zur Raumheizung und Warmwasserbereitung, am 5. Juni 2016 schon gesetzte Kachelöfen, Angelegenheiten
  des Bundes wie Gewerbe und Industrie): Die Funktionen setzen voraus, dass die Anlage unter das Gesetz fällt.

* § 21 Abs 1 Satz 2 (kontinuierliche Überwachung über 10 MW), Abs 2 (Inhalt der Überprüfung), Abs 4 (Verständigung durch die
  Überwachungsstelle), § 22 Abs 2 bis 4 (Messung und Prüfbericht), § 22a (mittelgroße Feuerungsanlagen), § 23 Abs 2 bis 5.
* § 23 Abs 1 Schlussteil zu Anlagen ohne bisherige Überprüfungspflicht: nur `altanlageFristEnde`; ob früher eine Pflicht
  bestand, richtet sich nach dem früheren Recht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 21 bis 24 WHLKG 2015 | `pruefplan_gas_klein`, `ausnahme_schlaegt_plan`, `zeitraum_ende_monatsende`

namespace AustrianLawLean.WHLKG.Heizanlagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Brennstoffgruppe nach § 23 Abs 1. Gas ist ein eigener Fall (Z 1); `standardisiert` meint sonstige standardisierte biogene oder
fossile Brennstoffe, `nichtStandardisiert` nicht standardisierte biogene. -/
inductive Brennstoff where
  | gas
  /-- Gas, das zugleich nicht standardisierter biogener Brennstoff ist (§ 2 Z 39). -/
  | biogas
  | standardisiert
  | nichtStandardisiert
  deriving DecidableEq, Repr

/-- Art der Anlage: Feuerungsanlage (ohne reine Warmwasserbereitung), Warmwasserbereiter oder Blockheizkraftwerk. -/
inductive Art where
  | feuerung
  | warmwasser
  | bhkw
  deriving DecidableEq, Repr

/-- Eine Anlage. Nennwärmeleistung und Brennstoffwärmeleistung in Watt, weil § 22 und § 23 verschiedene Größen verwenden. -/
structure Anlage where
  art : Art
  brennstoff : Brennstoff
  nennwaermeW : Nat
  brennstoffwaermeW : Nat
  deriving DecidableEq, Repr

/-- Die Tatsachen zu den vier Ausnahmen des § 21 Abs 1. `nachgewieseneStunden` ist die nachgewiesene Zahl der Betriebsstunden pro
Jahr (`none`: kein Nachweis). -/
structure Ausnahmelage where
  nurAusfallreserve : Bool
  nachgewieseneStunden : Option Nat
  blockheizkraftwerkInIsolierterLage : Bool
  raumheizgeraet : Bool
  bestehendMessoeffnungUnverhaeltnismaessig : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Z 1 bis 4: Ist die Anlage von der Überprüfung ausgenommen? Alle Angaben sind Tatsachen; Z 4 verlangt die
Feststellung der Überwachungsstelle. Die Angabe zum Blockheizkraftwerk darf nur bei einem Blockheizkraftwerk wahr sein (§ 21 Abs 1
Z 2); das prüft die Funktion nicht.
@key 20000505/p21/abs1 -/
def ausgenommen (l : Ausnahmelage) : Bool :=
  l.nurAusfallreserve || (match l.nachgewieseneStunden with | some h => decide (h ≤ 250) | none => false)
    || l.blockheizkraftwerkInIsolierterLage || l.raumheizgeraet || l.bestehendMessoeffnungUnverhaeltnismaessig

/-- Keine der Ausnahmen; Musterwert für Beispiele. -/
def musterKeineAusnahme : Ausnahmelage := ⟨false, none, false, false, false⟩

/-- Zeitabstand einer wiederkehrenden Überprüfung. `offen`, wenn die Ziffern des § 23 Abs 1 den Fall nicht eindeutig zuordnen. -/
inductive Abstand where
  | jahre (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Z 1: Ist die erste Überprüfung (binnen vier Wochen) eine umfassende?
@key 20000505/p22/abs1/z1 -/
def erstUmfassend (a : Anlage) : Bool :=
  a.art == .bhkw || a.brennstoff == .nichtStandardisiert || a.brennstoff == .biogas || decide (400000 < a.nennwaermeW)

/-- § 22 Abs 1 Z 2 und 3: Abstand der wiederkehrenden umfassenden Überprüfung nach der Brennstoffwärmeleistung; `none`, wenn
unter 1 MW keine wiederkehrende umfassende vorgesehen ist.
@key 20000505/p22/abs1/z2
@key 20000505/p22/abs1/z3 -/
def umfassendAlle (a : Anlage) : Option Nat :=
  if 2000000 < a.brennstoffwaermeW then some 3
  else if 1000000 ≤ a.brennstoffwaermeW then some 5
  else none

/-- § 23 Abs 1 Z 1 bis 3: Abstand der wiederkehrenden einfachen Überprüfung.
@key 20000505/p23/abs1 -/
def einfachAlle (a : Anlage) : Abstand :=
  match a.art with
  | .bhkw => .jahre 1
  | .feuerung =>
    if 50000 ≤ a.nennwaermeW then .jahre 1
    else if a.brennstoff == .biogas then
      if a.nennwaermeW < 26000 then .offen else .jahre 1
    else if a.brennstoff == .gas && a.nennwaermeW < 26000 then .jahre 4
    else if a.brennstoff == .nichtStandardisiert then .jahre 1
    else .jahre 2
  | .warmwasser =>
    if a.nennwaermeW < 26000 then
      if a.brennstoff == .gas then .jahre 4 else .offen
    else if a.brennstoff == .nichtStandardisiert || a.brennstoff == .biogas then .jahre 1
    else if 50000 ≤ a.nennwaermeW then .offen
    else .jahre 2

/-- Der Prüfplan einer überprüfungspflichtigen Anlage. -/
structure Plan where
  ersteUmfassend : Bool
  umfassend : Option Nat
  einfach : Abstand
  deriving DecidableEq, Repr

/-- Ergebnis von `pruefplan`. -/
inductive Ergebnis where
  /-- Stichtag vor dem 5. Juni 2016. -/
  | nichtModelliert
  /-- Nach § 21 Abs 1 ausgenommen. -/
  | ausgenommen
  | pflichtig (p : Plan)
  deriving DecidableEq, Repr

/-- Beginn der Geltung. -/
def inKraft : Datum := ⟨2016, 6, 5⟩

/-- §§ 21 bis 23 zusammen: Ausnahme zuerst, dann erste und wiederkehrende Überprüfungen.
@nicht-modelliert 20000505/p21/abs2: Inhalt der Überprüfung (Prüfpunkte)
@nicht-modelliert 20000505/p21/abs4: wer die Überprüfung veranlasst und die Verständigung durch die Überwachungsstelle
@nicht-modelliert 20000505/p22/abs2: Messverfahren
@nicht-modelliert 20000505/p22/abs3: Einhaltung der Grenzwerte nach Messergebnis
@nicht-modelliert 20000505/p22/abs4: Prüfbericht und seine Aufbewahrung
@nicht-modelliert 20000505/p23/abs2: Messung und Messgrößen
@nicht-modelliert 20000505/p23/abs3: Nachweis für NOx bei atmosphärischen Brennern
@nicht-modelliert 20000505/p23/abs4: Einhaltung der Grenzwerte nach Messergebnis
@nicht-modelliert 20000505/p23/abs5: Prüfbericht, Aufbewahrung und Plakette
@nicht-modelliert 20000505/p23/abs7: entfallen
@nicht-modelliert 20000505/p23/abs8: entfallen -/
def pruefplan (stichtag : Datum) (a : Anlage) (l : Ausnahmelage) : Ergebnis :=
  if Datum.lt stichtag inKraft then .nichtModelliert
  else if ausgenommen l then .ausgenommen
  else .pflichtig ⟨erstUmfassend a, umfassendAlle a, einfachAlle a⟩

/-- § 22 Abs 1 Z 1 und § 23 Abs 1 Satz 1: letzter Tag der ersten Überprüfung, „spätestens innerhalb von vier Wochen nach
Inbetriebnahme“. -/
def ersteBis (inbetriebnahme : Datum) : Datum := inbetriebnahme.plusTage 28

/-- Ist die erste Überprüfung am Tag `tag` noch rechtzeitig? `offen`, wenn der letzte Tag auf einen freien Tag fällt und erst am
nächsten Werktag geprüft wird.
@key 20000505/p23/abs1/satz1 -/
def ersteRechtzeitig (inbetriebnahme tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (ersteBis inbetriebnahme) tag

/-- § 21 Abs 3: der Stichtag der `n`-ten wiederkehrenden Überprüfung im Abstand von `k` Jahren, gerechnet ab der erstmaligen
Inbetriebnahme.
@key 20000505/p21/abs3 -/
def stichtagNr (inbetriebnahme : Datum) (k n : Nat) : Datum := inbetriebnahme.plusJahre (k * n)

/-- Letzter Tag des dritten Kalendermonats nach dem Monat von `d`. -/
def dritterFolgemonatEnde (d : Datum) : Datum :=
  let m0 := d.monat - 1 + 3
  ⟨d.jahr + m0 / 12, m0 % 12 + 1, Datum.tageImMonat (d.jahr + m0 / 12) (m0 % 12 + 1)⟩

/-- § 21 Abs 3 Satz 2 (nur wiederkehrende Überprüfungen, `n` ab 1): Liegt eine Überprüfung am `tag` im Überprüfungszeitraum? `none` vor dem Stichtag (das Gesetz sagt dazu
nichts).
@key 20000505/p21/abs3/satz2 -/
def imZeitraum (inbetriebnahme : Datum) (k n : Nat) (tag : Datum) : Option Wertung :=
  let s := stichtagNr inbetriebnahme k n
  if n == 0 || Datum.lt tag s then none
  else some (rechtzeitigMitOderOhneVerschiebung (dritterFolgemonatEnde s) tag)

/-- Anlässe der außerordentlichen Überprüfung nach § 24 Abs 1. -/
inductive Anlass where
  | kesselOderBrennerGetauscht
  | brennstoffwechsel
  | beschickungsartGeaendert (festeBrennstoffe : Bool)
  | anzeichenEinerStoerung
  deriving DecidableEq, Repr

/-- Frist der außerordentlichen Überprüfung. -/
inductive AFrist where
  | vierWochen
  | unverzueglich
  | keineNachParagraf24
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 2: vier Wochen nach der Änderung, bei äußeren Anzeichen einer Störung unverzüglich. Die Änderung der
Beschickung zählt nur bei Feuerungsanlagen für feste Brennstoffe.
@key 20000505/p24/abs1
@key 20000505/p24/abs2 -/
def ausserordentlich : Anlass → AFrist
  | .kesselOderBrennerGetauscht => .vierWochen
  | .brennstoffwechsel => .vierWochen
  | .beschickungsartGeaendert true => .vierWochen
  | .beschickungsartGeaendert false => .keineNachParagraf24
  | .anzeichenEinerStoerung => .unverzueglich

/-- § 23 Abs 1 Schlussteil: Anlagen ohne bisherige Pflicht sind binnen zwei Jahren ab Inkrafttreten einfach zu überprüfen. -/
def altanlageFristEnde : Datum := inKraft.plusJahre 2

/-! ## Sätze -/

/-- Ein Gasheizkessel unter 26 kW wird alle vier Jahre einfach überprüft, ab 26 kW und unter 50 kW alle zwei Jahre, ab 50 kW jährlich. -/
theorem pruefplan_gas_klein (n b : Nat) :
    (n < 26000 → einfachAlle ⟨.feuerung, .gas, n, b⟩ = .jahre 4) ∧
    (26000 ≤ n → n < 50000 → einfachAlle ⟨.feuerung, .gas, n, b⟩ = .jahre 2) ∧
    (50000 ≤ n → einfachAlle ⟨.feuerung, .gas, n, b⟩ = .jahre 1) := by
  refine ⟨fun h => ?_, fun h1 h2 => ?_, fun h => ?_⟩
  · have : ¬ 50000 ≤ n := by omega
    simp [einfachAlle, this, h]
  · have a : ¬ 50000 ≤ n := by omega
    have c : ¬ n < 26000 := by omega
    simp [einfachAlle, a, c]
  · simp [einfachAlle, h]

example : einfachAlle ⟨.feuerung, .gas, 25999, 30000⟩ = .jahre 4 := (pruefplan_gas_klein 25999 30000).1 (by omega)
example : einfachAlle ⟨.feuerung, .gas, 26000, 30000⟩ = .jahre 2 := (pruefplan_gas_klein 26000 30000).2.1 (by omega) (by omega)
example : einfachAlle ⟨.feuerung, .gas, 50000, 60000⟩ = .jahre 1 := (pruefplan_gas_klein 50000 60000).2.2 (by omega)

/-- Eine Ausnahme nach § 21 Abs 1 geht jedem Prüfplan vor. -/
theorem ausnahme_schlaegt_plan (s : Datum) (a : Anlage) (l : Ausnahmelage) (hs : Datum.lt s inKraft = false)
    (h : ausgenommen l = true) : pruefplan s a l = .ausgenommen := by
  simp [pruefplan, hs, h]

example : pruefplan ⟨2026, 12, 29⟩ ⟨.feuerung, .gas, 20000, 22000⟩ ⟨false, some 250, false, false, false⟩ = .ausgenommen :=
  ausnahme_schlaegt_plan _ _ _ (by decide) (by decide)

/-- Die Grenze der Betriebsstunden: nachgewiesene 250 Stunden befreien, 251 nicht; ohne Nachweis befreit die Zahl nicht. -/
theorem whlkg_stunden_grenze :
    ausgenommen ⟨false, some 250, false, false, false⟩ = true ∧ ausgenommen ⟨false, some 251, false, false, false⟩ = false ∧
    ausgenommen musterKeineAusnahme = false := by
  decide

/-- Jede der übrigen Ausnahmen genügt für sich. -/
theorem whlkg_jede_ausnahme_genuegt :
    ausgenommen ⟨true, none, false, false, false⟩ = true ∧ ausgenommen ⟨false, none, true, false, false⟩ = true ∧
    ausgenommen ⟨false, none, false, true, false⟩ = true ∧ ausgenommen ⟨false, none, false, false, true⟩ = true := by
  decide

/-- Die Grenzen der ersten umfassenden Überprüfung: über 400 kW, nicht standardisierte biogene Brennstoffe oder
Blockheizkraftwerk. -/
theorem erst_umfassend_grenzen :
    erstUmfassend ⟨.feuerung, .gas, 400000, 0⟩ = false ∧ erstUmfassend ⟨.feuerung, .gas, 400001, 0⟩ = true ∧
    erstUmfassend ⟨.feuerung, .nichtStandardisiert, 10000, 0⟩ = true ∧ erstUmfassend ⟨.bhkw, .gas, 1, 0⟩ = true := by
  decide

/-- Die Grenzen der wiederkehrenden umfassenden Überprüfung: unter 1 MW keine, von 1 MW bis 2 MW alle fünf, darüber alle drei Jahre. -/
theorem umfassend_grenzen :
    umfassendAlle ⟨.feuerung, .gas, 0, 999999⟩ = none ∧ umfassendAlle ⟨.feuerung, .gas, 0, 1000000⟩ = some 5 ∧
    umfassendAlle ⟨.feuerung, .gas, 0, 2000000⟩ = some 5 ∧ umfassendAlle ⟨.feuerung, .gas, 0, 2000001⟩ = some 3 := by
  decide

/-- Die Lesarten zum Warmwasserbereiter: unter 26 kW ohne Gas und ab 50 kW mit standardisiertem Brennstoff ist der Abstand offen. -/
theorem warmwasser_lesarten :
    einfachAlle ⟨.warmwasser, .standardisiert, 25999, 0⟩ = .offen ∧ einfachAlle ⟨.warmwasser, .gas, 25999, 0⟩ = .jahre 4 ∧
    einfachAlle ⟨.warmwasser, .gas, 26000, 0⟩ = .jahre 2 ∧ einfachAlle ⟨.warmwasser, .gas, 50000, 0⟩ = .offen ∧
    einfachAlle ⟨.warmwasser, .nichtStandardisiert, 50000, 0⟩ = .jahre 1 ∧ einfachAlle ⟨.feuerung, .standardisiert, 25999, 0⟩ = .jahre 2 ∧
    einfachAlle ⟨.feuerung, .nichtStandardisiert, 25999, 0⟩ = .jahre 1 ∧ einfachAlle ⟨.bhkw, .gas, 1000, 0⟩ = .jahre 1 := by
  decide

/-- Vor dem Inkrafttreten rechnet das Modell nichts, am Tag des Inkrafttretens schon. -/
theorem vor_inkrafttreten_nichts :
    pruefplan ⟨2016, 6, 4⟩ ⟨.bhkw, .gas, 10000, 12000⟩ musterKeineAusnahme = .nichtModelliert ∧
    pruefplan ⟨2016, 6, 5⟩ ⟨.bhkw, .gas, 10000, 12000⟩ musterKeineAusnahme = .pflichtig ⟨true, none, .jahre 1⟩ := by
  decide

/-- Inbetriebnahme am 15. Jänner 2026: die erste Überprüfung ist bis 12. Februar rechtzeitig, am 13. Februar nicht mehr. -/
theorem erste_frist :
    ersteBis ⟨2026, 1, 15⟩ = ⟨2026, 2, 12⟩ ∧ ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 12⟩ = .ja ∧
    ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 13⟩ = .nein := by
  decide +kernel

/-- Fällt das Ende auf einen Samstag (14. März 2026), ist es bis Montag offen. -/
theorem erste_frist_samstag :
    ersteBis ⟨2026, 2, 14⟩ = ⟨2026, 3, 14⟩ ∧ ersteRechtzeitig ⟨2026, 2, 14⟩ ⟨2026, 3, 14⟩ = .ja ∧
    ersteRechtzeitig ⟨2026, 2, 14⟩ ⟨2026, 3, 16⟩ = .offen ∧ ersteRechtzeitig ⟨2026, 2, 14⟩ ⟨2026, 3, 17⟩ = .nein := by
  decide +kernel

/-- Der Überprüfungszeitraum endet mit dem Ende des dritten Monats nach dem Monat des Stichtags, auch über den Jahreswechsel und bei
Inbetriebnahme am 29. Februar. -/
theorem zeitraum_ende_monatsende :
    dritterFolgemonatEnde (stichtagNr ⟨2022, 3, 10⟩ 4 1) = ⟨2026, 6, 30⟩ ∧
    dritterFolgemonatEnde (stichtagNr ⟨2024, 11, 30⟩ 2 1) = ⟨2027, 2, 28⟩ ∧
    stichtagNr ⟨2024, 2, 29⟩ 2 1 = ⟨2026, 2, 28⟩ ∧ dritterFolgemonatEnde ⟨2026, 2, 28⟩ = ⟨2026, 5, 31⟩ := by
  decide

/-- Stichtag 10. März 2026: vor ihm sagt das Modell nichts, bis 30. Juni rechtzeitig, am 1. Juli nicht mehr. -/
theorem zeitraum_beispiel :
    imZeitraum ⟨2022, 3, 10⟩ 4 1 ⟨2026, 3, 9⟩ = none ∧ imZeitraum ⟨2022, 3, 10⟩ 4 1 ⟨2026, 3, 10⟩ = some .ja ∧
    imZeitraum ⟨2022, 3, 10⟩ 4 1 ⟨2026, 6, 30⟩ = some .ja ∧ imZeitraum ⟨2022, 3, 10⟩ 4 1 ⟨2026, 7, 1⟩ = some .nein := by
  decide +kernel

/-- § 24: Tausch und Brennstoffwechsel vier Wochen, Störungszeichen unverzüglich; die Änderung der Beschickung zählt nur bei festen
Brennstoffen. -/
theorem ausserordentlich_faelle :
    ausserordentlich .kesselOderBrennerGetauscht = .vierWochen ∧ ausserordentlich .brennstoffwechsel = .vierWochen ∧
    ausserordentlich (.beschickungsartGeaendert true) = .vierWochen ∧
    ausserordentlich (.beschickungsartGeaendert false) = .keineNachParagraf24 ∧
    ausserordentlich .anzeichenEinerStoerung = .unverzueglich := by
  decide

/-- Biogas: unter 26 kW offen, darüber jährlich, erste Überprüfung umfassend. Die erste Überprüfung ist keine wiederkehrende
(`n = 0`). -/
theorem biogas_lesart :
    einfachAlle ⟨.feuerung, .biogas, 25999, 0⟩ = .offen ∧ einfachAlle ⟨.feuerung, .biogas, 26000, 0⟩ = .jahre 1 ∧
    einfachAlle ⟨.warmwasser, .biogas, 30000, 0⟩ = .jahre 1 ∧ erstUmfassend ⟨.feuerung, .biogas, 10000, 0⟩ = true ∧
    imZeitraum ⟨2022, 3, 10⟩ 4 0 ⟨2022, 3, 10⟩ = none := by
  decide +kernel

example : altanlageFristEnde = ⟨2018, 6, 5⟩ := by decide

end AustrianLawLean.WHLKG.Heizanlagen
