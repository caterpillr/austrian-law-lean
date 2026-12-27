import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.UrlG.Antritt2
import AustrianLawLean.UrlG.Urlaubsentgelt

/-!
# Wer hat Anspruch nach dem EFZG, Kur, Betriebsübergang, Kalenderjahr, Vorrang anderer Regeln (§§ 1 bis 7 und 20 EFZG)

Das EFZG gilt nicht für Angestellte und andere Arbeitnehmer mit eigenen Gesetzen. Dazu kommen Regeln, die `EFZG.Krankenstand`
und `EFZG.Meldung` noch nicht rechnen: Kuraufenthalte, Dienstzeiten nach einem Betriebsübergang, die Umstellung auf das
Kalenderjahr, die Bestätigung und die Kontrolle, und wann eine günstigere Regel gilt.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, EFZG (Gesetzesnummer `10008308`): Art. 1 § 1 (`NOR40123063`),
Art. 1 § 2 (`NOR40198617`), Art. 1 § 3 (`NOR12097391`), Art. 1 § 4 (`NOR12097392`), Art. 1 § 5 (`NOR40198615`), Art. 1 § 6
(`NOR12097394`), Art. 1 § 7 (`NOR40009474`), Art. 1 § 20 (`NOR40256375`), Art. 9 (`NOR40009477`), Art. 7 (`NOR12097414`),
Art. 2 (`NOR12161247`), Art. 11 (`NOR12161248`).

Zitate:
* **Art. 1 § 1 Abs 3 EFZG:** „sofern auf diese Arbeitsverhältnisse gesetzliche oder dienst- und besoldungsrechtliche Vorschriften
  Anwendung finden, die den Anspruch auf Entgeltfortzahlung zwingend zumindest genauso günstig regeln wie dieses Bundesgesetz.“
* **Art. 1 § 2 Abs 8 lit a EFZG:** „Anspruch auf Entgeltfortzahlung nur bis zur Hälfte der in Abs. 1 und 5 genannten Dauer
  haben, sofern die Dauer des Arbeitsverhältnisses im Kalenderjahr des Eintritts weniger als sechs Monate beträgt;“
* **Art. 1 § 4 Abs 4 EFZG:** „so verliert er für die Dauer der Säumnis den Anspruch auf Entgelt.“
* **Art. 1 § 7 EFZG:** „Jedoch gelten für die Anspruchsdauer nach diesem Bundesgesetz dessen Bestimmungen an Stelle anderer
  Regelungen.“
* **Art. 1 § 20 Abs 7 Satz 3 EFZG:** „wird die Gesamtdauer der Ansprüche nicht verlängert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, OGH, Rechtssätze zu § 1, § 3, § 5, § 6 und § 7 (§ 5 mit Text: 9 Treffer).

* OGH **RS0008690** (`ECLI:AT:OGH0002:1989:RS0008690`), zu §§ 1, 6 und 7: »alle sonstigen privatrechtlich beschäftigten
  Dienstnehmer hatten bis 30.6.1987 Anspruch auf Urlaubsentschädigung und Urlaubsabfindung nach dem UrlG, und, soweit sie keine
  behördlichen Aufgaben zu besorgen hatten, Anspruch auf Entgeltfortzahlung nach dem EFZG.« (Ausschnitt; Fall zum Land Kärnten)
* OGH **RS0134879** (`ECLI:AT:OGH0002:2024:RS0134879`), zu §§ 2 und 5: »Weder aus §§ 2, 5 EFZG noch aus einer sonstigen
  Bestimmung des EFZG ergibt sich, dass der Arbeitnehmer im Fall der den Anspruch auf Entgeltfortzahlung wahrenden Beendigung des
  Arbeitsverhältnisses während einer Arbeitsverhinderung oder im Hinblick auf eine Arbeitsverhinderung gemäß § 2 EFZG eine
  Entgeltfortzahlung nur bis zu jenem Zeitpunkt beanspruchen könnte, in dem das bei der Beendigung des Arbeitsverhältnisses
  laufende Arbeitsjahr (fiktiv) geendet hätte, wenn das Arbeitsverhältnis in diesem Zeitpunkt noch aufrecht gewesen wäre.«
* OGH **RS0120867** (`ECLI:AT:OGH0002:2006:RS0120867`), zu § 5: »Bei über das Arbeitsjahr fortdauerndem Krankenstand entsteht
  auch dann ein neuer Entgeltfortzahlungsanspruch gemäß § 5 EFZG, wenn das Arbeitsverhältnis im alten Arbeitsjahr wirksam beendet
  wurde.«
* OGH **RS0132052** (`ECLI:AT:OGH0002:2018:RS0132052`), zu § 5: »Der nach dem arbeitsrechtlichen Ende des Dienstverhältnisses
  gelegene Entgeltfortzahlungszeitraum nach § 5 EFZG wirkt nicht anspruchsbegründend. Ansprüche, die dem Grunde nach erst dann
  entstanden wären, wenn das Arbeitsverhältnis über den Beendigungszeitraum hinaus gedauert hätte, sind bei der
  Entgeltfortzahlung nicht zu berücksichtigen.«

## Annahmen

* § 1 Abs 2 Z 5 nennt ein Landarbeitsgesetz von 1948. Ob ein Arbeitsverhältnis heute darunter fällt, stellt dieses Modul nicht
  fest; die Eingabe heißt „die Z 5 ist erfüllt“.
* Ob andere Vorschriften nach § 1 Abs 3 Z 3 „zumindest genauso günstig“ sind, ist eine Eingabe.
* Ob das Berufsausbildungsgesetz, das Hausbesorgergesetz oder das Hausgehilfen- und Hausangestelltengesetz eigene Regeln
  haben, ist hier nicht gerechnet: Für diese Arbeitsverhältnisse sagt das Modul nur, dass das EFZG nicht gilt. Die Art. II bis
  IV (Erstattung) sind nicht berücksichtigt.
* Der aliquote Anspruch beim Übergang auf das Kalenderjahr (lit c) wird in Kalendertagen gerechnet; wie zu runden ist, sagt das
  Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10008308/art1p1/abs2/satz1: Einleitungssatz; die Ausnahmen sind in den Ziffern gerechnet
* @nicht-modelliert 10008308/art1p1/abs3/satz1: Einleitungssatz; die Ausnahmen sind in den Ziffern gerechnet
* @nicht-modelliert 10008308/art1p1/abs3/z3/satz1: Einleitungswort der Z 3; die Buchstaben sind gerechnet
* @nicht-modelliert 10008308/art1p1/abs4/satz1: Einleitungssatz; die Ausnahmen sind in den Ziffern gerechnet
* @nicht-modelliert 10008308/art1p2/abs8/satz2: Einleitungssatz; lit a bis c sind gerechnet
* @nicht-modelliert 10008308/art1p20/abs1: Inkrafttreten 1993, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs2: Inkrafttreten 1996, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs3: Inkrafttreten 1997, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs4: Inkrafttreten 1998, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs5: befristet bis Ende 1999
* @nicht-modelliert 10008308/art1p20/abs6: Inkrafttreten 2000, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs7/satz1: Inkrafttreten 2001, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs8: Inkrafttreten 2001, Stichtag vergangen
* @nicht-modelliert 10008308/art1p20/abs9: Inkrafttreten 2011, Stichtag vergangen
* @nicht-modelliert 10008308/art9/abs1: Inkrafttreten 1974
* @nicht-modelliert 10008308/art9/abs2: Anrechnung im Arbeitsjahr mit dem Inkrafttreten 1974, abgelaufen
* @nicht-modelliert 10008308/art9/abs3/satz1: Vollziehung
* @nicht-modelliert 10008308/art9/abs3/z1: Vollziehung
* @nicht-modelliert 10008308/art9/abs3/z2: Vollziehung
* @nicht-modelliert 10008308/art9/abs3/z3: Vollziehung
* @nicht-modelliert 10008308/art7/abs1/satz1: Zuschüsse 1974 bis 1976
* @nicht-modelliert 10008308/art7/abs1/lita: Zuschüsse 1974
* @nicht-modelliert 10008308/art7/abs1/litb: Zuschüsse 1975
* @nicht-modelliert 10008308/art7/abs1/litc: Zuschüsse 1976
* @nicht-modelliert 10008308/art7/abs2/satz1: Zuschüsse 1974 bis 1976
* @nicht-modelliert 10008308/art7/abs2/lita: Zuschuss 1974
* @nicht-modelliert 10008308/art7/abs2/litb: Zuschuss 1975
* @nicht-modelliert 10008308/art7/abs2/litc: Zuschuss 1976
* @nicht-modelliert 10008308/art7/abs2/s1/satz1: Aufteilung der Zuschüsse 1975 und 1976
* @nicht-modelliert 10008308/art7/abs2/s1/satz2: Fälligkeit der Zuschüsse 1975 und 1976
* @nicht-modelliert 10008308/art7/abs3/satz1: Überschüsse 1974 und 1975
* @nicht-modelliert 10008308/art7/abs3/lita: Überschüsse 1974
* @nicht-modelliert 10008308/art7/abs3/litb: Überschüsse 1975
* @nicht-modelliert 10008308/art7/abs4: Verrechnung 1974
* @nicht-modelliert 10008308/art7/abs5: Bedeckung 1974
* @nicht-modelliert 10008308/art2/abs1: Inkrafttreten 1. Juni 1990; der Stichtag ist in `dienstzeitNachUebergang` verwendet
* @nicht-modelliert 10008308/art11/abs1: Inkrafttreten 1988
* @nicht-modelliert 10008308/art11/abs2/satz1: Inkrafttreten 1988
* @nicht-modelliert 10008308/art11/abs2/z1: Inkrafttreten 1988
* @nicht-modelliert 10008308/art11/abs2/z2: Inkrafttreten 1988
* @nicht-modelliert 10008308/art11/abs3/satz1: Außerkrafttreten 1991
* @nicht-modelliert 10008308/art11/abs3/satz2: Außerkrafttreten mit einer Vereinbarung zur Krankenanstaltenfinanzierung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 7, 20 EFZG, OGH RS0008690 | `ausgenommen_eigene_gesetze`, `eintritt_im_kalenderjahr_halb`, `gesamtdauer_nicht_laenger`

namespace AustrianLawLean.EFZG.GeltungWiederholung1

open Grundlagen (Datum)
open Grundlagen.Wertung
open EFZG.Krankenstand (Ursache volleWochen anspruchInWoche)

/-! ### § 1: Geltungsbereich -/

/-- Das Gesetz, dem das Arbeitsverhältnis unterliegt, soweit § 1 Abs 2 oder 4 daran anknüpft. -/
inductive Gesetz where
  | angestelltengesetz
  | gutsangestelltengesetz
  | journalistengesetz
  | theaterarbeitsgesetz
  | landarbeitsgesetz
  | heimarbeitsgesetz
  | hausgehilfenGesetz
  | hausbesorgergesetz
  | berufsausbildungsgesetz
  | keines
  deriving DecidableEq, Repr

/-- Der Arbeitgeber, soweit § 1 Abs 3 daran anknüpft. -/
inductive Arbeitgeber where
  | privat
  /-- Bund; `nurKvOderAbgb`: das Verhältnis beruht auf Kollektivvertrag oder ausschließlich auf dem ABGB -/
  | bund (nurKvOderAbgb : Bool)
  /-- Land, Gemeindeverband oder Gemeinde; `behoerdlich`: behördliche Aufgaben -/
  | landOderGemeinde (behoerdlich : Bool)
  /-- Stiftung, Anstalt oder Fonds, verwaltet von Organen einer Gebietskörperschaft oder von ihnen bestellten Personen -/
  | stiftungDerGebietskoerperschaft
  /-- sonstige juristische Person öffentlichen Rechts -/
  | oeffentlicheJuristischePerson
  deriving DecidableEq, Repr

/-- § 1 Abs 2 und 4: Ein Arbeitsverhältnis, das einem dieser Gesetze unterliegt, fällt nicht unter das EFZG.
@key 10008308/art1p1/abs2/z1, 10008308/art1p1/abs2/z2, 10008308/art1p1/abs2/z3, 10008308/art1p1/abs2/z4, 10008308/art1p1/abs2/z5, 10008308/art1p1/abs2/z6, 10008308/art1p1/abs2/s1, 10008308/art1p1/abs4/z1, 10008308/art1p1/abs4/z2, 10008308/art1p1/abs4/z3, 10008308/art1p1/abs4/s1 -/
def eigenesGesetz (g : Gesetz) : Bool := g != .keines

/-- § 1 Abs 3: Ist das Verhältnis zur öffentlichen Hand ausgenommen? `gleichGuenstig`: Andere Vorschriften regeln die
Entgeltfortzahlung zwingend zumindest genauso günstig.
@key 10008308/art1p1/abs3/z1, 10008308/art1p1/abs3/z2, 10008308/art1p1/abs3/z3/lita, 10008308/art1p1/abs3/z3/litb, 10008308/art1p1/abs3/z3/litc, 10008308/art1p1/abs3/s1 -/
def oeffentlichAusgenommen (d : Arbeitgeber) (gleichGuenstig : Bool) : Bool :=
  match d with
  | .privat => false
  | .bund nurKvOderAbgb => !nurKvOderAbgb
  | .landOderGemeinde true => true
  | .landOderGemeinde false => gleichGuenstig
  | .stiftungDerGebietskoerperschaft => gleichGuenstig
  | .oeffentlicheJuristischePerson => gleichGuenstig

/-- § 1: Gilt das EFZG?
@key 10008308/art1p1/abs1 -/
def gilt (privatrechtlich : Bool) (g : Gesetz) (d : Arbeitgeber) (gleichGuenstig : Bool) : Bool :=
  privatrechtlich && !eigenesGesetz g && !oeffentlichAusgenommen d gleichGuenstig

/-! ### § 2: Kur, Arbeitsunfall, Betriebsübergang, Kalenderjahr -/

/-- § 2 Abs 2 und 7: Zählt ein Kur- oder Erholungsaufenthalt wie eine Krankheit? Ja, wenn ein Sozialversicherungsträger oder eine
andere genannte Stelle ihn auf ihre Rechnung bewilligt oder angeordnet hat (Zuzahlungen schaden nicht); auch ein
Kostenzuschuss von mindestens der halben Höchstbeitragsgrundlage je Tag genügt.
@key 10008308/art1p2/abs2, 10008308/art1p2/abs7 -/
def aufenthaltGleichgehalten (aufRechnungEinerStelle : Bool) (zuschussJeTagCent hoechstbeitragsgrundlageJeTagCent : Nat) : Bool :=
  aufRechnungEinerStelle || decide (hoechstbeitragsgrundlageJeTagCent ≤ 2 * zuschussJeTagCent)

/-- § 2 Abs 6: Ein solcher Aufenthalt wegen Arbeitsunfall oder Berufskrankheit zählt wie die Verhinderung nach Abs 5.
@key 10008308/art1p2/abs6 -/
def ursacheDesAufenthalts (wegenArbeitsunfallOderBerufskrankheit : Bool) : Ursache :=
  if wegenArbeitsunfallOderBerufskrankheit then .arbeitsunfallOderBerufskrankheit else .krankheit

/-- § 2 Abs 5 Satz 4: Bei mehreren gleichzeitigen Arbeitgebern gibt es den Anspruch nach Abs 5 nur gegen den, bei dem die
Verhinderung eingetreten ist; gegen die anderen Ansprüche nach Abs 1.
@key 10008308/art1p2/abs5/satz4 -/
def ursacheGegenueber (arbeitsunfall beiDiesemEingetreten : Bool) : Ursache :=
  if arbeitsunfall && beiDiesemEingetreten then .arbeitsunfallOderBerufskrankheit else .krankheit

/-- § 2 Abs 3a: Dienstzeit beim neuen Arbeitgeber in Monaten, wenn das Verhältnis durch einen Betriebsübergang gewechselt ist.
Die alte Zeit zählt nur, wenn alle vier Voraussetzungen vorliegen und der Übergang nach dem 1. Juni 1990 war (Art. 2 Abs 2).
@key 10008308/art1p2/abs3a/satz1, 10008308/art1p2/abs3a/z1, 10008308/art1p2/abs3a/z2, 10008308/art1p2/abs3a/z3, 10008308/art1p2/abs3a/z4, 10008308/art2/abs2 -/
def dienstzeitNachUebergang (uebergang : Datum) (durchUebergang anrechnungVereinbart : Bool) (unterbrechungTage : Nat)
    (vomArbeitnehmerBeendet : Bool) (alt neu : Nat) : Nat :=
  if durchUebergang && anrechnungVereinbart && decide (unterbrechungTage ≤ 60) && !vomArbeitnehmerBeendet &&
      Datum.lt ⟨1990, 6, 1⟩ uebergang then alt + neu else neu

/-- § 2 Abs 8 Satz 1: Kann die Dauer auf das Kalenderjahr umgestellt werden? Nur durch Kollektivvertrag oder eine
Betriebsvereinbarung nach § 97 Abs 1 Z 21 ArbVG.
@key 10008308/art1p2/abs8/satz1 -/
def kalenderjahrWirksam (quelle : UrlG.Antritt2.Form) : Bool :=
  quelle = .kollektivvertrag || quelle = .betriebsvereinbarung

/-- § 2 Abs 8 lit a: Wer im Kalenderjahr eintritt und dort weniger als sechs Monate beschäftigt ist, hat die halbe Dauer. In halben
Wochen (`wochen` volle Wochen).
@key 10008308/art1p2/abs8/lita -/
def halbeWochenEinheiten (wochen monateImEintrittsjahr : Nat) : Nat :=
  if monateImEintrittsjahr < 6 then wochen else 2 * wochen

/-- § 2 Abs 8 lit b: Kalenderjahr, in dem der höhere Anspruch erstmals gebührt, wie bei der Urlaubsumstellung.
@key 10008308/art1p2/abs8/litb -/
def jahrDesHoeherenAnspruchs (beginn : Datum) : Option Nat := UrlG.Antritt2.jahrDesHoeherenAusmasses beginn

/-- § 2 Abs 8 lit c: Anspruch im Umstellungszeitraum in Tagen als Bruch: ein voller Anspruch (`volleTage`) und ein aliquoter für
die Tage des Arbeitsjahres im Kalenderjahr vor der Umstellung, abzüglich schon bezahlter Tage.
@key 10008308/art1p2/abs8/litc/satz1, 10008308/art1p2/abs8/litc/satz2 -/
def anspruchUmstellung (volleTage tageImVorjahr bezahlteTage : Nat) : Nat × Nat :=
  (volleTage * (365 + tageImVorjahr) - bezahlteTage * 365, 365)

/-! ### § 3: Höhe -/

/-- Woher eine abweichende Regel kommt. -/
inductive Quelle where
  | arbeitsvertrag
  | arbeitsordnung
  | betriebsvereinbarung
  | kollektivvertrag
  deriving DecidableEq, Repr

/-- § 3 Abs 1 bis 3: Das fortzuzahlende Entgelt in Cent wird wie das Urlaubsentgelt bemessen: Zeitlohn ungekürzt, sonst das
regelmäßige Entgelt, das ohne die Verhinderung gebührt hätte; bei Leistungslohn der Durchschnitt (Abs 4).
@key 10008308/art1p3/abs1, 10008308/art1p3/abs2, 10008308/art1p3/abs3 -/
def fortzuzahlendesEntgeltCent (a : UrlG.Urlaubsentgelt.Entgeltart) : Nat := UrlG.Urlaubsentgelt.urlaubsentgelt a

/-- § 3 Abs 5: Von Abs 3 und 4 abweichend regeln, was als Entgelt gilt und wie es berechnet wird, darf nur ein Kollektivvertrag
nach § 18 Abs 4 ArbVG (`nach18Abs4`).
@key 10008308/art1p3/abs5/satz1, 10008308/art1p3/abs5/satz2 -/
def abweichendeBerechnungWirksam (nach18Abs4 : Bool) (q : Quelle) : Bool := nach18Abs4 && q = .kollektivvertrag

/-! ### § 4: Bestätigung und Kontrolle -/

/-- § 4 Abs 1 Satz 2: Die Bestätigung muss vermerken, dass dem Versicherungsträger eine Arbeitsunfähigkeitsanzeige mit Beginn,
voraussichtlicher Dauer und Ursache übermittelt wurde.
@key 10008308/art1p4/abs1/satz2 -/
def bestaetigungVollstaendig (beginnDauerUrsache vermerkUebermittlung : Bool) : Bool :=
  beginnDauerUrsache && vermerkUebermittlung

/-- § 4 Abs 2: Muss der Krankenversicherungsträger den Arbeitgeber sofort verständigen? Ja bei Gesundschreibung durch den
Kontrollarzt und wenn der Arbeitnehmer ohne wichtigen Grund zur Untersuchung nicht erscheint.
@key 10008308/art1p4/abs2 -/
def verstaendigungDurchTraeger (fuerArbeitsfaehigErklaert untersuchungVersaeumt wichtigerGrund : Bool) : Bool :=
  fuerArbeitsfaehigErklaert || (untersuchungVersaeumt && !wichtigerGrund)

/-- § 4 Abs 3: Bei einem Kur- oder Erholungsaufenthalt ist die Bescheinigung vor dem Antritt vorzulegen.
@key 10008308/art1p4/abs3 -/
def bescheinigungRechtzeitig (vorgelegt antritt : Datum) : Bool := Datum.lt vorgelegt antritt

/-- § 4 Abs 4: Tage des Krankenstands, für die der Anspruch verloren ist: die Tage der Säumnis bei Meldung oder Bescheinigung, und
die Dauer des Fernbleibens von der Untersuchung ohne wichtigen Grund.
@key 10008308/art1p4/abs4 -/
def verloreneTage (saeumnisTage untersuchungVersaeumtTage : Nat) (wichtigerGrund : Bool) : Nat :=
  saeumnisTage + (if wichtigerGrund then 0 else untersuchungVersaeumtTage)

/-! ### § 5: seit 1. Juli 2018 auch bei Einvernehmen -/

/-- § 20 Abs 11: § 5 in der neuen Fassung gilt für einvernehmliche Beendigungen, die das Verhältnis nach dem 30. Juni 2018
auflösen.
@key 10008308/art1p20/abs11 -/
def einvernehmlicheAufloesungErfasst (aufloesung : Datum) : Bool := Datum.lt ⟨2018, 6, 30⟩ aufloesung

/-! ### §§ 6 und 7: andere Regeln -/

/-- § 6: Darf eine Regel die Rechte aus diesem Gesetz aufheben oder beschränken? Arbeitsvertrag, Arbeitsordnung und
Betriebsvereinbarung nie, der Kollektivvertrag nur, soweit das Gesetz etwas anderes bestimmt (`gesetzErlaubt`).
@key 10008308/art1p6/t1 -/
def beschraenkungWirksam (q : Quelle) (gesetzErlaubt : Bool) : Bool := q = .kollektivvertrag && gesetzErlaubt

/-- § 7: Die Anspruchsdauer in Wochen, wenn eine andere Regel `andere` Wochen vorsieht: Eine längere bleibt, eine kürzere wirkt
nicht. Für die Dauer nach dem EFZG gelten seine Bestimmungen an Stelle der anderen (Satz 2); zusammengezählt wird nicht.
@key 10008308/art1p7/t1/satz1, 10008308/art1p7/t1/satz2 -/
def anspruchsDauerWochen (nachGesetz andere : Nat) : Nat := max nachGesetz andere

/-- § 20 Abs 7 Satz 2 und 3: Die Verlängerung durch das Gesetz von 2000 verlängert weder eine längere Dauer in Kollektivvertrag,
Betriebsvereinbarung oder Arbeitsvertrag noch die Gesamtdauer bei einem zusätzlichen Anspruch danach. `bisher` ist die
Gesamtdauer nach alter Rechtslage in Wochen.
@key 10008308/art1p20/abs7/satz2, 10008308/art1p20/abs7/satz3 -/
def gesamtDauerNach2000 (neu bisher : Nat) : Nat := max neu bisher

/-- § 20 Abs 10: § 2 Abs 1 in der geltenden Fassung gilt für Verhinderungen in Arbeitsjahren, die nach dem 30. Juni 2018
begonnen haben, auch für laufende ab Beginn dieses Jahres; bei Kalenderjahr-Vereinbarung nach dem 31. Dezember 2018.
@key 10008308/art1p20/abs10/satz1, 10008308/art1p20/abs10/satz2 -/
def neueDauerGilt (kalenderjahr : Bool) (jahresbeginn : Datum) : Bool :=
  Datum.lt (if kalenderjahr then ⟨2018, 12, 31⟩ else ⟨2018, 6, 30⟩) jahresbeginn

/-! ### Sätze -/

/-- Angestellte, Lehrlinge und Hausbesorger fallen nicht unter das EFZG; ein gewöhnlicher Arbeiter in der Privatwirtschaft
schon. -/
theorem ausgenommen_eigene_gesetze :
    gilt true .angestelltengesetz .privat false = false ∧ gilt true .berufsausbildungsgesetz .privat false = false ∧
    gilt true .hausbesorgergesetz .privat false = false ∧ gilt true .keines .privat false = true ∧
    gilt false .keines .privat false = false := by decide

/-- Die Gemeinde: bei behördlichen Aufgaben immer ausgenommen, sonst nur, wenn andere Vorschriften zumindest genauso günstig
sind. -/
theorem gemeinde :
    gilt true .keines (.landOderGemeinde true) false = false ∧
    gilt true .keines (.landOderGemeinde false) false = true ∧
    gilt true .keines (.landOderGemeinde false) true = false ∧
    gilt true .keines (.bund true) true = true := by decide

/-- Im Eintrittsjahr mit unter sechs Monaten gibt es die halbe Dauer. -/
theorem eintritt_im_kalenderjahr_halb (w m : Nat) (h : m < 6) : halbeWochenEinheiten w m = w := by
  simp [halbeWochenEinheiten, h]

/-- Die längere andere Regel wirkt, die kürzere nicht. -/
theorem laengere_bleibt :
    anspruchsDauerWochen 8 10 = 10 ∧ anspruchsDauerWochen 8 6 = 8 := by decide

/-- Die Gesamtdauer wird nicht länger: Wer früher 10 Wochen hatte, hat mit 8 gesetzlichen weiter 10, nicht 18. -/
theorem gesamtdauer_nicht_laenger : gesamtDauerNach2000 8 10 = 10 := by decide

/-- Die alte Zeit zählt nach einem Übergang nur mit Vereinbarung und ohne eigenes Ausscheiden. -/
theorem uebergang_beispiele :
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 0 false 120 12 = 132 ∧
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true false 0 false 120 12 = 12 ∧
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 61 false 120 12 = 12 ∧
    dienstzeitNachUebergang ⟨1990, 6, 1⟩ true true 0 false 120 12 = 12 := by decide

/-- Kein Vertrag kann die Rechte beschränken. -/
theorem vertrag_nie (e : Bool) : beschraenkungWirksam .arbeitsvertrag e = false := by cases e <;> rfl

/-- Kur auf Rechnung einer Stelle oder mit Zuschuss ab der halben Höchstbeitragsgrundlage; Arbeitsunfall nur gegenüber dem
Arbeitgeber, bei dem er geschah. -/
theorem kur_und_unfall_beispiele :
    aufenthaltGleichgehalten true 0 100 = true ∧ aufenthaltGleichgehalten false 50 100 = true ∧
    aufenthaltGleichgehalten false 49 100 = false ∧
    ursacheDesAufenthalts true = .arbeitsunfallOderBerufskrankheit ∧ ursacheDesAufenthalts false = .krankheit ∧
    ursacheGegenueber true true = .arbeitsunfallOderBerufskrankheit ∧ ursacheGegenueber true false = .krankheit ∧
    ursacheGegenueber false true = .krankheit := by decide

/-- Übergang und Kalenderjahr an den Grenzen: 60 Tage, 2. Juni 1990, sechs Monate. -/
theorem uebergang_und_kalenderjahr_grenzen :
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 60 false 120 12 = 132 ∧
    dienstzeitNachUebergang ⟨1990, 6, 2⟩ true true 0 false 120 12 = 132 ∧
    kalenderjahrWirksam .kollektivvertrag = true ∧ kalenderjahrWirksam .betriebsvereinbarung = true ∧
    kalenderjahrWirksam .einzelSchriftlich = false ∧ halbeWochenEinheiten 8 6 = 16 ∧ halbeWochenEinheiten 8 5 = 8 ∧
    anspruchUmstellung 30 184 10 = (12820, 365) := by decide

/-- Bestätigung, Verständigung, Bescheinigung und Verlust bei Säumnis. -/
theorem kontrolle_beispiele :
    bestaetigungVollstaendig true true = true ∧ bestaetigungVollstaendig true false = false ∧
    bestaetigungVollstaendig false true = false ∧
    verstaendigungDurchTraeger true false false = true ∧ verstaendigungDurchTraeger false true false = true ∧
    verstaendigungDurchTraeger false true true = false ∧ verstaendigungDurchTraeger false false false = false ∧
    bescheinigungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = true ∧ bescheinigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = false ∧
    bescheinigungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = false ∧
    verloreneTage 3 5 false = 8 ∧ verloreneTage 3 5 true = 3 := by decide

/-- Die Stichtage des § 20 Abs 10 und 11 und die Grenzen abweichender Regeln. -/
theorem stichtage_2018_und_abweichungen :
    einvernehmlicheAufloesungErfasst ⟨2018, 6, 30⟩ = false ∧ einvernehmlicheAufloesungErfasst ⟨2018, 7, 1⟩ = true ∧
    neueDauerGilt false ⟨2018, 6, 30⟩ = false ∧ neueDauerGilt false ⟨2018, 7, 1⟩ = true ∧
    neueDauerGilt true ⟨2018, 12, 31⟩ = false ∧ neueDauerGilt true ⟨2019, 1, 1⟩ = true ∧
    abweichendeBerechnungWirksam true .kollektivvertrag = true ∧ abweichendeBerechnungWirksam false .kollektivvertrag = false ∧
    abweichendeBerechnungWirksam true .arbeitsvertrag = false ∧
    beschraenkungWirksam .kollektivvertrag true = true ∧ beschraenkungWirksam .kollektivvertrag false = false ∧
    beschraenkungWirksam .betriebsvereinbarung true = false := by decide

/-- Stiftungen und andere juristische Personen öffentlichen Rechts: ausgenommen nur bei zumindest gleich günstigen Vorschriften. -/
theorem stiftung_und_juristische_person :
    gilt true .keines .stiftungDerGebietskoerperschaft false = true ∧
    gilt true .keines .stiftungDerGebietskoerperschaft true = false ∧
    gilt true .keines .oeffentlicheJuristischePerson false = true ∧
    gilt true .keines .oeffentlicheJuristischePerson true = false := by decide

end AustrianLawLean.EFZG.GeltungWiederholung1
