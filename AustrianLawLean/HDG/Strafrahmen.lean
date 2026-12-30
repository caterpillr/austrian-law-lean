import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heeresdisziplinargesetz 2014: Geldbuße, Ausgangsverbot und ihre Hereinbringung (§§ 47, 48, 77, 80 Abs 2 HDG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20008766. §§ 47 und 48 stehen im Abschnitt ‚Disziplinarstrafen für Soldaten, die den Grundwehrdienst leisten‘
(§ 46) und gelten für diese Soldaten außerhalb eines Einsatzes. Für Pflichtverletzungen, die während eines Einsatzes begangen werden,
gelten für alle Soldaten die Maßgaben des § 80 Abs 2 (Geldbuße höchstens 20 vH, Ausgangsverbot höchstens 21 Tage; § 79 Abs 1), solange
der Einsatz bei der Entscheidung noch läuft: Wird das Verfahren erst danach eingeleitet oder ist es bis dahin nicht abgeschlossen, ist
dieses Hauptstück nicht mehr anzuwenden (§ 82 Abs 3). Für andere Soldaten
(§ 51 ff) regeln §§ 47 und 48 nichts; das Modell antwortet dort `offen`.

Fassung des § 47 (`NOR40235230`) seit 1. August 2021 (neu gefasst wurde damals Abs 3a, § 89 Abs 6 HDG); die Vorfassung vom 22. Jänner 2014 bis 31. Juli 2021
(`NOR40160870`) ist nicht gelesen. § 48 (`NOR40160871`) steht seit dem 22. Jänner 2014 im RIS, ohne frühere Fassung in der Liste.

Fassung: RIS, Bundesrecht, Heeresdisziplinargesetz 2014, Gesetzesnummer `20008766`: § 47 (`NOR40235230`), § 48 (`NOR40160871`),
§ 77 (`NOR40235232`), § 80 (`NOR40160903`). Abgerufen am 30. Dezember 2026. Frühere Fassungen von § 77 und § 80 sind nicht
gelesen.

## Geltungsbeginn

Für § 47 Abs 1 gilt die modellierte Fassung für Entscheidungen ab dem 1. August 2021 (`geltungsbeginn`); eine frühere
Entscheidung antwortet `offen`. Lesart: maßgeblich ist die Fassung am Tag der Entscheidung (§ 47 Abs 3 nennt den Zeitpunkt der
Verkündung oder Unterfertigung als Bezugspunkt; die Übergangsregel § 89 Abs 6 nennt nur das Inkrafttreten).
Die Funktionen zu § 48 (`ausgangsverbotTage`, `teilweiserEntzug`) nehmen keinen Tag: Sie gelten für die Fassung seit dem
22. Jänner 2014; die Rechtslage davor (HDG 2002) ist nicht gelesen. `abzugImRahmen` und `ratenBewilligungZulaessig` geben den
Wortlaut der geltenden Fassung wieder und nehmen keinen Tag.

## Zitate

* **§ 47 Abs 1 HDG 2014:** „Die Geldbuße ist höchstens mit 15 vH der Bemessungsgrundlage festzusetzen.“
* **§ 47 Abs 2 HDG 2014 (Bemessungsgrundlage):** „Die Bemessungsgrundlage umfasst 1. das Monatsgeld, 2. die Dienstgradzulage und 3. die
  Grundvergütung, die nach dem Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31, jeweils im Monat der Erlassung der
  Disziplinarverfügung oder des Disziplinarerkenntnisses gebühren.“
* **§ 48 Abs 1 HDG 2014:** „Das Ausgangsverbot besteht im vollen oder teilweisen Entzug des Ausganges. Es ist mindestens für einen Tag,
  höchstens für 14 Tage zu verhängen.“
* **§ 48 Abs 2 HDG 2014:** „Überwiegen mildernde Umstände, so ist der Ausgang nur teilweise zu entziehen. Ein solcher Entzug besteht in
  der Verpflichtung, eine bestimmte Anzahl ganzer Stunden, höchstens jedoch sechs Stunden, vor dem Zapfenstreich in der Unterkunft
  einzutreffen.“
* **§ 80 Abs 2 Z 1 HDG 2014:** „Das zulässige Höchstausmaß beträgt für die Disziplinarstrafe a) der Geldbuße 20 vH der jeweiligen
  Bemessungsgrundlage und b) des Ausgangsverbotes 21 Tage.“
* **§ 77 Abs 1 Satz 3 und 4 HDG 2014:** „Beim Monatsgeld, der Dienstgradzulage, der Grundvergütung, der Monatsprämie, der
  Pauschalentschädigung, der Entschädigung, den Dienstbezügen und bei den Ruhebezügen darf der Abzug 15 vH der für den jeweiligen
  Monat zustehenden Bezüge nicht übersteigen.“ … „Vorläufig einbehaltene Bezüge können zur Gänze für die Vollstreckung von
  Geldleistungen herangezogen werden.“
* **§ 77 Abs 4 HDG 2014:** „Die Abstattung von Geldleistungen kann unter Bedachtnahme auf die persönlichen Verhältnisse und die
  wirtschaftliche Leistungsfähigkeit des Bestraften auf dessen Antrag oder von Amts wegen in höchstens 36 Monatsraten bewilligt
  werden.“ … „Eine Ratenbewilligung tritt außer Kraft, wenn der Bestrafte mit einer Rate im Verzug ist.“

## Rechtsprechung

Im abgefragten VwGH-Bestand zu HDG 2014 gibt es keine Entscheidung zur Höhe der Geldbuße oder zur Dauer des Ausgangsverbotes. Eine gezielte Abfrage zu §§ 47, 48 und 80 ist nicht gemacht.

## Befunde

* Die Geldbuße ist eine Obergrenze für die **Bemessungsgrundlage**, die der Aufrufer als Eingabe übergibt. Der Vergleich ist exakt in
  ganzen Cent. Beträge sind nach § 77 Abs 3 „nötigenfalls auf ganze Cent kaufmännisch zu runden“; ob das auch für die Obergrenze gilt,
  sagt der Text nicht. Ein Betrag, der nur die gerundete, nicht die exakte Grenze einhält, ist daher `offen`.
* Die Lage (Grundwehrdienst außerhalb eines Einsatzes, Einsatz, andere Soldaten) ist eine Eingabe. Im Einsatz gilt 20 vH und 21 Tage
  (§ 80 Abs 2 Z 1); die Höchstsätze 15 vH und 14 Tage gelten sonst, auch für eine Tat im Einsatz, über die erst danach entschieden wird.
* Das Ausgangsverbot hat eine Spanne (ein bis 14 Tage, im Einsatz bis 21 Tage). Außerhalb der Spanne antwortet das Modell `nein`,
  weil die Grenzen im Wortlaut stehen.
* Überwiegen mildernde Umstände, so ist nach § 48 Abs 2 nur ein teilweiser Entzug zulässig (`voller_entzug_mildernd_nein`). Ein teilweiser Entzug geht nie über sechs
  Stunden (`teilweiserEntzug_ueber_sechs_nein`). Ob er ohne überwiegende mildernde Umstände verhängt werden darf, ist `offen`. Dass die
  Höchstzahl auch für Soldaten gilt, die außerhalb der Unterkunft wohnen dürfen, ist eine Lesart (§ 48 Abs 2 Satz 3).

## Nicht modelliert

* @nicht-modelliert 20008766/p47/abs2: Zusammensetzung der Bemessungsgrundlage nach dem HGG 2001 (Eingabe)
* @nicht-modelliert 20008766/p47/abs3: Zeitpunkt und Ersatzbeträge der Bemessungsgrundlage (Eingabe)
* @nicht-modelliert 20008766/p47/abs3a: erhöhte Grundvergütung gehört in die Bemessungsgrundlage (Eingabe)
* @nicht-modelliert 20008766/p47/abs4: vorläufiger Einbehalt, ‚können‘
* @nicht-modelliert 20008766/p48/abs2/satz3-6: Zeiten des teilweisen Entzugs für Soldaten außerhalb der Unterkunft, gleiches tägliches Ausmaß, Mindestausgang
* @nicht-modelliert 20008766/p48/abs3: Verschärfung des vollen Entzuges bei überwiegenden erschwerenden Umständen (‚kann‘)
* @nicht-modelliert 20008766/p48/abs4: Verlassen des Unterkunftsbereiches, Verbote, Meldungen während der Vollstreckung
* @nicht-modelliert 20008766/p48/abs5: Ausgehverbote und Aufschub bei unbilliger Härte (Anordnung des Einheitskommandanten)
* @nicht-modelliert 20008766/p77/abs1/satz1: Vollstreckung offener Geldleistungen (Einleitung der Z 1 bis 3)
* @nicht-modelliert 20008766/p77/abs1/z1-3: Vollstreckungsweg je nach Dienstverhältnis (Abzugsstellen)
* @nicht-modelliert 20008766/p77/abs1/s1/satz1: Abzug auch von den Geldleistungen nach § 47 Abs 3a oder § 52 Abs 4
* @nicht-modelliert 20008766/p77/abs1/s1/satz3: Berechnung des Hundertsatzes für Teilmonate vom Dreißigfachen (Eingabe `monatsbezug`)
* @nicht-modelliert 20008766/p77/abs2: Hereinbringung durch das Heerespersonalamt (Zuständigkeit)
* @nicht-modelliert 20008766/p77/abs3: Rundung; in `geldbusseZulaessig` und `abzugImRahmen` als offene Grenze berücksichtigt
* @nicht-modelliert 20008766/p77/abs4/satz2-3: Ort und Zuständigkeit der Ratenentscheidung
* @nicht-modelliert 20008766/p77/abs5: Verwendung der hereingebrachten Beträge
* @nicht-modelliert 20008766/p77/abs6: Erlöschen der Vollstreckbarkeit mit dem Tod
* @nicht-modelliert 20008766/p80/abs1: Aufzählung der Disziplinarstrafen
* @nicht-modelliert 20008766/p80/abs2/satz1: sinngemäße Anwendung der §§ 47 bis 50 mit Maßgaben (in `geldbussenSatz` und `ausgangsHoechstTage` abgebildet)
* @nicht-modelliert 20008766/p80/abs2/z2: Zusatzfolgen der Unfähigkeit zur Beförderung und der Degradierung
* @nicht-modelliert 20008766/p80/abs2/z3: Maßgaben zur Ersatzgeldstrafe
* @nicht-modelliert 20008766/p80/abs3-8: Disziplinarhaft und Disziplinararrest
* **§ 47 Abs 2 und 3 HDG:** Zusammensetzung der Bemessungsgrundlage (Teilmonate, Präsenzdienst ohne Bezüge, Rückgriff auf den letzten
  Monat). Eingabe, nicht gerechnet.
* **§ 47 Abs 3a HDG:** erhöhte Grundvergütung nach § 5 Abs 1 Z 2 HGG 2001 gehört zur Bemessungsgrundlage; Eingabe.
* **§ 47 Abs 4 HDG:** vorläufiger Einbehalt der Bezüge. Keine Rechtsfolge im Modell.
* **§ 48 Abs 2 Satz 3 bis 5 HDG:** tägliches Ausmaß des Ausganges, Mindestausgang von einer Stunde, Vollstreckung an dienstfreien Tagen.
* **§ 48 Abs 3 HDG:** Verschärfung des vollen Entzuges (Unterkunftsbereich, Dienstleistung bis zwei Stunden täglich).
* **§ 48 Abs 4 und 5 HDG:** Ausgehverbote während der Vollstreckung, Anwesenheitskontrolle, Aufschub bei unbilliger Härte.
* **§ 49 HDG** (Unfähigkeit zur Beförderung, Degradierung), **§ 50 HDG** (Ersatzgeldstrafe), **§ 52 HDG** (Bemessungsgrundlage für
  Soldaten außerhalb des Grundwehrdienstes; § 52 Abs 1 begrenzt auch ihre Geldbuße mit 15 vH), **§ 83 HDG** (Sonderbestimmungen für besondere Dienstleistungen): nicht modelliert.
* **Vorfassung des § 47 Abs 1 vor dem 1. August 2021:** nicht gelesen; `offen`.

## Fassung und Rechnung

Ganze Cent. Der Betrag einer Geldbuße und die Bemessungsgrundlage sind Zahlen in Cent; ein Monat ist die Eingabe-Einheit der Bezüge.
-/

-- Modultabelle: §§ 47 Abs 1, 48 Abs 1 und 2, 77 Abs 1 und 4, 80 Abs 2 Z 1 HDG 2014 (Höchstmaß und Hereinbringung von Geldbuße und Ausgangsverbot) | `teilweiserEntzug_ueber_sechs_nein`, `geldbusse_vor_fassung_offen`, `voller_entzug_mildernd_nein`, `abzug_grenze_15`, `raten_grenze_36`

namespace AustrianLawLean.HDG.Strafrahmen

open AustrianLawLean.Grundlagen

/-- Beginn der modellierten Fassung des § 47 Abs 1 HDG 2014 (BGBl. I Nr. 126/2021): 1. August 2021. -/
def geltungsbeginn : Datum := ⟨2021, 8, 1⟩

/-- Lage des Soldaten, die über die Rahmen entscheidet:
    `grundwehr` = Grundwehrdienst oder Aufschubpräsenzdienst außerhalb eines Einsatzes (§ 46, §§ 47 und 48);
    `einsatz` = Pflichtverletzung während eines Einsatzes begangen und bei noch laufendem Einsatz entschieden (§§ 79, 82 Abs 3; Maßgaben
    des § 80 Abs 2 für alle Soldaten); Ausbildungsdienst bis zum sechsten Monat zählt nach § 83 als `grundwehr`;
    `sonstige` = andere Soldaten (§ 51 ff), für die §§ 47 und 48 nichts regeln. -/
inductive Lage where
  | grundwehr
  | einsatz
  | sonstige
  deriving DecidableEq, Repr

/-- Die Geldbuße überschreitet `vh` vom Hundert der Bemessungsgrundlage nicht. Beide Größen in Cent; exakt, ohne Rundung. -/
def imHoechstrahmen (vh bemessungsgrundlage betrag : Nat) : Bool :=
  decide (100 * betrag ≤ vh * bemessungsgrundlage)

/-- Höchstsatz der Geldbuße in vH nach der Lage: 15 (§ 47 Abs 1), im Einsatz 20 (§ 80 Abs 2 Z 1 lit a). -/
def geldbussenSatz : Lage → Option Nat
  | .grundwehr => some 15
  | .einsatz => some 20
  | .sonstige => none

/-- Geldbuße nach § 47 Abs 1 HDG 2014 (mit § 80 Abs 2 Z 1 lit a im Einsatz): `ja`, wenn sie im exakten Höchstrahmen liegt; `offen`,
    wenn sie nur die nach § 77 Abs 3 kaufmännisch gerundete Grenze einhält; sonst `nein` (die Bemessungsgrundlage ist Eingabe und als
    richtig vorausgesetzt); `offen` vor dem 1. August 2021 und bei anderen Soldaten. Maßgeblich ist der Tag der Verkündung oder
    Unterfertigung (Lesart).
    @key 20008766/p47/abs1
    @key 20008766/p80/abs2/z1 -/
def geldbusseZulaessig (lage : Lage) (entscheidung : Datum) (bemessungsgrundlage betrag : Nat) : Grundlagen.Wertung.Wertung :=
  match geldbussenSatz lage with
  | some vh =>
    if Datum.le geltungsbeginn entscheidung then
      if imHoechstrahmen vh bemessungsgrundlage betrag then .ja
      else if 100 * betrag ≤ vh * bemessungsgrundlage + 50 then .offen
      else .nein
    else .offen
  | none => .offen

/-- Höchstdauer des Ausgangsverbotes in Tagen: 14 (§ 48 Abs 1), im Einsatz 21 (§ 80 Abs 2 Z 1 lit b). -/
def ausgangsHoechstTage : Lage → Option Nat
  | .grundwehr => some 14
  | .einsatz => some 21
  | .sonstige => none

/-- Ausgangsverbot nach § 48 Abs 1 HDG 2014: mindestens ein Tag, höchstens die Höchstdauer der Lage. `nein` außerhalb der Spanne, bei
    anderen Soldaten `offen`.
    @key 20008766/p48/abs1/satz2
    @key 20008766/p80/abs2/z1 -/
def ausgangsverbotTage (lage : Lage) (tage : Nat) : Grundlagen.Wertung.Wertung :=
  match ausgangsHoechstTage lage with
  | some hoechst => if 1 ≤ tage ∧ tage ≤ hoechst then .ja else .nein
  | none => .offen

/-- Teilweiser Entzug des Ausganges nach § 48 Abs 2 HDG 2014: eine bestimmte Anzahl ganzer Stunden, höchstens sechs; mehr (oder null,
    Lesart) ist `nein`. Ein passendes Ausmaß ist `ja`, wenn die mildernden Umstände überwiegen, sonst `offen` (der Text schreibt den
    teilweisen Entzug nur für diesen Fall vor). Bei anderen Soldaten `offen`.
    @key 20008766/p48/abs1/satz1
    @key 20008766/p48/abs2/satz1
    @key 20008766/p48/abs2/satz2 -/
def teilweiserEntzug (lage : Lage) (mildernd : Grundlagen.Wertung.Wertung) (stunden : Nat) : Grundlagen.Wertung.Wertung :=
  match lage with
  | .sonstige => .offen
  | _ =>
    if 1 ≤ stunden ∧ stunden ≤ 6 then
      match mildernd with
      | .ja => .ja
      | _ => .offen
    else .nein

/-- Voller Entzug des Ausganges (§ 48 Abs 1 Satz 1 und Abs 2 Satz 1): Überwiegen mildernde Umstände, ist er unzulässig (`nein`); sonst
    sagt Abs 2 nichts über den vollen Entzug (`offen`). Bei anderen Soldaten `offen`. -/
def vollerEntzug (lage : Lage) (mildernd : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  match lage with
  | .sonstige => .offen
  | _ => match mildernd with
    | .ja => .nein
    | _ => .offen

/-- Art der Bezüge, von denen nach § 77 Abs 1 HDG abgezogen wird. `begrenzt`: Monatsgeld, Dienstgradzulage, Grundvergütung,
    Monatsprämie, Pauschalentschädigung, Entschädigung, Dienstbezüge, Ruhebezüge (15 vH). `andere`: Erfolgsprämie und Abfertigung,
    die der Satz nicht nennt. `vorlaeufigEinbehalten`: vorläufig einbehaltene Bezüge. -/
inductive Bezugsart where
  | begrenzt
  | andere
  | vorlaeufigEinbehalten
  deriving DecidableEq, Repr

/-- Hält ein Abzug nach § 77 Abs 1 HDG die Grenze ein? `monatsbezug` und `abzug` in Cent. Bei den genannten Bezügen höchstens 15 vH
    (nur gerundet eingehalten `offen`, § 77 Abs 3); vorläufig einbehaltene Bezüge zur Gänze; für andere Bezüge nennt der Satz keine
    Grenze (`offen`). Ein Abzug über dem Bezug ist eine unmögliche Eingabe (`offen`).
    @key 20008766/p77/abs1/s1/satz2
    @key 20008766/p77/abs1/s1/satz4 -/
def abzugImRahmen (art : Bezugsart) (monatsbezug abzug : Nat) : Grundlagen.Wertung.Wertung :=
  if monatsbezug < abzug then .offen
  else match art with
    | .andere => .offen
    | .vorlaeufigEinbehalten => .ja
    | .begrenzt =>
      if imHoechstrahmen 15 monatsbezug abzug then .ja
      else if 100 * abzug ≤ 15 * monatsbezug + 50 then .offen
      else .nein

/-- Ratenbewilligung nach § 77 Abs 4 HDG in `raten` Monatsraten: mehr als 36 sind unzulässig; bis 36 liegt die Bewilligung im Ermessen
    (`offen`, ‚kann‘).
    @key 20008766/p77/abs4/satz1 -/
def ratenBewilligungZulaessig (raten : Nat) : Grundlagen.Wertung.Wertung := if 36 < raten then .nein else .offen

/-- Tritt die Ratenbewilligung außer Kraft? Bei Verzug mit einer Rate; sonst sagt der Satz nichts.
    @key 20008766/p77/abs4/satz4 -/
def ratenBewilligungAusserKraft (imVerzug : Bool) : Grundlagen.Wertung.Wertung := if imVerzug then .ja else .offen

/-! ## Beispiele -/

/-- Beispiel: Bemessungsgrundlage 1.000 Euro (100.000 Cent), Geldbuße 150 Euro: genau 15 vH außerhalb des Einsatzes. -/
example : geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 100000 15000 = .ja := by decide

/-- Beispiel: Geldbuße 150,01 Euro bei 1.000 Euro außerhalb des Einsatzes: über dem Höchstrahmen. -/
example : geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 100000 15001 = .nein := by decide

/-- Beispiel im Einsatz: 200 Euro bei 1.000 Euro sind 20 vH und zulässig; 200,01 Euro nicht. -/
example : geldbusseZulaessig .einsatz ⟨2022, 1, 10⟩ 100000 20000 = .ja ∧
    geldbusseZulaessig .einsatz ⟨2022, 1, 10⟩ 100000 20001 = .nein := by decide

/-- Beispiel Rundung: bei 1.001 Cent liegt die Grenze bei 150,15 Cent (150 ja, 151 nein); bei 1.010 Cent bei 151,5 Cent: 152 Cent
    halten nur die gerundete Grenze ein (`offen`), 153 Cent nicht. -/
example : geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 1010 151 = .ja ∧ geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 1010 152 = .offen ∧
    geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 1010 153 = .nein := by decide

example : geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 1001 150 = .ja := by decide

example : geldbusseZulaessig .grundwehr ⟨2022, 1, 10⟩ 1001 151 = .nein := by decide

/-- Beispiel vor dem Geltungsbeginn: eine Entscheidung am 31. Juli 2021 antwortet `offen`, auch bei einer zu hohen Geldbuße. -/
example : geldbusseZulaessig .grundwehr ⟨2021, 7, 31⟩ 100000 15001 = .offen := by decide

/-- Beispiel andere Soldaten: `offen`, weil §§ 47 und 48 für sie nichts regeln. -/
example : geldbusseZulaessig .sonstige ⟨2022, 1, 10⟩ 100000 15001 = .offen ∧
    ausgangsverbotTage .sonstige 3 = .offen := by decide

/-- Beispiel Ausgangsverbot außerhalb des Einsatzes: ein Tag und vierzehn Tage zulässig, fünfzehn Tage nicht, kein Tag nicht. -/
example : ausgangsverbotTage .grundwehr 1 = .ja ∧ ausgangsverbotTage .grundwehr 14 = .ja ∧
    ausgangsverbotTage .grundwehr 15 = .nein ∧ ausgangsverbotTage .grundwehr 0 = .nein := by decide

/-- Beispiel Ausgangsverbot im Einsatz: 21 Tage zulässig, 22 Tage nicht. -/
example : ausgangsverbotTage .einsatz 21 = .ja ∧ ausgangsverbotTage .einsatz 22 = .nein := by decide

/-- Beispiel teilweiser Entzug: sechs Stunden mit überwiegenden mildernden Umständen zulässig, sieben Stunden nie; drei Stunden ohne
    Feststellung `offen`. -/
example : teilweiserEntzug .grundwehr .ja 6 = .ja ∧ teilweiserEntzug .grundwehr .ja 7 = .nein ∧
    teilweiserEntzug .grundwehr .offen 7 = .nein ∧ teilweiserEntzug .grundwehr .offen 3 = .offen ∧
    teilweiserEntzug .grundwehr .nein 3 = .offen := by decide

/-- Beispiel Abzug: Bezug 1.000 Euro, höchstens 150 Euro. -/
theorem abzug_grenze_15 :
    abzugImRahmen .begrenzt 100000 15000 = .ja ∧ abzugImRahmen .begrenzt 100000 15001 = .nein ∧
      abzugImRahmen .vorlaeufigEinbehalten 100000 100000 = .ja ∧ abzugImRahmen .andere 100000 1 = .offen ∧
      abzugImRahmen .begrenzt 100000 100001 = .offen ∧ abzugImRahmen .vorlaeufigEinbehalten 100000 100001 = .offen := by decide

/-- Rundung: bei 1.010 Cent liegt die Grenze bei 151,5 Cent: 152 nur gerundet, 153 nicht. -/
example : abzugImRahmen .begrenzt 1010 151 = .ja ∧ abzugImRahmen .begrenzt 1010 152 = .offen ∧
    abzugImRahmen .begrenzt 1010 153 = .nein := by decide

/-- Beispiel Raten: 36 sind nicht ausgeschlossen, 37 sind unzulässig. -/
theorem raten_grenze_36 : ratenBewilligungZulaessig 36 = .offen ∧ ratenBewilligungZulaessig 37 = .nein := by decide

example : ratenBewilligungAusserKraft true = .ja ∧ ratenBewilligungAusserKraft false = .offen := by decide

/-! ## Sätze -/

/-- Überwiegen mildernde Umstände, so ist im Grundwehrdienst und im Einsatz der volle Entzug unzulässig. -/
theorem voller_entzug_mildernd_nein (lage : Lage) (hl : lage ≠ .sonstige) : vollerEntzug lage .ja = .nein := by
  cases lage <;> simp [vollerEntzug] at hl ⊢

example : vollerEntzug .grundwehr .offen = .offen ∧ vollerEntzug .einsatz .nein = .offen ∧ vollerEntzug .sonstige .ja = .offen ∧
    vollerEntzug .einsatz .ja = .nein := by decide

/-- Ausgewiesen (entfaltet die Definition): Ab dem Geltungsbeginn ist eine Geldbuße, die höchstens 15 vH der Bemessungsgrundlage beträgt und außerhalb
    des Einsatzes verhängt wird, `ja`. -/
theorem geldbusse_ja_im_hoechstrahmen (e : Datum) (bg betrag : Nat)
    (he : Datum.le geltungsbeginn e = true) (hb : 100 * betrag ≤ 15 * bg) :
    geldbusseZulaessig .grundwehr e bg betrag = .ja := by
  unfold geldbusseZulaessig geldbussenSatz imHoechstrahmen
  simp [he, hb]

/-- **Satz:** Vor dem Geltungsbeginn antwortet das Modell für die Geldbuße nie `ja` oder `nein` (die Vorfassung ist nicht gelesen). -/
theorem geldbusse_vor_fassung_offen (lage : Lage) (e : Datum) (bg betrag : Nat) (he : Datum.le geltungsbeginn e = false) :
    geldbusseZulaessig lage e bg betrag = .offen := by
  unfold geldbusseZulaessig
  cases geldbussenSatz lage <;> simp [he]

/-- **Satz:** Bei Soldaten im Grundwehrdienst oder im Einsatz ist ein teilweiser Entzug von mehr als sechs Stunden nie zulässig,
    gleich wie die mildernden Umstände liegen. -/
theorem teilweiserEntzug_ueber_sechs_nein (lage : Lage) (m : Grundlagen.Wertung.Wertung) (stunden : Nat)
    (hl : lage ≠ .sonstige) (hs : 6 < stunden) : teilweiserEntzug lage m stunden = .nein := by
  have h : ¬ (1 ≤ stunden ∧ stunden ≤ 6) := by omega
  cases lage <;> simp [teilweiserEntzug, h] at hl ⊢

example : teilweiserEntzug .einsatz .offen 7 = .nein :=
  teilweiserEntzug_ueber_sechs_nein _ _ _ (by decide) (by decide)

end AustrianLawLean.HDG.Strafrahmen
