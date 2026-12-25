import AustrianLawLean.PSG.Aenderung
import AustrianLawLean.PSG.Stiftungserklaerung
import AustrianLawLean.StGB.Verbandsberichte

/-!
# Umwandlung, Gericht, Meldung ans Finanzamt, Strafen und Übergangsrecht (§§ 38, 40 bis 42, § 5 Satz 3, Art. VIII, X und XI PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 5 (`NOR40217654`), § 38 (`NOR12037044`), § 40 (`NOR12037046`), § 42 (`NOR40124541`),
Art. VIII (`NOR12037054`), Art. X (`NOR12037056`), Art. XI (`NOR40217655`), Art. 18 § 1 (`NOR40109641`) und § 4 (`NOR40109642`) BGBl. I Nr. 75/2009.
Dazu aus der Bundesabgabenordnung § 108 (`NOR12043881`) und § 323b (`NOR40224294`).

* **Eine Stiftung nach dem Bundes-Stiftungs- und Fondsgesetz** kann Privatstiftung werden, ein Fonds nicht. Die Stiftungsbehörde muss zustimmen, wenn nichts Wichtiges dagegen spricht.
* **Für Angelegenheiten der Privatstiftung** ist der Gerichtshof für Handelssachen an ihrem Sitz zuständig, im Verfahren außer Streitsachen.
* **Wen der Vorstand oder eine Stelle als Begünstigten feststellt,** der ist dem Finanzamt zu melden. Wer das verschweigt, dem drohen bis zu 20 000 Euro je Person.
* **Falsche Bilanzen** waren bis Ende 2015 in § 41 unter Strafe gestellt, seither im Strafgesetzbuch.
* **Bis Ende 1995** konnten Vermögen aus ausländischen Stiftungen steuerfrei in eine Privatstiftung übergehen.

Zum Vergleich mit früher dienen § 5 (`NOR40124535`), § 41 (`NOR12037047`) und die früheren Fassungen von Art. XI (`NOR12037057`, `NOR40070518`, `NOR40124540`, `NOR40173825`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 38, 40, 41 und 42 (Justiz), gelesen als Rechtssätze.

* **OGH RS0120551 und RS0129638:** Ob eine Abberufung des Vorstands wirksam ist, wird in einem Zivilprozess geklärt, nicht im Verfahren nach § 40. Seit 6 Ob 41/14v ist dafür die Feststellungsklage der Weg.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 38 und 40.

## Befunde

* **Die Stiftung bleibt bei der Umwandlung dieselbe** (`psg_umwandlung`): Verträge und Schulden laufen weiter, nur die Rechtsform ändert sich.
* **Steht der Begünstigte schon in der Stiftungserklärung, ist die Meldepflicht nach § 5 unklar** (`psg_meldung_finanzamt`): Satz 3 spricht nur vom „festgestellten Begünstigten“.
* **Drei verschwiegene Begünstigte: bis zu 60 000 Euro** (`psg_strafe_meldung`).

## Auslegung

* **§ 38 Abs 1:** Erfasst sind nach den Erläuterungen nur Stiftungen auf der Grundlage des Bundesgesetzes, also keine Stiftungen nach Landesgesetzen. Nach Art. X ist heute das Bundes-Stiftungs- und Fondsgesetz 2015 gemeint.
* **§ 38 Abs 2:** Fehlt der Beschluss, die Stiftungserklärung oder der Vorstand, darf die Behörde nach den Erläuterungen nicht genehmigen.
* **§ 5 Satz 3:** Art. XI Abs 1b verlangte 2011 die Namen aller „bestehenden oder nach § 5 festgestellten Begünstigten“. § 5 Satz 3 nennt nur die festgestellten. Ob das ein Unterschied sein soll, ist `offen`.
* **§ 42:** Das Modell zählt Begünstigte, die gar nicht oder unvollständig gemeldet wurden. Ob auch eine verspätete Meldung strafbar ist, sagt der Wortlaut nicht ausdrücklich.
* **Art. VIII:** Der 31. Dezember 1995 zählt noch mit. Er war ein Sonntag. Ob sich die Frist nach § 108 Abs 3 BAO auf Dienstag, den 2. Jänner 1996, verschob, sagt das Gesetz nicht: Für den 1. und 2. Jänner 1996 ist das Ergebnis `offen`.
* **§ 41:** Eine falsche Angabe, die nicht die Verhältnisse der Privatstiftung betrifft, genügt nach dem Wortlaut nur in den Fällen der Z 2 und 3, nicht bei Z 1.

## Zeitlicher Bereich

§§ 38 und 40 gelten unverändert seit 1. September 1993. § 5 Satz 3 und § 42 gelten seit 1. April 2011.
§ 5 nennt das Finanzamt für Großbetriebe seit 1. Juli 2020. Dieses Amt gibt es aber erst seit 1. Jänner 2021; bis dahin blieb das bisher zuständige Finanzamt gemeint (§ 323b Abs 1 und 10 BAO).
 § 41 galt bis 31. Dezember 2015.

## Nicht modelliert

* @nicht-modelliert p38/abs4/satz2: Die Stiftungsbehörde bekommt den Beschluss über die Eintragung zugestellt; ein Schritt zwischen Behörden ohne Rechenfolge.
* @nicht-modelliert art10/t1: Verweise auf andere Gesetze meinen deren jeweils geltende Fassung; das ist in den Modulen umgesetzt.
* @nicht-modelliert art11/abs2: Welcher Minister zuständig ist.
* @nicht-modelliert art18p1/t1: Bezeichnungen gelten für beide Geschlechter.
* @nicht-modelliert art18p4/t1: Betrifft alte Ehepakte, nicht die Privatstiftung.
* @nicht-modelliert 10003940/p323b/abs2-9: Übergang laufender Verfahren und falsch bezeichnete Eingaben in Abgabensachen; für die Frage, wem zu melden ist, ohne Bedeutung.
* @nicht-modelliert 10003940/p323b/abs11-12: Weiteres Übergangsrecht der Finanzverwaltung, ohne Bedeutung für die Meldung nach § 5.
* Art. I bis VII und IX: Sie ändern andere Gesetze.
* Bei § 41: der Vorsatz und die übrigen allgemeinen Voraussetzungen der Strafbarkeit (Strafgesetzbuch), und welche von zwei Strafnormen für eine Tat vor 2016 günstiger ist (§ 61 StGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 38, 40, 41 und 42, Art. VIII und XI PSG, OGH RS0120551, RS0129638 (Umwandlung in eine Privatstiftung, zuständiges Gericht, Meldung der Begünstigten ans Finanzamt, Strafen, Steuerbefreiung bis 1995, Inkrafttreten) | `psg_umwandlung`, `psg_verfahrensart`, `psg_meldung_finanzamt`, `psg_meldung_altbestand`, `psg_strafe_meldung`, `psg_strafe_bilanz`, `psg_tathandlungen_bilanz`, `psg_steuerbefreiung_1995`, `psg_inkrafttreten`

namespace AustrianLawLean.PSG.UmwandlungUebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.PSG.Aenderung (erlaubtWenn)

/-! ## Umwandlung (§ 38) -/

/-- Was umgewandelt werden soll. -/
inductive Rechtstraeger where
  /-- Nach dem Bundes-Stiftungs- und Fondsgesetz. -/
  | bundesStiftung
  /-- Nach dem Bundes-Stiftungs- und Fondsgesetz. -/
  | bundesFonds
  /-- Nach einem Landesgesetz. -/
  | landesStiftung
  | andere
  deriving DecidableEq, Repr

/-- **§ 38 Abs 1 Satz 1:** Ist eine Umwandlung in eine Privatstiftung nach diesem Gesetz möglich?
    * @key p38/abs1/satz1 -/
def Rechtstraeger.umwandelbar : Rechtstraeger → Bool
  | .bundesStiftung => true
  | .bundesFonds | .landesStiftung | .andere => false

/-- Was die Stiftungsorgane der Behörde vorlegen. -/
structure Umwandlungsantrag where
  traeger : Rechtstraeger
  /-- Umwandlungsbeschluss mit allen Angaben nach § 9 Abs 1. -/
  beschlussMitAngaben : Bool
  stiftungserklaerung : Bool
  ersterVorstand : Bool
  /-- Muss es einen Aufsichtsrat geben (§ 22), ist auch er bestellt. -/
  aufsichtsratFallsNoetig : Bool
  deriving DecidableEq, Repr

/-- **§ 38 Abs 1 Satz 2 und Abs 2 Satz 1:** Sind die Unterlagen vollständig?
    * @key p38/abs1/satz2
    * @key p38/abs2/satz1 -/
def Umwandlungsantrag.vollstaendig (a : Umwandlungsantrag) : Bool :=
  a.traeger.umwandelbar && a.beschlussMitAngaben && a.stiftungserklaerung && a.ersterVorstand && a.aufsichtsratFallsNoetig

/-- **§ 38 Abs 2 Satz 2 und 3:** Muss die Stiftungsbehörde genehmigen? Ja, wenn nicht wichtige Gründe dagegen sprechen. Ein solcher Grund ist es, wenn die Stiftungserklärung dem Willen des
    Stifters und dem Zweck der Stiftung nicht Rechnung trägt.
    * @key p38/abs2/satz2
    * @key p38/abs2/satz3 -/
def Umwandlungsantrag.genehmigen (a : Umwandlungsantrag) (stifterwilleUndZweckGewahrt andererWichtigerGrund : Wertung) : Ausgang :=
  erlaubtWenn (und (ofBool a.vollstaendig) (und stifterwilleUndZweckGewahrt (nicht andererWichtigerGrund)))

/-- Was bei der Anmeldung zusätzlich fehlt. -/
inductive FehlendeBeilage where
  | rechtskraeftigerBescheid
  | pruefungsbericht
  deriving DecidableEq, Repr

/-- **§ 38 Abs 3:** Was neben den Beilagen nach § 12 fehlt. Den Prüfungsbericht braucht es hier immer.
    * @key p38/abs3 -/
def fehlendeBeilagen (rechtskraeftigerBescheid pruefungsbericht : Bool) : List FehlendeBeilage :=
  (if rechtskraeftigerBescheid then [] else [.rechtskraeftigerBescheid]) ++ (if pruefungsbericht then [] else [.pruefungsbericht])

/-- Die Rechtsform nach einem Schritt der Umwandlung. -/
inductive Rechtsform where
  | stiftung
  | privatstiftung
  deriving DecidableEq, Repr

/-- **§ 38 Abs 4:** Welche Rechtsform hat die Stiftung? Sie besteht in beiden Fällen als dieselbe Person.
    * @key p38/abs4/satz1 -/
def rechtsform (imFirmenbuchEingetragen : Bool) : Rechtsform := if imFirmenbuchEingetragen then .privatstiftung else .stiftung

/-! ## Gericht und Verfahren (§ 40) -/

/-- Worum es geht. -/
inductive Angelegenheit where
  /-- Etwa Bestellung und Abberufung durch das Gericht, Vergütung, Auskunft, Sonderprüfung, Auflösung, Aufbewahrung der Bücher. -/
  | demGerichtImPSGZugewiesen
  /-- Etwa die Klage eines Begünstigten auf Zahlung oder der Privatstiftung auf Schadenersatz. -/
  | demProzessgerichtZugewiesen
  /-- Ob die Abberufung eines Vorstandsmitglieds durch ein Stiftungsorgan wirksam ist. -/
  | wirksamkeitEinerAbberufung
  deriving DecidableEq, Repr

/-- Das Verfahren. -/
inductive Verfahren where
  /-- Beim Gerichtshof erster Instanz für Handelssachen am Sitz der Privatstiftung. -/
  | ausserStreitsachen
  | zivilprozess
  deriving DecidableEq, Repr

/-- **§ 40 mit OGH RS0120551 und RS0129638:** In welchem Verfahren wird entschieden?
    * @key p40/t1 -/
def Angelegenheit.verfahren : Angelegenheit → Verfahren
  | .demGerichtImPSGZugewiesen => .ausserStreitsachen
  | .demProzessgerichtZugewiesen | .wirksamkeitEinerAbberufung => .zivilprozess

/-! ## Meldung ans Finanzamt (§ 5 Satz 3, Art. XI Abs 1b und 1d) -/

/-- Beginn der Meldepflicht (Art. XI Abs 1b). -/
def meldungAb : Datum := ⟨2011, 4, 1⟩

/-- Die Stelle, die die Meldung bekommt. -/
inductive Finanzamt where
  /-- Das für die Körperschaftsteuer der Privatstiftung zuständige. -/
  | fuerKoerperschaftsteuer
  | fuerGrossbetriebe
  deriving DecidableEq, Repr

/-- Seit wann es das Finanzamt für Großbetriebe gibt (§ 323b Abs 1 BAO). Bis zum 31. Dezember 2020 meint ein Gesetz, das es nennt, die bisher zuständige Stelle (Abs 10).
    * @key 10003940/p323b/abs1
    * @key 10003940/p323b/abs10 -/
def grossbetriebeAb : Datum := ⟨2021, 1, 1⟩

/-- **§ 5 Satz 3, Art. XI Abs 1b und 1d mit § 323b BAO:** Wem ist zu melden? `none` vor dem 1. April 2011.
    * @key p5/t1/satz3
    * @key art11/abs1b/satz1
    * @key art11/abs1d -/
def meldungAn (tag : KalenderTag) : Option Finanzamt :=
  if Datum.lt tag.1 meldungAb then none else some (if Datum.lt tag.1 grossbetriebeAb then .fuerKoerperschaftsteuer else .fuerGrossbetriebe)

/-- **§ 5 Satz 3:** Muss der Vorstand diesen Begünstigten melden (unverzüglich und elektronisch)?
    * @key p5/t1/satz3 -/
def meldepflicht (tag : KalenderTag) (f : Privatstiftung.Feststellung) : Ausgang :=
  if (meldungAn tag).isNone then .nichtGeregelt
  else match f with
    | .durchBerufeneStelle | .durchVorstand => .besteht
    | .inErklaerungBezeichnet | .offen => .offen
    | .nochNichtFestgestellt => .nichtGeregelt

/-- **Art. XI Abs 1b Satz 2:** Wurden Begünstigte, die es am 31. März 2011 schon gab, rechtzeitig gemeldet? Bis 30. Juni 2011. `none`: kein Altbestand.
    * @key art11/abs1b/satz2 -/
def altbestandRechtzeitigGemeldet (begunstigtSeit gemeldet : KalenderTag) : Option Bool :=
  if Datum.lt begunstigtSeit.1 meldungAb then some (Datum.le gemeldet.1 ⟨2011, 6, 30⟩) else none

/-! ## Strafen (§§ 41 und 42) -/

/-- **§ 42:** Höchste Geldstrafe in Euro, wenn Begünstigte nicht oder nicht vollständig gemeldet wurden. `none`: keine Verwaltungsübertretung (vor April 2011, nichts verschwiegen, oder die
    Tat ist gerichtlich oder nach einer strengeren Verwaltungsstrafbestimmung strafbar).
    * @key p42/t1/satz1
    * @key p42/t1/satz2 -/
def hoechsteGeldstrafe (tag : KalenderTag) (nichtOderUnvollstaendigGemeldet : Nat) (gerichtlichStrafbar strengereVerwaltungsstrafe : Bool) : Option Nat :=
  if Datum.lt tag.1 meldungAb || nichtOderUnvollstaendigGemeldet = 0 || gerichtlichStrafbar || strengereVerwaltungsstrafe then none
  else some (20000 * nichtOderUnvollstaendigGemeldet)

/-- Wo falsche Darstellungen über eine Privatstiftung unter Strafe stehen. -/
inductive Strafnorm where
  /-- § 41 PSG: bis zwei Jahre Freiheitsstrafe oder Geldstrafe bis 360 Tagessätze. -/
  | psg41
  /-- §§ 163a bis 163d StGB (siehe `StGB.Verbandsberichte`). -/
  | stgb163a
  deriving DecidableEq, Repr

/-- **§ 41, Art. XI Abs 1c:** Welche Strafbestimmung galt am Tag der Tat? `none` vor dem 1. September 1993.
    * @key art11/abs1c -/
def strafnormAm (tat : KalenderTag) : Option Strafnorm :=
  if Datum.lt tat.1 ⟨1993, 9, 1⟩ then none else some (if Datum.lt tat.1 ⟨2016, 1, 1⟩ then .psg41 else .stgb163a)

/-- **§ 41 Satz 1:** Der Strafrahmen, bis zu zwei Jahre Freiheitsstrafe oder Geldstrafe bis zu 360 Tagessätze.
    * @key p41/t1/satz1 -/
def rahmen41 : StGB.Vermoegensrahmen.Rahmen := .bisOderGeld 24 360

/-- Wer nach § 41 Täter sein konnte. -/
inductive Taeter41 where
  | vorstand
  | aufsichtsrat
  | beauftragter
  | abwickler
  | stiftungspruefer
  | andere
  deriving DecidableEq, Repr

/-- **§ 41 Satz 1:** Gehört er zum Täterkreis? Der Stiftungsprüfer nicht.
    * @key p41/t1/satz1 -/
def Taeter41.erfasst : Taeter41 → Bool
  | .vorstand | .aufsichtsrat | .beauftragter | .abwickler => true
  | .stiftungspruefer | .andere => false

/-- Wo die Angabe stand. -/
inductive Ort41 where
  /-- Z 1: Darstellung oder Übersicht über den Vermögensstand, besonders der Jahresabschluss. -/
  | vermoegensstand
  /-- Z 2: Auskunft an den Stiftungsprüfer oder einen anderen Prüfer der Privatstiftung. -/
  | auskunftAnPruefer
  /-- Z 3: Tatsachen, die im Anhang oder im Lagebericht anzugeben sind. -/
  | anhangOderLagebericht
  | anderswo
  deriving DecidableEq, Repr

/-- Was daran falsch war. -/
inductive Mangel41 where
  | verhaeltnisseUnrichtig
  | erheblichesVerschwiegen
  /-- Falsch, aber nicht über die Verhältnisse der Privatstiftung. -/
  | andereFalscheAngabe
  | unerheblichesVerschwiegen
  deriving DecidableEq, Repr

/-- **§ 41 Z 1 bis 3:** Ist das eine der Tathandlungen? Nur die äußere Tat, ohne den Vorsatz.
    * @key p41/z1
    * @key p41/z2
    * @key p41/z3 -/
def tathandlung41 : Ort41 → Mangel41 → Bool
  | .anderswo, _ | _, .unerheblichesVerschwiegen | .vermoegensstand, .andereFalscheAngabe => false
  | _, _ => true

/-! ## Steuerbefreiung bis 1995 (Art. VIII) -/

/-- Vermögen, das einer Privatstiftung zugewendet wurde. -/
inductive Vermoegen where
  /-- Abs 2 Z 1 bis 3: Land- und Forstwirtschaft, Betriebs- oder Grundvermögen. -/
  | realvermoegen (imInland : Bool)
  /-- Z 4: Nutzungsrecht an solchem Vermögen. -/
  | nutzungsrecht (imInland : Bool)
  /-- Z 5: Recht, dessen Übertragung eine Eintragung in Bücher braucht. -/
  | buecherlichesRecht (inlaendischeBuecher : Bool)
  /-- Z 6: Forderung; Wohnsitz, Aufenthalt, Sitz oder Geschäftsleitung des Schuldners im Inland. -/
  | forderung (schuldnerImInland : Bool)
  /-- Z 7 und 8: Beteiligung an einer Körperschaft; Anteil des inländischen Vermögens (Prozent) bei ihr selbst und bei einer Körperschaft, an der sie beteiligt ist. -/
  | beteiligung (sitzOderLeitungImInland : Bool) (inlandsanteil : Nat) (inlandsanteilEinerTochter : Nat)
  deriving DecidableEq, Repr

/-- **Art. VIII Abs 2:** Ist es inländisches Vermögen?
    * @key art8/abs2/satz1
    * @key art8/abs2/z1
    * @key art8/abs2/z2
    * @key art8/abs2/z3
    * @key art8/abs2/z4
    * @key art8/abs2/z5
    * @key art8/abs2/z6
    * @key art8/abs2/z7
    * @key art8/abs2/z8 -/
def Vermoegen.inlaendisch : Vermoegen → Bool
  | .realvermoegen i | .nutzungsrecht i | .buecherlichesRecht i | .forderung i => i
  | .beteiligung inland selbst tochter => inland || decide (75 ≤ selbst) || decide (75 ≤ tochter)

/-- **Art. VIII Abs 1:** War die Zuwendung von der Erbschafts-, Schenkungs- und Grunderwerbsteuer befreit? Das Vermögen musste am 1. Mai 1993 einer ausländischen Stiftung, einer Anstalt,
    einem Trust oder Ähnlichem gehören, und die Privatstiftung bis 31. Dezember 1995 angemeldet sein. Am 1. und 2. Jänner 1996 `offen` (siehe Auslegung).
    * @key art8/abs1/satz1
    * @key art8/abs1/z1
    * @key art8/abs1/z2 -/
def steuerfrei (v : Vermoegen) (am1Mai1993InAuslaendischerStiftung : Bool) (angemeldet : KalenderTag) : Ausgang :=
  let rechtzeitig : Wertung := if Datum.le angemeldet.1 ⟨1995, 12, 31⟩ then .ja else if Datum.le angemeldet.1 ⟨1996, 1, 2⟩ then .offen else .nein
  folgeWenn (und (ofBool (v.inlaendisch && am1Mai1993InAuslaendischerStiftung)) rechtzeitig)

/-! ## Inkrafttreten (Art. XI) -/

/-- Eine Bestimmung mit eigenem Beginn. -/
inductive Neuerung where
  /-- Abs 1: das Gesetz selbst. -/
  | gesetz
  /-- Abs 1: Art. V Z 10 (Einkommensteuer). -/
  | artVZ10
  /-- Abs 1a: § 1 Abs 2 Z 3 und § 15 Abs 3 in neuer Fassung. -/
  | handelsrechtsAenderung
  deriving DecidableEq, Repr

/-- **Art. XI Abs 1 und 1a:** Seit wann gilt sie?
    * @key art11/abs1
    * @key art11/abs1a -/
def Neuerung.ab : Neuerung → Datum
  | .gesetz => ⟨1993, 9, 1⟩
  | .artVZ10 => ⟨1993, 7, 1⟩
  | .handelsrechtsAenderung => ⟨2007, 1, 1⟩

/-! ## Sätze und Beispiele -/

/-- **§ 38:** Die Behörde muss genehmigen, wenn alles vorliegt und nichts Wichtiges dagegen spricht. Fonds und Stiftungen nach Landesrecht können nicht umgewandelt werden. -/
theorem psg_umwandlung :
    let a : Umwandlungsantrag := ⟨.bundesStiftung, true, true, true, true⟩
    a.genehmigen .ja .nein = .besteht ∧ a.genehmigen .nein .nein = .ausgeschlossen ∧ a.genehmigen .ja .ja = .ausgeschlossen ∧ a.genehmigen .ja .offen = .offen ∧
    { a with traeger := .bundesFonds }.genehmigen .ja .nein = .ausgeschlossen ∧ { a with traeger := .landesStiftung }.genehmigen .ja .nein = .ausgeschlossen ∧
    { a with traeger := .andere }.genehmigen .ja .nein = .ausgeschlossen ∧ { a with beschlussMitAngaben := false }.genehmigen .ja .nein = .ausgeschlossen ∧
    { a with stiftungserklaerung := false }.genehmigen .ja .nein = .ausgeschlossen ∧ { a with ersterVorstand := false }.genehmigen .ja .nein = .ausgeschlossen ∧
    { a with aufsichtsratFallsNoetig := false }.genehmigen .ja .nein = .ausgeschlossen ∧
    fehlendeBeilagen true true = [] ∧ fehlendeBeilagen false true = [.rechtskraeftigerBescheid] ∧ fehlendeBeilagen true false = [.pruefungsbericht] ∧
    rechtsform false = .stiftung ∧ rechtsform true = .privatstiftung := by
  decide

/-- **§ 40:** Was das Gesetz dem Gericht zuweist, läuft außer Streit. Klagen und der Streit um eine Abberufung gehören in den Zivilprozess. -/
theorem psg_verfahrensart :
    Angelegenheit.demGerichtImPSGZugewiesen.verfahren = .ausserStreitsachen ∧ Angelegenheit.demProzessgerichtZugewiesen.verfahren = .zivilprozess ∧
    Angelegenheit.wirksamkeitEinerAbberufung.verfahren = .zivilprozess := by
  decide

/-- **§ 5 Satz 3:** Seit April 2011 ist zu melden, wen der Vorstand oder die Stelle feststellt. Seit 2021 geht das an das Finanzamt für Großbetriebe; 2020 stand es schon im Gesetz, es gab es aber noch nicht. -/
theorem psg_meldung_finanzamt :
    meldungAn (kt 2011 3 31) = none ∧ meldungAn (kt 2011 4 1) = some .fuerKoerperschaftsteuer ∧ meldungAn (kt 2020 10 1) = some .fuerKoerperschaftsteuer ∧
    meldungAn (kt 2020 12 31) = some .fuerKoerperschaftsteuer ∧ meldungAn (kt 2021 1 1) = some .fuerGrossbetriebe ∧ meldepflicht (kt 2026 3 2) .durchVorstand = .besteht ∧ meldepflicht (kt 2026 3 2) .durchBerufeneStelle = .besteht ∧
    meldepflicht (kt 2026 3 2) .inErklaerungBezeichnet = .offen ∧ meldepflicht (kt 2026 3 2) .offen = .offen ∧
    meldepflicht (kt 2026 3 2) .nochNichtFestgestellt = .nichtGeregelt ∧ meldepflicht (kt 2011 3 31) .durchVorstand = .nichtGeregelt := by
  decide

/-- **Art. XI Abs 1b:** Wer am 31. März 2011 schon begünstigt war, musste bis 30. Juni 2011 gemeldet werden. -/
theorem psg_meldung_altbestand :
    altbestandRechtzeitigGemeldet (kt 2011 3 31) (kt 2011 6 30) = some true ∧ altbestandRechtzeitigGemeldet (kt 2011 3 31) (kt 2011 7 1) = some false ∧
    altbestandRechtzeitigGemeldet (kt 2011 4 1) (kt 2011 6 30) = none := by
  decide

/-- **§ 42:** 20 000 Euro je verschwiegenem Begünstigten. Ist die Tat gerichtlich strafbar oder anderswo strenger bestraft, entfällt diese Strafe. -/
theorem psg_strafe_meldung :
    hoechsteGeldstrafe (kt 2026 3 2) 1 false false = some 20000 ∧ hoechsteGeldstrafe (kt 2026 3 2) 3 false false = some 60000 ∧
    hoechsteGeldstrafe (kt 2026 3 2) 0 false false = none ∧ hoechsteGeldstrafe (kt 2026 3 2) 1 true false = none ∧ hoechsteGeldstrafe (kt 2026 3 2) 1 false true = none ∧
    hoechsteGeldstrafe (kt 2011 3 31) 1 false false = none ∧ hoechsteGeldstrafe (kt 2011 4 1) 1 false false = some 20000 := by
  decide

/-- **§ 41, Art. XI Abs 1c:** Bis Ende 2015 galt § 41, seit 2016 das Strafgesetzbuch, das Privatstiftungen ausdrücklich nennt. -/
theorem psg_strafe_bilanz :
    strafnormAm (kt 1993 8 31) = none ∧ strafnormAm (kt 1993 9 1) = some .psg41 ∧ strafnormAm (kt 2015 12 31) = some .psg41 ∧ strafnormAm (kt 2016 1 1) = some .stgb163a ∧
    StGB.Verbandsberichte.Verband.privatstiftung.erfasst = true ∧ rahmen41 = ⟨0, .monate 24, some 360⟩ ∧
    [Taeter41.vorstand, .aufsichtsrat, .beauftragter, .abwickler].all Taeter41.erfasst = true ∧ Taeter41.stiftungspruefer.erfasst = false ∧ Taeter41.andere.erfasst = false := by
  decide

/-- **§ 41 Z 1 bis 3:** Strafbar war, wer die Lage der Privatstiftung falsch darstellte oder Erhebliches verschwieg. Gegenüber dem Prüfer, im Anhang und im Lagebericht genügte auch
    eine andere falsche Angabe. -/
theorem psg_tathandlungen_bilanz :
    [Ort41.vermoegensstand, .auskunftAnPruefer, .anhangOderLagebericht].all (fun o => tathandlung41 o .verhaeltnisseUnrichtig && tathandlung41 o .erheblichesVerschwiegen) = true ∧
    tathandlung41 .auskunftAnPruefer .andereFalscheAngabe = true ∧ tathandlung41 .anhangOderLagebericht .andereFalscheAngabe = true ∧
    tathandlung41 .vermoegensstand .andereFalscheAngabe = false ∧ tathandlung41 .vermoegensstand .unerheblichesVerschwiegen = false ∧
    tathandlung41 .auskunftAnPruefer .unerheblichesVerschwiegen = false ∧ tathandlung41 .anderswo .verhaeltnisseUnrichtig = false := by
  decide

/-- **Art. VIII:** Ein Wiener Haus, das am 1. Mai 1993 einer Liechtensteiner Stiftung gehörte, blieb steuerfrei, wenn die Privatstiftung bis Ende 1995 angemeldet wurde. Der letzte Tag war ein Sonntag;
    ob der 2. Jänner 1996 noch genügte, ist offen. -/
theorem psg_steuerbefreiung_1995 :
    steuerfrei (.realvermoegen true) true (kt 1995 12 31) = .besteht ∧ steuerfrei (.realvermoegen true) true (kt 1996 1 1) = .offen ∧
    steuerfrei (.realvermoegen true) true (kt 1996 1 2) = .offen ∧ steuerfrei (.realvermoegen true) true (kt 1996 1 3) = .nichtGeregelt ∧ steuerfrei (.realvermoegen true) false (kt 1996 1 2) = .nichtGeregelt ∧
    steuerfrei (.realvermoegen true) false (kt 1995 12 31) = .nichtGeregelt ∧ steuerfrei (.realvermoegen false) true (kt 1995 12 31) = .nichtGeregelt ∧
    (Vermoegen.nutzungsrecht true).inlaendisch = true ∧ (Vermoegen.buecherlichesRecht true).inlaendisch = true ∧ (Vermoegen.forderung true).inlaendisch = true ∧
    (Vermoegen.forderung false).inlaendisch = false ∧ (Vermoegen.beteiligung true 0 0).inlaendisch = true ∧ (Vermoegen.beteiligung false 75 0).inlaendisch = true ∧
    (Vermoegen.beteiligung false 74 74).inlaendisch = false ∧ (Vermoegen.beteiligung false 0 75).inlaendisch = true := by
  decide

/-- **Art. XI Abs 1 und 1a:** Das Gesetz gilt seit 1. September 1993, eine Bestimmung zur Einkommensteuer schon seit 1. Juli. -/
theorem psg_inkrafttreten :
    Neuerung.gesetz.ab = ⟨1993, 9, 1⟩ ∧ Neuerung.artVZ10.ab = ⟨1993, 7, 1⟩ ∧ Neuerung.handelsrechtsAenderung.ab = ⟨2007, 1, 1⟩ := by
  decide

end AustrianLawLean.PSG.UmwandlungUebergang
