import AustrianLawLean.KrntKStR.Gemeinderat
import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Klagenfurter Stadtrecht 1998 (K-KStR): Einberufung, Beschlussfähigkeit und Beschlussfassung des Gemeinderates und des Stadtsenates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Klagenfurter Stadtrecht 1998 - K-KStR 1998, Gesetzesnummer `10000279`, Abruf der in Kraft stehenden Fassung vom
2. Jänner 2027, CC BY 4.0.
Fassung: Gesetzesnummer `10000279`, § 35 (`LKT40017224`), § 37 (`LKT12005219`), § 38 (`LKT40015700`), § 64 (`LKT40017236`).

Zitate (wörtlich, Auszüge):

* **§ 35 Abs 1:** „… wenn wenigstens elf Mitglieder des Gemeinderates dies unter Vorschlag der Tagesordnung verlangen.“
* **§ 35 Abs 2:** „Die Einberufung zu den Sitzungen ist den Mitgliedern des Gemeinderates unter Bekanntgabe der Tagesordnung
  mindestens eine Woche, in dringenden Fällen mindestens 24 Stunden vor der Sitzung gegen Nachweis zuzustellen.“
* **§ 35 Abs 5:** „… sind - soweit § 36 Abs. 1 und § 68 Abs. 3 nicht anderes bestimmen - zwei Drittel der in beschlußfähiger Anzahl
  Anwesenden erforderlich.“
* **§ 37 Abs 1:** „Der Gemeinderat ist, sofern die Gesetze nicht anderes bestimmen, beschlußfähig, wenn der Bürgermeister und mehr
  als die Hälfte der sonstigen Mitglieder des Gemeinderates anwesend sind.“
* **§ 37 Abs 2:** „… die innerhalb von zwei Wochen anzuberaumen ist. Bei dieser Sitzung ist der Gemeinderat beschlußfähig, wenn mit
  dem Bürgermeister mindestens die Hälfte seiner Mitglieder anwesend ist.“
* **§ 38 Abs 1:** „Für einen Beschluß ist, sofern die Gesetze nicht anderes bestimmen, die einfache Mehrheit der in beschlußfähiger
  Anzahl anwesenden Mitglieder des Gemeinderates erforderlich.“
* **§ 38 Abs 2:** „Stimmenthaltung und Erklärungen, weder zuzustimmen noch abzulehnen, gelten als Ablehnung.“
* **§ 64 Abs 2:** „… so ist der Stadtsenat beschlußfähig, wenn der Bürgermeister und mehr als die Hälfte der sonstigen Mitglieder des
  Stadtsenates anwesend sind; gehört der Bürgermeister dem Stadtsenat nicht als stimmberechtigtes Mitglied an (Abs. 3), so ist der
  Stadtsenat beschlußfähig, wenn der Bürgermeister als Vorsitzender und mindestens fünf Mitglieder des Stadtsenates anwesend sind.“
* **§ 64 Abs 3:** „… In diesem Fall gilt bei Stimmengleichheit ein Antrag als abgelehnt.“
* **§ 64 Abs 4:** „… daß bei Stimmengleichheit die Stimme des Vorsitzenden den Ausschlag gibt …“
* **§ 64 Abs 6:** „Umlaufbeschlüsse sind gültig, wenn sie allen Mitgliedern des Stadtsenates zur Kenntnis gebracht und mit der Stimme des
  Bürgermeisters und mindestens vier weiteren Stimmen - hat der Bürgermeister kein Stimmrecht (Abs. 3), mit mindestens fünf Stimmen -
  angenommen worden sind.“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung: § 35, § 38 und § 64 ab 1. Jänner 2023, § 37 unverändert seit dem 28. Oktober 1998.
Die früheren Fassungen von § 35 (bis 31. Dezember 2022, Wortlaut nicht gelesen) und § 38 sind nicht geprüft. Die Funktionen mit Stichtag
antworten vor dem Geltungsbeginn mit `none`; die `…W`-Funktionen (Beschlussfähigkeit, `stadtsenatBeschluss`, `umlaufGueltigW`) prüfen kein
Datum, die Aufrufer nennen die Geltungsbeginne `beginn35`, `beginn37`, `beginn38`, `beginn64`.

## Novelle LGBl. Nr. 72/2026

Art. III des Gesetzes LGBl. Nr. 72/2026 (kundgemacht am 19. November 2026, im RIS gelesen) fügt nach § 35 Abs 2 den Abs 2a ein
(Abberaumung einer Sitzung) und nimmt ihn in § 64 Abs 4 in die Verweise auf. Die weiteren Ziffern ändern die §§ 9a, 27, 28, 34,
49, 59, 77, 78, 81, 90, 91 und 95. Die übrigen hier und in `KrntKStR.Gemeinderat` modellierten Bestimmungen berührt er nicht.
Art. XIV nennt für Art. III keinen Tag des Inkrafttretens. Die konsolidierte Fassung im RIS enthält die Änderung beim Abruf am
2. Jänner 2027 noch nicht. *Abs 2a ist nicht modelliert.*

## Rechtsprechung

Titel-Abfrage „Klagenfurter Stadtrecht“ und die Wörter „Gemeinderat Klagenfurt“ und „Stadtsenat Klagenfurt“ (Vwgh, Lvwg) ohne Treffer zu
den Sitzungsregeln; Vfgh drei Treffer zu § 15, § 73 und § 92 (nicht hier modelliert). Zu § 35 bis § 38 und § 64 keine Entscheidung
gefunden (Stand 2. Jänner 2027).

## Spannungen

Keine.

## Befunde

* Der Gemeinderat ist in der ersten Sitzung beschlussfähig, wenn der Bürgermeister und 23 weitere Mitglieder anwesend sind, also
  24 von 45; in der zweiten Sitzung nach § 37 Abs 2 schon bei 23, weil dann die Hälfte der Mitglieder mit dem Bürgermeister genügt
  (`kstr_erste_braucht_24`, `kstr_zweite_schon_bei_23`).
* Der Stadtsenat ist bei Stimmengleichheit mit Stimme des Bürgermeisters angenommen, ohne sein Stimmrecht abgelehnt: die Zahl der
  Stimmen allein entscheidet nicht (`stadtsenat_gleichstand_bgm`).
* Ein Umlaufbeschluss des Stadtsenates braucht in dringenden Fällen fünf Stimmen; ist der Bürgermeister stimmberechtigt, gehört seine
  Stimme dazu (`umlauf_fuenf_stimmen`).

## Annahmen

* Der Bürgermeister zählt zu den 45 Mitgliedern des Gemeinderates; die Beschlussfähigkeit zählt ihn mit (§ 37 Abs 1 und 2).
* Bei der Zahl der Stimmen des Stadtsenates zählt jede Stimme einzeln; `anwesend` ist die Zahl der stimmberechtigten Anwesenden, und der
  Bürgermeister zählt dort nur, wenn er stimmberechtigt ist (`eingerechnet`).
* Die Zahl der Mitglieder des Stadtsenates (`groesse`, § 25 Abs 1) wird als Eingabe übergeben; die Funktionen prüfen sie nicht gegen § 25.
* Mehrheiten beziehen sich auf die Anwesenden, wie es § 38 Abs 1 sagt (Lesart, gleich wie bei den übrigen Gemeindeordnungen des Moduls).
* Die zweite Sitzung nach § 37 Abs 2 ist mit derselben Tagesordnung einberufen und weist darauf hin (`selbeTagesordnung`, `hinweis`);
  das Gesetz lässt nur dann die Beschlüsse wirken.
* Die Frist „innerhalb von zwei Wochen“ rechnet 14 Tage nach der ersten Sitzung (Lesart); fällt das Ende auf einen freien Tag, verschiebt das
  Modell nicht (siehe `GemeindeOrdnung.Sitzungsfristen`: `offen`).
* Die Vorbehalte „sofern die Gesetze nicht anderes bestimmen“ (§ 37 Abs 1, § 38 Abs 1) sind nicht als Eingabe geführt: die Quoren gelten nur,
  wenn kein anderes Gesetz ein Quorum setzt. Der Vorschlag der Tagesordnung bei § 35 Abs 1 ist nicht als Eingabe geführt und nicht geprüft.
* `groesse` (§ 64) ist die Zahl der Personen im Stadtsenat (sieben oder acht, § 25 Abs 1); die Linzer Funktion zählt Stimmen.

## Nicht modelliert

* Die Verordnungen zum Minderheitenschulwesen (10000138), zur Gemeindevolksbefragung (10000281) und zur Beteiligungsverwaltung
  (20000944) sind nicht gelesen.

* § 35 Abs 1 Satz 1 (Sitzungen nach Bedarf), § 35 Abs 3, 4 (Vorsitz, Folgen eines Verstoßes), Abs 5a, 5b (Reihung der Personalangelegenheiten,
  Vorberatung im Ausschuss).
* § 35 Abs 5: die Ausnahmen des § 36 Abs 1 und des § 68 Abs 3 werden als Eingabe `anderesBestimmt` geführt; ihr Inhalt ist nicht gelesen.
* § 36 (Öffentlichkeit, Ausschluss mit zwei Dritteln, Personalangelegenheiten), § 39 (Befangenheit), § 40 bis § 49 (Anträge, Anfragen,
  Fragestunde, Ordnungsbestimmungen, Niederschrift).
* § 64 Abs 1 (Einberufung auf Verlangen von zwei Mitgliedern), Abs 4 Satz 1 (Tagesordnung „nach Tunlichkeit mindestens zwei Tage“, kein
  Rechenwert), Abs 5 (Nicht-Öffentlichkeit, Magistratsdirektor).
* @nicht-modelliert 10000279/p35/abs3: Vorsitz des Bürgermeisters oder seines Stellvertreters (Personenfrage).
* @nicht-modelliert 10000279/p35/abs4: Folgen eines Verstoßes gegen § 35 Abs 3 (keine rechtliche Wirkung, Nichtigkeit von Bescheiden); ohne Rechenwert.
* @nicht-modelliert 10000279/p35/abs5a: Reihung der Personalangelegenheiten (Verfahren).
* @nicht-modelliert 10000279/p35/abs5b: Vorberatung im Ausschuss oder Stadtsenat vor der Sitzung (Verfahren).
* @nicht-modelliert 10000279/p35/abs6: Teilnahme des Magistratsdirektors und anderer Bediensteter (Verfahren).
* @nicht-modelliert 10000279/p37/abs4: Beschlussfähigkeit bei Wahlen und beim Gelöbnis (gleich wie Abs 1 und 2; nicht gesondert gerechnet).
* @nicht-modelliert 10000279/p38/abs3: Folgen eines Verstoßes gegen § 38 Abs 1 (wie § 35 Abs 4).
* @nicht-modelliert 10000279/p35/abs2/satz2-6: Ersatzzustellung, Übermittlung ohne Brief, Ersatzmitglieder in dringenden Fällen, Kundmachung an Amtstafel und Internet (Verfahren; die Frist selbst ist in Satz 1 gerechnet).
* @nicht-modelliert 10000279/p37/abs3: Folgen eines Verstoßes gegen Abs 1 und 2 (wie § 35 Abs 4; keine Zahl, nicht gerechnet).
* @nicht-modelliert 10000279/p64/abs5: Nichtöffentlichkeit der Sitzungen, Teilnahme des Magistratsdirektors und beigezogener Personen (Verfahren).
* @nicht-modelliert 10000279/p64/abs1: Sitzung auf Verlangen von zwei Mitgliedern des Stadtsenates, Einberufung ohne Verzug (Verfahren).
* @nicht-modelliert 10000279/p64/abs4/satz1: Zustellung der Tagesordnung „nach Tunlichkeit“ (ohne feste Zahl, die das Ergebnis trägt).
-/

-- Modultabelle: §§ 35 Abs 1, 2 und 5, 37 Abs 1 und 2, 38 Abs 1 und 2, 64 Abs 2 bis 4 und 6 K-KStR | `kstr_erste_braucht_24`, `kstr_zweite_schon_bei_23`, `stadtsenat_gleichstand_bgm`, `umlauf_fuenf_stimmen`

namespace AustrianLawLean.KrntKStR.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.KrntKStR.Gemeinderat (mitglieder zweiDrittelBeschluss)

/-- Ausgang eines Beschlusses: angenommen, abgelehnt, unwirksam (ohne Beschlussfähigkeit), offen. -/
inductive Ausgang where
  | angenommen
  | abgelehnt
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- Geltungsbeginn der modellierten Fassungen des § 35 und § 38 sowie des § 64 (1. Jänner 2023). -/
def beginn35 : Datum := ⟨2023, 1, 1⟩

/-- Geltungsbeginn des § 37 (unverändert seit der Kundmachung am 28. Oktober 1998). -/
def beginn37 : Datum := ⟨1998, 10, 28⟩

/-- Geltungsbeginn des § 38 (RIS: `LKT40015700`). -/
def beginn38 : Datum := ⟨2023, 1, 1⟩

/-- Geltungsbeginn des § 64 (RIS: `LKT40017236`). -/
def beginn64 : Datum := ⟨2023, 1, 1⟩

/-- Beschlussfähigkeit der ersten Sitzung nach § 37 Abs 1: der Bürgermeister (`vorsitzDa`) und mehr als die Hälfte der 44 sonstigen
Mitglieder sind anwesend. `anwesend` zählt alle Anwesenden, auch den Bürgermeister.
    @key 10000279/p37/abs1 -/
def beschlussfaehigErsteW (vorsitzDa : Bool) (anwesend : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder
    (vorsitzDa && decide (1 ≤ anwesend) && mehrAlsHaelfteDerMitglieder (anwesend - 1) (mitglieder - 1))

/-- Beschlussfähigkeit der zweiten Sitzung nach § 37 Abs 2: mit dem Bürgermeister mindestens die Hälfte der Mitglieder. Setzt voraus,
dass die zweite Sitzung nach § 37 Abs 2 einberufen ist (mit derselben Tagesordnung, innerhalb von zwei Wochen, mit Hinweis); das
prüft `zweiteSitzungRechtzeitig`, nicht diese Funktion.
    @key 10000279/p37/abs2/satz2 -/
def beschlussfaehigZweiteW (vorsitzDa : Bool) (anwesend : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (vorsitzDa && mindestensHaelfte anwesend mitglieder)

/-- Beschlussfähigkeit der ersten Sitzung mit Geltungsbeginn; davor `none`. -/
def beschlussfaehigErste (stichtag : Datum) (vorsitzDa : Bool) (anwesend : Nat) : Option Wertung :=
  seit beginn37 stichtag (beschlussfaehigErsteW vorsitzDa anwesend)

/-- Beschlussfähigkeit der zweiten Sitzung mit Geltungsbeginn; davor `none`. -/
def beschlussfaehigZweite (stichtag : Datum) (vorsitzDa : Bool) (anwesend : Nat) : Option Wertung :=
  seit beginn37 stichtag (beschlussfaehigZweiteW vorsitzDa anwesend)

/-- Die zweite Sitzung nach § 37 Abs 2 ist ordnungsgemäß: dieselbe Tagesordnung (`selbeTagesordnung`), ein Hinweis in der Einberufung
(`hinweis`), und sie findet innerhalb von zwei Wochen (14 Tage) nach der ersten statt. Fehlt etwas, sind die Beschlüsse nicht wirksam
(Bedingung `nein`; § 37 Abs 3 verweist auf § 35 Abs 4); fällt das Ende auf einen freien Tag, ist es `offen`.
    @key 10000279/p37/abs2/satz1
    @key 10000279/p37/abs2/satz3 -/
def zweiteSitzungRechtzeitig (stichtag ersteSitzung zweiteSitzung : Datum) (selbeTagesordnung hinweis : Bool) :
    Option Wertung :=
  seit beginn37 stichtag
    ((Wertung.ofBool (selbeTagesordnung && hinweis)).und (binnenTagen ersteSitzung zweiteSitzung 14))

/-- Verlangen auf Einberufung nach § 35 Abs 1: „wenigstens elf Mitglieder des Gemeinderates“. Dass sie dabei eine Tagesordnung vorschlagen,
prüft die Funktion nicht und ist auch keine Eingabe (Annahme). Mehr Verlangende als Mitglieder sind unmöglich: `offen`.
    @key 10000279/p35/abs1 -/
def einberufungVerlangt (stichtag : Datum) (verlangende : Nat) : Option Wertung :=
  seit beginn35 stichtag (pruefeZahl verlangende mitglieder (decide (11 ≤ verlangende)))

/-- Vorlauf der Einberufung nach § 35 Abs 2 in Stunden zwischen Zustellung und Sitzungsbeginn: mindestens 168 Stunden (eine Woche)
genügen immer (Lesart: eine Woche sind 168 Stunden), weniger als 24 nie; dazwischen nur in dringenden Fällen (`dringend`, Wertung).
    @key 10000279/p35/abs2/satz1 -/
def vorlauf (dringend : Wertung) (stunden : Nat) : Wertung :=
  if stunden < 24 then .nein else if 168 ≤ stunden then .ja else dringend

/-- Vorlauf der Einberufung mit Geltungsbeginn; davor `none`. -/
def einberufungVorlauf (stichtag : Datum) (dringend : Wertung) (stunden : Nat) : Option Wertung :=
  seit beginn35 stichtag (vorlauf dringend stunden)

/-- Änderung der Tagesordnung (Aufnahme, Absetzung, Umstellung) nach § 35 Abs 5: zwei Drittel der in beschlussfähiger Anzahl Anwesenden.
`anderesBestimmt` nennt den Vorbehalt des § 35 Abs 5 („soweit § 36 Abs. 1 und § 68 Abs. 3 nicht anderes bestimmen“): ist er gesetzt,
antwortet die Funktion `offen`, weil deren Inhalt nicht gelesen ist.
    @key 10000279/p35/abs5 -/
def tagesordnungsAenderung (stichtag : Datum) (beschlussfaehig : Wertung) (anderesBestimmt : Bool)
    (zustimmend anwesend : Nat) : Option Wertung :=
  seit beginn35 stichtag (if anderesBestimmt then .offen else zweiDrittelBeschluss beschlussfaehig zustimmend anwesend)

/-- Ausgang einer Abstimmung des Gemeinderates nach § 38 Abs 1 und 2: ohne Beschlussfähigkeit `unwirksam`, sonst die einfache Mehrheit
der anwesenden Mitglieder; Stimmenthaltung zählt nicht als Zustimmung. Andere Quoren („sofern die Gesetze nicht anderes bestimmen“)
sind hier nicht gerechnet.
    @key 10000279/p38/abs1
    @key 10000279/p38/abs2 -/
def beschluss (stichtag : Datum) (beschlussfaehig : Wertung) (ja anwesend : Nat) : Option Ausgang :=
  seit beginn38 stichtag
    (if mitglieder < anwesend then .offen else match beschlussfaehig with
      | .ja =>
        match einfacheMehrheit ja anwesend with
        | .angenommen => .angenommen
        | .abgelehnt => .abgelehnt
        | .offen => .offen
      | .nein => .unwirksam
      | .offen => .offen)

/-- Beschlussfähigkeit des Stadtsenates nach § 64 Abs 2. Ist der Bürgermeister stimmberechtigt (`eingerechnet`), braucht es ihn und mehr
als die Hälfte der sonstigen Mitglieder der Gesamtzahl `groesse`. Ist er nicht stimmberechtigt, braucht es ihn als Vorsitzenden und
mindestens fünf weitere Mitglieder. `anwesend` zählt den Bürgermeister nur, wenn er anwesend ist.
    @key 10000279/p64/abs2 -/
def stadtsenatBeschlussfaehigW (eingerechnet vorsitzDa : Bool) (anwesend groesse : Nat) : Wertung :=
  if eingerechnet then
    pruefeZahl anwesend groesse (vorsitzDa && mehrAlsHaelfteDerMitglieder (anwesend - 1) (groesse - 1))
  else
    pruefeZahl anwesend groesse (vorsitzDa && decide (5 ≤ anwesend - 1))

/-- Ausgang einer Abstimmung des Stadtsenates nach § 64 Abs 3, 4 und § 38 Abs 1: ohne Beschlussfähigkeit unwirksam; ohne Anwesende
(unmögliche Eingabe, `anwesend = 0`) oder mit mehr als sieben Stimmberechtigten (§ 25 Abs 1 lässt höchstens sieben zu) offen; mehr als die Hälfte der stimmberechtigten Anwesenden stimmt zu: angenommen; bei Stimmengleichheit
entscheidet die Stimme des Bürgermeisters, wenn er stimmberechtigt ist (`eingerechnet`, § 64 Abs 4), sonst gilt der Antrag als abgelehnt (§ 64 Abs 3).
    @key 10000279/p64/abs3
    @key 10000279/p64/abs4 -/
def stadtsenatBeschluss (beschlussfaehig : Wertung) (eingerechnet bgmJa : Bool) (ja anwesend : Nat) : Ausgang :=
  match beschlussfaehig with
  | .nein => .unwirksam
  | .offen => .offen
  | .ja =>
    if anwesend = 0 ∨ 7 < anwesend then .offen
    else if anwesend < ja then .offen
    else if anwesend < 2 * ja then .angenommen
    else if 2 * ja < anwesend then .abgelehnt
    else if eingerechnet && bgmJa then .angenommen
    else .abgelehnt

/-- Umlaufbeschluss des Stadtsenates nach § 64 Abs 6: nur in dringenden Fällen (`dringend`, sonst `nein`), allen Mitgliedern zur Kenntnis
gebracht (`allenZurKenntnis`), und mit der Stimme des Bürgermeisters und mindestens vier weiteren Stimmen (eingerechnet: `bgmJa` und
mindestens fünf Stimmen insgesamt) oder mit mindestens fünf Stimmen (nicht eingerechnet). `ja` zählt die Stimmen der
    stimmberechtigten Zustimmenden; ein Bürgermeister ohne Stimmrecht zählt nicht mit.
    @key 10000279/p64/abs6 -/
def umlaufGueltigW (dringend allenZurKenntnis eingerechnet bgmJa : Bool) (ja : Nat) : Wertung :=
  (Wertung.ofBool dringend).und ((Wertung.ofBool allenZurKenntnis).und
    (Wertung.ofBool (if eingerechnet then bgmJa && decide (5 ≤ ja) else decide (5 ≤ ja))))

/-- Beispiel: 24 von 45 Mitgliedern mit dem Bürgermeister sind in der ersten Sitzung beschlussfähig, 23 nicht. -/
theorem kstr_erste_braucht_24 : beschlussfaehigErsteW true 23 = .nein ∧ beschlussfaehigErsteW true 24 = .ja := by
  decide +kernel

/-- In der zweiten Sitzung genügen 23 Anwesende mit dem Bürgermeister; in der ersten ist dieselbe Zahl nicht beschlussfähig. -/
theorem kstr_zweite_schon_bei_23 : beschlussfaehigZweiteW true 23 = .ja ∧ beschlussfaehigErsteW true 23 = .nein := by
  decide +kernel

/-- Bei Stimmengleichheit entscheidet im Stadtsenat mit Stimmrecht des Bürgermeisters seine Stimme, ohne Stimmrecht gilt der Antrag als
abgelehnt (§ 64 Abs 3 und 4). Beispiel: drei zu drei mit dem Bürgermeister dafür (angenommen) und dagegen (abgelehnt). `anwesend` zählt hier nur die
stimmberechtigten Anwesenden; in `stadtsenatBeschlussfaehigW` zählt der Bürgermeister als Vorsitzender auch ohne Stimmrecht mit. -/
theorem stadtsenat_gleichstand_bgm :
    stadtsenatBeschluss .ja true true 3 6 = .angenommen ∧ stadtsenatBeschluss .ja true false 3 6 = .abgelehnt ∧
      stadtsenatBeschluss .ja false true 3 6 = .abgelehnt := by
  decide +kernel

/-- Ist der Bürgermeister stimmberechtigt, braucht der Umlaufbeschluss seine Stimme und vier weitere; sonst fünf Stimmen.
Beispiele dazu. -/
theorem umlauf_fuenf_stimmen :
    umlaufGueltigW true true true true 5 = .ja ∧ umlaufGueltigW true true true false 5 = .nein ∧
      umlaufGueltigW true true false false 5 = .ja ∧ umlaufGueltigW true true false false 4 = .nein := by
  decide +kernel

/-- Mit vier oder weniger Stimmen ist ein Umlaufbeschluss nie gültig. -/
theorem umlauf_vier_stimmen_nie (dringend allen eingerechnet bgmJa : Bool) (ja : Nat) (h : ja ≤ 4) :
    umlaufGueltigW dringend allen eingerechnet bgmJa ja = .nein := by
  have h5 : ¬ 5 ≤ ja := by omega
  unfold umlaufGueltigW
  cases dringend <;> cases allen <;> cases eingerechnet <;> cases bgmJa <;> simp [h5, Wertung.ofBool, Wertung.und]

/-- Beispiel: Bei sieben Mitgliedern (Bürgermeister stimmberechtigt) braucht es den Bürgermeister und mehr als drei der sechs sonstigen,
also vier weitere (insgesamt fünf). Mit dem Bürgermeister und drei weiteren ist der Stadtsenat nicht beschlussfähig. -/
example : stadtsenatBeschlussfaehigW true true 4 7 = .nein ∧ stadtsenatBeschlussfaehigW true true 5 7 = .ja := by
  decide +kernel

/-- Beispiel: ohne Stimmrecht des Bürgermeisters braucht es ihn als Vorsitzenden und fünf weitere Mitglieder, also sechs Anwesende. -/
example : stadtsenatBeschlussfaehigW false true 5 8 = .nein ∧ stadtsenatBeschlussfaehigW false true 6 8 = .ja := by
  decide +kernel

/-- Beispiel: Vor dem 1. Jänner 2023 gibt es für § 35 keine Antwort. -/
example : einberufungVorlauf ⟨2022, 12, 31⟩ .offen 168 = none := by decide +kernel

/-- Beispiel: 24 Stunden Vorlauf genügen nur bei dringenden Fällen; eine Woche (168 Stunden) immer. -/
example : einberufungVorlauf ⟨2027, 1, 4⟩ .nein 24 = some .nein ∧ einberufungVorlauf ⟨2027, 1, 4⟩ .ja 24 = some .ja ∧
    einberufungVorlauf ⟨2027, 1, 4⟩ .nein 168 = some .ja := by decide +kernel

end AustrianLawLean.KrntKStR.Sitzung
