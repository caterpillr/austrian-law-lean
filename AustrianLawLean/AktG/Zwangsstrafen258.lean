import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.GmbHG.Schlussbestimmungen121
import AustrianLawLean.UGB.UeberwachungUebermittlungspflicht

/-!
# Aktiengesellschaft: Zwangsstrafen (§ 258 und § 271 Satz 2 AktG)

Eine **Zwangsstrafe** ist eine Geldstrafe, mit der das Firmenbuchgericht (das Gericht, das das Firmenbuch, also das öffentliche Verzeichnis der
Unternehmen, führt) zur Erfüllung einer Pflicht anhält. Sie dient dazu, die Pflicht durchzusetzen. Das Modul erfasst,
für welche Pflichten § 258 gilt, wen die Strafe trifft, wie hoch sie sein darf, das Verfahren mit § 24 FBG (Firmenbuchgesetz), welche Fassung
für welchen Verstoß gilt (§ 262 Abs 22, 32, 34, 41), welche Anmeldungen nicht erzwungen werden und den Verweis des § 271 Satz 2.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 258 (`NOR40216760`) seit 24. Juli 2019, § 262
(`NOR40279674`), § 271 (`NOR40109423`). Frühere Fassungen: § 258 `NOR40109417` ab 1. August 2009, § 258 `NOR40124831` nach dem Budgetbegleitgesetz 2011,
§ 258 `NOR40162301` ab 1. Oktober 2014, § 258 `NOR40167758` ab 20. Juli 2015. Mit § 24 FBG (`NOR40124515`) und § 283 UGB
(`NOR40275584`). Kundmachung des BGBl. I Nr. 63/2019 am 23. Juli 2019 (RIS, Bundesgesetzblatt).

Zitate:
  * § 258 Abs 1 Satz 1: „Die Vorstandsmitglieder oder die Abwickler, im Falle einer inländischen Zweigniederlassung die für diese im Inland vertretungsbefugten Personen, sind, unbeschadet der allgemeinen unternehmensrechtlichen Vorschriften, zur Befolgung der §§ 33 Abs. 3, 61 Abs. 1, 65a Abs. 3, 78e Abs. 1, 81, 89 Abs. 1, 95 Abs. 2 und 3, 95a Abs. 5, 96 Abs. 1 und 3, 104 Abs. 1, 2, 2a und 4, 105 Abs. 2, 108 Abs. 3 bis 5, 110 Abs. 1, 118 Abs. 1, 128 Abs. 2, 133 Abs. 1 bis 3, 174 Abs. 2, 197 Abs. 5, 207 Abs. 1, 211 Abs. 1 und 2, 214 Abs. 2, 225k Abs. 1 dieses Bundesgesetzes vom Gericht durch Zwangsstrafen bis zu 3 600 Euro anzuhalten.“
  * § 258 Abs 1 Satz 2: „§ 24 Abs. 2 bis 5 FBG ist anzuwenden.“
  * § 258 Abs 2: „Die Anmeldungen zum Firmenbuch nach den §§ 28, 45, 46, 148 Abs. 1, §§ 151, 155, 162, 176, 192 Abs. 4, §§ 215, 225 Abs. 1 erster Satz, § 233 Abs. 5, §§ 240, 248 werden nicht erzwungen.“
  * § 271 Satz 2: „Für Ordnungsstrafen nach dem Aktiengesetz festgesetzte Bestimmungen gelten sinngemäß für die Zwangsstrafen (§ 258).“
  * § 262 Abs 15 Satz 1 (Auszug): „§ 251 und § 258 Abs. 1 in der Fassung des Aktienrechts-Änderungsgesetzes 2009, BGBl. I Nr. 71/2009, treten mit 1. August 2009 in Kraft.“
  * § 262 Abs 22: „§ 258 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, ist auf Verstöße gegen die in § 258 Abs. 1 genannten Pflichten anzuwenden, die nach dem 1. Jänner 2011 gesetzt werden.“
  * § 262 Abs 32 Satz 3: „§ 258 Abs. 1 in der nunmehrigen Fassung ist auf Sachverhalte anzuwenden, die sich nach dem 30. September 2014 ereignen.“
  * § 262 Abs 34 Satz 3: „§ 258 Abs. 1 ist auf Verstöße gegen die in § 258 Abs. 1 genannten Pflichten anzuwenden, die nach dem 19. Juli 2015 gesetzt werden oder fortdauern.“
  * § 262 Abs 41 Satz 7: „§ 258 Abs. 1 in der Fassung des Aktienrechts-Änderungsgesetzes 2019, BGBl. I Nr. 63/2019, tritt mit dem auf die Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (25. Dezember 2026), Justiz: ‚AktG §258‘ kein Rechtssatz; Suche nach ‚Zwangsstrafe Firmenbuch Vorstand‘, ‚Zwangsstrafen
Doppelbestrafung‘ und ‚§ 24 FBG Zwangsstrafe Aktiengesellschaft‘ in Rechtssätzen kein Treffer; VfGH kein Treffer. In Entscheidungstexten:
‚§ 258 AktG‘ 5 Treffer, ‚§ 258 Abs 1 AktG‘ 6 Treffer; ‚§ 24 FBG‘ 31 Rechtssätze, davon der tragende gelesen.

* **OGH RS0123571** (`ECLI:AT:OGH0002:2008:RS0123571`, 6Ob33/08h u. a., letzte Entscheidung 2026), zu § 24 FBG und § 283 UGB:
  »Für die Verhängung von Zwangsstrafen reicht bloße - auch leichte - Fahrlässigkeit aus.« Im Modell: `nurBeiVerschulden258`.
* **OLG Graz 4R6/25x** (19. Februar 2025), zu § 258 Abs 1 mit § 104 Abs 1: Die Strafe erfordert Verschulden; wenn die Handlung auf keinen Fall
  gesetzt werden kann (dort: Niederschrift ohne abgehaltene Hauptversammlung), sind keine Zwangsmittel anzuwenden (mit Verweis auf 6 Ob 33/08h).
  Im Modell: Eingaben `verschulden` und `moeglich`. Der Spruch hebt die Zwangsstrafe zum Hauptversammlungsprotokoll ersatzlos auf und stellt das Verfahren
  ein. Die Entscheidung hält die Einreichung der Niederschrift (§ 120 Abs 4) nur grundsätzlich für nach § 24 FBG erzwingbar; § 120 Abs 4 steht nicht in der
  Liste des § 258 Abs 1 (`anzuhalten258` antwortet dort ‚nicht geregelt‘).
* **OGH 6Ob130/11b** und **6Ob133/11v** (14. September 2011): Die Offenlegung nach § 277 UGB wird nach § 283 UGB erzwungen, nicht nach § 258 AktG
  und § 125 GmbHG (`zwangsstrafe258_und_283`).
* **OGH 6Ob155/11d** (12. Jänner 2012): Die Zwangsstrafen nach § 258 Abs 1 mit § 118 Abs 1 werden im außerstreitigen Verfahren verhängt. Nicht
  gerechnet (Verfahrensart).
* **OGH 6Ob9/94** (24. März 1994), zu einer früheren Fassung und § 14 HGB: nennt die Zwangsstrafenhaftung nach § 258 Abs 1 AktG. Nicht gerechnet.

## Spannungen

### Zwangsstrafen setzen Verschulden und Möglichkeit voraus, was der Text nicht sagt

**Art:** Ergänzung

**Wortlaut:** § 258 Abs 1 Satz 1: „vom Gericht durch Zwangsstrafen bis zu 3 600 Euro anzuhalten“ (`NOR40216760`); Verschulden und Unmöglichkeit nennt der Satz nicht.

**Rechtsprechung:** OGH RS0123571 (6Ob33/08h): »Für die Verhängung von Zwangsstrafen reicht bloße - auch leichte - Fahrlässigkeit aus.«

**Modell:** folgt der Rechtsprechung (`nurBeiVerschulden258`): ohne Verschulden oder bei Unmöglichkeit keine Strafe.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 262 Abs 34 Satz 1 wendet § 258 Abs 1 der Fassung 2015 erstmalig auf Geschäftsjahre an, die nach dem 31. Dezember 2015 beginnen; Satz 3 auf Verstöße, die
  nach dem 19. Juli 2015 gesetzt werden oder fortdauern. Gerechnet ist Satz 3 als die besondere Regel für Verstöße. Für die Fassung 2019 gibt es nur das
  Inkrafttreten (Abs 41 Satz 7) ohne Anwendungsregel: gerechnet wird nach dem Tag des Verstoßes (`fassung258`).

## Befunde

* **Nur die aufgezählten Pflichten (`genannt258_beispiele`):** Etwa § 78 Abs 1, § 105 Abs 1 und die Offenlegung des Jahresabschlusses stehen nicht
  in der Liste. Der Aufsichtsrat ist nicht genannt (`anzuhalten258_beispiele`).
* **Höchstbetrag (`betrag258_grenzen`):** 3 600 Euro je Strafe; ab der dritten Strafe bei mittelgroßen Gesellschaften das Dreifache, bei großen das
  Sechsfache (über § 24 Abs 5 FBG).
* **Weitere Strafe (`weitereStrafe258_grenze`):** Ist die Pflicht zwei Monate nach Rechtskraft nicht erfüllt, folgt eine weitere.
* **Nicht erzwungene Anmeldungen (`erzwungen258_beispiele`):** Die in Abs 2 aufgezählten Anmeldungen werden nicht erzwungen.

**Annahmen:** (1) Beträge in Cent. (2) ‚Verstoß‘ ist der Tag, an dem er gesetzt wurde; ein fortdauernder Verstoß wird als eigene Eingabe angegeben.
(3) Verschulden und Möglichkeit sind Wertungen. (4) § 24 FBG gilt wie bei § 125 GmbHG (`GmbHG.Schlussbestimmungen121`), dort mit denselben Worten.

## Nicht modelliert

* Die Zuständigkeit und das Außerstreitverfahren selbst, Rechtsmittel, Zustellung, Vollstreckung im Einzelnen.
* Verstöße vor dem 1. August 2009 (keine gelesene Fassung, `none`).
* Rechtsfolgen für Verstöße vom 1. August 2009 bis 1. Jänner 2011: Die Fassung 2009 verweist auf § 283 Abs 2 bis 4 UGB in der damaligen Fassung, nicht auf
  § 24 FBG; `betrag258` und die übrigen Folgen geben dort `none`.
* Die Übergangsregeln des § 262 Abs 11, 12 und 15, soweit sie § 258 vor August 2009 betrafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 258, 271 AktG, § 262 Abs 22, 32, 34, 41 AktG, § 24 FBG, OGH RS0123571 | `genannt258_beispiele`, `betrag258_grenzen`, `fassung258_grenztage`, `erzwungen258_beispiele`

namespace AustrianLawLean.AktG.Zwangsstrafen258

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)

/-! ## Pflichten, Personen, Fassungen -/

/-- Eine Pflicht, zu deren Befolgung angehalten werden könnte: die in § 258 Abs 1 (in irgendeiner der gelesenen Fassungen) genannten Stellen,
    dazu Beispiele, die der Text nicht nennt. -/
inductive Pflicht258 where
  | p33Abs3 | p61Abs1 | p65aAbs3 | p78eAbs1 | p81 | p89Abs1 | p95Abs2 | p95Abs3 | p95aAbs5 | p96Abs1 | p96Abs3
  | p104Abs1 | p104Abs2 | p104Abs2a | p104Abs4 | p105Abs2 | p108Abs3 | p108Abs4 | p108Abs5 | p110Abs1 | p118Abs1
  | p128Abs2 | p133Abs1 | p133Abs2 | p133Abs3 | p174Abs2 | p197Abs5 | p207Abs1 | p211Abs1 | p211Abs2 | p214Abs2 | p225kAbs1
  /-- § 222 Abs 1 UGB (nur bis zur Fassung 2015 genannt). -/
  | ugb222Abs1
  /-- § 281 UGB (nur bis zur Fassung 2015 genannt). -/
  | ugb281
  /-- § 78 Abs 1 AktG (nicht genannt). -/
  | p78Abs1
  /-- § 105 Abs 1 AktG (nicht genannt, nur Abs 2). -/
  | p105Abs1
  /-- § 277 Abs 1 UGB, die Offenlegung beim Firmenbuch (nicht genannt; dafür § 283 UGB). -/
  | ugb277Abs1
  deriving DecidableEq, Repr

/-- Wer angehalten werden könnte. -/
inductive Organ258 where
  | vorstandsmitglied
  | abwickler
  /-- Bei einer inländischen Zweigniederlassung die für sie im Inland vertretungsbefugte Person. -/
  | vertreterDerZweigniederlassung
  | aufsichtsratsmitglied
  deriving DecidableEq, Repr

/-- Die gelesenen Fassungen des § 258. -/
inductive Fassung258 where
  /-- Aktienrechts-Änderungsgesetz 2009 (`NOR40109417`), Verweis auf § 283 UGB. -/
  | aktraeg2009
  /-- Budgetbegleitgesetz 2011, BGBl. I Nr. 111/2010 (`NOR40124831`), Verweis auf § 24 FBG. -/
  | bbg2011
  /-- Budgetbegleitgesetz 2014, BGBl. I Nr. 40/2014 (`NOR40162301`). -/
  | bbg2014
  /-- BGBl. I Nr. 22/2015 (`NOR40167758`). -/
  | raeg2014
  /-- Aktienrechts-Änderungsgesetz 2019, BGBl. I Nr. 63/2019 (`NOR40216760`, geltend). -/
  | aktraeg2019
  deriving DecidableEq, Repr

/-- **§ 258 Abs 1 Satz 1:** Steht die Pflicht in der Liste der Fassung? -/
def genannt258 (f : Fassung258) : Pflicht258 → Bool
  | .p78Abs1 | .p105Abs1 | .ugb277Abs1 => false
  | .ugb222Abs1 | .ugb281 => decide (f = .aktraeg2009) || decide (f = .bbg2011) || decide (f = .bbg2014)
  | .p78eAbs1 | .p95aAbs5 | .p104Abs2a => decide (f = .aktraeg2019)
  | .p61Abs1 => decide (f = .bbg2014) || decide (f = .raeg2014) || decide (f = .aktraeg2019)
  | _ => true

/-- Letzter Tag vor dem Inkrafttreten der Fassung 2019 (Kundmachung des BGBl. I Nr. 63/2019 am 23. Juli 2019). -/
def kundmachung63_2019 : Datum := ⟨2019, 7, 23⟩

/-- **§ 262 Abs 22, Abs 32 Satz 3, Abs 34 Satz 3 und Abs 41 Satz 7:** Welche Fassung des § 258 Abs 1 gilt für einen Verstoß, der am Tag `verstoss`
    gesetzt wurde (`dauertNach19Juli2015`: er dauerte nach dem 19. Juli 2015 noch an)?
    * Ab dem Tag nach der Kundmachung (24. Juli 2019): die Fassung 2019 (Abs 41 Satz 7; eine eigene Anwendungsregel gibt es dazu nicht).
    * Sonst bei einem Verstoß nach dem 19. Juli 2015 oder einem, der danach fortdauerte: BGBl I 22/2015 (Abs 34 Satz 3).
    * Sonst nach dem 30. September 2014: Budgetbegleitgesetz 2014 (Abs 32 Satz 3).
    * Sonst nach dem 1. Jänner 2011: Budgetbegleitgesetz 2011 (Abs 22).
    * Sonst ab dem 1. August 2009: die Fassung des Aktienrechts-Änderungsgesetzes 2009 (Abs 15 Satz 1, `NOR40109417`).
    * Vor dem 1. August 2009: `none`.
    * @key p262/abs15/satz1
    * @key p262/abs22
    * @key p262/abs32/satz3
    * @key p262/abs34/satz3
    * @key p262/abs41/satz7 -/
def fassung258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) : Option Fassung258 :=
  if Datum.lt kundmachung63_2019 verstoss then some .aktraeg2019
  else if Datum.lt ⟨2015, 7, 19⟩ verstoss || dauertNach19Juli2015 then some .raeg2014
  else if Datum.lt ⟨2014, 9, 30⟩ verstoss then some .bbg2014
  else if Datum.lt ⟨2011, 1, 1⟩ verstoss then some .bbg2011
  else if Datum.le ⟨2009, 8, 1⟩ verstoss then some .aktraeg2009
  else none

/-! ## Wer und wofür (§ 258 Abs 1 Satz 1) -/

/-- **§ 258 Abs 1 Satz 1:** Ist die Person vom Gericht durch Zwangsstrafen zur Befolgung der Pflicht anzuhalten? Vorstandsmitglieder, Abwickler und bei
    inländischen Zweigniederlassungen die im Inland Vertretungsbefugten, für die in der anzuwendenden Fassung genannten Pflichten: `besteht`.
    Den Aufsichtsrat und andere Pflichten nennt § 258 nicht (‚unbeschadet der allgemeinen unternehmensrechtlichen Vorschriften‘): ‚nicht geregelt‘.
    `none`: keine angeordnete Fassung (`fassung258`).
    * @key p258/abs1/satz1 -/
def anzuhalten258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258) : Option Ausgang :=
  (fassung258 verstoss dauertNach19Juli2015).map (fun f =>
    if genannt258 f p && decide (o ≠ .aufsichtsratsmitglied) then .besteht else .nichtGeregelt)

/-- Nur wenn die Pflicht nach § 258 Abs 1 erzwingbar ist, gelten die Folgen; sonst ‚nicht geregelt‘. Die Folgen rechnen § 24 Abs 2 bis 5 FBG; die
    Fassung 2009 verweist stattdessen auf § 283 UGB, deshalb dort `none`. -/
def wennAngehalten258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258) (folge : Option Ausgang) :
    Option Ausgang :=
  match anzuhalten258 verstoss dauertNach19Juli2015 o p with
  | none => none
  | some .besteht => if fassung258 verstoss dauertNach19Juli2015 = some .aktraeg2009 then none else folge
  | some _ => some .nichtGeregelt

/-! ## Verschulden und Unmöglichkeit (Rechtsprechung zu § 24 FBG) -/

/-- **OGH RS0123571 (bloße, auch leichte Fahrlässigkeit genügt) und 6Ob33/08h (bei Unmöglichkeit kein Zwangsmittel):** Die Strafe setzt Verschulden und
    die Möglichkeit, die Pflicht noch zu erfüllen, voraus (beides Wertung). Fehlt eines, `ausgeschlossen`; ist eines offen, wird aus `besteht` ein `offen`.
    Der Gesetzestext nennt beides nicht. -/
def nurBeiVerschulden258 (verschulden moeglich : Wertung) (folge : Option Ausgang) : Option Ausgang :=
  match Wertung.und verschulden moeglich, folge with
  | .nein, some _ => some .ausgeschlossen
  | .offen, some .besteht => some .offen
  | _, f => f

/-! ## Höhe, weitere Strafe, Veröffentlichung, Verfahren (§ 258 Abs 1 Satz 2 mit § 24 FBG) -/

/-- **§ 258 Abs 1 mit § 24 Abs 2 und 5 FBG:** Darf die `nr`-te Zwangsstrafe (ab 1) mit `betrag` Cent verhängt werden? Bis 3 600 Euro; ab der dritten
    Strafe bei mittelgroßen Gesellschaften das Dreifache, bei großen das Sechsfache. Die Rechnung ist `GmbHG.Schlussbestimmungen121.betrag125`
    (§ 125 GmbHG verweist mit denselben Worten auf § 24 Abs 2 bis 5 FBG). Ohne Tatbestand ‚nicht geregelt‘; Nummer oder Betrag 0: `none`.
    * @key p258/abs1/satz1
    * @key p258/abs1/satz2 -/
def betrag258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258) (verschulden moeglich : Wertung)
    (klasse : Klasse) (nr betrag : Nat) : Option Ausgang :=
  wennAngehalten258 verstoss dauertNach19Juli2015 o p
    (nurBeiVerschulden258 verschulden moeglich (GmbHG.Schlussbestimmungen121.betrag125 klasse nr betrag))

/-- **§ 24 Abs 2 FBG (über § 258 Abs 1 Satz 2):** Ist am Tag `tag` eine weitere Zwangsstrafe zu verhängen (zwei Monate nach Rechtskraft nicht befolgt)?
    * @key p258/abs1/satz2
    * @key 10002997/p24/abs2/satz1 -/
def weitereStrafe258 (k : Fristkalender) (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258)
    (verschulden moeglich : Wertung) (rechtskraft tag : KalenderTag) (befolgung : Option KalenderTag) : Option Ausgang :=
  wennAngehalten258 verstoss dauertNach19Juli2015 o p
    (nurBeiVerschulden258 verschulden moeglich (GmbHG.Schlussbestimmungen121.weitereZwangsstrafe125 k rechtskraft tag befolgung))

/-- **§ 24 Abs 2 Satz 1 FBG (über § 258 Abs 1 Satz 2):** Ist der Beschluss über die `nr`-te Strafe zu veröffentlichen? Ab der dritten.
    * @key p258/abs1/satz2 -/
def veroeffentlichung258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258) (nr : Nat) : Option Ausgang :=
  wennAngehalten258 verstoss dauertNach19Juli2015 o p (GmbHG.Schlussbestimmungen121.veroeffentlichung125 nr)

/-- **§ 24 Abs 3 und 4 FBG (über § 258 Abs 1 Satz 2):** Darf die erste Zwangsstrafe verhängt werden (nach Aufforderung mit Androhung oder, wenn der
    Verstoß naheliegt, mit Zwangsstrafverfügung)?
    * @key p258/abs1/satz2
    * @key 10002997/p24/abs3/satz1
    * @key 10002997/p24/abs4 -/
def ersteStrafe258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258) (verschulden moeglich : Wertung)
    (aufgefordertUndAngedroht zwangsstrafverfuegung : Bool) (naheliegend : Wertung) : Option Ausgang :=
  wennAngehalten258 verstoss dauertNach19Juli2015 o p (nurBeiVerschulden258 verschulden moeglich
    (some (GmbHG.Schlussbestimmungen121.ersteZwangsstrafe125 aufgefordertUndAngedroht zwangsstrafverfuegung naheliegend)))

/-- **§ 24 Abs 5 Satz 3 FBG (über § 258 Abs 1 Satz 2):** Ist eine verhängte Zwangsstrafe zu vollstrecken, auch wenn die Pflicht inzwischen erfüllt ist
    oder nicht mehr erfüllt werden kann? Deshalb hat die Funktion für beides keine Eingabe.
    * @key p258/abs1/satz2
    * @key 10002997/p24/abs5/satz3 -/
def vollstreckung258 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258) (verhaengt : Bool) : Option Ausgang :=
  wennAngehalten258 verstoss dauertNach19Juli2015 o p (some (GmbHG.Schlussbestimmungen121.vollstreckung125 verhaengt))

/-! ## Anmeldungen, die nicht erzwungen werden (§ 258 Abs 2) -/

/-- Eine Anmeldung zum Firmenbuch. -/
inductive Anmeldung258 where
  | p28 | p45 | p46 | p148Abs1 | p151 | p155 | p162 | p176 | p192Abs4 | p215 | p225Abs1Satz1 | p233Abs5 | p240 | p248
  /-- § 148 Abs 2 (nicht genannt, nur Abs 1). -/
  | p148Abs2
  /-- § 225 Abs 1 zweiter Satz (nicht genannt, nur der erste). -/
  | p225Abs1Satz2
  deriving DecidableEq, Repr

/-- **§ 258 Abs 2:** Wird die Anmeldung erzwungen? Die aufgezählten nicht (`ausgeschlossen`); zu anderen sagt Abs 2 nichts (‚nicht geregelt‘, etwa
    § 24 Abs 1 FBG). Gerechnet ab dem 1. August 2009 (Abs 2 lautet seither gleich), davor `none`.
    * @key p258/abs2 -/
def erzwungen258 (tag : Datum) (a : Anmeldung258) : Option Ausgang :=
  if Datum.lt tag ⟨2009, 8, 1⟩ then none
  else some (match a with
    | .p148Abs2 | .p225Abs1Satz2 => .nichtGeregelt
    | _ => .ausgeschlossen)

/-! ## Verweise (§ 271 Satz 2) -/

/-- **§ 271 Satz 2:** Gelten Bestimmungen, die für Ordnungsstrafen nach dem Aktiengesetz festgesetzt wurden, sinngemäß für die Zwangsstrafe wegen dieser
    Pflicht? Nur für Zwangsstrafen des § 258 (`anzuhalten258`); `fuerOrdnungsstrafenNachAktG`: die Bestimmung wurde für diese Ordnungsstrafen festgesetzt.
    Sonst ‚nicht geregelt‘. Ab dem 1. August 2009, davor `none`.
    * @key p271/t1/satz2 -/
def ordnungsstrafenRegel271 (verstoss : Datum) (dauertNach19Juli2015 : Bool) (o : Organ258) (p : Pflicht258)
    (fuerOrdnungsstrafenNachAktG : Bool) : Option Ausgang :=
  match anzuhalten258 verstoss dauertNach19Juli2015 o p with
  | none => none
  | some .besteht => some (if fuerOrdnungsstrafenNachAktG then .besteht else .nichtGeregelt)
  | some _ => some .nichtGeregelt

/-! ## Sätze -/

/-- Die Liste: gerade die aufgezählten Stellen; § 78 Abs 1, § 105 Abs 1 und § 277 UGB nie, § 61 Abs 1 ab 2014, § 78e Abs 1 erst 2019. -/
theorem genannt258_beispiele :
    genannt258 .aktraeg2019 .p33Abs3 = true ∧ genannt258 .aktraeg2019 .p225kAbs1 = true ∧ genannt258 .aktraeg2019 .p78Abs1 = false ∧
    genannt258 .aktraeg2019 .p105Abs1 = false ∧ genannt258 .aktraeg2019 .p105Abs2 = true ∧ genannt258 .aktraeg2019 .ugb277Abs1 = false ∧
    genannt258 .aktraeg2019 .p78eAbs1 = true ∧ genannt258 .raeg2014 .p78eAbs1 = false ∧ genannt258 .raeg2014 .p95aAbs5 = false ∧
    genannt258 .raeg2014 .p104Abs2a = false ∧ genannt258 .raeg2014 .p104Abs2 = true ∧ genannt258 .bbg2014 .p61Abs1 = true ∧
    genannt258 .bbg2011 .p61Abs1 = false ∧ genannt258 .aktraeg2009 .p61Abs1 = false ∧ genannt258 .raeg2014 .p61Abs1 = true ∧
    genannt258 .raeg2014 .ugb222Abs1 = false ∧ genannt258 .bbg2014 .ugb222Abs1 = true ∧ genannt258 .bbg2011 .ugb281 = true ∧
    genannt258 .aktraeg2009 .ugb281 = true ∧ genannt258 .aktraeg2019 .ugb281 = false := by decide

/-- Grenztage aller vier Übergangsregeln (§ 262 Abs 22, 32, 34 und 41). -/
theorem fassung258_grenztage :
    fassung258 ⟨2009, 7, 31⟩ false = none ∧ fassung258 ⟨2009, 8, 1⟩ false = some .aktraeg2009 ∧
    fassung258 ⟨2011, 1, 1⟩ false = some .aktraeg2009 ∧ fassung258 ⟨2011, 1, 2⟩ false = some .bbg2011 ∧
    fassung258 ⟨2014, 9, 30⟩ false = some .bbg2011 ∧ fassung258 ⟨2014, 10, 1⟩ false = some .bbg2014 ∧
    fassung258 ⟨2015, 7, 19⟩ false = some .bbg2014 ∧ fassung258 ⟨2015, 7, 20⟩ false = some .raeg2014 ∧
    fassung258 ⟨2010, 3, 1⟩ true = some .raeg2014 ∧ fassung258 ⟨2015, 7, 19⟩ true = some .raeg2014 ∧
    fassung258 ⟨2019, 7, 23⟩ false = some .raeg2014 ∧ fassung258 ⟨2019, 7, 24⟩ false = some .aktraeg2019 ∧
    fassung258 ⟨2019, 7, 24⟩ true = some .aktraeg2019 := by decide

/-- Vorstand und Abwickler ja, Aufsichtsrat nie, auch nicht für genannte Pflichten; vor August 2009 keine Antwort. -/
theorem anzuhalten258_beispiele :
    anzuhalten258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p96Abs1 = some .besteht ∧
    anzuhalten258 ⟨2024, 3, 1⟩ false .abwickler .p211Abs2 = some .besteht ∧
    anzuhalten258 ⟨2024, 3, 1⟩ false .vertreterDerZweigniederlassung .p33Abs3 = some .besteht ∧
    anzuhalten258 ⟨2024, 3, 1⟩ false .aufsichtsratsmitglied .p96Abs1 = some .nichtGeregelt ∧
    anzuhalten258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p78Abs1 = some .nichtGeregelt ∧
    anzuhalten258 ⟨2018, 3, 1⟩ false .vorstandsmitglied .p95aAbs5 = some .nichtGeregelt ∧
    anzuhalten258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p95aAbs5 = some .besteht ∧
    anzuhalten258 ⟨2010, 3, 1⟩ false .vorstandsmitglied .p96Abs1 = some .besteht ∧
    anzuhalten258 ⟨2009, 7, 31⟩ false .vorstandsmitglied .p96Abs1 = none := by decide

/-- Höchstbetrag 3 600 Euro je Strafe, ab der dritten bei mittelgroßen das Dreifache, bei großen das Sechsfache; ohne Tatbestand keine Strafe nach § 258. -/
theorem betrag258_grenzen :
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 360000 = some .besteht ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 360001 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .gross 2 360001 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .mittel 3 1080000 = some .besteht ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .mittel 3 1080001 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .gross 3 2160000 = some .besteht ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .gross 3 2160001 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 1 = some .besteht ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 0 100 = none ∧
    betrag258 ⟨2024, 3, 1⟩ false .aufsichtsratsmitglied .p81 .ja .ja .klein 1 100 = some .nichtGeregelt ∧
    betrag258 ⟨2010, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 100 = none ∧
    betrag258 ⟨2009, 7, 31⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 100 = none ∧
    betrag258 ⟨2011, 1, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 100 = none ∧
    betrag258 ⟨2011, 1, 2⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 100 = some .besteht := by decide

/-- § 24 FBG über § 258: Strafverfügung nur bei naheliegendem Verstoß, Veröffentlichung ab der dritten Strafe, Vollstreckung jedenfalls; ohne Tatbestand nichts davon. -/
theorem verfahren258_beispiele :
    ersteStrafe258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja true false .nein = some .besteht ∧
    ersteStrafe258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja false true .ja = some .besteht ∧
    ersteStrafe258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja false true .offen = some .offen ∧
    ersteStrafe258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja false true .nein = some .nichtGeregelt ∧
    ersteStrafe258 ⟨2024, 3, 1⟩ false .aufsichtsratsmitglied .p81 .ja .ja true true .ja = some .nichtGeregelt ∧
    veroeffentlichung258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 2 = some .nichtGeregelt ∧
    veroeffentlichung258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 3 = some .besteht ∧
    veroeffentlichung258 ⟨2024, 3, 1⟩ false .aufsichtsratsmitglied .p81 3 = some .nichtGeregelt ∧
    vollstreckung258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 true = some .besteht ∧
    vollstreckung258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 false = some .nichtGeregelt ∧
    vollstreckung258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p105Abs1 true = some .nichtGeregelt := by decide

/-- Zwei Monate ab Rechtskraft (15. Jänner 2024 bis 15. März 2024): am letzten Tag noch keine weitere Strafe, am nächsten ja; rechtzeitig befolgt nie. -/
theorem weitereStrafe258_grenze :
    weitereStrafe258 (argKalender .offen) ⟨2024, 1, 10⟩ false .vorstandsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 3 15) none = some .nichtGeregelt ∧
    weitereStrafe258 (argKalender .offen) ⟨2024, 1, 10⟩ false .vorstandsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 3 18) none = some .besteht ∧
    weitereStrafe258 (argKalender .offen) ⟨2024, 1, 10⟩ false .vorstandsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 3 18) (some (kt 2024 3 15)) =
      some .nichtGeregelt ∧
    weitereStrafe258 (argKalender .offen) ⟨2024, 1, 10⟩ false .aufsichtsratsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 3 18) none = some .nichtGeregelt ∧
    weitereStrafe258 (argKalender .offen) ⟨2024, 1, 10⟩ false .vorstandsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 1 14) none = none := by decide

/-- § 258 Abs 2: alle aufgezählten Anmeldungen werden nicht erzwungen, zu § 148 Abs 2 und § 225 Abs 1 Satz 2 sagt Abs 2 nichts; Grenztag 1. August 2009. -/
theorem erzwungen258_beispiele :
    (∀ a ∈ [Anmeldung258.p28, .p45, .p46, .p148Abs1, .p151, .p155, .p162, .p176, .p192Abs4, .p215, .p225Abs1Satz1, .p233Abs5, .p240, .p248],
      erzwungen258 ⟨2026, 1, 1⟩ a = some .ausgeschlossen) ∧
    erzwungen258 ⟨2026, 1, 1⟩ .p148Abs2 = some .nichtGeregelt ∧ erzwungen258 ⟨2026, 1, 1⟩ .p225Abs1Satz2 = some .nichtGeregelt ∧
    erzwungen258 ⟨2009, 8, 1⟩ .p28 = some .ausgeschlossen ∧ erzwungen258 ⟨2009, 7, 31⟩ .p28 = none := by decide

/-- § 271 Satz 2: nur für Zwangsstrafen nach § 258 und Ordnungsstrafen-Bestimmungen nach dem AktG; Grenztag. -/
theorem ordnungsstrafen271_beispiele :
    ordnungsstrafenRegel271 ⟨2026, 1, 1⟩ false .vorstandsmitglied .p81 true = some .besteht ∧
    ordnungsstrafenRegel271 ⟨2026, 1, 1⟩ false .vorstandsmitglied .p81 false = some .nichtGeregelt ∧
    ordnungsstrafenRegel271 ⟨2026, 1, 1⟩ false .aufsichtsratsmitglied .p81 true = some .nichtGeregelt ∧
    ordnungsstrafenRegel271 ⟨2009, 8, 1⟩ false .vorstandsmitglied .p81 true = some .besteht ∧
    ordnungsstrafenRegel271 ⟨2009, 7, 31⟩ false .vorstandsmitglied .p81 true = none := by decide

/-- Unterschied zu § 283 UGB: § 258 kennt keine Untergrenze (1 Cent ist zulässig), § 283 Abs 1 UGB verlangt wenigstens 700 Euro
    (`UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig`), und die Offenlegung nach § 277 UGB steht nicht in der Liste des § 258. -/
theorem zwangsstrafe258_und_283 :
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja .klein 1 1 = some .besteht ∧
    UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig .klein 1 false = false ∧
    UGB.UeberwachungUebermittlungspflicht.ordentlichZulaessig .klein 70000 false = true ∧
    anzuhalten258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .ugb277Abs1 = some .nichtGeregelt := by decide

/-- Ohne Verschulden oder bei Unmöglichkeit keine Strafe, offen bleibt offen; ohne Tatbestand ändert sich nichts. -/
theorem verschulden258_faelle :
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .nein .ja .klein 1 100 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .ja .nein .klein 1 100 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .offen .ja .klein 1 100 = some .offen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .offen .ja .klein 1 360001 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .offen .nein .klein 1 100 = some .ausgeschlossen ∧
    betrag258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .nein .ja .klein 0 100 = none ∧
    betrag258 ⟨2024, 3, 1⟩ false .aufsichtsratsmitglied .p81 .nein .ja .klein 1 100 = some .nichtGeregelt ∧
    ersteStrafe258 ⟨2024, 3, 1⟩ false .vorstandsmitglied .p81 .nein .ja true false .nein = some .ausgeschlossen ∧
    weitereStrafe258 (argKalender .offen) ⟨2024, 1, 10⟩ false .vorstandsmitglied .p81 .nein .ja (kt 2024 1 15) (kt 2024 3 18) none =
      some .ausgeschlossen := by decide

/-- Ein vor 2011 gesetzter Verstoß zählt nur, wenn er nach dem 19. Juli 2015 fortdauerte; das gilt für jede Rechtsfolge. -/
theorem fortdauer258_folgen :
    weitereStrafe258 (argKalender .offen) ⟨2010, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 3 18) none = none ∧
    weitereStrafe258 (argKalender .offen) ⟨2010, 3, 1⟩ true .vorstandsmitglied .p81 .ja .ja (kt 2024 1 15) (kt 2024 3 18) none = some .besteht ∧
    veroeffentlichung258 ⟨2010, 3, 1⟩ false .vorstandsmitglied .p81 3 = none ∧
    veroeffentlichung258 ⟨2010, 3, 1⟩ true .vorstandsmitglied .p81 3 = some .besteht ∧
    ersteStrafe258 ⟨2010, 3, 1⟩ false .vorstandsmitglied .p81 .ja .ja true false .nein = none ∧
    ersteStrafe258 ⟨2010, 3, 1⟩ true .vorstandsmitglied .p81 .ja .ja true false .nein = some .besteht ∧
    vollstreckung258 ⟨2010, 3, 1⟩ false .vorstandsmitglied .p81 true = none ∧
    vollstreckung258 ⟨2010, 3, 1⟩ true .vorstandsmitglied .p81 true = some .besteht := by decide

end AustrianLawLean.AktG.Zwangsstrafen258
