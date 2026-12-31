import AustrianLawLean.StmkGPVG.Wahl

/-!
# Steiermärkisches Gemeinde-Personalvertretungsgesetz 1994: Zentralausschuss, Geschäftsführung, Ruhen und Erlöschen, Wahlperiode

@nicht-modelliert p17/abs1/satz2-3: wer die erste Sitzung einberuft und leitet
@nicht-modelliert p19/abs1/satz1: Einleitungssatz der Aufzählung; die Ziffern stehen an den Definitionen
@nicht-modelliert p21/t1/satz1: rechtzeitige Neuwahl vor Ablauf; kein Termin genannt
@nicht-modelliert p21/t1/satz3: keine Wahl der anderen Organe
@nicht-modelliert p22/t1/satz2-3: Verhältniswahlrecht, Fassungsvermerk
@nicht-modelliert p6/abs1/satz2: § 24 gilt sinngemäß für den Wahlausschuss
@nicht-modelliert p6/abs2: Zusammenschluss von Dienststellen; einheitliches Organ, ‚unverzüglich‘
@nicht-modelliert p12/abs1: wann ein Zentralausschuss zu bilden ist (mehr als eine Dienststellenversammlung); Eingabe in `Mitwirkung`
@nicht-modelliert p12/abs3: Bildung aus den Dienststellenausschüssen, Nachrücken
@nicht-modelliert p12/abs4: Bedachtnahme auf Dienststellen und Gruppen
@nicht-modelliert p13/abs2/satz2-3: Bedachtnahme und Vorsitz
@nicht-modelliert p15/abs1/satz4: Einberufung durch das älteste Mitglied
@nicht-modelliert p15/abs2/satz1: Teilnahmepflicht
@nicht-modelliert p15/abs4: Unterausschüsse
@nicht-modelliert p15/abs5: Übertragung an ein Mitglied
@nicht-modelliert p15/abs6: Geschäftsordnung durch Verordnung
@nicht-modelliert p16/abs2: Aufgaben der Personalvertreterversammlung; nur die Auflösung (Z 3) in `aufloesungBeschlossen`
@nicht-modelliert p17/abs2: Wahl des Vorsitzenden
Die Mindestzahl der Sitzungen (§ 15 Abs 1: viermal jährlich; § 16 Abs 1: einmal jährlich) ist nicht geprüft.
@nicht-modelliert p19/abs2/satz1: Weiterausübung durch Beschluss; Eingabe `weiterausuebungBeschlossen`
@nicht-modelliert p19/abs4: Ersatzmitglieder
@nicht-modelliert p19/abs5: Entscheidung im Streitfall
@nicht-modelliert p20/abs1: Ende mit Ablauf der Zeit
@nicht-modelliert p20/abs3: Weiterführung der Geschäfte
@nicht-modelliert p20/abs4: einheitlicher Dienststellenausschuss nach Zusammenschluss

Keine Rechtsauskunft. Siehe README.

Fassung: § 6 (`LST40016675`, seit 3. 6. 2014), § 12 (`LST40007182`), § 13 (`LST40007183`), § 15 (`LST40007185`), § 16 (`LST40007186`), § 17 (`LST40007187`) und § 21
(`LST40007191`), jeweils seit 18. 6. 1994; § 19 (`LST40020329`, seit 11. 8. 2016), § 20 (`LST40016676`, seit 3. 6. 2014), § 22
(`LST40016677`, seit 3. 6. 2014), RIS, Gesetzesnummer `20000442`, abgefragt am 31. Dezember 2026. CC BY 4.0.

## Geltungsbeginn

* **§ 19:** Nach § 54 Abs 4 hat das LGBl. Nr. 102/2016 nur § 19 Abs 5 geändert, der hier nicht gerechnet wird. Ereignisse vor dem
  18. Juni 1994 kennt das Modul nicht.
* **§ 22:** Die Dauer von fünf Jahren steht seit 3. Juni 2014 im Index; § 53b wendet sie auf damals bestehende Organe an. Für frühere
  Wahltage gibt `periodenEnde` `none`: die frühere Dauer ist nicht abgeglichen, und § 53b ist für die am 3. Juni 2014 amtierenden Organe nicht
  umgesetzt.
* **§ 22 und § 26 Abs 3 und 4:** Wurde die Wahl wegen Maßnahmen nach dem Epidemiegesetz oder den COVID-19-Gesetzen verschoben, verlängert
  sich die Periode bis zum kundgemachten Wahltag; `periodenEnde` nimmt das nicht an (Eingabe `massnahmen`).

* **Kalendertage** rechnet das Modul erst ab dem 1. Jänner 2000; frühere Ereignisse beantwortet es mit `offen`.
* **Frühjahr 2020:** Die Fristen der §§ 15 bis 21 sind Fristen der Organe der Personalvertretung, kein Verfahren vor einer Behörde oder einem
  Gericht; eine Fristenunterbrechung 2020 (COVID-19-VwBG) wendet das Modell nicht an (Lesart).

## Zitate

* **§ 6 Abs 1:** „binnen zwölf Wochen die Wahl des neuen Dienststellenausschusses“.
* **§ 12 Abs 2:** „Der Zentralausschuß setzt sich in Gemeinden bis zu 300 Bediensteten aus fünf Mitgliedern zusammen. Die Zahl der Mitglieder erhöht sich für je weitere 100 Bedienstete um jeweils ein Mitglied. Bruchteile von 100 werden für voll gerechnet.“
* **§ 13 Abs 2:** „aus mindestens zwei Mitgliedern sowie für je angefangene 100 Bedienstete der Gemeinde aus einem weiteren Mitglied“.
* **§ 15 Abs 1:** „spätestens zwei Wochen vor der Sitzung unter Bekanntgabe der Beratungs- und Beschlußgegenstände schriftlich mindestens viermal jährlich einzuberufen.“
  „Der Vorsitzende hat den Ausschuß innerhalb von drei Wochen einzuberufen, wenn es von mindestens einem Drittel der Mitglieder unter Angabe des Grundes verlangt wird.“
* **§ 15 Abs 2 und 3:** „Mitglieder, die drei aufeinanderfolgenden Sitzungen ohne Entschuldigung fernbleiben, können vom jeweiligen Ausschuß, dem sie angehören, ausgeschlossen werden. Dieser Beschluß bedarf der Zweidrittelmehrheit der abgegebenen Stimmen.“
  „Gültige Beschlüsse im Ausschuß können nur gefaßt werden, wenn mindestens die Hälfte seiner Mitglieder anwesend ist.“
* **§ 16 Abs 3:** „ist zur Beschlußfassung die Anwesenheit von mindestens drei Viertel der gewählten Personalvertreter erforderlich und bedarf der Beschluß der Zweidrittelmehrheit der abgegebenen Stimmen.“
* **§ 17 Abs 1:** „Die erste Sitzung (Konstituierung) eines Ausschusses hat spätestens vier Wochen nach der Kundmachung des Wahlergebnisses stattzufinden.“
  „Die Einberufung hat spätestens zwei Wochen vor der Sitzung“.
* **§ 19 Abs 1 und 6:** „einer länger als drei Monate dauernden Abwesenheit wegen“; „durch eine bereits länger als sechs Wochen dauernde Krankheit verhindert“.
* **§ 20 Abs 2:** „die Zahl der Mitglieder des Organs unter die Hälfte der festgesetzten Zahl sinkt;“ „bei Anwesenheit von mindestens drei Vierteln seiner Mitglieder mit mindestens zwei Dritteln der abgegebenen Stimmen den Rücktritt beschließt;“
* **§ 21 Satz 2:** „binnen sechs Wochen nach Beendigung der Tätigkeitsdauer des abtretenden Organs auszuschreiben.“
* **§ 22:** „auf die Dauer von fünf Jahren – vom Tage der Wahl an gerechnet – gewählt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Länger als drei Monate (§ 19 Abs 1 Z 2 und 3):** Abwesenheit vom Tag `von` bis einschließlich `bis`. Drei Monate sind voll mit dem Tag vor
  dem Monatstag; länger ist sie, wenn `bis` den Monatstag erreicht. Hat der Zielmonat den Tag nicht, ist der Klemmtag `offen`.
* **Fünf Jahre ‚vom Tage der Wahl an‘:** Ob die Periode mit dem Tag vor dem Jahrestag oder mit dem Jahrestag endet, sagt der Text nicht;
  `periodenEnde` gibt den Jahrestag, `inPeriode` antwortet am Jahrestag `offen`.

## Rechtsprechung

Die Suche beim VwGH nach ‚GdPVG Stmk 1994‘ (31. Dezember 2026) ergab fünf Rechtssätze; keiner betrifft die §§ 12 bis 22.

## Nicht modelliert

* **Wortlautfrage zu § 23 Abs 4:** Wer in eine dort genannte Gruppe kommt, ist nicht wählbar: Nach § 19 Abs 3 Z 1 erlischt die Funktion,
  nach § 19 Abs 1 Z 1 und 4 ruht sie nur. `ruhtAusGrund` folgt der besonderen Regel; `Erloeschen.waehlbarkeitWeg` ist für diese Fälle
  als `offen` einzugeben.
* § 14 Abs 1 Z 1 bis 3 und 5, Abs 2 bis 4 (Aufgaben des Zentralausschusses).
* § 18 (Beginn mit Annahme der Wahl, Ende): die Annahme steht in `Wahlverfahren.wahlAngenommen`.
* Die Ruhensgründe nach § 23 Abs 4 als Zugehörigkeit zu einer Personengruppe sind eine Eingabe.
-/

-- Modultabelle: §§ 12, 13, 15 bis 17, 19 bis 22 Gemeinde-Personalvertretungsgesetz 1994, Steiermark (Ausschüsse, Ruhen und Erlöschen, Periode) | `stmkgpvg_zentralausschuss_groesse`, `stmkgpvg_ruhen_drei_monate`

namespace AustrianLawLean.StmkGPVG.Ausschuss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkGPVG.Wahl

/-- Ab diesem Tag rechnet das Modul Kalendertage (`Datum.toTag`; das Gesetz steht seit 1994 im Index). -/
def inkraft : Datum := ⟨2000, 1, 1⟩

/-- Fassung seit 3. Juni 2014 (LGBl. Nr. 58/2014). -/
def fassungSeit2014 : Datum := ⟨2014, 6, 3⟩

/-! ## §§ 12 und 13: Größe des Zentralausschusses -/

/-- § 12 Abs 2 (Gemeinden bis 2 000 Bedienstete): fünf Mitglieder bis 300, je weitere (auch angefangene) 100 eines mehr. § 13 Abs 2 (über
    2 000): mindestens zwei und je angefangene 100 Bedienstete ein weiteres. @key p12/abs2 @key p13/abs2/satz1 @key p13/abs1 -/
def zentralausschussMitglieder (n : Nat) : Nat :=
  if n ≤ 300 then 5
  else if n ≤ 2000 then 5 + (n - 300 + 99) / 100
  else 2 + (n + 99) / 100

/-- Die Stufen 300 und 301 sowie der Sprung an der Grenze zu § 13: 2 000 Bedienstete ergeben 22 Mitglieder, 2 001 ergeben 23. -/
theorem stmkgpvg_zentralausschuss_groesse :
    zentralausschussMitglieder 300 = 5 ∧ zentralausschussMitglieder 301 = 6 ∧ zentralausschussMitglieder 400 = 6 ∧
    zentralausschussMitglieder 401 = 7 ∧ zentralausschussMitglieder 2000 = 22 ∧ zentralausschussMitglieder 2001 = 23 := by
  decide

/-! ## §§ 15 bis 17: Sitzungen und Beschlüsse -/

/-- § 15 Abs 1: Einberufung spätestens zwei Wochen vor der Sitzung, bei besonderer Dringlichkeit sofort. Die Schriftform ist nicht geprüft.
    @key p15/abs1/satz1 @key p15/abs1/satz2 -/
def sitzungEinberufungRechtzeitig (sitzung einberufung : Datum) (dringlich : Wertung) : Wertung :=
  if Datum.lt sitzung inkraft then .offen
  else if Datum.lt sitzung einberufung then .nein
  else Wertung.oder dringlich (spaetestensVor sitzung einberufung 14)

/-- § 15 Abs 1 Satz 3: auf Verlangen eines Drittels der Mitglieder unter Angabe des Grundes innerhalb von drei Wochen einzuberufen.
    `none` bei unmöglichen Zahlen. @key p15/abs1/satz3 -/
def sitzungAufVerlangen (verlangende mitglieder : Nat) (grund : Wertung) : Option Wertung :=
  if mitglieder = 0 ∨ mitglieder < verlangende then none
  else some (Wertung.und (Wertung.ofBool (decide (mitglieder ≤ 3 * verlangende))) grund)

/-- § 15 Abs 3: gültiger Beschluss nur bei Anwesenheit mindestens der Hälfte der Mitglieder und einfacher Mehrheit der abgegebenen Stimmen.
    @key p15/abs3 @key p17/abs3 -/
def ausschussBeschluss (ja abgegeben anwesend mitglieder : Nat) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja then none
  else some (decide (mitglieder ≤ 2 * anwesend ∧ abgegeben < 2 * ja))

/-- § 15 Abs 2: Ausschluss eines Mitglieds, das drei aufeinanderfolgenden Sitzungen unentschuldigt fernblieb: eine Befugnis des Ausschusses
    mit zwei Dritteln der abgegebenen Stimmen (auch Voraussetzung des § 19 Abs 3 Z 4). `none` bei unmöglichen Zahlen. Die Beschlussfähigkeit
    nach Abs 3 kommt hinzu. @key p15/abs2/satz2 @key p15/abs2/satz3 -/
def ausschlussMoeglich (unentschuldigtInFolge ja abgegeben anwesend mitglieder : Nat) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja then none
  else some (decide (3 ≤ unentschuldigtInFolge ∧ mitglieder ≤ 2 * anwesend ∧ 2 * abgegeben ≤ 3 * ja ∧ 0 < abgegeben))

/-- §§ 15 Abs 1 und 16 Abs 1: auf Verlangen „binnen drei Wochen“ bzw. „innerhalb von drei Wochen“ einzuberufen (Lesart: die Einberufung,
    nicht die Sitzung). Das Quorum prüft `sitzungAufVerlangen`. @key p15/abs1/satz3 @key p16/abs1 -/
def einberufungNachVerlangen (verlangen einberufung : Datum) : Wertung :=
  if Datum.lt verlangen inkraft ∨ Datum.lt einberufung verlangen = true then .offen
  else rechtzeitigMitOderOhneVerschiebung (verlangen.plusTage 21) einberufung

/-- § 6 Abs 1: Wird eine Dienststelle mit mindestens fünf Bediensteten neu geschaffen und keine Verfügung nach § 5 Abs 2 getroffen, ist die
    Wahl binnen zwölf Wochen auszuschreiben. `none` unter fünf Bediensteten. `offen` vor der Fassung seit 3. Juni 2014. `verfuegung` ist
    die Verfügung nach § 5 Abs 2: Mit ihr entsteht die Pflicht nicht (`ja` heißt: keine Frist verletzt). @key p6/abs1/satz1 -/
def ausschreibungNeueDienststelle (bedienstete : Nat) (schaffung ausschreibung : Datum) (verfuegung : Wertung) : Option Wertung :=
  if bedienstete < 5 then none
  else some <|
    if Datum.lt schaffung fassungSeit2014 ∨ Datum.lt ausschreibung schaffung = true then .offen
    else Wertung.oder verfuegung (rechtzeitigMitOderOhneVerschiebung (schaffung.plusTage 84) ausschreibung)

/-- § 16 Abs 1: Personalvertreterversammlung spätestens zwei Wochen vorher (in Gemeinden mit mehr als 2 000 Bediensteten), bei besonderer
    Dringlichkeit sofort. @key p16/abs1 -/
def pvVersammlungEinberufung (sitzung einberufung : Datum) (dringlich : Wertung) : Wertung :=
  sitzungEinberufungRechtzeitig sitzung einberufung dringlich

/-- § 16 Abs 3 Satz 1: gewöhnlicher Beschluss der Personalvertreterversammlung: mindestens die Hälfte der gewählten Personalvertreter
    anwesend, einfache Mehrheit der abgegebenen Stimmen. `none` bei unmöglichen Zahlen. @key p16/abs3/satz1 -/
def pvBeschluss (ja abgegeben anwesend gewaehlt : Nat) : Option Bool := ausschussBeschluss ja abgegeben anwesend gewaehlt

/-- § 16 Abs 3 Satz 2: Auflösung des Zentralausschusses: drei Viertel der gewählten Personalvertreter anwesend, zwei Drittel der
    abgegebenen Stimmen. @key p16/abs3/satz2 -/
def aufloesungBeschlossen (ja abgegeben anwesend gewaehlt : Nat) : Option Bool :=
  if gewaehlt = 0 ∨ gewaehlt < anwesend ∨ anwesend < abgegeben ∨ abgegeben < ja then none
  else some (decide (3 * gewaehlt ≤ 4 * anwesend ∧ 2 * abgegeben ≤ 3 * ja ∧ 0 < abgegeben))

/-- § 17 Abs 1: die erste Sitzung spätestens vier Wochen nach der Kundmachung des Wahlergebnisses. Fällt das Ende auf einen freien Tag,
    ist die Verschiebung offen. @key p17/abs1/satz1 -/
def konstituierungRechtzeitig (kundmachung sitzung : Datum) : Wertung :=
  if Datum.lt kundmachung inkraft ∨ Datum.lt sitzung kundmachung = true then .offen
  else rechtzeitigMitOderOhneVerschiebung (kundmachung.plusTage 28) sitzung

/-- § 17 Abs 1 letzter Satz: die Einberufung der konstituierenden Sitzung spätestens zwei Wochen vorher. @key p17/abs1/satz4 -/
def konstituierungEinberufung (sitzung einberufung : Datum) : Wertung :=
  if Datum.lt sitzung inkraft then .offen else spaetestensVor sitzung einberufung 14

/-! ## § 19: Ruhen und Erlöschen -/

/-- Die Ruhensgründe nach § 19 Abs 1. -/
inductive Ruhensgrund where
  /-- Z 1: Zugehörigkeit zu einer Personengruppe des § 23 Abs 4. -/
  | personengruppe
  /-- Z 4: Dienstenthebung (Suspendierung). -/
  | suspendierung
  /-- Z 5: strafgerichtliches Verfahren. -/
  | strafverfahren
  /-- Z 6: zeitlicher Ruhestand. -/
  | zeitlicherRuhestand
  deriving DecidableEq, Repr

/-- § 19 Abs 1 Z 1, 4 bis 6 und Abs 2: Ruht die Funktion aus diesem Grund? Nur bei Z 1 und 4 kann der Ausschuss beschließen, dass der
    Personalvertreter sie weiter ausübt. @key p19/abs1/z1 @key p19/abs1/z4 @key p19/abs1/z5 @key p19/abs1/z6 -/
def ruhtAusGrund (g : Ruhensgrund) (weiterausuebungBeschlossen : Wertung) : Wertung :=
  match g with
  | .personengruppe | .suspendierung => Wertung.nicht weiterausuebungBeschlossen
  | _ => .ja

/-- § 19 Abs 1 Z 2 und 3: Ruht die Funktion bei einer Abwesenheit (Karenzurlaub, Präsenz- oder Zivildienst, Zuteilung außerhalb) von `von`
    bis einschließlich `bis`, weil sie länger als drei Monate dauert? @key p19/abs1/z2 @key p19/abs1/z3 -/
def laengerAlsDreiMonate (von bis : Datum) : Wertung :=
  if Datum.lt von inkraft ∨ Datum.lt bis von then .offen
  else
    let drei := von.plusMonate 3
    if drei.tag < von.tag then
      (if Datum.lt drei bis then .ja else if bis = drei then .offen else .nein)
    else Wertung.ofBool (Datum.le drei bis)

/-- § 19 Abs 6: Verhinderung durch eine „länger als sechs Wochen“ dauernde Krankheit (oder ein so langer Urlaub): sinngemäß Ruhen.
    `tage` sind die Kalendertage der Verhinderung. @key p19/abs6 -/
def krankheitRuht (tage : Nat) : Bool := decide (42 < tage)

/-- § 19 Abs 1 Z 2: Ruht die Funktion während eines Karenzurlaubes oder Präsenz- oder Zivildienstes von `von` bis einschließlich `bis`?
    Länger als drei Monate: `ja`. Kürzer, aber länger als sechs Wochen: `offen`, denn nach Abs 6 ruht die Funktion auch, wenn jemand „für
    länger als sechs Wochen beurlaubt“ ist; ob die Drei-Monats-Regel des Abs 1 Z 2 das für diese Abwesenheiten verdrängt, sagt der Text
    nicht. Ob auch ein Präsenz- oder Zivildienst eine Beurlaubung ist, ist ebenso nicht gesagt. @key p19/abs1/z2 -/
def ruhtBeiKarenzOderDienst (von bis : Datum) : Wertung :=
  if Datum.lt von inkraft ∨ Datum.lt bis von then .offen
  else match laengerAlsDreiMonate von bis with
    | .nein => if krankheitRuht (bis.toTag + 1 - von.toTag) then .offen else .nein
    | w => w

/-- § 19 Abs 2 Satz 2: Ist gegen einen Personalvertreter ein Disziplinarverfahren anhängig, kann der Dienststellenausschuss, wenn kein
    Zentralausschuss besteht, das Ruhen beschließen, wenn eine Beeinträchtigung der Interessen der Personalvertretung zu erwarten ist. Mit
    Zentralausschuss sagt der Satz nichts (`offen`). @key p19/abs2/satz2 -/
def ruhtWegenDisziplinarverfahren (zentralausschussBesteht : Bool) (anhaengig beeintraechtigungZuErwarten beschlossen : Wertung) : Wertung :=
  if zentralausschussBesteht then .offen
  else Wertung.und anhaengig (Wertung.und beeintraechtigungZuErwarten beschlossen)

/-- Die Erlöschensgründe nach § 19 Abs 3. -/
structure Erloeschen where
  /-- Z 1: ein Umstand, der die Wählbarkeit ausschließt, tritt ein oder wird bekannt. -/
  waehlbarkeitWeg : Wertung
  /-- Z 2: Verzicht. -/
  verzicht : Wertung
  /-- Z 3: Entscheidung nach § 40 Abs 4. -/
  entscheidung40 : Wertung
  /-- Z 4: unentschuldigtes Fernbleiben an drei aufeinanderfolgenden Sitzungen **und** Beschluss des Ausschusses (`ausschlussMoeglich`). -/
  ausschlussBeschlossen : Wertung
  /-- Z 5: Versetzung auf einen Dienstposten außerhalb des Wirkungsbereiches. -/
  versetzungAusserhalb : Wertung
  /-- Z 6: dauernder Ruhestand oder Ende des Dienstverhältnisses. -/
  ruhestandOderEnde : Wertung
  /-- § 46a Abs 1 Z 2 lit b: Die Aufsichtsbehörde hat das Mitglied der Funktion enthoben. -/
  aufsichtEnthoben : Wertung

/-- § 19 Abs 3 und § 46a Abs 1: Die Funktion endet, wenn einer der sechs Gründe vorliegt oder die Aufsicht das Mitglied enthebt. @key p19/abs3 -/
def erloschen (e : Erloeschen) : Wertung :=
  Wertung.oder e.waehlbarkeitWeg (Wertung.oder e.verzicht (Wertung.oder e.entscheidung40
    (Wertung.oder e.ausschlussBeschlossen (Wertung.oder e.versetzungAusserhalb (Wertung.oder e.ruhestandOderEnde e.aufsichtEnthoben)))))

/-! ## §§ 20 bis 22: Ende der Organe, Neuwahl, Periode -/

/-- § 20 Abs 2 Z 2: Die Zahl der Mitglieder sinkt „unter die Hälfte der festgesetzten Zahl“ (genau die Hälfte genügt nicht).
    @key p20/abs2/z2 -/
def unterHaelfte (mitglieder festgesetzt : Nat) : Bool := decide (2 * mitglieder < festgesetzt)

/-- § 20 Abs 2 Z 3: Rücktrittsbeschluss: drei Viertel der Mitglieder anwesend und zwei Drittel der abgegebenen Stimmen. @key p20/abs2/z3 -/
def ruecktrittBeschlossen (ja abgegeben anwesend mitglieder : Nat) : Option Bool :=
  aufloesungBeschlossen ja abgegeben anwesend mitglieder

/-- § 20 Abs 2: Gründe des vorzeitigen Endes. -/
structure Endegruende where
  /-- Z 1: Die Dienststelle ist aufgelassen. -/
  aufgelassen : Wertung
  /-- Z 2: Mitgliederzahl unter der Hälfte. -/
  unterHaelfte : Wertung
  /-- Z 3: Rücktritt beschlossen. -/
  ruecktritt : Wertung
  /-- Z 4: Enthebung durch die Dienststellenversammlung. -/
  enthebung : Wertung
  /-- Z 5: Auflösung des Zentralausschusses. -/
  aufloesung : Wertung
  /-- § 46a Abs 1 Z 2 lit a: Die Aufsichtsbehörde hat das Organ aufgelöst. -/
  aufsichtAufgeloest : Wertung

/-- § 20 Abs 2 und § 46a Abs 1: Endet die Funktion des Organs vor Ablauf der Zeit? @key p20/abs2 -/
def vorzeitigesEnde (g : Endegruende) : Wertung :=
  Wertung.oder g.aufgelassen (Wertung.oder g.unterHaelfte (Wertung.oder g.ruecktritt (Wertung.oder g.enthebung (Wertung.oder g.aufloesung g.aufsichtAufgeloest))))

/-- § 21 Satz 2: In den Fällen des § 20 Abs 2 Z 2 bis 5 ist die Neuwahl binnen sechs Wochen nach Beendigung der Tätigkeit auszuschreiben
    (für den Rest der Periode). Bei Auflassung der Dienststelle (Z 1) und bei Auflösung durch die Aufsicht (§ 46a) nennt der Text
    keine: ohne festgestellten Fall nach Z 2 bis 5 (`fallMitFrist`) ist es `offen`. @key p21/t1/satz2 -/
def neuwahlAusschreibung (ende ausschreibung : Datum) (fallMitFrist : Wertung) : Wertung :=
  if Datum.lt ende inkraft ∨ Datum.lt ausschreibung ende = true ∨ fallMitFrist ≠ .ja then .offen
  else rechtzeitigMitOderOhneVerschiebung (ende.plusTage 42) ausschreibung

/-- § 22: das fünfte Jahr nach dem Wahltag (der Jahrestag). `none` für Wahltage vor dem 3. Juni 2014. @key p22/t1/satz1 -/
def periodenEnde (wahltag : Datum) : Option Datum :=
  if Datum.lt wahltag fassungSeit2014 then none else some (wahltag.plusJahre 5)

/-- § 22: Liegt `tag` in der Periode eines am `wahltag` gewählten Organs? Am Jahrestag `offen` (Lesart, siehe Kopf); `massnahmen` ist die
    Verlängerung nach § 26 Abs 4: liegt sie vor oder ist sie offen, ist nach dem Jahrestag `offen`. -/
def inPeriode (wahltag tag : Datum) (massnahmen : Wertung) : Wertung :=
  match periodenEnde wahltag with
  | none => .offen
  | some e =>
    if Datum.lt tag wahltag then .nein
    else if Datum.lt tag e then .ja
    else if tag = e then .offen
    else match massnahmen with
      | .nein => .nein
      | _ => .offen

/-- **Die Hälfte genügt noch:** Ein Organ endet wegen der Mitgliederzahl erst, wenn weniger als die Hälfte bleibt. -/
theorem stmkgpvg_genau_haelfte (n : Nat) : unterHaelfte n (2 * n) = false := by
  simp [unterHaelfte]

/-- Beispiele: 2 von 5 ist unter der Hälfte, 3 nicht; Rücktritt mit 6 von 8 anwesenden Mitgliedern und zwei Dritteln; mit nur 5 Anwesenden nicht (6 Stimmen bei
    5 Anwesenden sind unmöglich). -/
theorem stmkgpvg_ende_beispiele :
    unterHaelfte 2 5 = true ∧ unterHaelfte 3 5 = false ∧ ruecktrittBeschlossen 4 6 6 8 = some true ∧
    ruecktrittBeschlossen 4 6 5 8 = none ∧ ruecktrittBeschlossen 4 5 5 8 = some false ∧
    ruecktrittBeschlossen 3 6 6 8 = some false ∧
    vorzeitigesEnde ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧ vorzeitigesEnde ⟨.nein, .offen, .nein, .ja, .nein, .nein⟩ = .ja ∧
    vorzeitigesEnde ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩ = .ja ∧
    erloschen ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧ erloschen ⟨.nein, .ja, .nein, .nein, .nein, .nein, .nein⟩ = .ja ∧
    erloschen ⟨.nein, .nein, .nein, .offen, .nein, .nein, .nein⟩ = .offen := by
  decide

/-- Ausschussbeschlüsse: Hälfte anwesend genügt; Gleichstand reicht nicht; Ausschluss erst nach der dritten Sitzung. -/
theorem stmkgpvg_beschluss_beispiele :
    ausschussBeschluss 2 3 3 6 = some true ∧ ausschussBeschluss 2 2 2 6 = some false ∧ ausschussBeschluss 2 4 4 6 = some false ∧
    ausschlussMoeglich 3 4 6 6 8 = some true ∧ ausschlussMoeglich 2 4 6 6 8 = some false ∧
    ausschlussMoeglich 3 3 6 6 8 = some false ∧ ausschussBeschluss 3 2 3 6 = none ∧
    sitzungAufVerlangen 2 6 .ja = some .ja ∧ sitzungAufVerlangen 1 6 .ja = some .nein ∧
    pvBeschluss 2 3 3 6 = some true ∧ pvBeschluss 2 4 3 6 = none ∧ pvBeschluss 2 2 2 6 = some false := by
  decide

/-- **Länger als drei Monate:** Abwesenheit ab 1. März 2027 bis 31. Mai sind genau drei Monate (`nein`), bis 1. Juni länger. Ab 30. November 2026
    klemmt der Februar: bis 28. Februar `offen`. Die sechs Wochen der Krankheit: 42 Tage nicht, 43 ja. -/
theorem stmkgpvg_ruhen_drei_monate :
    laengerAlsDreiMonate ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ = .nein ∧ laengerAlsDreiMonate ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    laengerAlsDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 2, 27⟩ = .nein ∧ laengerAlsDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .offen ∧
    laengerAlsDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .ja ∧ krankheitRuht 42 = false ∧ krankheitRuht 43 = true ∧
    ruhtAusGrund .suspendierung .ja = .nein ∧ ruhtAusGrund .suspendierung .nein = .ja ∧
    ruhtAusGrund .strafverfahren .ja = .ja := by
  decide

/-- Periode: gewählt am 6. Juni 2027, am 5. Juni 2032 im Amt, am 6. Juni `offen`, danach vorbei, außer § 26 Abs 4 verlängert. -/
theorem stmkgpvg_periode_grenzen :
    inPeriode ⟨2027, 6, 6⟩ ⟨2032, 6, 5⟩ .nein = .ja ∧ inPeriode ⟨2027, 6, 6⟩ ⟨2032, 6, 6⟩ .nein = .offen ∧
    inPeriode ⟨2027, 6, 6⟩ ⟨2032, 6, 7⟩ .nein = .nein ∧ inPeriode ⟨2027, 6, 6⟩ ⟨2032, 6, 7⟩ .ja = .offen ∧
    inPeriode ⟨2027, 6, 6⟩ ⟨2027, 6, 5⟩ .nein = .nein ∧ periodenEnde ⟨2014, 6, 2⟩ = none := by
  decide

set_option maxRecDepth 100000 in
/-- Karenz vom 1. März bis 31. Mai 2027: über sechs Wochen, nicht über drei Monate: `offen`; 42 Tage: `nein`; bis 1. Juni: `ja`. Neue
    Dienststelle am 1. März 2027: Ausschreibung bis 24. Mai. Disziplinarverfahren ohne Zentralausschuss: Ruhen nur durch Beschluss. -/
theorem stmkgpvg_karenz_und_neue_dienststelle :
    ruhtBeiKarenzOderDienst ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ = .offen ∧ ruhtBeiKarenzOderDienst ⟨2027, 3, 1⟩ ⟨2027, 4, 11⟩ = .nein ∧
    ruhtBeiKarenzOderDienst ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = .offen ∧ ruhtBeiKarenzOderDienst ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧
    ruhtWegenDisziplinarverfahren false .ja .ja .ja = .ja ∧ ruhtWegenDisziplinarverfahren false .ja .ja .nein = .nein ∧
    ruhtWegenDisziplinarverfahren true .ja .ja .ja = .offen ∧
    ausschreibungNeueDienststelle 5 ⟨2027, 3, 1⟩ ⟨2027, 5, 24⟩ .nein = some .ja ∧
    ausschreibungNeueDienststelle 5 ⟨2027, 3, 1⟩ ⟨2027, 5, 25⟩ .nein = some .nein ∧
    ausschreibungNeueDienststelle 4 ⟨2027, 3, 1⟩ ⟨2027, 5, 24⟩ .nein = none ∧
    einberufungNachVerlangen ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ einberufungNachVerlangen ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein := by
  decide

set_option maxRecDepth 100000 in
/-- Konstituierung nach Kundmachung am 1. März 2027: am 29. März rechtzeitig, am 31. März nicht (29. März ist der Ostermontag: `offen`
    am 30.). Neuwahlausschreibung sechs Wochen nach dem Ende. -/
theorem stmkgpvg_ausschuss_fristen :
    konstituierungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ konstituierungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
    konstituierungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein ∧
    konstituierungEinberufung ⟨2027, 3, 29⟩ ⟨2027, 3, 15⟩ = .ja ∧ konstituierungEinberufung ⟨2027, 3, 29⟩ ⟨2027, 3, 16⟩ = .nein ∧
    neuwahlAusschreibung ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ .ja = .ja ∧ neuwahlAusschreibung ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ .ja = .nein ∧
    sitzungEinberufungRechtzeitig ⟨2027, 5, 25⟩ ⟨2027, 5, 12⟩ .nein = .nein ∧
    pvVersammlungEinberufung ⟨2027, 5, 25⟩ ⟨2027, 5, 11⟩ .nein = .ja := by
  decide

set_option maxRecDepth 100000 in
/-- Beginn der gerechneten Fassungen: der erste Tag zählt, der Tag davor ist offen; Handeln am selben Tag ist möglich. -/
theorem stmkgpvg_ausschuss_fristraender :
    einberufungNachVerlangen ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    einberufungNachVerlangen ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja ∧
    konstituierungRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    konstituierungRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja ∧
    ausschreibungNeueDienststelle 5 ⟨2014, 6, 2⟩ ⟨2014, 6, 3⟩ .nein = some .offen ∧
    ausschreibungNeueDienststelle 5 ⟨2014, 6, 3⟩ ⟨2014, 6, 3⟩ .nein = some .ja ∧
    neuwahlAusschreibung ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ .ja = .offen ∧
    neuwahlAusschreibung ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ .ja = .ja := by
  decide +kernel

end AustrianLawLean.StmkGPVG.Ausschuss
