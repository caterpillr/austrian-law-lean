import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Beiträge ohne Entgelt und Sonderfälle (§ 7, § 6 Abs 1 bis 4 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 6 (`NOR40268888`), § 7 (`NOR40268889`).

Zitate:
* **§ 7 BMSVG** (`NOR40268889`):
  * § 7 Abs 1 Satz 1: „Der Arbeitnehmer hat für die Dauer des jeweiligen Präsenz- oder Ausbildungsdienstes nach den §§ 19, 37 bis 39 des Wehrgesetzes 2001 – WG 2001, BGBl. I Nr. 146, bei weiterhin aufrechtem Arbeitsverhältnis Anspruch auf eine Beitragsleistung durch den Arbeitgeber in Höhe von 1,53 vH der fiktiven Bemessungsgrundlage in Höhe des Kinderbetreuungsgeldes gemäß § 3 Abs. 1 des Kinderbetreuungsgeldgesetzes (KBGG), BGBl. I Nr. 103/2001 in der Fassung vor dem BGBl. I Nr. 53/2016.“
  * § 7 Abs 1 Satz 2: „Dies gilt nicht für den zwölf Monate übersteigenden Teil eines Wehrdienstes als Zeitsoldat gemäß § 19 Abs. 1 Z 5 WG 2001, eines Auslandseinsatzpräsenzdienstes gemäß § 19 Abs. 1 Z 9 WG 2001 oder eines Ausbildungsdienstes.“
  * § 7 Abs 1 Satz 3: „In den Fällen des § 19 Abs. 1 Z 6, 8 und 9 WG 2001 hat der Arbeitnehmer für einen zwölf Monate übersteigenden Teil Anspruch auf eine Beitragsleistung durch den Bund in derselben Höhe; die Beiträge sind vom Bund im Wege der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau in die BV-Kasse seines bisherigen Arbeitgebers zu leisten.“
  * § 7 Abs 2: „Der Arbeitnehmer hat für die Dauer des jeweiligen Zivildienstes nach § 6a sowie für die Dauer des Auslandsdienstes nach § 12b ZDG bei weiterhin aufrechtem Arbeitsverhältnis Anspruch auf eine Beitragsleistung durch den Arbeitgeber in Höhe von 1,53 vH der fiktiven Bemessungsgrundlage nach Abs. 1 erster Satz.“
  * § 7 Abs 3 Satz 1: „Für die Dauer eines Anspruchs auf Krankengeld nach dem ASVG hat der Arbeitnehmer bei weiterhin aufrechtem Arbeitsverhältnis Anspruch auf eine Beitragsleistung durch den Arbeitgeber in Höhe von 1,53 vH einer fiktiven Bemessungsgrundlage.“
  * § 7 Abs 3 Satz 2: „Diese richtet sich nach der Hälfte des für den Kalendermonat vor Eintritt des Versicherungsfalles gebührenden Entgelts.“
  * § 7 Abs 3 Satz 3: „Sonderzahlungen sind bei der Festlegung der fiktiven Bemessungsgrundlage außer Acht zu lassen.“
  * § 7 Abs 4 Satz 1: „Für die Dauer eines Anspruchs auf Wochengeld oder auf Sonderwochengeld nach dem ASVG hat die Arbeitnehmerin bei weiterhin aufrechtem Arbeitsverhältnis Anspruch auf eine Beitragsleistung durch den Arbeitgeber in Höhe von 1,53 vH einer fiktiven Bemessungsgrundlage in Höhe eines Monatsentgeltes, berechnet nach dem in den letzten drei Kalendermonaten vor dem Versicherungsfall der Mutterschaft (§ 120 Abs. 1 Z 3 ASVG) gebührenden Entgelt, einschließlich anteiliger Sonderzahlungen, es sei denn, diese sind für die Dauer des Wochengeldbezuges (Anm. 1) fortzuzahlen.“
  * § 7 Abs 4 Satz 2: „Bei einem neuerlichen Eintritt eines Beschäftigungsverbotes nach § 3 des Mutterschutzgesetzes 1979 (MSchG), BGBl. Nr. 221,“
  * § 7 Abs 4 Z 1: „unmittelbar im Anschluss an eine vorherige Karenz nach dem MSchG im selben Arbeitsverhältnis oder“
  * § 7 Abs 4 Z 2: „nach einer Beschäftigung im selben Arbeitsverhältnis zwischen einer Karenz und dem neuerlichen Beschäftigungsverbot nach dem MSchG, die kürzer als drei Kalendermonate dauert,“
  * § 7 Abs 4 Z 3: „nach einer Beschäftigung in einem Arbeitsverhältnis, das nach der Beendigung des karenzierten Arbeitsverhältnisses und vor dem neuerlichen Beschäftigungsverbot begründet worden ist, die kürzer als drei Kalendermonate dauert,“
  * § 7 Abs 4 Schlussteil: „ist als Bemessungsgrundlage das für den Kalendermonat vor dem Beschäftigungsverbot, das dieser Karenz unmittelbar vorangegangen ist, gebührende Monatsentgelt (berechnet nach dem ersten Satz), im Fall der Z 3 das für den letzten Kalendermonat vor dem Eintritt des neuerlichen Beschäftigungsverbotes gebührende volle Monatsentgelt heranzuziehen.“
  * § 7 Abs 5: „Für Zeiten des Kinderbetreuungsgeldbezuges hat der Arbeitnehmer oder der ehemalige Arbeitnehmer, wenn der Zeitraum zwischen dem Beginn des Kinderbetreuungsgeldbezuges und dem Ende des letzten diesem Bundesgesetz (oder gleichartigen österreichischen bundesgesetzlichen Rechtsvorschriften) unterliegenden Arbeitsverhältnis nicht mehr als drei Jahre beträgt, Anspruch auf eine Beitragsleistung zu Lasten des FLAF in Höhe von 1,53 vH des jeweils nach dem KBGG bezogenen Tagesbetrages an Kinderbetreuungsgeld.“
  * § 7 Abs 6 Satz 1: „Für die Dauer einer Freistellung gegen Entfall des Entgelts nach den §§ 14a oder 14b AVRAG oder einer Pflegekarenz nach § 14c AVRAG hat der/die Arbeitnehmer/in Anspruch auf eine Beitragsleistung zu Lasten des Bundes in Höhe von 1,53 vH der fiktiven Bemessungsgrundlage in Höhe des Kinderbetreuungsgeldes gemäß § 5b Abs. 1 KBGG in der Fassung vor dem BGBl. I Nr. 53/2016.“
  * § 7 Abs 7 Satz 1: „Der jeweils zuständige Träger der Krankenversicherung hat die Beiträge nach Abs. 5 und 6 ohne gesonderten Antrag des Arbeitnehmers oder des ehemaligen Arbeitnehmers an die BV-Kasse, bei einem ehemaligen Arbeitnehmer an die BV-Kasse seines letzten Arbeitgebers, die Urlaubs- und Abfertigungskasse hat die Beiträge nach Abs. 5 und 6 ohne gesonderten Antrag des Arbeitnehmers oder des ehemaligen Arbeitnehmers in ihrem Zuständigkeitsbereich an die Betriebliche Vorsorgekasse nach § 33b BUAG zu leisten.“
  * § 7 Abs 7 Satz 2: „Bei einer Rückforderung von Kinderbetreuungsgeld nach dem KBGG sind für denselben Zeitraum auch die nach Abs. 5 geleisteten Beiträge vom Arbeitnehmer oder vom ehemaligen Arbeitnehmer zurückzufordern und an den FLAF zu überweisen.“
  * § 7 Abs 8 Satz 1: „Für die Einhebung der Beiträge nach Abs. 1 bis 6 ist § 6 Abs. 1 bis 3 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Texte zu § 6 stehen
in `BMSVG.Abfertigung` (§ 6 Abs 1) und im RIS (`NOR40268888`).

Der Betrag des Kinderbetreuungsgeldes in den beiden Verweisen „in der Fassung vor dem BGBl. I
Nr. 53/2016“: § 3 Abs 1 KBGG 14,53 Euro täglich, § 5b Abs 1 KBGG
26,6 Euro täglich (abgefragt am 27. Dezember 2026, Fassungen vom 28. Februar 2016 und 2017).

## Übergangsregeln

* § 73 Abs 39: § 7 Abs 4 in der Fassung BGBl. I Nr. 64/2024 gilt für Versicherungsfälle nach dem 31.
  August 2022; lag der Zeitpunkt vor der Kundmachung (4. Juli 2024), nur bei einem nach § 800 Abs 2
  ASVG bewilligten Antrag. Sonst gibt das Modell `offen`.
* § 73 Abs 41: § 7 Abs 6a (Bildungskarenz) ist mit Ende des 31. März 2025 aufgehoben, gilt aber für
  bis dahin vereinbarte Bildungskarenzen mit Weiterbildungsgeld nach § 81 Abs 19 AlVG weiter.
* § 73 Abs 36: § 7 in der Fassung BGBl. I Nr. 71/2021 ab 1. Jänner 2020.
* § 73 Abs 31: Für Geburten vor dem 1. März 2017 gilt § 7 Abs 5 alt (nicht modelliert, `offen`).
* § 73 Abs 23: § 7 Abs 6 für Freistellungen, die nach dem 31. Dezember 2013 beginnen (davor `offen`).
* § 73 Abs 41: § 6 Abs 4 erster Satz in der geltenden Fassung ab 1. April 2025 (davor `offen`).

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Normsuche `BMSVG §7`: 0 Treffer. Volltextsuche der
Entscheidungstexte `Mitarbeitervorsorge Beitrag Wochengeld` beim VwGH: 0 Treffer. Zu § 6:

* OGH **RS0130236** (`ECLI:AT:OGH0002:2015:RS0130236`, 9ObA65/15x; 2015-07-29): »Entrichtet der
  Arbeitgeber zu Unrecht Beiträge nach § 6 BMSVG für einen Arbeitnehmer, ist eine Rückforderung von
  diesem zumindest dann ausgeschlossen, wenn dem Arbeitnehmer eine Leistung der BV-Kasse nicht
  zugeflossen ist und er auch keine Verfügung iSd § 17 BMSVG getroffen hat, weil der Arbeitnehmer in
  diesem Fall nicht bereichert sein kann.«
* OGH **RS0130779** (`ECLI:AT:OGH0002:2016:RS0130779`, 9ObA30/16a; 2016-05-25): Bei erneutem
  Arbeitsverhältnis beim selben Arbeitgeber binnen zwölf Monaten beginnt die Beitragspflicht mit dem
  ersten Tag, unabhängig von der Dauer der beiden Arbeitsverhältnisse.
* OGH **RS0125125** (`ECLI:AT:OGH0002:2009:RS0125125`, 8ObS5/09g; 2009-07-30): zu § 6 Abs 3 Satz 2
  und § 13d IESG.
* OGH **RS0128627** (`ECLI:AT:OGH0002:2013:RS0128627`, 9ObA26/12g; 2013-01-29): zu § 6 Abs 3
  Satz 2 und gemeinsamer Klage.

## Spannungen

### § 6 Abs 3 Satz 2: Arbeitgeber (Bund)
**Art:** Höchstgericht
Der Wortlaut spricht vom „Arbeitgeber (Bund)“. Der OGH wendet den Satz auf private Arbeitgeber an:
RS0125125 sagt, § 6 Abs 3 Satz 2 verschaffe einem Arbeitnehmer in der Insolvenz des Arbeitgebers
keinen Anspruch auf Insolvenz-Entgelt, wenn sein Anspruch weder auf einem rechtskräftigen Urteil noch
auf einem Vergleich beruht. Ob der Satz außerhalb des Bundes gilt, entscheidet das Modell nicht
(`BMSVG.BesondereBeitraege7.nachzahlungAn` gibt dann `offen`).

### § 7 Abs 1: Zeitraum über zwölf Monate beim Einsatz- und Aufschubpräsenzdienst
**Art:** Wortlaut
Satz 2 nimmt nur den Zeitsoldaten (Z 5), den Auslandseinsatzpräsenzdienst (Z 9) und den
Ausbildungsdienst vom Beitrag des Arbeitgebers aus. Satz 3 gibt für Z 6, 8 und 9 nach zwölf Monaten
einen Beitrag durch den Bund „in derselben Höhe“. Für Z 6 und Z 8 steht damit nicht ausdrücklich
da, dass der Arbeitgeber daneben nicht mehr zahlt. Das Modell lässt das beim Arbeitgeber offen
(`wehrdienstSchuldner`).

### § 7 Abs 1: Ziffern des Wehrgesetzes in alter Zählung
**Art:** Novelle
Die Ziffern 5, 6, 8 und 9 passen zu § 19 Abs 1 WG 2001 in der bis 2013 geltenden Fassung
(`NOR40065434`): Zeitsoldat, Einsatz-, Aufschub- und Auslandseinsatzpräsenzdienst. Seit 1. Jänner 2014
(BGBl. I Nr. 181/2013, `NOR40155280`, heute `NOR40282377`) sind das Z 4, 5, 6 und 8; § 7 blieb
unverändert. Das Modell liest § 7 mit der alten Zählung und fragt nach der Art des Dienstes
(`Praesenzdienst`). § 87 LAG nennt dagegen Z 4, 5, 7 und 8 und damit nach heutiger Zählung die
außerordentlichen Übungen statt des Aufschubpräsenzdienstes (`lag_wehrdienst_aufschub`).

### § 7 Abs 4: Sonderwochengeld und die Ausnahme für fortgezahlte Sonderzahlungen
**Art:** Novelle
Seit BGBl. I Nr. 64/2024 nennt der erste Halbsatz auch das Sonderwochengeld. Die Ausnahme am Ende
spricht weiter nur vom „Wochengeldbezug“: Die Änderungsanweisung zu dieser Stelle konnte laut RIS
nicht durchgeführt werden (siehe Seite zum Fund). Ob Sonderzahlungen, die während des
Sonderwochengeldes fortgezahlt werden, in die Bemessungsgrundlage gehören, lässt das Modell offen
(`sonderzahlungenInBasis`).

## Befunde

* **Wochengeld und Sonderwochengeld unterscheiden sich (`sonderwochengeld_offen`).**
* **Nachzahlung an den Arbeitnehmer nur beim Bund sicher (`bmsvg_nachzahlung_nur_bund`).**
* **Karenz ohne Kinderbetreuungsgeld:** § 7 kennt dafür keinen Beitrag; § 6 rechnet nach dem
  Entgelt, das dann nicht anfällt.
* **Beitrag beim Kinderbetreuungsgeld nur bei höchstens drei Jahren Abstand
  (`kbg_dreiJahre_grenze`).**

**Annahmen:** Beträge in Cent, ganzzahlig abgerundet. Die fiktiven Tagesbeträge gelten je Tag des
Dienstes oder der Freistellung. Für freie Dienstverhältnisse gelten § 6 Abs 4 und § 7 Abs 6 nicht (§ 1
Abs 1a Z 2, `BMSVG.GeltungBegriffe2.anwendbar`); `bemessung4` und `freistellungBeitragCent` rechnen
nur für Arbeitsverhältnisse. `monat` ist der wievielte Monat des jeweiligen Dienstes (ab 1); mehr
als zwölf Monate liegen ab dem 13. vor.

## Nicht modelliert

* @nicht-modelliert p7/abs8/satz1: Verweis auf § 6 Abs 1 bis 3 für die Einhebung; kein eigener
  Tatbestand.
* @nicht-modelliert p6/abs1b/satz1-3: Meldungen an den Krankenversicherungsträger.
* @nicht-modelliert p6/abs2/satz1-3: Eintreibung, Verzugszinsen und Prüfung nach ASVG.
* @nicht-modelliert p6/abs2a/satz2: Vereinbarung nach § 58 Abs 8 ASVG.
* @nicht-modelliert p6/abs2a/satz4: Fälligkeit nach § 58 ASVG.
* @nicht-modelliert p6/abs2a/satz7: Meldung einer Änderung der Zahlungsweise.
* @nicht-modelliert p6/abs5: Entgeltbegriff nach § 49 ASVG ohne Geringfügigkeits- und Höchstgrenze.
* @nicht-modelliert p7/abs6/satz2: aufgehobener Abs 6a, Übergang siehe `altAbs6aAnwendbar`.
* @nicht-modelliert p7/abs8/satz2-3: redaktioneller Hinweis des RIS, keine Vorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 BMSVG (Beiträge ohne Entgelt) | `wehrdienstSchuldner`, `kbgBeitragAnspruch`, `sonderwochengeld_offen`, `bmsvg_nachzahlung_nur_bund`

namespace AustrianLawLean.BMSVG.BesondereBeitraege7

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BMSVG.Abfertigung (laufenderBeitrag)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)

/-- § 73 Abs 39: § 7 Abs 4 neu für Versicherungsfälle nach dem 31. August 2022; vor der Kundmachung
    (4. Juli 2024) nur mit bewilligtem Antrag nach § 800 Abs 2 ASVG (`antragBewilligt`). `ja`: die
    geltende Fassung ist anzuwenden, sonst `offen`. -/
def fassung39 (versicherungsfall : Datum) (antragBewilligt : Bool) : Wertung :=
  if Datum.lt ⟨2022, 8, 31⟩ versicherungsfall &&
      (Datum.le ⟨2024, 7, 4⟩ versicherungsfall || antragBewilligt)
  then .ja else .offen

/-- § 3 Abs 1 KBGG alte Fassung: 14,53 Euro täglich (Cent). -/
def kbgAltTagCent : Nat := 1453

/-- § 5b Abs 1 KBGG alte Fassung: 26,60 Euro täglich (Cent). -/
def kbgPauschalAltTagCent : Nat := 2660

/-- Fiktiver Beitrag von 1,53 vH aus einem Tagesbetrag für `tage` Tage (Cent, abgerundet).
    @key p7/abs1/satz1 -/
def beitragAusTagsatzCent (tagesbetragCent tage : Nat) : Nat := laufenderBeitrag (tagesbetragCent * tage)

/-- Präsenzdienstarten des § 19 Abs 1 WG 2001, soweit § 7 Abs 1 BMSVG oder § 87 LAG sie unterscheidet.
    In Klammern die Ziffer bis 2013, mit der § 7 BMSVG rechnet, und die heutige. -/
inductive Praesenzdienst where
  /-- Wehrdienst als Zeitsoldat (Z 5, heute Z 4). -/
  | zeitsoldat
  /-- Einsatzpräsenzdienst (Z 6, heute Z 5). -/
  | einsatz
  /-- Aufschubpräsenzdienst bei vorläufigem Aufschub der Entlassung (Z 8, heute Z 6). -/
  | aufschub
  /-- Außerordentliche Übungen (Z 7, auch heute Z 7). -/
  | ausserordentlicheUebungen
  /-- Auslandseinsatzpräsenzdienst (Z 9, heute Z 8). -/
  | auslandseinsatz
  /-- Jede andere Art: Grundwehrdienst, Milizübungen, freiwillige Waffenübungen und Funktionsdienste. -/
  | andere
  deriving DecidableEq, Repr

/-- Art des Dienstes nach dem Wehrgesetz: Präsenzdienst (§ 19 Abs 1 WG 2001) oder
    Ausbildungsdienst (§§ 37 bis 39 WG). -/
inductive Dienst where
  | praesenz (art : Praesenzdienst)
  | ausbildung
  deriving DecidableEq, Repr

/-- Wer den Beitrag schuldet: Arbeitgeber und Bund je als Wertung. -/
structure Schuldner where
  arbeitgeber : Wertung
  bund : Wertung
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 1 bis 3: Schuldner des Beitrags im `monat`-ten Monat eines Dienstes. Der Beitrag
    des Arbeitgebers setzt ein weiterhin aufrechtes Arbeitsverhältnis voraus.
    @key p7/abs1/satz1
    @key p7/abs1/satz2
    @key p7/abs1/satz3 -/
def wehrdienstSchuldner (d : Dienst) (monat : Nat) (aufrecht : Bool) : Schuldner :=
  if monat ≤ 12 then
    { arbeitgeber := Wertung.ofBool aufrecht, bund := .nein }
  else
    match d with
    | .ausbildung => { arbeitgeber := .nein, bund := .nein }
    | .praesenz .zeitsoldat => { arbeitgeber := .nein, bund := .nein }
    | .praesenz .auslandseinsatz => { arbeitgeber := .nein, bund := if aufrecht then .ja else .offen }
    | .praesenz .einsatz | .praesenz .aufschub =>
      { arbeitgeber := if aufrecht then .offen else .nein, bund := if aufrecht then .ja else .offen }
    | .praesenz .ausserordentlicheUebungen | .praesenz .andere => { arbeitgeber := Wertung.ofBool aufrecht, bund := .nein }

/-- § 7 Abs 2: Zivildienst (§ 6a ZDG) und Auslandsdienst (§ 12b ZDG): Beitrag des Arbeitgebers bei
    weiterhin aufrechtem Arbeitsverhältnis, gleiche Grundlage, keine Zwölf-Monats-Grenze.
    @key p7/abs2 -/
def zivildienstArbeitgeber (aufrecht : Bool) : Wertung := Wertung.ofBool aufrecht

/-- § 6 Abs 1a: Bei einer Vereinbarung nach § 7a ZDG richtet sich der Anspruch gegen den
    Rechtsträger als Arbeitgeber (allenfalls nach § 7 Abs 5 und 6 gegen den FLAF).
    @key p6/abs1a -/
def rechtstraegerSchuldet (vereinbarungNach7aZDG : Bool) : Wertung :=
  if vereinbarungNach7aZDG then .ja else .offen

/-- § 7 Abs 3 Satz 1 bis 3: Bemessungsgrundlage beim Krankengeld ist die Hälfte des Entgelts des
    Kalendermonats vor dem Versicherungsfall, ohne Sonderzahlungen; Anspruch nur bei aufrechtem
    Arbeitsverhältnis. Ergebnis: Beitrag in Cent (`none`: kein Anspruch nach Abs 3).
    @key p7/abs3/satz1
    @key p7/abs3/satz2
    @key p7/abs3/satz3 -/
def krankengeldBeitrag (aufrecht : Bool) (vormonatOhneSonderzahlungenCent : Nat) : Option Nat :=
  if aufrecht then some (laufenderBeitrag (vormonatOhneSonderzahlungenCent / 2)) else none

/-- Ob Sonderzahlungen in die Grundlage beim Wochengeld oder Sonderwochengeld gehören
    (§ 7 Abs 4 Satz 1). `offen`, wenn die geltende Fassung nicht anzuwenden ist (`fassung39`).
    @key p7/abs4/satz1 -/
def sonderzahlungenInBasis (versicherungsfall : Datum) (antragBewilligt sonderwochengeld fortgezahlt : Bool) :
    Wertung :=
  if fassung39 versicherungsfall antragBewilligt ≠ .ja then .offen
  else if fortgezahlt then (if sonderwochengeld then .offen else .nein) else .ja

/-- § 7 Abs 4 Satz 1: Monatsentgelt aus den letzten drei Kalendermonaten vor dem Versicherungsfall:
    Entgelt der drei Monate samt anteiliger Sonderzahlungen (wenn sie hineingehören), durch drei.
    `none`: geltende Fassung nicht anzuwenden (`fassung39`).
    @key p7/abs4/satz1 -/
def wochengeldBasis (versicherungsfall : Datum) (antragBewilligt : Bool)
    (entgelt3MonateCent anteiligeSz3MonateCent : Nat) (szHinein : Bool) : Option Nat :=
  if fassung39 versicherungsfall antragBewilligt ≠ .ja then none
  else some ((entgelt3MonateCent + if szHinein then anteiligeSz3MonateCent else 0) / 3)

/-- Lage beim neuerlichen Beschäftigungsverbot (§ 7 Abs 4 Z 1 bis 3). `monate`: Dauer der
    Beschäftigung dazwischen in ganzen Kalendermonaten. -/
inductive Vorgeschichte where
  | sonst
  | unmittelbarNachKarenz
  | beschaeftigungImSelben (monate : Nat)
  | beschaeftigungImNeuen (monate : Nat)
  deriving DecidableEq, Repr

/-- Welche Grundlage gilt. -/
inductive Grundlage4 where
  | dreiMonate
  | monatVorFrueheremVerbot
  | letzterVollerMonatVorNeuemVerbot
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 2 samt Z 1 bis 3 und Schlussteil: „kürzer als drei Kalendermonate“ heißt
    weniger als drei.
    @key p7/abs4/satz2
    @key p7/abs4/z1
    @key p7/abs4/z2
    @key p7/abs4/z3
    @key p7/abs4/s1 -/
def grundlage4 : Vorgeschichte → Grundlage4
  | .sonst => .dreiMonate
  | .unmittelbarNachKarenz => .monatVorFrueheremVerbot
  | .beschaeftigungImSelben m => if m < 3 then .monatVorFrueheremVerbot else .dreiMonate
  | .beschaeftigungImNeuen m => if m < 3 then .letzterVollerMonatVorNeuemVerbot else .dreiMonate

/-- Stand des letzten dem BMSVG unterliegenden Arbeitsverhältnisses beim Beginn des
    Kinderbetreuungsgeldbezuges. -/
inductive Letztes where
  | aufrecht
  | beendet (ende : Datum)
  | keines
  deriving DecidableEq, Repr

/-- § 7 Abs 5: Beitrag zu Lasten des FLAF, wenn der Zeitraum zwischen dem Ende des letzten
    Arbeitsverhältnisses und dem Beginn des Kinderbetreuungsgeldes nicht mehr als drei Jahre
    beträgt. Es ist ein Zeitraum, keine Frist: kein Verschieben an freien Tagen. Für Geburten vor dem
    1. März 2017 (§ 73 Abs 31) `offen`.
    @key p7/abs5 -/
def kbgBeitragAnspruch (geburt : Datum) (letztes : Letztes) (kbgBeginn : Datum) : Wertung :=
  seit ⟨2017, 3, 1⟩ geburt <|
    match letztes with
    | .aufrecht => .ja
    | .beendet ende => Wertung.ofBool (Datum.le kbgBeginn (ende.plusJahre 3))
    | .keines => .nein

/-- § 7 Abs 5: 1,53 vH des bezogenen Tagesbetrages.
    @key p7/abs5 -/
def kbgBeitragCent (bezogenerTagesbetragCent tage : Nat) : Nat :=
  beitragAusTagsatzCent bezogenerTagesbetragCent tage

/-- § 7 Abs 6 Satz 1: Freistellung nach §§ 14a, 14b AVRAG oder Pflegekarenz nach § 14c: Beitrag zu
    Lasten des Bundes aus 26,60 Euro täglich. `beginn` der Freistellung; vor 2014 (§ 73 Abs 23) `none`.
    @key p7/abs6/satz1 -/
def freistellungBeitragCent (beginn : Datum) (tage : Nat) : Option Nat :=
  abStichtag ⟨2014, 1, 1⟩ beginn (beitragAusTagsatzCent kbgPauschalAltTagCent tage)

/-- § 73 Abs 41: Der aufgehobene § 7 Abs 6a gilt nur noch für Bildungskarenzen, die bis Ende des
    31. März 2025 vereinbart wurden, mit Weiterbildungsgeld nach § 81 Abs 19 AlVG. -/
def altAbs6aAnwendbar (vereinbartAm : Datum) (weiterbildungsgeldNach81Abs19 : Bool) : Wertung :=
  Wertung.ofBool (Datum.le vereinbartAm ⟨2025, 3, 31⟩ && weiterbildungsgeldNach81Abs19)

/-- Wer die Beiträge nach Abs 5 und 6 überweist. -/
inductive Ueberweiser where
  | krankenversicherungstraeger
  | urlaubsUndAbfertigungskasse
  deriving DecidableEq, Repr

/-- § 7 Abs 7 Satz 1: ohne Antrag der Träger der Krankenversicherung, im Bereich der
    Urlaubs- und Abfertigungskasse diese.
    @key p7/abs7/satz1 -/
def ueberweiser56 (buakBereich : Bool) : Ueberweiser :=
  if buakBereich then .urlaubsUndAbfertigungskasse else .krankenversicherungstraeger

/-- § 7 Abs 7 Satz 2: Wird Kinderbetreuungsgeld zurückgefordert, sind auch die Beiträge nach Abs 5
    für denselben Zeitraum zurückzufordern und an den FLAF zu überweisen.
    @key p7/abs7/satz2 -/
def kbgBeitragZurueck (kbgZurueckgefordert : Bool) : Wertung :=
  if kbgZurueckgefordert then .ja else .offen

/-! ## § 6 -/

/-- § 6 Abs 1 Satz 1 bis 3: der laufende Beitrag, gerechnet in `BMSVG.Abfertigung`.
    @key p6/abs1/satz1
    @key p6/abs1/satz2
    @key p6/abs1/satz3 -/
def laufend (monat : Nat) (laenger1Monat wiedereintritt12Monate : Bool) (entgeltCent : Nat) : Nat :=
  Abfertigung.beitragFuerMonat monat laenger1Monat wiedereintritt12Monate entgeltCent

/-- § 6 Abs 2a Satz 1 und 3: Bei geringfügiger Beschäftigung darf der Arbeitgeber jährlich zahlen;
    dann kommen 2,5 vH des Beitrags dazu.
    @key p6/abs2a/satz1
    @key p6/abs2a/satz3 -/
def jaehrlicherBetragCent (geringfuegig : Bool) (beitraegeCent : Nat) : Option Nat :=
  if geringfuegig then some (beitraegeCent + beitraegeCent * 25 / 1000) else none

/-- § 6 Abs 2a Satz 5: Endet das Arbeitsverhältnis bei jährlicher Zahlung, sind die Beiträge bis zum
    15. des Folgemonats zu entrichten.
    @key p6/abs2a/satz5 -/
def jaehrlichFaelligBeiEnde (ende : Datum) : Datum :=
  if ende.monat = 12 then ⟨ende.jahr + 1, 1, 15⟩ else ⟨ende.jahr, ende.monat + 1, 15⟩

/-- § 6 Abs 2a Satz 6: Die Zahlungsweise darf nur zum Ende des Kalenderjahres geändert werden.
    @key p6/abs2a/satz6 -/
def zahlungsweiseAenderbarZum (stichtag : Datum) : Wertung :=
  Wertung.ofBool (decide (stichtag.monat = 12 ∧ stichtag.tag = 31))

/-- Wohin nachträglich geschuldete Beiträge gehen. -/
inductive Nachzahlungsempfaenger where
  | bvKasse
  | arbeitnehmerDirekt
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Nach einer Prüfung an die BV-Kasse; aus beendetem Arbeitsverhältnis aufgrund eines
    rechtskräftigen Urteils oder Vergleichs direkt an den Arbeitnehmer als Abfertigung. Der Satz nennt
    den „Arbeitgeber (Bund)“; für andere Arbeitgeber `offen` (Spannungen, RS0125125).
    @key p6/abs3/satz1
    @key p6/abs3/satz2 -/
def nachzahlungAn (urteilOderVergleich arbeitsverhaeltnisBeendet arbeitgeberIstBund : Bool) :
    Nachzahlungsempfaenger :=
  if urteilOderVergleich && arbeitsverhaeltnisBeendet then
    (if arbeitgeberIstBund then .arbeitnehmerDirekt else .offen)
  else .bvKasse

/-- § 6 Abs 4 Satz 1 und 2: Bei Altersteilzeit, Teilpension, Wiedereingliederungsteilzeit u. a.
    zählt das Entgelt vor der Herabsetzung; bei Kurzarbeit zählt das höhere von beiden. `stichtag` der
    Beitragsmonat; vor dem 1. April 2025 (§ 73 Abs 41) `none`.
    @key p6/abs4/satz1
    @key p6/abs4/satz2 -/
def bemessung4 (stichtag : Datum) (vorHerabsetzungCent waehrendCent : Nat) (kurzarbeit : Bool) : Option Nat :=
  abStichtag ⟨2025, 4, 1⟩ stichtag
    (if kurzarbeit then max vorHerabsetzungCent waehrendCent else vorHerabsetzungCent)

/-! ## Sätze und Beispiele -/

/-- Ein Zeitsoldat hat ab dem 13. Monat keinen Beitrag, weder vom Arbeitgeber noch vom Bund. -/
theorem bmsvg_zeitsoldat_nach_zwoelf :
    wehrdienstSchuldner (.praesenz .zeitsoldat) 12 true = ⟨.ja, .nein⟩ ∧
    wehrdienstSchuldner (.praesenz .zeitsoldat) 13 true = ⟨.nein, .nein⟩ := by decide

/-- Sonderwochengeld mit fortgezahlten Sonderzahlungen ist offen, Wochengeld nicht. -/
theorem sonderwochengeld_offen :
    sonderzahlungenInBasis ⟨2026, 1, 1⟩ false true true = .offen ∧
    sonderzahlungenInBasis ⟨2026, 1, 1⟩ false false true = .nein := by decide

/-- Nach einem Urteil aus einem beendeten Arbeitsverhältnis zahlt der Bund direkt; für andere
    Arbeitgeber ist das offen. -/
theorem bmsvg_nachzahlung_nur_bund :
    nachzahlungAn true true true = .arbeitnehmerDirekt ∧ nachzahlungAn true true false = .offen ∧
    nachzahlungAn true false true = .bvKasse ∧ nachzahlungAn false true false = .bvKasse := by decide

/-- Genau drei Jahre Abstand reichen noch, ein Tag mehr nicht. -/
theorem kbg_dreiJahre_grenze :
    kbgBeitragAnspruch ⟨2026, 1, 1⟩ (.beendet ⟨2023, 6, 30⟩) ⟨2026, 6, 30⟩ = .ja ∧
    kbgBeitragAnspruch ⟨2026, 1, 1⟩ (.beendet ⟨2023, 6, 30⟩) ⟨2026, 7, 1⟩ = .nein := by decide

/-- Krankengeld: Grundlage ist die Hälfte des Vormonats, ohne Arbeitsverhältnis nichts. -/
theorem bmsvg_krankengeld_haelfte :
    krankengeldBeitrag true 300000 = some 2295 ∧ krankengeldBeitrag false 300000 = none := by decide

/-- § 73 Abs 39: ab 4. Juli 2024 ohne Antrag, davor (nach dem 31. August 2022) nur mit Antrag. -/
example :
    fassung39 ⟨2024, 7, 4⟩ false = .ja ∧ fassung39 ⟨2024, 7, 3⟩ false = .offen ∧
    fassung39 ⟨2024, 7, 3⟩ true = .ja ∧ fassung39 ⟨2022, 9, 1⟩ true = .ja ∧
    fassung39 ⟨2022, 8, 31⟩ true = .offen ∧
    wochengeldBasis ⟨2022, 8, 31⟩ true 900000 0 false = none ∧
    sonderzahlungenInBasis ⟨2022, 8, 31⟩ true false false = .offen := by decide

example :
    wehrdienstSchuldner (.praesenz .einsatz) 13 true = ⟨.offen, .ja⟩ ∧
    wehrdienstSchuldner (.praesenz .auslandseinsatz) 13 true = ⟨.nein, .ja⟩ ∧
    wehrdienstSchuldner .ausbildung 13 true = ⟨.nein, .nein⟩ ∧
    wehrdienstSchuldner (.praesenz .andere) 6 false = ⟨.nein, .nein⟩ ∧
    zivildienstArbeitgeber true = .ja ∧ rechtstraegerSchuldet false = .offen ∧
    beitragAusTagsatzCent kbgAltTagCent 30 = 666 ∧ freistellungBeitragCent ⟨2026, 1, 1⟩ 30 = some 1220 ∧
    wochengeldBasis ⟨2026, 1, 1⟩ false 900000 150000 true = some 350000 ∧
    wochengeldBasis ⟨2026, 1, 1⟩ false 900000 150000 false = some 300000 ∧
    grundlage4 .unmittelbarNachKarenz = .monatVorFrueheremVerbot ∧
    grundlage4 (.beschaeftigungImSelben 2) = .monatVorFrueheremVerbot ∧
    grundlage4 (.beschaeftigungImSelben 3) = .dreiMonate ∧
    grundlage4 (.beschaeftigungImNeuen 2) = .letzterVollerMonatVorNeuemVerbot ∧
    kbgBeitragAnspruch ⟨2026, 1, 1⟩ .aufrecht ⟨2026, 1, 1⟩ = .ja ∧
    kbgBeitragAnspruch ⟨2026, 1, 1⟩ .keines ⟨2026, 1, 1⟩ = .nein ∧
    altAbs6aAnwendbar ⟨2025, 3, 31⟩ true = .ja ∧ altAbs6aAnwendbar ⟨2025, 4, 1⟩ true = .nein ∧
    ueberweiser56 true = .urlaubsUndAbfertigungskasse ∧ kbgBeitragZurueck true = .ja ∧
    laufend 2 true false 300000 = 4590 ∧
    jaehrlicherBetragCent true 10000 = some 10250 ∧ jaehrlicherBetragCent false 10000 = none ∧
    jaehrlichFaelligBeiEnde ⟨2026, 12, 3⟩ = ⟨2027, 1, 15⟩ ∧
    zahlungsweiseAenderbarZum ⟨2026, 6, 30⟩ = .nein ∧
    bemessung4 ⟨2026, 1, 1⟩ 300000 200000 false = some 300000 ∧
    bemessung4 ⟨2026, 1, 1⟩ 300000 310000 true = some 310000 ∧
    kbgBeitragCent 1453 30 = 666 := by
  decide

/-! ### Grenzfälle -/

example :
    kbgAltTagCent = 1453 ∧ kbgPauschalAltTagCent = 2660 ∧
    wehrdienstSchuldner (.praesenz .auslandseinsatz) 13 false = ⟨.nein, .offen⟩ ∧
    wehrdienstSchuldner (.praesenz .aufschub) 13 true = ⟨.offen, .ja⟩ ∧ wehrdienstSchuldner (.praesenz .aufschub) 13 false = ⟨.nein, .offen⟩ ∧
    wehrdienstSchuldner (.praesenz .ausserordentlicheUebungen) 13 true = ⟨.ja, .nein⟩ ∧
    wehrdienstSchuldner (.praesenz .andere) 13 true = ⟨.ja, .nein⟩ ∧ wehrdienstSchuldner (.praesenz .andere) 13 false = ⟨.nein, .nein⟩ ∧
    rechtstraegerSchuldet true = .ja ∧ sonderzahlungenInBasis ⟨2026, 1, 1⟩ false true false = .ja ∧
    sonderzahlungenInBasis ⟨2026, 1, 1⟩ false false false = .ja ∧
    wochengeldBasis ⟨2026, 1, 1⟩ false 3 0 false = some 1 ∧
    kbgBeitragAnspruch ⟨2017, 2, 28⟩ .aufrecht ⟨2017, 3, 1⟩ = .offen ∧
    kbgBeitragAnspruch ⟨2017, 3, 1⟩ .aufrecht ⟨2017, 3, 1⟩ = .ja ∧
    freistellungBeitragCent ⟨2013, 12, 31⟩ 1 = none ∧ freistellungBeitragCent ⟨2014, 1, 1⟩ 1 = some 40 ∧
    bemessung4 ⟨2025, 3, 31⟩ 1 1 false = none ∧ bemessung4 ⟨2025, 4, 1⟩ 1 2 false = some 1 ∧
    grundlage4 .sonst = .dreiMonate ∧ grundlage4 (.beschaeftigungImNeuen 3) = .dreiMonate ∧
    ueberweiser56 false = .krankenversicherungstraeger ∧
    kbgBeitragZurueck false = .offen ∧ laufend 1 true true 300000 = 4590 ∧
    laufend 1 false true 300000 = 4590 ∧ laufend 1 true false 300000 = 0 ∧
    jaehrlicherBetragCent true 40 = some 41 ∧
    jaehrlichFaelligBeiEnde ⟨2026, 11, 3⟩ = ⟨2026, 12, 15⟩ ∧
    zahlungsweiseAenderbarZum ⟨2026, 12, 31⟩ = .ja ∧ zahlungsweiseAenderbarZum ⟨2026, 11, 30⟩ = .nein ∧
    zahlungsweiseAenderbarZum ⟨2026, 12, 30⟩ = .nein := by
  decide

/-- Versicherungsfall zwischen 1. September 2022 und 3. Juli 2024 ohne bewilligten Antrag: offen;
    und die Division beim Wochengeld schneidet ab. -/
example :
    sonderzahlungenInBasis ⟨2023, 1, 1⟩ false false false = .offen ∧
    sonderzahlungenInBasis ⟨2023, 1, 1⟩ true false false = .ja ∧
    wochengeldBasis ⟨2023, 1, 1⟩ false 900000 150000 true = none ∧
    wochengeldBasis ⟨2023, 1, 1⟩ true 900000 150000 true = some 350000 ∧
    wochengeldBasis ⟨2026, 1, 1⟩ false 900002 0 false = some 300000 := by
  decide

end AustrianLawLean.BMSVG.BesondereBeitraege7
