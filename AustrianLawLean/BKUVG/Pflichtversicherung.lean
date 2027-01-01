import AustrianLawLean.Grundlagen.Wertung

/-!
# Beamten-Kranken- und Unfallversicherung: Wer ist pflichtversichert, wer ausgenommen (§§ 1 bis 4 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 1 (`NOR40276456`), § 2 (`NOR40264444`), § 3 (`NOR40264445`), § 4 (`NOR12095344`).

Zitate:
* **§ 1 Abs 1 Eingang:** „In der Kranken- und Unfallversicherung sind, sofern nicht eine Ausnahme nach den §§ 2 oder 3 gegeben ist, versichert:“
* **§ 1 Abs 1 Z 1:** „die in einem öffentlich-rechtlichen Dienstverhältnis zum Bund, einem Bundesland, einem Gemeindeverband oder einer Gemeinde stehenden Dienstnehmer, soweit nicht
  nach ihren dienstrechtlichen Vorschriften der Entfall ihrer Dienstbezüge wegen Übernahme einer Funktion nach dem Bundesbezügegesetz“
* **§ 1 Abs 1 Z 7 Einleitung:** „solange sie ihren Wohnsitz im Inland haben,“
* **§ 1 Abs 1 Z 17 lit a sublit aa:** „deren Dienstverhältnis nach dem Vertragsbedienstetengesetz 1948, BGBl. Nr. 86, nach Ablauf des 31. Dezember 1998 begründet wird oder“
* **§ 1 Abs 2:** „Die Unfallversicherung erstreckt sich bei Personen“
* **§ 1 Abs 4:** „Der Wohnsitz in Grenzorten der benachbarten Staaten ist dem Wohnsitz im Inland gleichzuhalten.“ „wenn die Ortsgrenze von der österreichischen Staatsgrenze nicht mehr als zehn Kilometer in der Luftlinie entfernt ist.“
* **§ 2 Abs 1 Eingang:** „Von der Krankenversicherung sind – unbeschadet Abs. 2 – jeweils nur hinsichtlich der, von den folgenden Ausnahmetatbeständen umfassten Tätigkeiten ausgenommen:“
* **§ 2 Abs 1 Z 5:** „wenn ihre Beitragsgrundlage oder die Summe ihrer Beitragsgrundlagen nach § 19 den im § 5 Abs. 2 ASVG genannten Betrag nicht übersteigen würden;“
* **§ 3 Z 3:** „Personen, die Anspruch auf eine Geldleistung der in § 1 Abs. 1 Z 7, 12, 14 lit. b, 18, 29, 30, 33, 34 lit. c und 36 bezeichneten Art haben, sowie die im § 2 Abs. 1 Z 8 bezeichneten Personen;“
* **§ 4 Satz 1:** „sind auf Antrag des Dienstgebers durch Verordnung des Bundesministers für soziale Verwaltung in die Kranken- bzw. Unfallversicherung nach diesem Bundesgesetz einzubeziehen,
  wenn der Einbeziehung nicht öffentliche Rücksichten vom Gesichtspunkt der Sozialversicherung entgegenstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"B-KUVG §1"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer. Zu `"B-KUVG §2"` und `"§3"` sind dieselben Abfragen früher ohne Treffer geblieben. § 4 nicht abgefragt.

## Spannungen

**Wortlautfragen (nicht entschieden):**
* § 1 Abs 1 Z 36 selbst verlangt keinen Wohnsitz im Inland, § 1 Abs 4a setzt ihn aber voraus (ein Auslandswohnsitz wird nur bei Zusammenhang mit Anschlussstrecken gleichgesetzt). Für Z 36 mit sonstigem Auslandswohnsitz bleibt das Ergebnis offen.
* § 2 Abs 1 Z 2 verweist auf „§ 1 Z 1 bis 23“; gemeint ist § 1 Abs 1.
* § 2 Abs 1 Z 5, §§ 5, 6 und 13 nennen weiter § 1 Abs 1 Z 16, die seit BGBl. I Nr. 14/2026 aufgehoben ist (ohne Rechtsfolge).
* § 3 Z 1, 5 und 6 nimmt Bezieher von Sonderwochengeld, Kinderbetreuungsgeld und Familienzeitbonus ohne Einschränkung aus. Anders als in § 2 Abs 1 („jeweils nur hinsichtlich der, von den folgenden Ausnahmetatbeständen umfassten Tätigkeiten“) fehlt ein Bezug auf die Tätigkeit. Wer daneben ein Dienstverhältnis hat, für den bleibt das Ergebnis offen.
* § 3 Z 3 nennt § 1 Abs 1 Z 33 unter den Geldleistungen, Z 33 beschreibt aber Beschäftigte und keine Leistung. Siehe die Fehlerseite der Webseite.

## Befunde

* **Wer in Ruhe ist, ist krankenversichert, aber nicht unfallversichert (`bkuvg_ruhebezug_nur_kv`).**
* **Geringfügigkeit befreit nur in der Krankenversicherung (`bkuvg_geringfuegig_nur_kv`).**
* **Ein Grenzort bis zehn Kilometer Luftlinie zählt wie das Inland, darüber nicht (`bkuvg_grenzort`).**
* **Beim Vertragsbediensteten entscheidet der Beginn des Dienstverhältnisses: Bund ab 1999, Länder und Gemeinden ab 2001 (`bkuvg_vertragsbedienstete_stichtag`).**

## Annahmen

* Der Aufrufer ordnet die Person einem Tatbestand des § 1 Abs 1 oder Abs 6 zu (Feld nr) und sagt die Tatsachen dazu. Bei den Ziffern mit Funktionen (Z 3 bis 6, 8 bis 11, 13, 15, 19, 21 bis 23, 25, 26, 31 bis 33, 37, 39) ist mit der Zuordnung auch die Beschreibung erfüllt.
* Bei den Pensionsziffern (Z 7, 12, 14 lit b, 18, 29, 30, 34 lit c, 36) gehört der Bezug der dort beschriebenen Leistung zur Zuordnung.
* Die Gleichwertigkeit einer Krankenfürsorge (§ 2 Abs 1 Z 2) oder Unfallfürsorge (§ 3 Z 2) ist eine Wertung; bei den im Gesetz genannten Einrichtungen und bei landesgesetzlicher Regelung steht sie fest. Die Entscheidung des Bundesministeriums ist Eingabe.
* Der Betrag nach § 5 Abs 2 ASVG ist ein Parameter in Cent (2026 und 2027: 55 110, siehe ASVG).
* Die Beitragsgrundlage ist die des Kalendermonats, bei mehreren Beschäftigungen deren Summe.

## Nicht modelliert

* Die Liste der Krankenfürsorgeeinrichtungen (§ 2 Abs 1 Z 2 Satz 4 und 5) nur als Tatsache „eine der genannten“.
* Welcher Träger nach dem Kinderbetreuungsgeldgesetz, Familienzeitbonusgesetz oder ASVG zuständig ist (§ 1 Abs 1 Z 20, 24, 40): Eingabe.
* Zuständigkeit im Verhältnis zu anderen Trägern und Mehrfachversicherung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4 B-KUVG (Personenkreise der Kranken- und Unfallversicherung, Wohnsitz, Ausnahmen, Geringfügigkeit, Verordnungsweg) | `bkuvg_ruhebezug_nur_kv`, `bkuvg_geringfuegig_nur_kv`, `bkuvg_grenzort`, `bkuvg_vertragsbedienstete_stichtag`, `bkuvg_kurzarbeit`

namespace AustrianLawLean.BKUVG.Pflichtversicherung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Tatbestände des § 1 Abs 1 und 6. `z n` steht für die Ziffer `n`; wo das Gesetz nach Literae unterscheidet, gibt es eigene Glieder. -/
inductive Nr where
  /-- § 1 Abs 1 Z `n`. -/
  | z (n : Nat)
  /-- Z 14 lit a (Arbeiter des Bundes bei der Österreichischen Salinen AG). -/
  | z14a
  /-- Z 14 lit b (Pension nach der Salinenarbeiter-Pensionsordnung 1967). -/
  | z14b
  /-- Z 34 lit a und b (ÖBB-Bedienstete). -/
  | z34ab
  /-- Z 34 lit c (ÖBB-Pensionsleistungen). -/
  | z34c
  /-- § 1 Abs 6 (freie Dienstnehmer). -/
  | abs6
  deriving DecidableEq, Repr

/-- Der Wohnsitz (§ 1 Abs 1 Z 7, 12, 18, Abs 4). -/
inductive Wohnsitz where
  /-- Im Inland. -/
  | inland
  /-- Im Ausland, in einem Ort, dessen Ortsgrenze so viele Meter Luftlinie von der österreichischen Staatsgrenze entfernt ist. -/
  | ausland (meterBisGrenze : Nat)
  deriving DecidableEq, Repr

/-- § 1 Abs 4: Der Wohnsitz zählt als Inland, auch in einem Grenzort bis zehn Kilometer.
    @key p1/abs4/satz1 @key p1/abs4/satz2 -/
def inlandGleich : Wohnsitz → Bool
  | .inland => true
  | .ausland m => decide (m ≤ 10000)

/-- Auf welcher Grundlage ein Vertragsbedienstetenverhältnis beruht (§ 1 Abs 1 Z 17). -/
inductive VbGrundlage where
  /-- Bund, Vertragsbedienstetengesetz 1948 (lit a sublit aa). -/
  | bundVbg
  /-- Bund, öffentlich-rechtlich, mit § 136b Abs 4 BDG 1979 (lit a sublit bb). -/
  | bundBdg136b
  /-- Land, Gemeinde oder Gemeindeverband, gleichartige landesgesetzliche Regelung (lit b sublit aa). -/
  | landVbg
  /-- Land oder Gemeinde, öffentlich-rechtlich nach gleichartiger Regelung wie § 136b Abs 4 BDG (lit b sublit bb). -/
  | landBdg136b
  /-- Landesvertragslehrpersonen nach LVG oder LLVG (lit b sublit cc). -/
  | landLehrer
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 17: Ist die Person als Bedienstete erfasst? `jahr` ist das Kalenderjahr, in dem das Dienstverhältnis begründet wurde.
    @key p1/abs1/z17 -/
def z17Erfasst (g : VbGrundlage) (jahr : Nat) : Bool :=
  match g with
  | .bundVbg => decide (1999 ≤ jahr)
  | .bundBdg136b => true
  | .landVbg => decide (2001 ≤ jahr)
  | .landBdg136b => true
  | .landLehrer => decide (2001 ≤ jahr)

/-- Die Tatsachen des § 1 Abs 6 (freier Dienstvertrag). -/
structure Freier where
  /-- Verpflichtung zur Erbringung von Dienstleistungen auf bestimmte oder unbestimmte Zeit gegen Entgelt. -/
  entgelt : Bool
  /-- Die Dienstleistungen werden im Wesentlichen persönlich erbracht. -/
  persoenlich : Bool
  /-- Die Person verfügt über keine wesentlichen eigenen Betriebsmittel. -/
  keineBetriebsmittel : Bool
  /-- Schon nach § 2 Abs 1 Z 1 bis 3 GSVG, § 2 Abs 1 BSVG oder § 2 Abs 1 und 2 FSVG versichert (Z 1). -/
  gsvgBsvgFsvg : Bool
  /-- (Neben)Tätigkeit nach § 19 Abs 1 Z 1 lit f (Z 2). -/
  nebentaetigkeit : Bool
  /-- Selbständige Tätigkeit mit Zugehörigkeit zu einer Kammer der freien Berufe (Z 3). -/
  kammerFreierBerufe : Bool
  /-- Tätigkeit als Kunstschaffender (Z 4). -/
  kunstschaffend : Bool

/-- § 1 Abs 6: Dem Dienstnehmer gleichgestellt.
    @key p1/abs6/satz1 @key p1/abs6/z1 @key p1/abs6/z2 @key p1/abs6/z3 @key p1/abs6/z4 -/
def gleichgestellt (f : Freier) : Bool :=
  f.entgelt && f.persoenlich && f.keineBetriebsmittel && !f.gsvgBsvgFsvg && !f.nebentaetigkeit && !f.kammerFreierBerufe && !f.kunstschaffend

/-- Die Tatsachen zu einer Person. Felder, die eine Ziffer nicht betreffen, wirken nicht. -/
structure Person where
  /-- Der Tatbestand des § 1 Abs 1 oder 6. -/
  nr : Nr
  /-- Z 1: Entfall der Dienstbezüge wegen einer Funktion (Bundesbezügegesetz, Landesgesetz, EU-Kommission, Verfassungsgerichtshof). -/
  entfallBezuege : Bool
  /-- Z 2 lit a: öffentlich-rechtliches oder unkündbares privatrechtliches Dienstverhältnis oder Vorbereitungsdienst dafür. -/
  z2Unkuendbar : Bool
  /-- Z 2 lit b: Anwartschaft auf Ruhe- oder Versorgungsbezüge. -/
  z2Anwartschaft : Bool
  /-- Wohnsitz (Z 7, 12, 18, 36). -/
  wohnsitz : Wohnsitz
  /-- § 1 Abs 4a: Auslandswohnsitz hängt mit einer früheren Verwendung auf Anschlussstrecken oder Grenzbahnhöfen zusammen. -/
  anschlussBezug : Bool
  /-- Z 17: Grundlage des Dienstverhältnisses. -/
  vbGrundlage : VbGrundlage
  /-- Z 17: Kalenderjahr der Begründung. -/
  begruendetJahr : Nat
  /-- Z 18 lit b: Übergangsgeld nach § 306 ASVG, ohne dass die Pension angefallen ist und ohne Versicherung nach § 4 Abs 1 Z 8 ASVG; oder Z 18 lit a: Pension nach dem ASVG. -/
  z18Leistung : Bool
  /-- Z 18 Schlussteil: Die Person war zuletzt vor Pension oder Übergangsgeld nach dieser Ziffer in der Krankenversicherung pflichtversichert. -/
  z18LetzteZ : Nat
  /-- Z 20, 24, 40: Die BVAEB ist nach dem dort genannten Gesetz zuständig (und die Leistung wird bezogen). -/
  bvaebZustaendig : Bool
  /-- § 1 Abs 5: Die Pflichtversicherung besteht nach § 7 Abs 2 Z 2 weiter. -/
  weiterNach7 : Bool
  /-- Z 27: Beteiligung eines Unternehmens der Z 25 oder 26 in Hundertstel Prozent. -/
  beteiligungBp : Nat
  /-- Z 27: wesentlicher Einfluss auf maßgebliche Aufgaben der Geschäftsführung. -/
  wesentlicherEinfluss : Bool
  /-- Z 28, 34, 35: am 31. Dezember 2003 bei den ÖBB beschäftigt (Z 36: außerordentlicher Versorgungsgenuss bezogen) mit den dort genannten Merkmalen, und die dort verlangte Fortdauer. -/
  oebbStichtag : Bool
  /-- Z 38: Die Person würde als Dienstnehmer der Pflichtversicherung nach diesem Gesetz unterliegen. -/
  lehreUnterliegt : Bool
  /-- § 1 Abs 6: die Tatsachen zum freien Dienstvertrag. -/
  freier : Freier

/-- Die Ziffern des § 1 Abs 1, die es gibt (Z 16 ist aufgehoben). -/
def gibtZiffer (n : Nat) : Bool := decide (1 ≤ n) && decide (n ≤ 40) && n != 16

/-- § 1 Abs 1 und Abs 4a bis 6: Erfüllt die Person den Tatbestand? `offen`, wenn das Gesetz die Frage nicht klar beantwortet
    (Z 36 mit Auslandswohnsitz außerhalb des § 1 Abs 4a; Ziffern, die es nicht gibt).
    @key p1/abs1/z1 @key p1/abs1/z2 @key p1/abs1/z3 @key p1/abs1/z4 @key p1/abs1/z5 @key p1/abs1/z6 @key p1/abs1/z7
    @key p1/abs1/z8 @key p1/abs1/z9 @key p1/abs1/z10 @key p1/abs1/z11 @key p1/abs1/z12 @key p1/abs1/z13 @key p1/abs1/z14
    @key p1/abs1/z15 @key p1/abs1/z18 @key p1/abs1/z19 @key p1/abs1/z20 @key p1/abs1/z21
    @key p1/abs1/z22 @key p1/abs1/z23 @key p1/abs1/z24 @key p1/abs1/z25 @key p1/abs1/z26 @key p1/abs1/z27 @key p1/abs1/z28
    @key p1/abs1/z29 @key p1/abs1/z30 @key p1/abs1/z31 @key p1/abs1/z32 @key p1/abs1/z33 @key p1/abs1/z34 @key p1/abs1/z35
    @key p1/abs1/z36 @key p1/abs1/z37 @key p1/abs1/z38 @key p1/abs1/z39 @key p1/abs1/z40 @key p1/abs4a @key p1/abs5 -/
def erfasst (p : Person) : Wertung :=
  match p.nr with
  | .abs6 => ofBool (gleichgestellt p.freier)
  | .z14a | .z14b | .z34c => ja
  | .z34ab => ofBool p.oebbStichtag
  | .z n =>
    if !gibtZiffer n || n == 14 || n == 34 then offen
    else if n == 1 then ofBool (!p.entfallBezuege)
    else if n == 2 then ofBool (p.z2Unkuendbar && p.z2Anwartschaft)
    else if n == 7 || n == 12 then ofBool (inlandGleich p.wohnsitz)
    else if n == 17 then ofBool (z17Erfasst p.vbGrundlage p.begruendetJahr)
    else if n == 18 then
      ofBool (inlandGleich p.wohnsitz && p.z18Leistung && [17, 19, 21, 22, 23, 39].contains p.z18LetzteZ)
    else if n == 20 then ofBool p.bvaebZustaendig
    else if n == 24 then ofBool (p.bvaebZustaendig && !p.weiterNach7)
    else if n == 27 then ofBool (decide (2500 < p.beteiligungBp) || p.wesentlicherEinfluss)
    else if n == 28 || n == 35 then ofBool p.oebbStichtag
    else if n == 36 then
      (if !p.oebbStichtag then nein else if inlandGleich p.wohnsitz || p.anschlussBezug then ja else offen)
    else if n == 38 then ofBool p.lehreUnterliegt
    else if n == 40 then ofBool p.bvaebZustaendig
    else ja

/-- Die Ziffern, auf die § 2 Abs 1 Z 5 (Geringfügigkeit) angewendet wird. -/
def geringfuegigkeitsKreis : List Nr :=
  [.z 1, .z 2, .z 3, .z 4, .z 5, .z 8, .z 9, .z 10, .z 11, .z14a, .z 16, .z 17, .z 21, .z 22, .z 25, .z 26, .z 27, .z 28,
   .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37, .z 39]

/-- § 2 Abs 1 Z 5 mit Abs 3: Geringfügigkeit. `nurKurzarbeit`: Die Grenze wird nur wegen Kurzarbeit oder weil die Beschäftigung im Monat begonnen, geendet oder unterbrochen wurde, nicht überschritten.
    @key p2/abs1/z5 @key p2/abs3 -/
def geringfuegig (grenze beitragsgrundlage : Nat) (nr : Nr) (nurKurzarbeit : Bool) : Bool :=
  geringfuegigkeitsKreis.contains nr && decide (beitragsgrundlage ≤ grenze) && !nurKurzarbeit

/-- § 2 Abs 1 Z 2 Satz 2 bis 5: Ist die Fürsorge gleichwertig? Die genannten Einrichtungen und landesgesetzliche Krankenfürsorge stehen fest, sonst entscheidet das Bundesministerium (Wertung).
    @key p2/abs1/z2/satz2 @key p2/abs1/z2/satz3 @key p2/abs1/z2/satz4 @key p2/abs1/z2/satz5 -/
def gleichwertig (landesgesetz genannteEinrichtung : Bool) (entscheidung : Wertung) : Wertung :=
  if landesgesetz || genannteEinrichtung then ja else entscheidung

/-- Die Tatsachen zur Ausnahme. -/
structure Ausnahmefall where
  /-- § 2 Abs 1 Z 2: Anspruch auf Krankenfürsorge, der auf einem Dienstverhältnis, einer Funktion oder einer Pension des § 1 beruht. -/
  fuersorgeAnspruch : Bool
  /-- Gleichwertigkeit (siehe `gleichwertig`). -/
  gleichwertigKv : Wertung
  /-- § 2 Abs 2: Lehrer des Bundeslandes Wien und Bezieher der daran anschließenden Pensionsleistung (Z 7), auch nach Z 17 lit b sublit cc. -/
  wienerLehrer : Bool
  /-- Monatliche Beitragsgrundlage oder Summe in Cent (§ 2 Abs 1 Z 5). -/
  beitragsgrundlage : Nat
  /-- § 2 Abs 3: Grenze nur wegen Kurzarbeit oder Teilmonat nicht überschritten. -/
  nurKurzarbeit : Bool
  /-- § 2 Abs 1 Z 8: Die Person leistet Zivildienst. -/
  zivildienst : Bool
  /-- § 3 Z 1: Bezug von Sonderwochengeld nach § 163 ASVG. -/
  sonderwochengeld : Bool
  /-- § 3 Z 2: Anspruch auf Unfallfürsorge, der auf einem Dienstverhältnis oder einer Funktion des § 1 beruht. -/
  unfallfuersorgeAnspruch : Bool
  /-- § 3 Z 2: Gleichwertigkeit der Unfallfürsorge (bei landesgesetzlicher Regelung ja). -/
  gleichwertigUv : Wertung
  /-- § 3 Z 4: Anspruch auf Emeritierungsbezug. -/
  emeritierung : Bool
  /-- § 3 Z 5: Bezug von Kinderbetreuungsgeld. -/
  kinderbetreuungsgeld : Bool
  /-- § 3 Z 6: Bezug von Familienzeitbonus. -/
  familienzeitbonus : Bool

/-- § 2 Abs 1 Z 4, 6, 7: Diese Funktionen sind von der Krankenversicherung ausgenommen (Z 6, 13, 15 des § 1). -/
def funktionsAusnahme (nr : Nr) : Bool := nr == .z 6 || nr == .z 13 || nr == .z 15

/-- § 2: Ist die Person von der Krankenversicherung ausgenommen (für diese Tätigkeit)? Bei Wiener Lehrern berührt § 2 Abs 2 die Versicherung nicht durch § 2 Abs 1 Z 2.
    @key p2/abs1/z2/satz1 @key p2/abs1/z4 @key p2/abs1/z6 @key p2/abs1/z7 @key p2/abs1/z8 @key p2/abs2 @nicht-modelliert p2/abs1/satz1: Einleitung der Ziffern -/
def kvAusgenommen (grenze : Nat) (nr : Nr) (a : Ausnahmefall) : Wertung :=
  oder (if a.fuersorgeAnspruch && !a.wienerLehrer then a.gleichwertigKv else nein)
    (ofBool (funktionsAusnahme nr || geringfuegig grenze a.beitragsgrundlage nr a.nurKurzarbeit || a.zivildienst))

/-- § 3 Z 3: Die Ziffern mit Geldleistungen. Der Text nennt auch Z 33; Z 33 sind Beschäftigte ohne eigene Leistung, der Verweis bleibt ohne Wirkung (Fehlerseite). -/
def geldleistungsKreis : List Nr :=
  [.z 7, .z 12, .z14b, .z 18, .z 29, .z 30, .z34c, .z 36]

/-- § 3 Z 1, 5 und 6: Diese Ziffern des § 1 Abs 1 (Kinderbetreuungsgeld, Familienzeitbonus, Sonderwochengeld) bestehen nur aus dem Bezug der Leistung. -/
def leistungsbezugsKreis : List Nr := [.z 20, .z 24, .z 40]

/-- § 3: Ist die Person von der Unfallversicherung ausgenommen? Bezieht jemand eine Leistung der Z 1, 5 oder 6 neben einem Dienstverhältnis oder einer Funktion
    (`nr` ist also nicht Z 20, 24 oder 40), bleibt offen, ob die Ausnahme auch diese Tätigkeit erfasst (siehe Wortlautfragen).
    @key p3/z1 @key p3/z2 @key p3/z3 @key p3/z4 @key p3/z5 @key p3/z6 @nicht-modelliert p3/t1/satz1: Einleitung -/
def uvAusgenommen (nr : Nr) (a : Ausnahmefall) : Wertung :=
  oder (if a.unfallfuersorgeAnspruch then a.gleichwertigUv else nein)
    (oder (ofBool (geldleistungsKreis.contains nr || leistungsbezugsKreis.contains nr || a.zivildienst || a.emeritierung))
      (if a.sonderwochengeld || a.kinderbetreuungsgeld || a.familienzeitbonus then offen else nein))

/-- § 1 Abs 1 mit § 2: Besteht Krankenversicherung nach diesem Gesetz?
    @key p1/abs1/satz1 -/
def krankenversichert (grenze : Nat) (p : Person) (a : Ausnahmefall) : Wertung :=
  und (erfasst p) (nicht (kvAusgenommen grenze p.nr a))

/-- § 1 Abs 1 mit § 3: Besteht Unfallversicherung nach diesem Gesetz? -/
def unfallversichert (p : Person) (a : Ausnahmefall) : Wertung := und (erfasst p) (nicht (uvAusgenommen p.nr a))

/-- § 1 Abs 2: Worauf sich die Unfallversicherung erstreckt. -/
inductive UvBezug where
  /-- Auf das Dienstverhältnis zum Dienstgeber (Z 1). -/
  | dienstverhaeltnis
  /-- Auf die Tätigkeiten der Funktion (Z 2). -/
  | funktion
  /-- Auf die Dienstleistung beim Salinenbetrieb (Z 3). -/
  | dienstleistungSalinen
  /-- Auf das Arbeitsverhältnis zur Universität (Z 4). -/
  | arbeitsverhaeltnisUni
  /-- Auf das Lehrverhältnis (Z 5). -/
  | lehrverhaeltnis
  /-- § 1 Abs 2 nennt diesen Tatbestand nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 1 Abs 2.
    @key p1/abs2/satz1 @key p1/abs2/z1 @key p1/abs2/z2 @key p1/abs2/z3 @key p1/abs2/z4 @key p1/abs2/z5 -/
def uvBezug (nr : Nr) : UvBezug :=
  if [.z 1, .z 2, .z 3, .z 4, .z 5, .z 17, .z 22, .z 25, .z 26, .z 27, .z 28, .z 31, .z 32, .z 33, .z34ab, .z 35, .z 37, .z 39].contains nr then
    .dienstverhaeltnis
  else if [.z 6, .z 8, .z 9, .z 10, .z 11, .z 13, .z 15, .z 19, .z 23].contains nr then .funktion
  else if nr == .z14a then .dienstleistungSalinen
  else if nr == .z 21 then .arbeitsverhaeltnisUni
  else if nr == .z 38 then .lehrverhaeltnis
  else .nichtGeregelt

/-- § 1 Abs 3: Ruhen die Pension (Z 7, 14 lit b, 18) oder das Übergangsgeld (Z 18 lit b), so berührt das die Krankenversicherung nicht.
    @key p1/abs3 -/
def ruhenSchadetNicht (nr : Nr) : Bool := nr == .z 7 || nr == .z14b || nr == .z 18

/-- § 4: Einbeziehung im Verordnungsweg. `jaDurchVerordnung` heißt: Voraussetzungen für die Pflicht zur Verordnung liegen vor.
    @key p4/t1/satz1 -/
def einzubeziehen (kammerDienstnehmer z2Voraussetzungen ausnahmegrund antragDienstgeber : Bool) (oeffentlicheRuecksichten : Wertung) :
    Wertung :=
  und (ofBool (kammerDienstnehmer && z2Voraussetzungen && !ausnahmegrund && antragDienstgeber)) (nicht oeffentlicheRuecksichten)

/-- § 4 Satz 2: Mit der Einbeziehung sind auch Ruhebezieher der Vertretung versichert, sofern sie im Inland wohnen.
    @key p4/t1/satz2 -/
def einbezogenerRuhebezieher (einbezogenKv ruhebezugVonDort : Bool) (wohnsitz : Wohnsitz) : Bool :=
  einbezogenKv && ruhebezugVonDort && inlandGleich wohnsitz

/-- Alle Ziffern des § 1 Abs 1 (samt 14 lit a und b, 34 lit a bis c) und Abs 6, für die Tabellen der Beispiele. -/
def musterNr : List Nr :=
  (List.range' 1 41).map .z ++ [.z14a, .z14b, .z34ab, .z34c, .abs6]

/-- Ausgangsfall der Beispiele: ein Beamter ohne Besonderheit. -/
def beispielPerson : Person :=
  { nr := .z 1, entfallBezuege := false, z2Unkuendbar := false, z2Anwartschaft := false, wohnsitz := .inland, anschlussBezug := false,
    vbGrundlage := .bundVbg, begruendetJahr := 2010, z18Leistung := false, z18LetzteZ := 17, bvaebZustaendig := false, weiterNach7 := false,
    beteiligungBp := 0, wesentlicherEinfluss := false, oebbStichtag := false, lehreUnterliegt := false,
    freier := ⟨true, true, true, false, false, false, false⟩ }

/-- Ausgangsfall der Ausnahmen: nichts davon liegt vor; Beitragsgrundlage 3 000 Euro. -/
def beispielAusnahme : Ausnahmefall :=
  { fuersorgeAnspruch := false, gleichwertigKv := offen, wienerLehrer := false, beitragsgrundlage := 300000, nurKurzarbeit := false,
    zivildienst := false, sonderwochengeld := false, unfallfuersorgeAnspruch := false, gleichwertigUv := offen, emeritierung := false,
    kinderbetreuungsgeld := false, familienzeitbonus := false }

/-- Befund: Wer im Inland wohnt und einen Ruhe- oder Versorgungsbezug nach Z 7 bezieht, ist krankenversichert, aber von der Unfallversicherung ausgenommen. -/
theorem bkuvg_ruhebezug_nur_kv :
    krankenversichert 55110 { beispielPerson with nr := .z 7 } { beispielAusnahme with beitragsgrundlage := 20000 } = ja ∧
    unfallversichert { beispielPerson with nr := .z 7 } beispielAusnahme = nein := by decide

/-- Befund: Ein Vertragsbediensteter mit 400 Euro ist geringfügig: nicht krankenversichert, aber unfallversichert. -/
theorem bkuvg_geringfuegig_nur_kv :
    krankenversichert 55110 { beispielPerson with nr := .z 17 } { beispielAusnahme with beitragsgrundlage := 40000 } = nein ∧
    unfallversichert { beispielPerson with nr := .z 17 } { beispielAusnahme with beitragsgrundlage := 40000 } = ja ∧
    geringfuegig 55110 55110 (.z 17) false = true ∧ geringfuegig 55110 55111 (.z 17) false = false ∧
    geringfuegig 55110 40000 (.z 7) false = false := by decide

/-- Befund: Wer nur durch Kurzarbeit oder Teilmonat unter der Grenze liegt, ist nicht geringfügig (§ 2 Abs 3). -/
theorem bkuvg_kurzarbeit (grenze b : Nat) (nr : Nr) : geringfuegig grenze b nr true = false := by
  simp [geringfuegig]

/-- Befund: Der Grenzort zählt bis genau zehn Kilometer; ein Meter mehr zählt nicht. -/
theorem bkuvg_grenzort :
    erfasst { beispielPerson with nr := .z 7, wohnsitz := .ausland 10000 } = ja ∧
    erfasst { beispielPerson with nr := .z 7, wohnsitz := .ausland 10001 } = nein ∧
    erfasst { beispielPerson with nr := .z 12, wohnsitz := .ausland 10001 } = nein := by decide

/-- Befund: Beim Vertragsbediensteten des Bundes zählt ein Dienstverhältnis ab 1999, bei Land, Gemeinde und Landeslehrern ab 2001. -/
theorem bkuvg_vertragsbedienstete_stichtag :
    erfasst { beispielPerson with nr := .z 17, begruendetJahr := 1998 } = nein ∧
    erfasst { beispielPerson with nr := .z 17, begruendetJahr := 1999 } = ja ∧
    erfasst { beispielPerson with nr := .z 17, vbGrundlage := .landVbg, begruendetJahr := 2000 } = nein ∧
    erfasst { beispielPerson with nr := .z 17, vbGrundlage := .landVbg, begruendetJahr := 2001 } = ja ∧
    erfasst { beispielPerson with nr := .z 17, vbGrundlage := .landLehrer, begruendetJahr := 2000 } = nein ∧
    erfasst { beispielPerson with nr := .z 17, vbGrundlage := .bundBdg136b, begruendetJahr := 1990 } = ja ∧
    erfasst { beispielPerson with nr := .z 17, vbGrundlage := .landBdg136b, begruendetJahr := 1990 } = ja := by decide

/-- Beispiele zu den Tatbeständen mit eigenen Voraussetzungen, je mit dem Gegenfall. -/
theorem bkuvg_tatbestaende :
    erfasst beispielPerson = ja ∧ erfasst { beispielPerson with entfallBezuege := true } = nein ∧
    erfasst { beispielPerson with nr := .z 2, z2Unkuendbar := true, z2Anwartschaft := true } = ja ∧
    erfasst { beispielPerson with nr := .z 2, z2Unkuendbar := true } = nein ∧
    erfasst { beispielPerson with nr := .z 2, z2Anwartschaft := true } = nein ∧
    erfasst { beispielPerson with nr := .z 8 } = ja ∧ erfasst { beispielPerson with nr := .z 16 } = offen ∧
    erfasst { beispielPerson with nr := .z 41 } = offen ∧
    erfasst { beispielPerson with nr := .z 18, z18Leistung := true } = ja ∧
    erfasst { beispielPerson with nr := .z 18 } = nein ∧
    erfasst { beispielPerson with nr := .z 18, z18Leistung := true, z18LetzteZ := 1 } = nein ∧
    erfasst { beispielPerson with nr := .z 18, z18Leistung := true, wohnsitz := .ausland 20000 } = nein ∧
    erfasst { beispielPerson with nr := .z 20, bvaebZustaendig := true } = ja ∧
    erfasst { beispielPerson with nr := .z 24, bvaebZustaendig := true } = ja ∧
    erfasst { beispielPerson with nr := .z 24, bvaebZustaendig := true, weiterNach7 := true } = nein ∧
    erfasst { beispielPerson with nr := .z 27, beteiligungBp := 2500 } = nein ∧
    erfasst { beispielPerson with nr := .z 27, beteiligungBp := 2501 } = ja ∧
    erfasst { beispielPerson with nr := .z 27, wesentlicherEinfluss := true } = ja ∧
    erfasst { beispielPerson with nr := .z 28, oebbStichtag := true } = ja ∧
    erfasst { beispielPerson with nr := .z34ab } = nein ∧
    erfasst { beispielPerson with nr := .z 36, oebbStichtag := true } = ja ∧
    erfasst { beispielPerson with nr := .z 36, oebbStichtag := true, wohnsitz := .ausland 20000, anschlussBezug := true } = ja ∧
    erfasst { beispielPerson with nr := .z 36, oebbStichtag := true, wohnsitz := .ausland 20000 } = offen ∧
    erfasst { beispielPerson with nr := .z 36 } = nein ∧
    erfasst { beispielPerson with nr := .z 38, lehreUnterliegt := true } = ja ∧
    erfasst { beispielPerson with nr := .z 40 } = nein ∧
    erfasst { beispielPerson with nr := .abs6 } = ja ∧
    erfasst { beispielPerson with nr := .abs6, freier := ⟨true, true, true, false, false, false, true⟩ } = nein := by decide

/-- Beispiele zu § 1 Abs 6: Jede Voraussetzung und jeder Ausschluss wirkt. -/
theorem bkuvg_freie :
    gleichgestellt ⟨true, true, true, false, false, false, false⟩ = true ∧
    gleichgestellt ⟨false, true, true, false, false, false, false⟩ = false ∧
    gleichgestellt ⟨true, false, true, false, false, false, false⟩ = false ∧
    gleichgestellt ⟨true, true, false, false, false, false, false⟩ = false ∧
    gleichgestellt ⟨true, true, true, true, false, false, false⟩ = false ∧
    gleichgestellt ⟨true, true, true, false, true, false, false⟩ = false ∧
    gleichgestellt ⟨true, true, true, false, false, true, false⟩ = false ∧
    gleichgestellt ⟨true, true, true, false, false, false, true⟩ = false := by decide

/-- Beispiele zu den Ausnahmen: Krankenfürsorge wirkt nur mit Anspruch und Gleichwertigkeit; Wiener Lehrer behalten die Versicherung;
    Funktionen und Zivildienst sind ausgenommen. -/
theorem bkuvg_ausnahmen_kv :
    krankenversichert 55110 beispielPerson beispielAusnahme = ja ∧
    krankenversichert 55110 beispielPerson { beispielAusnahme with fuersorgeAnspruch := true, gleichwertigKv := ja } = nein ∧
    krankenversichert 55110 beispielPerson { beispielAusnahme with fuersorgeAnspruch := true } = offen ∧
    krankenversichert 55110 beispielPerson { beispielAusnahme with gleichwertigKv := ja } = ja ∧
    krankenversichert 55110 beispielPerson { beispielAusnahme with fuersorgeAnspruch := true, gleichwertigKv := ja, wienerLehrer := true } = ja ∧
    krankenversichert 55110 { beispielPerson with nr := .z 13 } beispielAusnahme = nein ∧
    krankenversichert 55110 { beispielPerson with nr := .z 6 } beispielAusnahme = nein ∧
    krankenversichert 55110 { beispielPerson with nr := .z 15 } beispielAusnahme = nein ∧
    krankenversichert 55110 beispielPerson { beispielAusnahme with zivildienst := true } = nein ∧
    gleichwertig true false offen = ja ∧ gleichwertig false true offen = ja ∧ gleichwertig false false nein = nein := by decide

/-- Beispiele zu § 3: Jede Ausnahme wirkt für sich; ein Leistungsbezug neben dem Dienstverhältnis lässt das Ergebnis offen. -/
theorem bkuvg_ausnahmen_uv :
    unfallversichert beispielPerson beispielAusnahme = ja ∧
    unfallversichert beispielPerson { beispielAusnahme with sonderwochengeld := true } = offen ∧
    unfallversichert beispielPerson { beispielAusnahme with unfallfuersorgeAnspruch := true, gleichwertigUv := ja } = nein ∧
    unfallversichert beispielPerson { beispielAusnahme with unfallfuersorgeAnspruch := true } = offen ∧
    unfallversichert beispielPerson { beispielAusnahme with zivildienst := true } = nein ∧
    unfallversichert beispielPerson { beispielAusnahme with emeritierung := true } = nein ∧
    unfallversichert beispielPerson { beispielAusnahme with kinderbetreuungsgeld := true } = offen ∧
    unfallversichert beispielPerson { beispielAusnahme with familienzeitbonus := true } = offen ∧
    unfallversichert { beispielPerson with nr := .z 20, bvaebZustaendig := true } beispielAusnahme = nein ∧
    unfallversichert { beispielPerson with nr := .z 24, bvaebZustaendig := true } beispielAusnahme = nein ∧
    unfallversichert { beispielPerson with nr := .z 40, bvaebZustaendig := true } beispielAusnahme = nein ∧
    krankenversichert 55110 { beispielPerson with nr := .z 20, bvaebZustaendig := true } beispielAusnahme = ja ∧
    unfallversichert { beispielPerson with nr := .z14b } beispielAusnahme = nein ∧
    unfallversichert { beispielPerson with nr := .z34c } beispielAusnahme = nein ∧
    unfallversichert { beispielPerson with nr := .z 33 } beispielAusnahme = ja := by decide

/-- Beispiele zu § 1 Abs 2 und 3. -/
theorem bkuvg_uv_bezug :
    uvBezug (.z 1) = .dienstverhaeltnis ∧ uvBezug (.z 8) = .funktion ∧ uvBezug .z14a = .dienstleistungSalinen ∧
    uvBezug (.z 21) = .arbeitsverhaeltnisUni ∧ uvBezug (.z 38) = .lehrverhaeltnis ∧ uvBezug (.z 7) = .nichtGeregelt ∧
    ruhenSchadetNicht (.z 7) = true ∧ ruhenSchadetNicht .z14b = true ∧ ruhenSchadetNicht (.z 18) = true ∧ ruhenSchadetNicht (.z 12) = false := by decide

/-- Beispiele zu § 4. -/
theorem bkuvg_einbeziehung :
    einzubeziehen true true false true nein = ja ∧ einzubeziehen true true false true ja = nein ∧
    einzubeziehen true true false true offen = offen ∧ einzubeziehen true true true true nein = nein ∧
    einzubeziehen true true false false nein = nein ∧ einbezogenerRuhebezieher true true .inland = true ∧
    einbezogenerRuhebezieher true true (.ausland 20000) = false := by decide

/-- Tabelle je Ziffer (Reihenfolge `musterNr`): Bezug der Unfallversicherung und Erfassung im Ausgangsfall. -/
theorem bkuvg_tabelle_tatbestand :
    musterNr.map uvBezug =
      [AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.arbeitsverhaeltnisUni, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.funktion, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.lehrverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstleistungSalinen,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.dienstverhaeltnis,
      AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt, AustrianLawLean.BKUVG.Pflichtversicherung.UvBezug.nichtGeregelt] ∧
    musterNr.map (fun n => erfasst { beispielPerson with nr := n }) =
      [ja, nein, ja, ja, ja, ja, ja, ja, ja, ja, ja, ja, ja, offen, ja, offen, ja, nein, ja, nein, ja, ja, ja, nein, ja, ja, nein, nein, ja, ja, ja, ja, ja,
      offen, nein, nein, ja, nein, ja, nein, offen, ja, ja, nein, ja, ja] := by decide

/-- Tabelle der Ziffernkreise. -/
theorem bkuvg_tabelle_kreise :
    geringfuegigkeitsKreis =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 1, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 2, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 3,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 4, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 5, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 8,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 9, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 10, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 11,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z14a, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 16,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 17, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 21,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 22, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 25,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 26, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 27,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 28, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 31,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 32, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 33,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34ab, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 35,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 37, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 39] ∧
    geldleistungsKreis =
      [AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 7, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 12,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z14b, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 18,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 29, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 30,
      AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z34c, AustrianLawLean.BKUVG.Pflichtversicherung.Nr.z 36] ∧
    (List.range 43).filter gibtZiffer =
      [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40] := by decide

/-- Die zuletzt versicherten Ziffern der Z 18 und die Stichjahre der Landesvertragslehrer. -/
theorem bkuvg_tabelle_z18 :
    (List.range 45).filter (fun k => erfasst { beispielPerson with nr := .z 18, z18Leistung := true, z18LetzteZ := k } == ja) =
      [17, 19, 21, 22, 23, 39] ∧
    z17Erfasst .landLehrer 2001 = true ∧ z17Erfasst .landLehrer 2000 = false := by decide

end AustrianLawLean.BKUVG.Pflichtversicherung
