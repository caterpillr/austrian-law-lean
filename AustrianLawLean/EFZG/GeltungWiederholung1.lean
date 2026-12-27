import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.UrlG.Antritt2
import AustrianLawLean.UrlG.Urlaubsentgelt

/-!
# Wer hat Anspruch nach dem EFZG, Kur, Betriebsübergang, Kalenderjahr, Vorrang anderer Regeln (§§ 1 bis 7 und 20 EFZG)

Das EFZG gilt nicht für Angestellte und andere Arbeitnehmer mit eigenen Gesetzen; für Lehrlinge, Hausbesorger und
Hausgehilfen gelten einzelne seiner Bestimmungen über Verweise in deren Gesetzen. Dazu kommen Regeln, die `EFZG.Krankenstand`
und `EFZG.Meldung` noch nicht rechnen: Kuraufenthalte, Dienstzeiten nach einem Betriebsübergang, die Umstellung auf das
Kalenderjahr, die Bestätigung und die Kontrolle, und wann eine günstigere Regel gilt.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, EFZG (Gesetzesnummer `10008308`): Art. 1 § 1 (`NOR40123063`),
Art. 1 § 2 (`NOR40198617`), Art. 1 § 3 (`NOR12097391`), Art. 1 § 4 (`NOR12097392`), Art. 1 § 5 (`NOR40198615`), Art. 1 § 6
(`NOR12097394`), Art. 1 § 7 (`NOR40009474`), Art. 1 § 20 (`NOR40256375`), Art. 9 (`NOR40009477`), Art. 7 (`NOR12097414`),
Art. 2 (`NOR12161247`), Art. 11 (`NOR12161248`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Hausgehilfen- und Hausangestelltengesetz (Gesetzesnummer
`10008191`): § 11a (`NOR40009479`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, Hausbesorgergesetz (Gesetzesnummer `10008251`): § 14a
(`NOR40124806`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, BAG (Gesetzesnummer `10006276`): § 17a (`NOR40221643`).

**Befund:** Lehrlinge, Hausbesorger und Hausgehilfen bekommen aus dem EFZG nicht nichts: Ihre Gesetze erklären einzelne
Bestimmungen für anwendbar, jedes eine eigene Liste (`verweise_je_gesetz`).

**Befund:** Die halbe Dauer im Eintrittsjahr gilt nur, wenn Kollektivvertrag oder Betriebsvereinbarung sie vorsehen
(`eintritt_im_kalenderjahr_halb`).

Zitate:
* **Art. 1 § 1 Abs 3 EFZG:** „sofern auf diese Arbeitsverhältnisse gesetzliche oder dienst- und besoldungsrechtliche Vorschriften
  Anwendung finden, die den Anspruch auf Entgeltfortzahlung zwingend zumindest genauso günstig regeln wie dieses Bundesgesetz.“
* **Art. 1 § 2 Abs 8 lit a EFZG:** „Anspruch auf Entgeltfortzahlung nur bis zur Hälfte der in Abs. 1 und 5 genannten Dauer
  haben, sofern die Dauer des Arbeitsverhältnisses im Kalenderjahr des Eintritts weniger als sechs Monate beträgt;“
* **Art. 1 § 4 Abs 4 EFZG:** „so verliert er für die Dauer der Säumnis den Anspruch auf Entgelt.“
* **§ 11a HGHAG:** „Die Bestimmungen des § 2 Abs. 3, 5 zweiter Satz und 7, der §§ 4, 6 und 7 sowie des Abschnittes 2 des
  Entgeltfortzahlungsgesetzes (EFZG), BGBl. Nr. 399/1974, in der Fassung des Bundesgesetzes BGBl. I Nr. 44/2000 sind
  anzuwenden.“
* **§ 14a HbG:** „Die Bestimmungen des § 2 Abs. 3, 5 zweiter Satz und 7, der §§ 3, 4, 5, 6 und 7 sowie des Abschnittes 2 des
  Entgeltfortzahlungsgesetzes (EFZG), BGBl. Nr. 399/1974, sind anzuwenden.“
* **§ 17a Abs 7 BAG:** „Die Bestimmungen des Artikels I, Abschnitt 1, § 2 Abs. 7, der §§ 3, 4, 6 und 7 sowie Abschnitt 2
  Entgeltfortzahlungsgesetz (EFZG), sind anzuwenden.“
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
* § 1 Abs 4 nimmt die Verhältnisse nach HGHAG, Hausbesorgergesetz und BAG aus, „sofern die Artikel II, III und IV nicht anderes
  bestimmen“; diese Artikel ändern die drei Gesetze. Deren geltende Verweise (§ 11a HGHAG, § 14a HbG, § 17a Abs 7 BAG) werden
  als Liste der Bestimmungen geführt, ohne Rücksicht auf den Arbeitgeber (§ 1 Abs 3): Der Verweis gilt aus dem anderen Gesetz.
  Die Verweise beim BAG nennen die §§ 3, 4, 6 und 7 als Teil des Abschnitts 1.
* Die Stichtage des § 20 Abs 10 und 11 (1. Juli 2018) rechnen `fortzahlungAm` und `volleWochenKrankheitIm`; die Funktionen in
  `EFZG.Krankenstand` geben die geltende Fassung ohne Datum wieder.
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

-- Modultabelle: §§ 1 bis 7, 20 EFZG, § 11a HGHAG, § 14a HbG, § 17a BAG, OGH RS0008690 | `ausgenommen_eigene_gesetze`, `verweise_je_gesetz`, `eintritt_im_kalenderjahr_halb`, `gesamtdauer_nicht_laenger`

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

/-- Die Teile des EFZG, auf die die Gesetze des § 1 Abs 4 verweisen. -/
inductive Bestimmung where
  | paragraf2Abs3
  | paragraf2Abs5Satz2
  | paragraf2Abs7
  | paragraf3
  | paragraf4
  | paragraf5
  | paragraf6
  | paragraf7
  | abschnitt2
  deriving DecidableEq, Repr

/-- Wie weit das EFZG für ein Arbeitsverhältnis gilt. -/
inductive Reichweite where
  | ganz
  /-- nur die genannten Bestimmungen (Verweis im anderen Gesetz) -/
  | nurBestimmungen (liste : List Bestimmung)
  | nicht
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

/-- § 1 Abs 2: Ein Arbeitsverhältnis, das einem dieser Gesetze unterliegt, fällt nicht unter das EFZG.
@key 10008308/art1p1/abs2/z1, 10008308/art1p1/abs2/z2, 10008308/art1p1/abs2/z3, 10008308/art1p1/abs2/z4, 10008308/art1p1/abs2/z5, 10008308/art1p1/abs2/z6, 10008308/art1p1/abs2/s1 -/
def eigenesGesetz (g : Gesetz) : Bool :=
  g = .angestelltengesetz || g = .gutsangestelltengesetz || g = .journalistengesetz || g = .theaterarbeitsgesetz ||
  g = .landarbeitsgesetz || g = .heimarbeitsgesetz

/-- § 1 Abs 4: Die Verweise in HGHAG (§ 11a), Hausbesorgergesetz (§ 14a) und BAG (§ 17a Abs 7) auf Teile des EFZG; `none` bei
den anderen Gesetzen.
@key 10008308/art1p1/abs4/z1, 10008308/art1p1/abs4/z2, 10008308/art1p1/abs4/z3, 10008308/art1p1/abs4/s1 -/
def verwiesen (g : Gesetz) : Option (List Bestimmung) :=
  match g with
  | .hausgehilfenGesetz =>
    some [.paragraf2Abs3, .paragraf2Abs5Satz2, .paragraf2Abs7, .paragraf4, .paragraf6, .paragraf7, .abschnitt2]
  | .hausbesorgergesetz =>
    some [.paragraf2Abs3, .paragraf2Abs5Satz2, .paragraf2Abs7, .paragraf3, .paragraf4, .paragraf5, .paragraf6, .paragraf7,
      .abschnitt2]
  | .berufsausbildungsgesetz => some [.paragraf2Abs7, .paragraf3, .paragraf4, .paragraf6, .paragraf7, .abschnitt2]
  | _ => none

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

/-- § 1: Wie weit gilt das EFZG? Bei den Gesetzen des Abs 4 nur die Bestimmungen, auf die sie verweisen.
@key 10008308/art1p1/abs1 -/
def gilt (privatrechtlich : Bool) (g : Gesetz) (d : Arbeitgeber) (gleichGuenstig : Bool) : Reichweite :=
  if !privatrechtlich then .nicht
  else match verwiesen g with
    | some l => .nurBestimmungen l
    | none => if eigenesGesetz g || oeffentlichAusgenommen d gleichGuenstig then .nicht else .ganz

/-! ### § 2: Kur, Arbeitsunfall, Betriebsübergang, Kalenderjahr -/

/-- § 2 Abs 2 und 7: Zählt ein Kur- oder Erholungsaufenthalt wie eine Krankheit? Er muss der Erhaltung, Besserung oder
Wiederherstellung der Arbeitsfähigkeit dienen (`zurArbeitsfaehigkeit`) und von einem Sozialversicherungsträger oder einer
anderen genannten Stelle bewilligt oder angeordnet sein (`stelleBewilligt`). Er geht auf deren Rechnung
(`aufRechnungDerStelle`, Zuzahlungen schaden nicht), oder die Stelle gewährt einen Kostenzuschuss von mindestens der halben
Höchstbeitragsgrundlage je Tag.
@key 10008308/art1p2/abs2, 10008308/art1p2/abs7 -/
def aufenthaltGleichgehalten (zurArbeitsfaehigkeit stelleBewilligt aufRechnungDerStelle : Bool)
    (zuschussJeTagCent hoechstbeitragsgrundlageJeTagCent : Nat) : Bool :=
  zurArbeitsfaehigkeit && stelleBewilligt &&
  (aufRechnungDerStelle || decide (hoechstbeitragsgrundlageJeTagCent ≤ 2 * zuschussJeTagCent))

/-- § 2 Abs 6: Ein solcher Aufenthalt wegen Arbeitsunfall oder Berufskrankheit zählt wie die Verhinderung nach Abs 5.
@key 10008308/art1p2/abs6 -/
def ursacheDesAufenthalts (wegenArbeitsunfallOderBerufskrankheit : Bool) : Ursache :=
  if wegenArbeitsunfallOderBerufskrankheit then .arbeitsunfallOderBerufskrankheit else .krankheit

/-- § 2 Abs 5 Satz 4: Wer gleichzeitig bei mehreren Arbeitgebern beschäftigt ist, hat den Anspruch nach Abs 5 nur gegen den, bei
dem die Verhinderung eingetreten ist; gegen die anderen Ansprüche nach Abs 1. Bei nur einem Arbeitgeber wirkt der Satz nicht.
@key 10008308/art1p2/abs5/satz4 -/
def ursacheGegenueber (mehrereArbeitgeber arbeitsunfall beiDiesemEingetreten : Bool) : Ursache :=
  if arbeitsunfall && (!mehrereArbeitgeber || beiDiesemEingetreten) then .arbeitsunfallOderBerufskrankheit else .krankheit

/-- § 2 Abs 3a: Dienstzeit beim neuen Arbeitgeber in Monaten, wenn das Verhältnis durch einen Betriebsübergang gewechselt ist.
Die alte Zeit zählt nur, wenn alle vier Voraussetzungen vorliegen und der Übergang nach dem Inkrafttreten am 1. Juni 1990
erfolgte (Art. 2 Abs 2; ein Übergang am 1. Juni liegt danach). `schaedlichBeendet`: durch Kündigung des Arbeitnehmers, Austritt
ohne wichtigen Grund oder verschuldete Entlassung (ein berechtigter Austritt schadet nicht).
@key 10008308/art1p2/abs3a/satz1, 10008308/art1p2/abs3a/z1, 10008308/art1p2/abs3a/z2, 10008308/art1p2/abs3a/z3, 10008308/art1p2/abs3a/z4, 10008308/art2/abs2 -/
def dienstzeitNachUebergang (uebergang : Datum) (durchUebergang anrechnungVereinbart : Bool) (unterbrechungTage : Nat)
    (schaedlichBeendet : Bool) (alt neu : Nat) : Nat :=
  if durchUebergang && anrechnungVereinbart && decide (unterbrechungTage ≤ 60) && !schaedlichBeendet &&
      Datum.le ⟨1990, 6, 1⟩ uebergang then alt + neu else neu

/-- § 2 Abs 8 Satz 1: Kann die Dauer auf das Kalenderjahr umgestellt werden? Nur durch Kollektivvertrag oder eine
Betriebsvereinbarung nach § 97 Abs 1 Z 21 ArbVG.
@key 10008308/art1p2/abs8/satz1 -/
def kalenderjahrWirksam (quelle : UrlG.Antritt2.Form) : Bool :=
  quelle = .kollektivvertrag || quelle = .betriebsvereinbarung

/-- § 2 Abs 8 lit a: Wer im Kalenderjahr eintritt und dort weniger als sechs Monate beschäftigt ist, hat die halbe Dauer. In halben
Wochen (`wochen` volle Wochen). Nur wenn die Vereinbarung das vorsieht, sonst `none`.
@key 10008308/art1p2/abs8/lita -/
def halbeWochenEinheiten (vereinbarungSiehtVor : Bool) (wochen monateImEintrittsjahr : Nat) : Option Nat :=
  if vereinbarungSiehtVor then some (if monateImEintrittsjahr < 6 then wochen else 2 * wochen) else none

/-- § 2 Abs 8 lit b: Kalenderjahr, in dem der höhere Anspruch erstmals gebührt, wie bei der Urlaubsumstellung. Nur wenn die
Vereinbarung das vorsieht.
@key 10008308/art1p2/abs8/litb -/
def jahrDesHoeherenAnspruchs (vereinbarungSiehtVor : Bool) (beginn : Datum) : Option Nat :=
  UrlG.Antritt2.jahrDesHoeherenAusmasses vereinbarungSiehtVor beginn

/-- § 2 Abs 8 lit c: Anspruch im Umstellungszeitraum in Tagen als Bruch: ein voller Anspruch (`volleTage`) und ein aliquoter für
die Tage des Arbeitsjahres im Kalenderjahr vor der Umstellung, abzüglich schon bezahlter Tage. `none`: mehr als 366 Tage sind
nicht möglich.
@key 10008308/art1p2/abs8/litc/satz1, 10008308/art1p2/abs8/litc/satz2 -/
def anspruchUmstellung (volleTage tageImVorjahr bezahlteTage : Nat) : Option (Nat × Nat) :=
  if tageImVorjahr ≤ 366 then some (volleTage * (365 + tageImVorjahr) - bezahlteTage * 365, 365) else none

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

/-- § 3 Abs 5: Welche Leistungen als Entgelt gelten, darf nur ein Kollektivvertrag nach § 18 Abs 4 ArbVG (`nach18Abs4`) abweichend
regeln (Satz 1); die Berechnungsart von Abs 3 und 4 jeder Kollektivvertrag (Satz 2; gleich gebaut wie § 6 Abs 5 UrlG, dazu
RS0077541).
@key 10008308/art1p3/abs5/satz1, 10008308/art1p3/abs5/satz2 -/
def abweichendeRegelungWirksam (g : UrlG.Antritt2.Gegenstand) (nach18Abs4 : Bool) (q : Quelle) : Bool :=
  match g with
  | .entgeltbegriff => nach18Abs4 && q = .kollektivvertrag
  | .berechnungsart => q = .kollektivvertrag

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

/-- § 4 Abs 3: Bei einem Kur- oder Erholungsaufenthalt ist die Bescheinigung vor dem Antritt vorzulegen. Am selben Tag kann sie vor
der Abreise liegen: `offen`. `none`: ungültiges Datum.
@key 10008308/art1p4/abs3 -/
def bescheinigungRechtzeitig (vorgelegt antritt : Datum) : Option Wertung :=
  if vorgelegt.gueltig && antritt.gueltig then
    some (if Datum.lt vorgelegt antritt then .ja else if Datum.lt antritt vorgelegt then .nein else .offen)
  else none

/-- § 4 Abs 4: Tage des Krankenstands, für die der Anspruch verloren ist: die Tage der Säumnis bei Meldung oder Bescheinigung und
die Tage des Fernbleibens von der Untersuchung ohne wichtigen Grund. `ueberschneidungTage` sind die Tage, die in beiden
Zeiträumen liegen; sie zählen einmal. `none`: die Überschneidung ist größer als einer der Zeiträume.
@key 10008308/art1p4/abs4 -/
def verloreneTage (saeumnisTage untersuchungVersaeumtTage ueberschneidungTage : Nat) (wichtigerGrund : Bool) : Option Nat :=
  if ueberschneidungTage ≤ saeumnisTage && ueberschneidungTage ≤ untersuchungVersaeumtTage then
    some (if wichtigerGrund then saeumnisTage else saeumnisTage + (untersuchungVersaeumtTage - ueberschneidungTage))
  else none

/-! ### § 5: seit 1. Juli 2018 auch bei Einvernehmen -/

/-- § 20 Abs 11: § 5 in der neuen Fassung gilt für einvernehmliche Beendigungen, die das Verhältnis nach dem 30. Juni 2018
auflösen.
@key 10008308/art1p20/abs11 -/
def einvernehmlicheAufloesungErfasst (aufloesung : Datum) : Bool := Datum.lt ⟨2018, 6, 30⟩ aufloesung

/-- § 5 und § 20 Abs 11: Die Fortzahlung nach dem Ende am Tag `aufloesung`. Eine einvernehmliche Beendigung im Krankenstand vor dem
1. Juli 2018 regelt § 5 in der früheren Fassung nicht (`nichtGeregelt`); sonst wie `EFZG.Krankenstand.fortzahlungNachEfzg`.
`none`: ungültiges Datum. -/
def fortzahlungAm (aufloesung : Datum) (b : EFZG.Krankenstand.Beendigung) : Option EFZG.Krankenstand.Fortzahlung :=
  if aufloesung.gueltig then
    some (if b = .einvernehmlich true && !einvernehmlicheAufloesungErfasst aufloesung then .nichtGeregelt
      else EFZG.Krankenstand.fortzahlungNachEfzg b)
  else none

/-! ### §§ 6 und 7: andere Regeln -/

/-- § 6: Darf eine Regel die Rechte aus diesem Gesetz aufheben oder beschränken? Arbeitsvertrag und Arbeitsordnung nie. Der
Kollektivvertrag nur, soweit das Gesetz etwas anderes bestimmt, die Betriebsvereinbarung nur mit der Regel, die § 2 Abs 8 ihr
ausdrücklich erlaubt (Kalenderjahr samt halber Dauer). `gesetzErlaubt`: Das EFZG lässt genau diese Beschränkung zu.
@key 10008308/art1p6/t1 -/
def beschraenkungWirksam (q : Quelle) (gesetzErlaubt : Bool) : Bool :=
  (q = .kollektivvertrag || q = .betriebsvereinbarung) && gesetzErlaubt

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

/-- § 2 Abs 1 in der Fassung seit 2018 (§ 20 Abs 10): volle Wochen bei Krankheit im Arbeitsjahr (oder Kalenderjahr), das am
`jahresbeginn` begann. `none`: ungültiges Datum oder ein früheres Jahr (die Dauer der früheren Fassung ist nicht modelliert). -/
def volleWochenKrankheitIm (kalenderjahr : Bool) (jahresbeginn : Datum) (dienstjahre : Nat) : Option Nat :=
  if jahresbeginn.gueltig && neueDauerGilt kalenderjahr jahresbeginn then some (EFZG.Krankenstand.volleWochenKrankheit dienstjahre)
  else none

/-! ### Sätze -/

/-- Angestellte fallen nicht unter das EFZG, ein gewöhnlicher Arbeiter in der Privatwirtschaft ganz; Lehrlinge, Hausbesorger und
Hausgehilfen nur mit den verwiesenen Bestimmungen. -/
theorem ausgenommen_eigene_gesetze :
    gilt true .angestelltengesetz .privat false = .nicht ∧ gilt true .keines .privat false = .ganz ∧
    gilt false .keines .privat false = .nicht ∧ gilt false .berufsausbildungsgesetz .privat false = .nicht := by decide

/-- Jedes Gesetz des Abs 4 verweist auf seine eigene Liste; § 5 nennt nur das Hausbesorgergesetz, § 3 nicht das HGHAG. -/
theorem verweise_je_gesetz :
    gilt true .berufsausbildungsgesetz .privat false =
      .nurBestimmungen [.paragraf2Abs7, .paragraf3, .paragraf4, .paragraf6, .paragraf7, .abschnitt2] ∧
    gilt true .hausbesorgergesetz .privat false = .nurBestimmungen
      [.paragraf2Abs3, .paragraf2Abs5Satz2, .paragraf2Abs7, .paragraf3, .paragraf4, .paragraf5, .paragraf6, .paragraf7,
        .abschnitt2] ∧
    gilt true .hausgehilfenGesetz (.landOderGemeinde true) true = .nurBestimmungen
      [.paragraf2Abs3, .paragraf2Abs5Satz2, .paragraf2Abs7, .paragraf4, .paragraf6, .paragraf7, .abschnitt2] ∧
    verwiesen .angestelltengesetz = none ∧ eigenesGesetz .heimarbeitsgesetz = true ∧
    eigenesGesetz .berufsausbildungsgesetz = false := by decide

/-- Die Gemeinde: bei behördlichen Aufgaben immer ausgenommen, sonst nur, wenn andere Vorschriften zumindest genauso günstig
sind. -/
theorem gemeinde :
    gilt true .keines (.landOderGemeinde true) false = .nicht ∧
    gilt true .keines (.landOderGemeinde false) false = .ganz ∧
    gilt true .keines (.landOderGemeinde false) true = .nicht ∧
    gilt true .keines (.bund true) true = .ganz := by decide

/-- Sieht die Vereinbarung die halbe Dauer vor, gibt es sie im Eintrittsjahr mit unter sechs Monaten; ohne Vereinbarung sagt
die Regel nichts. -/
theorem eintritt_im_kalenderjahr_halb (w m : Nat) (h : m < 6) :
    halbeWochenEinheiten true w m = some w ∧ halbeWochenEinheiten false w m = none := by
  simp [halbeWochenEinheiten, h]

/-- Die längere andere Regel wirkt, die kürzere nicht. -/
theorem laengere_bleibt :
    anspruchsDauerWochen 8 10 = 10 ∧ anspruchsDauerWochen 8 6 = 8 := by decide

/-- Die Gesamtdauer wird nicht länger: Wer früher 10 Wochen hatte, hat mit 8 gesetzlichen weiter 10, nicht 18. -/
theorem gesamtdauer_nicht_laenger : gesamtDauerNach2000 8 10 = 10 := by decide

/-- Die alte Zeit zählt nach einem Übergang nur mit Vereinbarung und ohne schädliches Ende; der Tag des Inkrafttretens zählt. -/
theorem efzg_uebergang_beispiele :
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 0 false 120 12 = 132 ∧
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true false 0 false 120 12 = 12 ∧
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 61 false 120 12 = 12 ∧
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 0 true 120 12 = 12 ∧
    dienstzeitNachUebergang ⟨1990, 6, 1⟩ true true 0 false 120 12 = 132 ∧
    dienstzeitNachUebergang ⟨1990, 5, 31⟩ true true 0 false 120 12 = 12 := by decide

/-- Arbeitsvertrag und Arbeitsordnung können die Rechte nicht beschränken; Kollektivvertrag und Betriebsvereinbarung nur, wo das
Gesetz das zulässt (bei der Betriebsvereinbarung § 2 Abs 8). -/
theorem vertrag_nie (e : Bool) : beschraenkungWirksam .arbeitsvertrag e = false ∧
    beschraenkungWirksam .arbeitsordnung e = false := by cases e <;> exact ⟨rfl, rfl⟩

/-- Kur zur Arbeitsfähigkeit, von einer Stelle bewilligt, auf ihre Rechnung oder mit Zuschuss ab der halben
Höchstbeitragsgrundlage; der Arbeitsunfall zählt bei mehreren Arbeitgebern nur gegenüber dem, bei dem er geschah. -/
theorem kur_und_unfall_beispiele :
    aufenthaltGleichgehalten true true true 0 100 = true ∧ aufenthaltGleichgehalten true true false 50 100 = true ∧
    aufenthaltGleichgehalten true true false 49 100 = false ∧ aufenthaltGleichgehalten false true true 0 100 = false ∧
    aufenthaltGleichgehalten true false true 100 100 = false ∧
    ursacheDesAufenthalts true = .arbeitsunfallOderBerufskrankheit ∧ ursacheDesAufenthalts false = .krankheit ∧
    ursacheGegenueber true true true = .arbeitsunfallOderBerufskrankheit ∧ ursacheGegenueber true true false = .krankheit ∧
    ursacheGegenueber false true false = .arbeitsunfallOderBerufskrankheit ∧ ursacheGegenueber true false true = .krankheit := by
  decide

/-- Übergang und Kalenderjahr an den Grenzen: 60 Tage, 2. Juni 1990, sechs Monate. -/
theorem uebergang_und_kalenderjahr_grenzen :
    dienstzeitNachUebergang ⟨2020, 1, 1⟩ true true 60 false 120 12 = 132 ∧
    dienstzeitNachUebergang ⟨1990, 6, 2⟩ true true 0 false 120 12 = 132 ∧
    kalenderjahrWirksam .kollektivvertrag = true ∧ kalenderjahrWirksam .betriebsvereinbarung = true ∧
    kalenderjahrWirksam .einzelSchriftlich = false ∧ halbeWochenEinheiten true 8 6 = some 16 ∧
    halbeWochenEinheiten true 8 5 = some 8 ∧ anspruchUmstellung 30 184 10 = some (12820, 365) ∧
    anspruchUmstellung 30 366 0 = some (21930, 365) ∧ anspruchUmstellung 30 367 0 = none ∧
    jahrDesHoeherenAnspruchs true ⟨2026, 3, 1⟩ = some 2026 ∧ jahrDesHoeherenAnspruchs false ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Bestätigung, Verständigung, Bescheinigung und Verlust bei Säumnis: Überschneidende Tage zählen einmal (Säumnis Tag 1 bis 3,
Fernbleiben Tag 2 bis 6, also 2 gemeinsame: 6 Tage, nicht 8). -/
theorem efzg_kontrolle_beispiele :
    bestaetigungVollstaendig true true = true ∧ bestaetigungVollstaendig true false = false ∧
    bestaetigungVollstaendig false true = false ∧
    verstaendigungDurchTraeger true false false = true ∧ verstaendigungDurchTraeger false true false = true ∧
    verstaendigungDurchTraeger false true true = false ∧ verstaendigungDurchTraeger false false false = false ∧
    bescheinigungRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    bescheinigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    bescheinigungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    bescheinigungRechtzeitig ⟨2026, 2, 30⟩ ⟨2026, 3, 2⟩ = none ∧
    verloreneTage 3 5 2 false = some 6 ∧ verloreneTage 3 5 0 false = some 8 ∧ verloreneTage 3 5 2 true = some 3 ∧
    verloreneTage 3 5 4 false = none ∧ verloreneTage 5 3 4 false = none := by decide

/-- Die Stichtage des § 20 Abs 10 und 11 und die Grenzen abweichender Regeln. -/
theorem stichtage_2018_und_abweichungen :
    einvernehmlicheAufloesungErfasst ⟨2018, 6, 30⟩ = false ∧ einvernehmlicheAufloesungErfasst ⟨2018, 7, 1⟩ = true ∧
    fortzahlungAm ⟨2018, 6, 30⟩ (.einvernehmlich true) = some .nichtGeregelt ∧
    fortzahlungAm ⟨2018, 7, 1⟩ (.einvernehmlich true) = some .bleibtBestehen ∧
    fortzahlungAm ⟨2018, 6, 30⟩ (.kuendigungDurchArbeitgeber true) = some .bleibtBestehen ∧
    fortzahlungAm ⟨2018, 2, 30⟩ .zeitablauf = none ∧
    neueDauerGilt false ⟨2018, 6, 30⟩ = false ∧ neueDauerGilt false ⟨2018, 7, 1⟩ = true ∧
    neueDauerGilt true ⟨2018, 12, 31⟩ = false ∧ neueDauerGilt true ⟨2019, 1, 1⟩ = true ∧
    volleWochenKrankheitIm false ⟨2018, 7, 1⟩ 1 = some 8 ∧ volleWochenKrankheitIm false ⟨2018, 6, 30⟩ 1 = none ∧
    volleWochenKrankheitIm true ⟨2019, 2, 30⟩ 1 = none ∧
    abweichendeRegelungWirksam .entgeltbegriff true .kollektivvertrag = true ∧
    abweichendeRegelungWirksam .entgeltbegriff false .kollektivvertrag = false ∧
    abweichendeRegelungWirksam .berechnungsart false .kollektivvertrag = true ∧
    abweichendeRegelungWirksam .berechnungsart true .arbeitsvertrag = false ∧
    abweichendeRegelungWirksam .entgeltbegriff true .arbeitsvertrag = false ∧
    beschraenkungWirksam .kollektivvertrag true = true ∧ beschraenkungWirksam .kollektivvertrag false = false ∧
    beschraenkungWirksam .betriebsvereinbarung true = true ∧ beschraenkungWirksam .betriebsvereinbarung false = false := by
  decide

/-- Stiftungen und andere juristische Personen öffentlichen Rechts: ausgenommen nur bei zumindest gleich günstigen Vorschriften. -/
theorem stiftung_und_juristische_person :
    gilt true .keines .stiftungDerGebietskoerperschaft false = .ganz ∧
    gilt true .keines .stiftungDerGebietskoerperschaft true = .nicht ∧
    gilt true .keines .oeffentlicheJuristischePerson false = .ganz ∧
    gilt true .keines .oeffentlicheJuristischePerson true = .nicht := by decide

/-- Ein eigenes Gesetz (§ 1 Abs 2) haben genau die ersten sechs Gruppen. -/
theorem eigene_gesetze :
    [Gesetz.angestelltengesetz, .gutsangestelltengesetz, .journalistengesetz, .theaterarbeitsgesetz, .landarbeitsgesetz,
      .heimarbeitsgesetz, .hausgehilfenGesetz, .hausbesorgergesetz, .berufsausbildungsgesetz, .keines].map eigenesGesetz =
    [true, true, true, true, true, true, false, false, false, false] := by decide

/-- Die Überschneidung darf so lang sein wie die kürzere der beiden Säumnisse. -/
theorem ueberschneidung_vollstaendig :
    verloreneTage 3 5 3 false = some 5 ∧ verloreneTage 5 3 3 false = some 5 := by decide

end AustrianLawLean.EFZG.GeltungWiederholung1
