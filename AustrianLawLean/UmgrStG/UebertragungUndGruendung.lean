import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UmgrStG.Einbringung

/-! # Betriebsübertragung (NeuFöG § 5a) und Zurechnung am Einbringungsstichtag (UmgrStG § 13 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UmgrStG § 13 (NOR40254341), NeuFöG § 5a (NOR40062134), NeuFöG § 4 (NOR40220732) und NeuFöG § 6 (NOR40192173).

§ 13 Abs 2 Satz 1 UmgrStG (Auszug): „Einbringungsstichtag kann nur ein Tag sein, zu dem das einzubringende Vermögen dem Einbringenden zuzurechnen war.“

§ 5a Abs 2 Z 2 NeuFöG (Auszug): „Die Grunderwerbsteuer von steuerbaren Vorgängen, die mit einer Betriebsübertragung im Sinne des Abs. 1 in unmittelbarem Zusammenhang stehen, wird nicht erhoben, soweit der für die Steuerberechnung maßgebende Wert 75 000 Euro nicht übersteigt.“

Das Modul hat zwei voneinander unabhängige Teile, die nur dieselbe Ablage teilen: Der erste (`Betriebsuebertragung.uebergabe`) rechnet die Grunderwerbsteuerbefreiung der Betriebsübertragung nach § 5a Abs 2 Z 2 und Z 3 NeuFöG, der zweite (`Zurechnung.zurechnung`) die Zurechnungsprüfung nach § 13 Abs 2 UmgrStG und die Ersatzstichtagsfrist von neun Monaten. Die Frist rechnet über `UmgrStG.Einbringung.fristEnde` (§ 108 BAO, Rahmen als Kalender-Parameter), nicht nach dem AVG.

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* UmgrStG § 12 (NOR40254340)
* BAO § 108 (NOR12043881)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004679/p13/abs1: Anmeldung oder Meldung binnen neun Monaten nach dem Stichtag, Auslandsfälle und die Verordnungsermächtigung stehen in `UmgrStG.Einbringung` (`stichtagsregel`, `fristEnde`); dieses Modul prüft nur die Zurechnung nach Abs 2 und übernimmt deren Fristrechnung.
@nicht-modelliert 10004679/p13/abs2/satz2: Wer für die Zurechnung als Einbringender gilt (Mitunternehmer), entscheidet vor dem Modul; das Ergebnis ist die Eingabe `zugerechnet`.
@nicht-modelliert 10005172/p5a/abs2/z1: Die weiteren Wirkungen (§ 1 Z 1, 3 und 5 sowie §§ 3, 4 und 7 sinngemäß) hängen an Vorschriften, die dieses Modul nicht führt; die Ergebnisse `befreit` und `vorlaeufig` gelten nur für die Grunderwerbsteuer nach Z 2.
@nicht-modelliert 10005172/p5a/abs2/z3/satz2: Mitteilungspflicht des Betriebsinhabers an die Behörden ohne eigene Rechenfolge.
@nicht-modelliert 10005172/p6/abs1/z1: Neugründungen sind nicht Gegenstand dieses Moduls (siehe `WKG.Neugruendung`).
@nicht-modelliert 10005172/p6/abs3: Betrifft § 4 Abs 5 und § 7 Abs 1 NeuFöG (Inkrafttreten), nicht die Rechenfolge der Betriebsübertragung.
@nicht-modelliert 10005172/p6/abs4: Betrifft die Gerichtsgebühren für Grundbucheintragungen, nicht die Grunderwerbsteuer.
@nicht-modelliert 10005172/p6/abs5: Betrifft § 1 Z 7 und Neugründungen, nicht die Betriebsübertragung.
@nicht-modelliert 10005172/p6/abs6: Inkrafttreten von § 4 Abs 1 in der Fassung 2012; der Wortlaut des § 4 Abs 1 gilt in der Fassung der Fassungszeile.
@nicht-modelliert 10005172/p6/abs7: Inkrafttreten von § 4 Abs 3 und 4 in der Fassung 2017; der Wortlaut gilt in der Fassung der Fassungszeile.
@nicht-modelliert 10005172/p4/abs2: Betrifft die Wirkungen nach § 1 Z 7 (Neugründungen), nicht die Betriebsübertragung.
@nicht-modelliert 10005172/p4/abs3/satz2: Betrifft die Neugründung eines freien Gewerbes, nicht die Betriebsübertragung.
@nicht-modelliert 10005172/p4/abs3/satz3: Welche Berufsvertretung berät, ändert nicht, ob die Bestätigung vorliegt (Eingabe `beratungBestaetigt`).
@nicht-modelliert 10005172/p4/abs3/satz4: Verordnungsermächtigung ohne Rechenfolge.
@nicht-modelliert 10005172/p4/abs4: Die elektronische Erklärung ersetzt den Vordruck (Satz 2 des Schlussteils); ob sie vorliegt, steckt in der Eingabe `vordruckVorgelegt`.
@nicht-modelliert 10005172/p4/abs5: Die elektronische Übermittlung durch die Berufsvertretung ersetzt den Vordruck; ob sie vorliegt, steckt in der Eingabe `vordruckVorgelegt`.

## Befunde

* **Modellgrenze** (`uebergabe`) — NeuFöG § 5a. Die Grenze von 75.000 Euro betrifft den begünstigten Wert für die Grunderwerbsteuer bei einem Vorgang. Eine laufende Frist ergibt nur eine vorläufige Beurteilung. Für Übertragungen vom 1. Jänner 2002 bis 30. Dezember 2004 gilt eine ältere Fassung von § 5a, die das Modell nicht führt (`Befreiung.frueheresRecht`).
* **Annahme** (`zurechnung`) — UmgrStG § 13 Abs. 2. Ob für den Ersatzstichtag selbst die Zurechnung nach Satz 1 gefordert ist, sagt Satz 3 nicht; das Modell trägt diese Lesart als Eingabe (`ErsatzZurechnung`). Ohne Meldung zeigt `fristLaeuft`, dass die Frist noch läuft, `versaeumt` erst nach ihrem Ende.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 72 Mutanten, 65 gültig, 65 getötet, 0 überlebt, 7 ungültig (Fehler in einer Definition). Satz ohne brechenden Mutanten: `ersatzstichtag_wie_abs1` (verbindet `zurechnung` mit `Einbringung.stichtagsregel`; die Definitionen töten andere Sätze). Definitionen ohne Killer: keine. Nicht mutiert: `beispielVertrag`.


## Nicht modelliert

* Aufteilung auf mehrere Erwerbsvorgänge, Buchwerterbfälle über Satz 4 hinaus und die Wirkungen der Betriebsübertragung außerhalb der Grunderwerbsteuer.
-/
-- Modultabelle: § 13 Abs 2 UmgrStG, §§ 4, 5a, 6 NeuFöG | `befreit_hoechstens_75000`, `entfall_geht_vor_offen`, `ersatzstichtag_wie_abs1`, `erbfall_entfaellt`

namespace AustrianLawLean.UmgrStG.Betriebsuebertragung
open AustrianLawLean.Grundlagen

/-- Verlauf einer Voraussetzung über einen Zeitraum nach der Betriebsübertragung (zwei Jahre für die Betriebsinhabervoraussetzung, fünf Jahre für die Behaltefrist). -/
inductive Verlauf where
  /-- Der Verlauf ist nicht bekannt. -/
  | offen
  /-- Der Zeitraum läuft noch, die Voraussetzung ist bisher nicht verletzt. -/
  | laufend
  /-- Der Zeitraum ist abgelaufen, ohne dass die Voraussetzung verletzt wurde. -/
  | erfuellt
  /-- Die Voraussetzung wurde verletzt. -/
  | verletzt
  deriving DecidableEq, Repr

/-- Ergebnis für die Grunderwerbsteuerbefreiung einer Betriebsübertragung (§ 5a Abs 2 Z 2 und Z 3 NeuFöG). Jeder Grund, aus dem keine Befreiung folgt, ist ein eigener Ausgang. -/
inductive Befreiung where
  /-- Das Datum der Übertragung ist kein gültiger Kalendertag. -/
  | eingabeUngueltig
  /-- Die Übertragung liegt vor dem 1. Jänner 2002: Das Gesetz gilt dafür nicht (§ 6 Abs 1 Z 2). -/
  | ausserhalbAnwendung
  /-- Die Übertragung liegt vom 1. Jänner 2002 bis zum 30. Dezember 2004: Es gilt eine ältere Fassung von § 5a (§ 6 Abs 2), die das Modell nicht führt. -/
  | frueheresRecht
  /-- Es liegt keine Betriebsübertragung vor (§ 5a Abs 1 Z 1: kein bloßer Wechsel in der Person des Betriebsinhabers). -/
  | keineBetriebsuebertragung
  /-- Die Erklärung nach § 4 fehlt oder ist unvollständig: Die Wirkungen treten „nur dann“ ein, wenn sie vorliegt. -/
  | ohneErklaerung
  /-- Die Wirkungen sind nachträglich weggefallen (§ 5a Abs 2 Z 3 Satz 1). -/
  | rueckwirkendEntfallen
  /-- Ob die Voraussetzungen über den Zeitraum erfüllt bleiben, ist nicht bekannt. -/
  | offen
  /-- Nicht erhobene Grunderwerbsteuer-Bemessungsgrundlage in Cent, solange ein Zeitraum noch läuft (vorläufig, kann rückwirkend entfallen). -/
  | vorlaeufig (wert : Nat)
  /-- Nicht erhobene Grunderwerbsteuer-Bemessungsgrundlage in Cent, Zeiträume abgelaufen. -/
  | befreit (wert : Nat)
  deriving DecidableEq, Repr

/-- Grenze der Befreiung in Cent: 75 000 Euro (§ 5a Abs 2 Z 2). -/
def befreiungsGrenzeCent : Nat := 7500000

/-- Erster Tag, für den das RIS die Fassung von § 5a nach BGBl. I Nr. 180/2004 (zwei Jahre in Abs 1 Z 2, Wegfall der Betriebsinhabervoraussetzung in Abs 2 Z 3) ausweist: der
    31. Dezember 2004. Das Inkrafttreten dieser Fassung nennt § 6 nicht; das Datum folgt dem Fassungsstand des RIS (Annahme).
    @key 10005172/p6/abs2 -/
def neueFassungAb : Datum := ⟨2004, 12, 31⟩

/-- Betriebsübertragung (NeuFöG § 5a): Wie viel der Bemessungsgrundlage (`wert` in Cent) von der Grunderwerbsteuer befreit ist. Gegeben: `tag` der Übertragung; `inhaberwechsel`: bloßer
    Wechsel in der Person des Betriebsinhabers bei einem bereits vorhandenen Betrieb (Abs 1 Z 1); `vordruckVorgelegt`: amtlicher Vordruck vorgelegt, oder die elektronische Erklärung oder
    Übermittlung nach § 4 Abs 4 und 5 liegt vor; `beratungBestaetigt`: Bestätigung der Beratung nach § 4 Abs 3 Satz 1; `inhaberVoraussetzung`: Verlauf der Voraussetzung, dass sich die
    innerhalb von zwei Jahren nach der Übertragung beherrschende Person bisher nicht in vergleichbarer Art beherrschend betätigt hat (Abs 1 Z 2, Abs 2 Z 3 Satz 1 erste Alternative);
    `behaltefrist`: Verlauf der Fünfjahresfrist, in der der Betrieb nicht übertragen, betriebsfremd verwendet oder aufgegeben werden darf (Abs 2 Z 3 Satz 1 zweite Alternative).
    Eine verletzte Voraussetzung geht einem offenen oder laufenden Verlauf vor. „Nur dann“ in § 4 Abs 1 ist eine notwendige Bedingung: Fehlt die Erklärung, folgt keine Befreiung, ist sie
    da, folgt daraus allein noch keine.

    Modellgrenze — NeuFöG § 5a. Die Grenze von 75.000 Euro betrifft den begünstigten Wert für die Grunderwerbsteuer bei einem Vorgang. Eine laufende Frist ergibt nur eine vorläufige Beurteilung.
    @key 10005172/p5a/abs1 10005172/p5a/abs2/satz1 10005172/p5a/abs2/z2 10005172/p5a/abs2/z3/satz1
    @key 10005172/p4/t1 10005172/p4/abs1 10005172/p4/abs3/satz1
    @key 10005172/p6/abs1/satz1 10005172/p6/abs1/z2 -/
def uebergabe (tag : Datum) (wert : Nat) (inhaberwechsel vordruckVorgelegt beratungBestaetigt : Bool)
    (inhaberVoraussetzung behaltefrist : Verlauf) : Befreiung :=
  if !tag.gueltig then .eingabeUngueltig
  else if tag.lt ⟨2002, 1, 1⟩ then .ausserhalbAnwendung
  else if tag.lt neueFassungAb then .frueheresRecht
  else if !inhaberwechsel then .keineBetriebsuebertragung
  else if !vordruckVorgelegt || !beratungBestaetigt then .ohneErklaerung
  else if inhaberVoraussetzung = .verletzt || behaltefrist = .verletzt then .rueckwirkendEntfallen
  else if inhaberVoraussetzung = .offen || behaltefrist = .offen then .offen
  else if inhaberVoraussetzung = .laufend || behaltefrist = .laufend then .vorlaeufig (min wert befreiungsGrenzeCent)
  else .befreit (min wert befreiungsGrenzeCent)

/-- Die befreite Bemessungsgrundlage übersteigt nie 75 000 Euro und nie den Wert selbst („soweit der … Wert 75 000 Euro nicht übersteigt“), ob endgültig oder vorläufig.
    @key 10005172/p5a/abs2/z2 -/
theorem befreit_hoechstens_75000 (tag : Datum) (wert : Nat) (a b c : Bool) (v w : Verlauf) (n : Nat)
    (h : uebergabe tag wert a b c v w = .befreit n ∨ uebergabe tag wert a b c v w = .vorlaeufig n) :
    n ≤ befreiungsGrenzeCent ∧ n ≤ wert := by
  unfold uebergabe at h
  repeat' split at h
  all_goals first
    | (exfalso; simp at h; done)
    | (rcases h with h | h <;> (injection h with h; subst h; unfold befreiungsGrenzeCent; omega))
    | (simp at h; subst h; unfold befreiungsGrenzeCent; omega)
    | (simp at h; done)

private theorem lt_false_ab_2005 (tag : Datum) (h : 2005 ≤ tag.jahr) :
    tag.lt ⟨2002, 1, 1⟩ = false ∧ tag.lt neueFassungAb = false := by
  have a1 : ¬ tag.jahr < 2002 := by omega
  have a2 : tag.jahr ≠ 2002 := by omega
  have a3 : ¬ tag.jahr < 2004 := by omega
  have a4 : tag.jahr ≠ 2004 := by omega
  exact ⟨by simp [Datum.lt, a1, a2], by simp [Datum.lt, neueFassungAb, a3, a4]⟩

/-- Eine verletzte Voraussetzung geht einem offenen Verlauf vor („feststehend schlägt offen“): Ist die Übertragung ab dem 31. Dezember 2004 eine Betriebsübertragung mit Erklärung, entfallen die
    Wirkungen rückwirkend, sobald eine der beiden Voraussetzungen verletzt ist, auch wenn die andere offen bleibt.
    @key 10005172/p5a/abs2/z3/satz1 -/
theorem entfall_geht_vor_offen (tag : Datum) (hg : tag.gueltig = true) (h : 2005 ≤ tag.jahr)
    (wert : Nat) (v w : Verlauf) (hv : v = .verletzt ∨ w = .verletzt) :
    uebergabe tag wert true true true v w = .rueckwirkendEntfallen := by
  obtain ⟨h1, h2⟩ := lt_false_ab_2005 tag h
  rcases hv with hv | hv <;> simp [uebergabe, hg, h1, h2, hv]

/-- Fehlt der Vordruck oder die Bestätigung der Beratung, folgt keine Befreiung, auch wenn Betriebsübertragung und beide Verläufe in Ordnung sind („treten nur dann ein“).
    @key 10005172/p4/abs1/satz1 -/
theorem ohne_erklaerung_keine_befreiung (tag : Datum) (hg : tag.gueltig = true) (h : 2005 ≤ tag.jahr)
    (wert : Nat) (b c : Bool) (hbc : b = false ∨ c = false) (v w : Verlauf) :
    uebergabe tag wert true b c v w = .ohneErklaerung := by
  obtain ⟨h1, h2⟩ := lt_false_ab_2005 tag h
  rcases hbc with hbc | hbc <;> simp [uebergabe, hg, h1, h2, hbc]

-- Beispiele (Festwerte absichtlich: Grenzen 2001/2002, 2004/2005 und 75 000 Euro).
example : uebergabe ⟨2001, 12, 31⟩ 1 true true true .erfuellt .erfuellt = .ausserhalbAnwendung ∧
  uebergabe ⟨2002, 1, 1⟩ 1 true true true .erfuellt .erfuellt = .frueheresRecht ∧
  uebergabe ⟨2004, 12, 30⟩ 1 true true true .erfuellt .erfuellt = .frueheresRecht ∧
  uebergabe ⟨2004, 12, 31⟩ 100 true true true .erfuellt .erfuellt = .befreit 100 ∧
  uebergabe ⟨2026, 2, 30⟩ 1 true true true .erfuellt .erfuellt = .eingabeUngueltig ∧
  uebergabe ⟨2026, 1, 1⟩ 7500000 true true true .erfuellt .erfuellt = .befreit 7500000 ∧
  uebergabe ⟨2026, 1, 1⟩ 7500001 true true true .erfuellt .erfuellt = .befreit 7500000 ∧
  uebergabe ⟨2026, 1, 1⟩ 7500001 true true true .laufend .erfuellt = .vorlaeufig 7500000 ∧
  uebergabe ⟨2026, 1, 1⟩ 1 true true true .offen .laufend = .offen ∧
  uebergabe ⟨2026, 1, 1⟩ 1 false true true .erfuellt .erfuellt = .keineBetriebsuebertragung ∧
  uebergabe ⟨2026, 1, 1⟩ 1 true false true .erfuellt .erfuellt = .ohneErklaerung ∧
  uebergabe ⟨2026, 1, 1⟩ 1 true true false .erfuellt .erfuellt = .ohneErklaerung ∧
  uebergabe ⟨2026, 1, 1⟩ 1 true true true .verletzt .offen = .rueckwirkendEntfallen ∧
  uebergabe ⟨2026, 1, 1⟩ 1 true true true .laufend .verletzt = .rueckwirkendEntfallen := by decide
end AustrianLawLean.UmgrStG.Betriebsuebertragung

namespace AustrianLawLean.UmgrStG.Zurechnung

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.UmgrStG.Einbringung

/-- Lesart zu § 13 Abs 2 Satz 3 UmgrStG: Ob für den Ersatzstichtag (den Tag des Vertragsabschlusses) selbst die Zurechnung nach Satz 1 gefordert ist. Satz 3 nennt nur die Meldung binnen neun Monaten
    und die Voraussetzungen des § 12 Abs 1 auf den Ersatzstichtag; dass das Vermögen am Ersatzstichtag zuzurechnen sein muss, steht dort nicht. -/
inductive ErsatzZurechnung where
  /-- Wortlaut von Satz 3: Meldung und § 12 Abs 1 genügen. -/
  | nichtGefordert
  /-- Lesart: Satz 1 gilt auch für den Ersatzstichtag; die Zurechnung am Ersatzstichtag ist eine Wertung (`ja`, `nein` oder `offen`). -/
  | gefordert (zurechnungAmErsatzstichtag : Wertung)
  deriving DecidableEq

/-- Ergebnis der Zurechnungsprüfung nach § 13 Abs 2 UmgrStG. Jeder Grund, aus dem kein Ersatzstichtag gilt, ist ein eigener Ausgang; keiner steht für „unmöglich“ oder „nicht geregelt“. -/
inductive Ergebnis where
  /-- Die Eingaben sind unmöglich: ein Datum ist kein gültiger Kalendertag oder liegt vor dem Jahr 2000 (die Tageszählung `Datum.toTag` beginnt 2000), die Meldung liegt vor dem Vertrag oder nach dem
      Beobachtungstag, oder der Beobachtungstag liegt vor dem Vertrag. -/
  | eingabeUngueltig
  /-- Satz 1 erfüllt: Das Vermögen war dem Einbringenden am Stichtag zuzurechnen; der vereinbarte Stichtag bleibt Einbringungsstichtag (die Fristen nach Abs 1 prüft `UmgrStG.Einbringung`). -/
  | zurechnungGegeben
  /-- Satz 4: Erbwegerwerb mit Buchwerteinbringung: Die Sätze 1 bis 3 kommen nicht zur Anwendung; die Zurechnung wird nicht geprüft. -/
  | zurechnungEntfaellt
  /-- Der Tag des Vertragsabschlusses gilt als Einbringungsstichtag (Satz 3). -/
  | ersatzstichtag
  /-- Die Lesart verlangt die Zurechnung am Ersatzstichtag, und sie ist noch offen. -/
  | ersatzstichtagOffen
  /-- Es liegt noch keine Meldung vor, aber die Frist von neun Monaten nach dem Ersatzstichtag läuft noch. -/
  | fristLaeuft
  /-- Kein Ersatzstichtag: Voraussetzungen des § 12 Abs 1 fehlen am Ersatzstichtag, die Meldung kam nach der Frist, oder es gibt nach Ablauf der Frist keine Meldung. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- Zurechnungsprüfung des Einbringungsstichtags (§ 13 Abs 2 UmgrStG), mit dem Rahmen der Fristrechnung `k` (Kalender nach § 108 BAO). Gegeben: `heute` (Beobachtungstag), `vertrag` (Tag des
    Abschlusses des Einbringungsvertrages, der Ersatzstichtag), `meldung` (Tag der Meldung des Ersatzstichtages beim Finanzamt; bei Postenlauf das nach § 108 Abs 4 BAO maßgebende Datum),
    `zugerechnet` (Vermögen am vereinbarten Stichtag zuzurechnen, einschließlich Mitunternehmer nach Satz 2), `erbBuchwert` (Erwerb im Erbwege und Buchwerteinbringung nach §§ 16 und 17),
    `voraussetzungenAmErsatzstichtag` (die Voraussetzungen des § 12 Abs 1 liegen am Ersatzstichtag vor) und die Lesart `ersatz`. Eine laufende Frist ergibt `fristLaeuft`, nie `versaeumt`.
    Die Neun-Monats-Frist rechnet `UmgrStG.Einbringung.fristEnde` (§ 108 BAO, Beginn am Ersatzstichtag).

    Annahme — UmgrStG § 13 Abs. 2. Ob der Ersatzstichtag selbst zugerechnet sein muss, ist die Lesart `ersatz`. Satz 4 hat Vorrang vor Satz 1: Bei Erbwegerwerb mit Buchwerteinbringung wird die Zurechnung nicht geprüft.
    @key 10004679/p13/abs2/satz1 10004679/p13/abs2/satz3 10004679/p13/abs2/satz4 -/
def zurechnung (k : AVG.Fristen.Kalender) (heute vertrag : Datum) (meldung : Option Datum)
    (zugerechnet erbBuchwert voraussetzungenAmErsatzstichtag : Bool) (ersatz : ErsatzZurechnung) : Ergebnis :=
  if erbBuchwert then .zurechnungEntfaellt
  else if zugerechnet then .zurechnungGegeben
  else if !(vertrag.gueltig && heute.gueltig) || vertrag.jahr < 2000 || heute.toTag < vertrag.toTag then .eingabeUngueltig
  else if !voraussetzungenAmErsatzstichtag then .versaeumt
  else match meldung with
    | none => if heute.toTag ≤ fristEnde k vertrag then .fristLaeuft else .versaeumt
    | some m =>
      if !m.gueltig || m.jahr < 2000 || m.toTag < vertrag.toTag || heute.toTag < m.toTag then .eingabeUngueltig
      else if fristEnde k vertrag < m.toTag then .versaeumt
      else match ersatz with
        | .nichtGefordert => .ersatzstichtag
        | .gefordert .ja => .ersatzstichtag
        | .gefordert .nein => .versaeumt
        | .gefordert .offen => .ersatzstichtagOffen

/-- Satz 4: Bei Erwerb im Erbwege mit Buchwerteinbringung kommen die Sätze 1 bis 3 nicht zur Anwendung, gleich was sonst gilt (auch bei zugerechnetem Vermögen).
    @key 10004679/p13/abs2/satz4 -/
theorem erbfall_entfaellt (k : AVG.Fristen.Kalender) (h v : Datum) (m : Option Datum) (z p : Bool) (e : ErsatzZurechnung) :
    zurechnung k h v m z true p e = .zurechnungEntfaellt := by simp [zurechnung]

/-- Satz 1: Ist das Vermögen am Stichtag zuzurechnen und liegt kein Erbfall nach Satz 4 vor, bleibt es dabei, unabhängig von Meldung und Fristen. -/
theorem zugerechnet_gilt (k : AVG.Fristen.Kalender) (h v : Datum) (m : Option Datum) (p : Bool) (e : ErsatzZurechnung) :
    zurechnung k h v m true false p e = .zurechnungGegeben := by simp [zurechnung]

/-- Satz 3 (Wortlaut-Lesart): Der Ersatzstichtag gilt genau dann, wenn die Voraussetzungen des § 12 Abs 1 am Ersatzstichtag vorliegen und die Meldung spätestens am letzten Tag der Frist von neun Monaten
    nach dem Ersatzstichtag (`fristEnde`) erfolgt, bei gültigen Eingaben (Vertrag vor oder am Beobachtungstag, Meldung dazwischen).
    @key 10004679/p13/abs2/satz3 -/
theorem ersatzstichtag_gdw (k : AVG.Fristen.Kalender) (heute vertrag m : Datum)
    (hv : vertrag.gueltig = true) (hh : heute.gueltig = true) (hm : m.gueltig = true)
    (hv2 : 2000 ≤ vertrag.jahr) (hm2 : 2000 ≤ m.jahr) (h1 : vertrag.toTag ≤ m.toTag) (h2 : m.toTag ≤ heute.toTag)
    (p : Bool) :
    zurechnung k heute vertrag (some m) false false p .nichtGefordert = .ersatzstichtag ↔
      (p = true ∧ m.toTag ≤ fristEnde k vertrag) := by
  have h3 : ¬ heute.toTag < vertrag.toTag := by omega
  have h4 : ¬ m.toTag < vertrag.toTag := by omega
  have h5 : ¬ heute.toTag < m.toTag := by omega
  have hv2' : ¬ vertrag.jahr < 2000 := by omega
  have hm2' : ¬ m.jahr < 2000 := by omega
  by_cases hp : p = true
  · by_cases hf : fristEnde k vertrag < m.toTag
    · have : ¬ m.toTag ≤ fristEnde k vertrag := Nat.not_le.mpr hf
      simp [zurechnung, hv, hh, hm, hv2', hm2', h3, h4, h5, hp, hf, this]
    · have : m.toTag ≤ fristEnde k vertrag := Nat.not_lt.mp hf
      simp [zurechnung, hv, hh, hm, hv2', hm2', h3, h4, h5, hp, hf, this]
  · have : p = false := by simpa using hp
    simp [zurechnung, hv, hh, hv2', h3, this]

/-- Satz 3 und § 13 Abs 1 Schlussteil Satz 3 behandeln den Ersatzstichtag gleich: Wenn die Anmeldung zum Stichtag nach der Frist liegt (`stichtagsregel` kommt zum Ersatzstichtag), gilt der Tag des
    Vertragsabschlusses in `UmgrStG.Einbringung.stichtagsregel` genau dann als Einbringungsstichtag, wenn `zurechnung` ihn in der Wortlaut-Lesart gelten lässt.
    @key 10004679/p13/abs2/satz3 -/
theorem ersatzstichtag_wie_abs1 (k : AVG.Fristen.Kalender) (stichtag heute vertrag anmeldung m : Datum)
    (hv : vertrag.gueltig = true) (hh : heute.gueltig = true) (hm : m.gueltig = true)
    (hv2 : 2000 ≤ vertrag.jahr) (hm2 : 2000 ≤ m.jahr) (h1 : vertrag.toTag ≤ m.toTag) (h2 : m.toTag ≤ heute.toTag)
    (hspaet : ¬ anmeldung.toTag ≤ fristEnde k stichtag) (p : Bool) :
    stichtagsregel k stichtag vertrag anmeldung (some m) p = .ersatzstichtag ↔
      zurechnung k heute vertrag (some m) false false p .nichtGefordert = .ersatzstichtag := by
  rw [ersatzstichtag_gdw k heute vertrag m hv hh hm hv2 hm2 h1 h2 p]
  simp only [stichtagsregel, hspaet, ite_false]
  cases p <;> simp

/-- Eine noch laufende Frist ist nicht versäumt: Ohne Meldung gilt am letzten Tag der Frist noch `fristLaeuft`, am Tag danach `versaeumt`.
    @key 10004679/p13/abs2/satz3 -/
theorem fristLaeuft_bis_fristende (k : AVG.Fristen.Kalender) (heute vertrag : Datum) (hv : vertrag.gueltig = true)
    (hh : heute.gueltig = true) (hv2 : 2000 ≤ vertrag.jahr) (h1 : vertrag.toTag ≤ heute.toTag) (e : ErsatzZurechnung) :
    (zurechnung k heute vertrag none false false true e =
        if heute.toTag ≤ fristEnde k vertrag then .fristLaeuft else .versaeumt) := by
  have h3 : ¬ heute.toTag < vertrag.toTag := by omega
  have hv2' : ¬ vertrag.jahr < 2000 := by omega
  simp [zurechnung, hv, hh, hv2', h3]

private def beispielVertrag (m : Option Datum) (heute : Datum) (e : ErsatzZurechnung) :=
  zurechnung AVG.Fristen.kalender2026 heute ⟨2026, 8, 1⟩ m false false true e

-- Beispiele (Festwerte absichtlich): Vertrag 1. 8. 2026; neun Monate später endet die Frist am 1. 5. 2027 (Samstag); der 1. Mai ist Staatsfeiertag, daher letzter Tag Montag, 3. 5. 2027.
example : beispielVertrag none ⟨2027, 1, 1⟩ .nichtGefordert = .fristLaeuft ∧
  beispielVertrag (some ⟨2027, 5, 3⟩) ⟨2027, 5, 3⟩ .nichtGefordert = .ersatzstichtag ∧
  beispielVertrag (some ⟨2027, 5, 4⟩) ⟨2027, 5, 4⟩ .nichtGefordert = .versaeumt ∧
  beispielVertrag none ⟨2027, 5, 4⟩ .nichtGefordert = .versaeumt ∧
  beispielVertrag (some ⟨2026, 7, 31⟩) ⟨2027, 1, 1⟩ .nichtGefordert = .eingabeUngueltig ∧
  beispielVertrag (some ⟨2027, 2, 1⟩) ⟨2027, 1, 1⟩ .nichtGefordert = .eingabeUngueltig ∧
  beispielVertrag (some ⟨2027, 2, 1⟩) ⟨2027, 3, 1⟩ (.gefordert .offen) = .ersatzstichtagOffen ∧
  beispielVertrag (some ⟨2027, 2, 1⟩) ⟨2027, 3, 1⟩ (.gefordert .ja) = .ersatzstichtag ∧
  beispielVertrag (some ⟨2027, 2, 1⟩) ⟨2027, 3, 1⟩ (.gefordert .nein) = .versaeumt ∧
  beispielVertrag (some ⟨2027, 2, 30⟩) ⟨2027, 3, 10⟩ .nichtGefordert = .eingabeUngueltig ∧
  beispielVertrag (some ⟨1999, 2, 1⟩) ⟨2027, 3, 1⟩ .nichtGefordert = .eingabeUngueltig ∧
  beispielVertrag none ⟨2027, 2, 30⟩ .nichtGefordert = .eingabeUngueltig ∧
  zurechnung AVG.Fristen.kalender2026 ⟨2027, 3, 1⟩ ⟨2026, 2, 30⟩ none false false true .nichtGefordert = .eingabeUngueltig ∧
  zurechnung AVG.Fristen.kalender2026 ⟨2027, 3, 1⟩ ⟨1999, 8, 1⟩ none false false true .nichtGefordert = .eingabeUngueltig ∧
  zurechnung AVG.Fristen.kalender2026 ⟨2027, 3, 1⟩ ⟨2026, 8, 1⟩ (some ⟨2027, 2, 1⟩) false false false .nichtGefordert = .versaeumt := by
  decide +kernel
end AustrianLawLean.UmgrStG.Zurechnung
