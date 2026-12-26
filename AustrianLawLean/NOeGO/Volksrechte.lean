import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# NÖ Gemeindeordnung 1973: Initiativantrag und Volksbefragung in der Gemeinde

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer `20000105`, Fassung vom 26. Dezember 2026, CC BY 4.0.
Fassung: § 16 (`LNO40001683`), § 16a (`LNO40085186`), § 16b (`LNO40001685`), § 63 (`LNO40001733`), § 64 (`LNO40085236`),
§ 65 (`LNO40060998`), § 66 (`LNO40001736`), § 121 (`LNO40085303`, Bruchzahlen).

Zitate (wörtlich, Auszüge):

* **§ 16 Abs 4:** „Der Initiativantrag muß von mindestens so vielen Wahlberechtigten unterstützt werden, als bei der letzten
  Gemeinderatswahl Stimmen für die Erlangung eines Gemeinderatsmandates notwendig waren.“
* **§ 16b Abs 1 Satz 1:** „Betrifft eine Initiative die Anordnung einer zulässigen Volksbefragung und wird diese Initiative von
  mehr als 10 % aller Wahlberechtigten unterstützt, muß der Gemeinderat die Volksbefragung anordnen, sofern der Gegenstand vom
  zuständigen Gemeindeorgan nicht bereits erledigt worden ist und der Zustellungsbevollmächtigte nicht auf der Durchführung der
  Volksbefragung beharrt.“
* **§ 64 Abs 1:** „Der Bürgermeister hat die Volksbefragung binnen vier Wochen nach ihrer Anordnung (§ 63), frühestens jedoch
  am Tag nach dem Stichtag, auszuschreiben. Stichtag ist der Tag eine Woche nach der Anordnung der Volksbefragung.“
* **§ 66 Abs 2 Satz 1:** „Die gestellte Frage gilt als bejaht, wenn mehr als die Hälfte der abgegebenen gültigen Stimmen auf
  “Ja” lauten.“

## Geltungsbeginn

§§ 16, 16b und 63 gelten ab 1. Jänner 2015 (Erfassungsstichtag des RIS), § 65 ab 1. Juni 2022. § 16a (`LNO40085186`) und § 64
(`LNO40085236`) gelten in der heutigen Fassung ab 27. Jänner 2026; die Fassungen davor (`LNO40055154` ab 16. Februar 2021,
`LNO40060997` ab 1. Juni 2022) hatten dieselben Regeln zur Nichtbehandlung und dieselben Fristen, § 64 Abs 4 verlängerte die
Ausschreibungsfrist aber auch während der COVID-19-Maßnahmen. Funktionen mit Stichtag antworten für frühere Tage mit `none`.

Übergangsbestimmung zu LGBl. Nr. 23/2022 (§§ 64 Abs 1 und 2, 65 Abs 2 ab 1. Juni 2022): ‚Volksbefragungen, deren Stichtag vor
dem Inkrafttreten liegt, sind nach der bisherigen Rechtslage durchzuführen.‘ `ausschreibungRechtzeitig` knüpft deshalb an den
Stichtag an. `befragungstagZulaessig` und `beschwerdeEntscheidungRechtzeitig` bekommen den Stichtag nicht und setzen voraus,
dass er nicht vor dem 1. Juni 2022 liegt.

## Rechtsprechung

Abfragen am 26. Dezember 2026 (RIS-API; Norm ‚GdO NÖ 1973‘ bzw. ‚Nö GdO 1973‘, VwGH und VfGH; Suchworte ‚Volksbefragung
Gemeindeordnung‘).

* **VfGH 3. 12. 2012, B990/12** (ECLI:AT:VFGH:2012:B990.2012): Verfassungsrechtlich unbedenklich ist »die Nichtzulassung eines
  Initiativantrages, der ganz oder überwiegend auf Abgaben Einfluss hat«; die Frage nach Parkabgabezonen fällt darunter.
* **VfGH 24. 6. 2025, V99/2024** (ECLI:AT:VFGH:2025:V99.2024): Eine Frage nach den ‚erforderlichen Maßnahmen im eigenen
  Wirkungsbereich‘ für Windräder war unklar: »Die Fragestellung ist demnach … nicht klar und eindeutig formuliert«. Ebenso zur
  Klarheit VfGH 20. 6. 2012, V23/12. **Rechtsprechungssatz** `v99_2024_unklare_frage`.
* **VwGH 7. 5. 2026, Ra 2026/01/0047** (ECLI:AT:VWGH:2026:RA2026010047.L02): Das Recht aus § 16b ist verfassungsgesetzlich
  gewährleistet (Zuständigkeit des VfGH); zur Auslegung des ‚sofern‘ in § 16b Abs 1 sagt der Rechtssatz nichts.
* VfGH 27. 9. 2007, WI-1/06 (Anfechtung eines Ergebnisses nur in angemessener Zeit), VfGH 27. 6. 2017, E1823/2017, und VfGH
  17. 6. 2000, B900/99 (Verfahren) sind nicht modelliert.

Die Suche in den Entscheidungstexten des LVwG ergab 12 Treffer je Suchwort. Zu § 16b:

* **LVwG NÖ 23. 1. 2015, LVwG-AB-14-0811**: »Dahingegen ist die Frage, ob der Gegenstand der Volksbefragung im Sinne des § 16b
  durch diesen Beschluss bereits erledigt ist und ob der Zustellungsbevollmächtigte nicht auf deren Durchführung beharrt,
  nicht im Rahmen des Prüfungsverfahrens nach § 16a Abs. 1 NÖ Gemeindeordnung 1973 zu prüfen.«

Keine der abgerufenen Entscheidungen (2015 bis 2026) entscheidet, ob der Gemeinderat anordnen muss, wenn der
Zustellungsbevollmächtigte beharrt. Die Entscheidung zu GdO 1965 aus 2014 wurde nicht abgerufen.

## Befunde

* **§ 16b Abs 1: Wortlaut und Zweck widersprechen sich.** Die Pflicht zur Anordnung entfällt, „sofern“ die Sache nicht erledigt ist „und“ der
  Zustellungsbevollmächtigte nicht beharrt. Sicher ist nur: unerledigt und ohne Beharren besteht die Pflicht, erledigt und ohne
  Beharren besteht sie nicht. Beharrt der Bevollmächtigte, entfiele nach dem Wortlaut die Pflicht, obwohl er gerade die
  Befragung will. Die andere Lesart (keine Pflicht nur, wenn die Sache erledigt ist und nicht beharrt wird) ergäbe die
  Pflicht; das Modell entscheidet nicht und sagt `offen` (`anordnungspflicht_beharren_offen`).

## Lesarten

* „mehr als 10 %“: `10 · n > w`. § 121 rundet Bruchzahlen (über 0,5 auf, sonst weg); wo die gerundete Schwelle zu einem anderen
  Ergebnis führt als die genaue, ist das Ergebnis `offen`. „mindestens so vielen … als … Stimmen für die Erlangung eines Gemeinderatsmandates notwendig
  waren“: Die Zahl der Stimmen ist eine Eingabe (sie ergibt sich aus der Gemeinderatswahlordnung).
* „Der Tag eine Woche nach der Anordnung“: Anordnung plus 7 Tage; „frühestens jedoch am Tag nach dem Stichtag“: ab Anordnung plus 8.
* „spätestens am siebenten dem Tage der Ausschreibung nachfolgenden Sonntag“: der siebente Sonntag nach dem Tag der
  Ausschreibung.

## Nicht modelliert

* § 65 Abs 2 Satz 1: Das Verzeichnis der Stimmberechtigten liegt ab der Ausschreibung drei Tage zur Einsicht auf.
* § 66 Abs 1: Die Kundmachung des Ergebnisses ‚unterliegt keinem Rechtsmittel‘.
* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Unterbrechung und Verlängerung von Fristen) sind nicht berücksichtigt: Für
  Fristen, die zwischen 16. März und 1. Mai 2020 laufen, gibt das Modell keine verlässliche Antwort.
* @nicht-modelliert p16/abs1: Begriff der Gemeindemitglieder; knüpft an die Wahlberechtigung.
* @nicht-modelliert p16a/abs3: entfallen.
* @nicht-modelliert p16a/abs4: entfallen.
* @nicht-modelliert p16b/abs2: Verständigung des Zustellungsbevollmächtigten.
* @nicht-modelliert p64/abs3: Inhalt und Verlautbarung der Ausschreibung.
* @nicht-modelliert p65/abs1: Gemeindewahlbehörde und sinngemäße Anwendung der Gemeinderatswahlordnung.
* @nicht-modelliert p65/abs3: Form der Stimmzettel.
* @nicht-modelliert p65/abs4: Verweis auf den 18. Abschnitt des Strafgesetzbuches.
* @nicht-modelliert p66/abs3: Zuleitung an das zuständige Organ.
-/

-- Modultabelle: §§ 16, 16a, 16b, 63 bis 66 NÖ GemO | `anordnungspflicht_beharren_offen`

namespace AustrianLawLean.NOeGO.Volksrechte

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

def beginn16 : Datum := ⟨2015, 1, 1⟩
def beginn16a : Datum := ⟨2021, 2, 16⟩
def beginn64 : Datum := ⟨2022, 6, 1⟩
/-- Beginn der Fassung des § 64 ohne die COVID-19-Verlängerung. -/
def beginn64neu : Datum := ⟨2026, 1, 27⟩

/-! ## §§ 16 und 16a: Initiativantrag -/

/-- § 16 Abs 2: Aufgaben oder Maßnahmen, soweit sie im Interesse der Gemeinde oder einzelner Ortsteile liegen (Wertung), nur
eigener Wirkungsbereich; keine individuellen Verwaltungsakte und keine Angelegenheiten, die ganz oder überwiegend auf Abgaben
Einfluss haben.
@key 20000105/p16/abs2 -/
def initiativeGegenstandZulaessig (imGemeindeinteresse : Wertung)
    (eigenerBereich individuellerVerwaltungsakt ueberwiegendAbgaben : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginn16 stichtag <| Wertung.und
    (Wertung.ofBool (eigenerBereich && !individuellerVerwaltungsakt && !ueberwiegendAbgaben)) imGemeindeinteresse

/-- § 16 Abs 3 lit a bis d: Pflichtinhalt des Antrags.
@key 20000105/p16/abs3 -/
def initiativeVollstaendig (begehren organ bevollmaechtigterUndVertreter unterstuetzerMitUnterschrift : Bool) : Bool :=
  begehren && organ && bevollmaechtigterUndVertreter && unterstuetzerMitUnterschrift

/-- § 16 Abs 4: mindestens so viele Unterstützer, wie bei der letzten Gemeinderatswahl Stimmen für ein Mandat nötig waren
(`mandatsstimmen`). Stichtag ist der Tag des Einlangens.
@key 20000105/p16/abs4 -/
def initiativeGenugUnterstuetzt (unterstuetzer mandatsstimmen w : Nat) (einlangen : Datum) : Option Wertung :=
  seit beginn16 einlangen <|
    if mandatsstimmen = 0 then .offen
    else pruefeZahl unterstuetzer w (decide (mandatsstimmen ≤ unterstuetzer))

/-- § 16a Abs 1: Der Bürgermeister spricht mit Bescheid ab, dass die Behandlung unterbleibt, bei einem dieser Gründe; sonst ist
der Antrag zu behandeln.
@key 20000105/p16a/abs1 -/
def behandlungUnterbleibt (formmangel nichtEigenerBereich individuellOderAbgaben organUnzustaendig bereitsErledigt : Bool)
    (einlangen : Datum) : Option Wertung :=
  seit beginn16a einlangen
    (Wertung.ofBool (formmangel || nichtEigenerBereich || individuellOderAbgaben || organUnzustaendig || bereitsErledigt))

/-- § 16a Abs 2: Gehört die Sache in den Gemeinderat oder Gemeindevorstand, kommt sie auf die Tagesordnung der nächstmöglichen
Sitzung.
@key 20000105/p16a/abs2 -/
def aufTagesordnung (organGemeinderatOderVorstand naechstmoeglicheSitzung : Bool) : Bool :=
  !organGemeinderatOderVorstand || naechstmoeglicheSitzung

/-! ## § 16b: Initiative auf Anordnung einer Volksbefragung -/

/-- § 16b Abs 1 Satz 2: „mehr als 10 %“ prüft der Bürgermeister. -/
def mehrAlsZehnProzent (unterstuetzer w : Nat) : Wertung :=
  let genau := decide (w < 10 * unterstuetzer)
  let gerundet := decide ((if 5 < w % 10 then w / 10 + 1 else w / 10) < unterstuetzer)
  if genau = gerundet then pruefeZahl unterstuetzer w genau else .offen

/-- § 16b Abs 1 Satz 1: Muss der Gemeinderat die Volksbefragung anordnen? Beharrt der Zustellungsbevollmächtigte, ist der Satz
nicht eindeutig (`offen`).
@key 20000105/p16b/abs1 -/
def anordnungspflicht (zulaessig : Bool) (unterstuetzer w : Nat) (erledigt beharrt : Bool) (einlangen : Datum) :
    Option Wertung :=
  seit beginn16 einlangen <|
    Wertung.und (Wertung.und (Wertung.ofBool zulaessig) (mehrAlsZehnProzent unterstuetzer w)) <|
      if beharrt then .offen else Wertung.ofBool (!erledigt)

/-- Beharrt der Zustellungsbevollmächtigte bei einer zulässigen, ausreichend unterstützten Initiative, lässt das Modell die
Pflicht offen, ob die Sache erledigt ist oder nicht. -/
theorem anordnungspflicht_beharren_offen (unterstuetzer w : Nat) (erledigt : Bool) (einlangen : Datum)
    (h : mehrAlsZehnProzent unterstuetzer w = .ja) (hd : Datum.le beginn16 einlangen = true) :
    anordnungspflicht true unterstuetzer w erledigt true einlangen = some .offen := by
  unfold anordnungspflicht seit
  rw [h, hd]
  simp [Wertung.ofBool, Wertung.und]

/-! ## §§ 63 bis 66: Volksbefragung -/

/-- § 63 Abs 1: eigener Wirkungsbereich, keine individuellen Verwaltungsakte und keine überwiegend abgabenrechtlichen Sachen.
@key 20000105/p63/abs1 -/
def befragungGegenstandZulaessig (eigenerBereich individuellerVerwaltungsakt ueberwiegendAbgabenrechtlich : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit beginn16 stichtag
    (Wertung.ofBool (eigenerBereich && !individuellerVerwaltungsakt && !ueberwiegendAbgabenrechtlich))

/-- § 63 Abs 2 Satz 1: Die Frage muss so eindeutig gestellt sein, dass sie mit Ja oder Nein beantwortet oder die Variante
bestimmt bezeichnet werden kann; ob sie klar ist, ist eine Wertung.
@key 20000105/p63/abs2/satz1 -/
def frageZulaessig (jaNeinOderVarianten : Bool) (eindeutig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool jaNeinOderVarianten) eindeutig

/-- **Rechtsprechungssatz (VfGH 24. 6. 2025, V99/2024):** Ist die Fragestellung unklar, genügt nicht, dass sie mit Ja oder
Nein beantwortet werden kann. -/
theorem v99_2024_unklare_frage : frageZulaessig true .nein = .nein ∧ frageZulaessig true .offen = .offen := by decide

example : frageZulaessig true .ja = .ja ∧ frageZulaessig false .ja = .nein := by decide

/-- § 63 Abs 2: Frage mit Ja oder Nein oder bestimmt bezeichnete Varianten; gleich einem Gemeinderatsbeschluss nur mit
Bedeckung der Ausgaben.
@key 20000105/p63/abs2/satz2 -/
def ergebnisWieBeschluss (beschlossen ausgabenBedeckt : Bool) : Bool := beschlossen && ausgabenBedeckt

/-- § 64 Abs 1 Satz 2: Stichtag eine Woche nach der Anordnung. -/
def stichtagBefragung (anordnung : Datum) : Datum := anordnung.plusTage 7

/-- § 64 Abs 1 und 4: Ausschreibung frühestens am Tag nach dem Stichtag, spätestens vier Wochen nach der Anordnung; bei
außergewöhnlichen Verhältnissen (§ 44 Abs 4) zwölf Wochen länger. Die frühere COVID-19-Verlängerung ist nicht modelliert
(`offen` für Anordnungen vor dem 27. Jänner 2026, die die einfache Frist überschreiten).
@key 20000105/p64/abs1
@key 20000105/p64/abs4 -/
def ausschreibungRechtzeitig (anordnung ausschreibung : Datum) (aussergewoehnlich : Bool) : Option Wertung :=
  seit beginn64 (stichtagBefragung anordnung) <|
    if Datum.lt ausschreibung (anordnung.plusTage 8) then .nein
    else
      let ende := binnenTagen anordnung ausschreibung (if aussergewoehnlich then 112 else 28)
      if Datum.lt anordnung beginn64neu && ende != .ja then .offen else ende

/-- § 64 Abs 2: der siebente Sonntag nach dem Tag der Ausschreibung (letzter zulässiger Befragungstag).
@key 20000105/p64/abs2 -/
def letzterBefragungstag (ausschreibung : Datum) : Datum :=
  let w := ausschreibung.wochentag
  ausschreibung.plusTage (if w = 6 then 49 else 6 - w + 42)

/-- § 64 Abs 2: nach der Ausschreibung und spätestens am `letzterBefragungstag`. Ob die nach § 65 Abs 1 sinngemäß geltende
Gemeinderatswahlordnung einen Sonntag verlangt, ist nicht gelesen: ein anderer Tag im Zeitraum ist `offen`. -/
def befragungstagZulaessig (ausschreibung tag : Datum) : Option Wertung :=
  seit beginn64 ausschreibung <|
    if Datum.lt ausschreibung tag && Datum.le tag (letzterBefragungstag ausschreibung) then
      if tag.wochentag == 6 then .ja else .offen
    else .nein

/-- § 65 Abs 2 Satz 1: Das Verzeichnis liegt ab der Ausschreibung drei Tage zur Einsicht auf; das Landesverwaltungsgericht
entscheidet über Beschwerden binnen 7 Tagen nach Einlangen.
@key 20000105/p65/abs2 -/
def beschwerdeEntscheidungRechtzeitig (einlangen entscheidung : Datum) : Option Wertung :=
  seit beginn64 einlangen (binnenTagen einlangen entscheidung 7)

/-- § 66 Abs 1: Kundmachung des Ergebnisses spätestens am dritten Tag nach dem Abstimmungstag.
@key 20000105/p66/abs1 -/
def ergebnisKundmachungRechtzeitig (abstimmung kundmachung : Datum) : Option Wertung :=
  seit beginn16 abstimmung (binnenTagen abstimmung kundmachung 3)

/-- § 66 Abs 2 Satz 1: bejaht mit mehr als der Hälfte der gültigen Stimmen.
@key 20000105/p66/abs2/satz1 -/
def bejaht (ja gueltig : Nat) : Wertung := pruefeZahl ja gueltig (decide (gueltig < 2 * ja))

/-- § 66 Abs 2 Satz 2: Bei Varianten ist die mit den meisten Stimmen erwählt; bei Stimmengleichheit an der Spitze sagt das
Gesetz nichts (`none`).
@key 20000105/p66/abs2/satz2 -/
def gewaehlteVariante : List Nat → Option Nat
  | [] => none
  | x :: xs =>
    let m := xs.foldl max x
    if (x :: xs).count m = 1 then some ((x :: xs).idxOf m) else none

example : initiativeGegenstandZulaessig .ja true false false ⟨2026, 12, 1⟩ = some .ja ∧
    initiativeGegenstandZulaessig .offen true false false ⟨2026, 12, 1⟩ = some .offen ∧
    initiativeGegenstandZulaessig .ja true false true ⟨2026, 12, 1⟩ = some .nein ∧
    initiativeGegenstandZulaessig .ja true false false ⟨2014, 12, 31⟩ = none := by decide +kernel
example : initiativeVollstaendig true true true true = true ∧ initiativeVollstaendig true true false true = false := by decide
example : initiativeGenugUnterstuetzt 80 80 2000 ⟨2026, 12, 1⟩ = some .ja ∧
    initiativeGenugUnterstuetzt 79 80 2000 ⟨2026, 12, 1⟩ = some .nein ∧
    initiativeGenugUnterstuetzt 80 0 2000 ⟨2026, 12, 1⟩ = some .offen := by decide +kernel
example : behandlungUnterbleibt false false false false false ⟨2026, 12, 1⟩ = some .nein ∧
    behandlungUnterbleibt false false false false true ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : aufTagesordnung true false = false ∧ aufTagesordnung false false = true := by decide
example : mehrAlsZehnProzent 200 2000 = .nein ∧ mehrAlsZehnProzent 201 2000 = .ja := by decide

/-- § 121: Bei 1.006 Wahlberechtigten sind 10 % genau 100,6, gerundet 101; bei 101 Unterschriften gehen die Rechnungen
auseinander. -/
example : mehrAlsZehnProzent 101 1006 = .offen ∧ mehrAlsZehnProzent 102 1006 = .ja ∧ mehrAlsZehnProzent 100 1006 = .nein := by
  decide
example : anordnungspflicht true 201 2000 false false ⟨2026, 12, 1⟩ = some .ja ∧
    anordnungspflicht true 201 2000 true false ⟨2026, 12, 1⟩ = some .nein ∧
    anordnungspflicht true 200 2000 false true ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : anordnungspflicht true 201 2000 false true ⟨2026, 12, 1⟩ = some .offen :=
  anordnungspflicht_beharren_offen 201 2000 false ⟨2026, 12, 1⟩ (by decide) (by decide +kernel)
example : befragungGegenstandZulaessig true false false ⟨2026, 12, 1⟩ = some .ja ∧
    befragungGegenstandZulaessig true true false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : ergebnisWieBeschluss true false = false ∧ ergebnisWieBeschluss true true = true := by decide
-- Anordnung am 1. September 2026 (Dienstag): Ausschreibung vom 9. bis 29. September
example : ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ false = some .nein ∧
    ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ false = some .ja ∧
    ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ false = some .ja ∧
    ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ false = some .nein ∧
    ausschreibungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 12, 22⟩ true = some .ja ∧
    ausschreibungRechtzeitig ⟨2022, 5, 24⟩ ⟨2022, 6, 2⟩ false = none ∧
    ausschreibungRechtzeitig ⟨2022, 5, 25⟩ ⟨2022, 6, 2⟩ false = some .ja := by decide +kernel
example : letzterBefragungstag ⟨2026, 9, 9⟩ = ⟨2026, 10, 25⟩ ∧ letzterBefragungstag ⟨2026, 9, 13⟩ = ⟨2026, 11, 1⟩ := by
  decide +kernel
example : befragungstagZulaessig ⟨2026, 9, 9⟩ ⟨2026, 10, 25⟩ = some .ja ∧
    befragungstagZulaessig ⟨2026, 9, 9⟩ ⟨2026, 11, 1⟩ = some .nein ∧
    befragungstagZulaessig ⟨2026, 9, 9⟩ ⟨2026, 10, 24⟩ = some .offen := by decide +kernel
example : beschwerdeEntscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ = some .ja ∧
    beschwerdeEntscheidungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ = some .nein := by decide +kernel
example : ergebnisKundmachungRechtzeitig ⟨2026, 11, 1⟩ ⟨2026, 11, 4⟩ = some .ja ∧
    ergebnisKundmachungRechtzeitig ⟨2026, 11, 1⟩ ⟨2026, 11, 5⟩ = some .nein := by decide +kernel
example : bejaht 500 1000 = .nein ∧ bejaht 501 1000 = .ja := by decide
example : gewaehlteVariante [3, 7, 5] = some 1 ∧ gewaehlteVariante [7, 7, 5] = none ∧ gewaehlteVariante [] = none := by
  decide

end AustrianLawLean.NOeGO.Volksrechte
