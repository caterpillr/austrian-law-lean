import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.IngG.Durchfuehrung2018
import AustrianLawLean.Grundlagen.Datum

/-!
# Ingenieurgesetz 2017: Zulassung zum Zertifizierungsverfahren, Befangenheit, Taxe, Strafen (§§ 2, 5, 9, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Ingenieurgesetz 2017 (Gesetzesnummer 20009785), in Kraft seit 1. Mai 2017.
Fassung: § 2 (`NOR40190492`), § 5 (`NOR40190495`), § 9 (`NOR40190499`), § 12 (`NOR40190502`), § 13 (`NOR40202726`).

Zitate:
* **§ 2 Z 1 lit a und b:** „Ablegung einer Reife- und Diplomprüfung an einer inländischen höheren technischen und gewerblichen Lehranstalt“ und „Absolvierung einer nachfolgenden, mindestens dreijährigen und durchschnittlich zumindest 20 Wochenstunden umfassenden fachbezogenen Praxistätigkeit“.
* **§ 2 Z 2:** „Ablegung einer Abschlussprüfung im Ausland (formale Qualifikation), die einer Reife- oder Diplomprüfung gemäß Z 1 lit. a entspricht“.
* **§ 2 Z 3:** „Ablegung einer Reifeprüfung und Nachweis einer mit der Reife- und Diplomprüfung … fachlich vergleichbaren Qualifikation“ und „mindestens sechsjährigen fachbezogenen Praxistätigkeit gemäß Z 1 lit. b“.
* **§ 5 Abs 5 Satz 7:** „Das Fachgespräch kann innerhalb desselben Antragsverfahrens einmal wiederholt werden.“
* **§ 5 Abs 6 Satz 2:** „Sie haben sich als befangen zu erklären, wenn sie in einem Naheverhältnis zur Antragstellerin bzw. zum Antragsteller, zB aufgrund eines Verwandtschaftsverhältnisses oder bei Beschäftigung im selben Unternehmen oder in einem unmittelbaren Konkurrenzunternehmen, stehen bzw. in den vergangenen zwei Jahren standen.“ * **§ 9 Abs 2 Satz 2 und 3:** „Findet kein Fachgespräch statt, wird der auf die Funktionsentschädigung gemäß Abs. 3 entfallende Teil der Taxe an die Antragstellerin oder den Antragsteller zurückbezahlt. Der rückzuzahlende Betrag verfällt jedoch, wenn die Antragstellerin oder der Antragsteller den Termin des Fachgesprächs nicht wahrnimmt und dies der einladenden Stelle nicht mindestens eine Woche vor dem festgesetzten Termin mitgeteilt hat, außer in den Fällen, in denen die Antragstellerin oder der Antragsteller ohne ihr bzw. sein Verschulden am Fachgespräch nicht teilnimmt.“
* **§ 12 Eingang:** „eine von den Bezirksverwaltungsbehörden mit einer Geldstrafe von 200 Euro bis zu 15.000 Euro zu bestrafende Verwaltungsübertretung begeht, wer“ und die Ziffern 1 bis 5.

## Geltungsbeginn

Die Regeln dieses Moduls gelten für Verfahren nach dem Ingenieurgesetz 2017, also seit 1. Mai 2017 (§ 13 Abs 1 erster Satz). Verfahren über Anträge, die bis dahin nach dem Ingenieurgesetz 2006 eingelangt sind, werden nach dem alten Gesetz abgeschlossen (§ 13 Abs 2); das Modell beantwortet sie nicht. § 11 hat die Fassung 2018 (Materien-Datenschutz-Anpassungsgesetz 2018, seit 25. Mai 2018); das Modell modelliert § 11 nicht.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: `judikatur "IngG 2006" --gericht Vwgh` (28 Treffer) und `judikatur "IngG 1973"` (55 Treffer, die Vorgängerregelung und ein anderes Gesetz). Die Rechtssätze betreffen das Ingenieurgesetz 2006. Ob ihr Wortlaut der Fassung 2017 entspricht, ist nicht geprüft; der Wortlaut 2017 sagt „nachfolgend“. Eine Übertragung auf 2017 ist **Analogie** (bei `praxisWertung`):

* VwGH 6. 3. 2013, 2012/04/0156, ECLI:AT:VWGH:2013:2012040156.X02: »Die als Verleihungsvoraussetzung geforderte Praxis nach § 2 Z. 1 lit. b IngG 2006 kann nicht erst nach Absolvierung der Prüfungen nach § 2 Z. 1 lit. a IngG 2006 erlangt werden. Das setzt aber voraus, dass schon vor diesen Prüfungen eine Praxis absolviert wird, die gehobene Kenntnisse auf jenen Fachgebieten voraussetzt …«
* VwGH 8. 5. 2013, 2013/04/0054, ECLI:AT:VWGH:2013:2013040054.X01: Praxis zählt nur in einem Zeitraum, in dem der Bewerber bereits über die gehobenen Kenntnisse verfügte; sie kann auch vor einer Prüfung liegen, wenn die Kenntnisse auf andere Art erworben wurden.

Der Rechtssatz verlangt, dass schon vor der Prüfung eine Praxis mit gehobenen Kenntnissen absolviert wird; der Wortlaut 2017 spricht von einer nachfolgenden Praxis. Das Modell entscheidet diesen Widerspruch nicht: vor dem Abschluss begonnene Praxis ist `offen` (siehe `praxisWertung`).

Keine Entscheidung zu § 5 Abs 6, § 9 Abs 2 und § 12 gefunden, die das Modell verändern würde (Suche nach dem Gesetzestitel: keine Rechtssätze zu diesen Stellen).

## Annahmen (Lesart)

* **Monate:** Die Praxisdauer ist in vollendeten Monaten (Eingabe). „Mindestens dreijährig“ heißt 36 Monate, „sechsjährig“ 72 Monate.
* **Wochenstunden:** „durchschnittlich zumindest 20 Wochenstunden“: der Durchschnitt (Eingabe `stunden`) muss mindestens 20 betragen. Der Durchschnitt wird über die gesamte Praxistätigkeit gerechnet (Lesart).
* **Nachfolgend:** § 2 Z 1 lit b verlangt die Praxis nach dem Abschluss der Reife- und Diplomprüfung. Eine Praxis, die davor begonnen wurde (Eingabe `nachAbschluss = false`), ist nicht „ja“, sondern `offen` (VwGH 2013, Lesart).
* **Befangenheit, Monate:** Die vergangenen zwei Jahre sind 24 vollendete Monate. Ein Naheverhältnis, das vor genau 24 Monaten endete, zählt nicht mehr (Lesart; der Tag des Ablaufs wird nicht gerechnet).
* **Rückzahlung, Tage:** „mindestens eine Woche vor dem festgesetzten Termin“ sind mindestens sieben volle Kalendertage (Eingabe `tageVorTermin`).
* **Verschulden:** Das Verschulden ist eine Rechtsfrage: Eingabe als `Wertung` (sonst `offen`).
* **Verschiebung der Mitteilungsfrist:** Das Modell rechnet kein Datum. Ob der letzte Tag der Wochenfrist an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (§ 33 AVG oder § 903 ABGB), ist nicht geprüft und eine offene Lesart; `tageVorTermin` zählt nur Tage.

## Befunde

* Die Voraussetzungen des § 2 sind **notwendig** für das Verfahren („können … absolvieren, wenn“), nicht für die Verleihung. Die Verleihung setzt das bestandene Fachgespräch nach § 5 Abs 5 voraus, das das Modell nicht entscheidet. `zulassung` sagt daher nur, ob der Antrag offen steht, nicht, ob der Titel verliehen wird.
* Bei der Dauer zählt jeder fehlende Monat: 35 Monate Praxis genügen für Z 1 nicht, 36 Monate schon (`praxis_drei_jahre`).
* Der Strafrahmen des § 12 ist für alle fünf Tatbestände gleich; die Frage, ob die Tat begangen ist, entscheidet über `verstossWertung`.
* Ein Verstoß nach § 12 Z 1 bis 3 entfällt, wenn die Berechtigung besteht; Z 4 kommt es auf die Täuschung an, nicht auf die Berechtigung (`htlTaeuschung_unabhaengig`).

## Nicht modelliert

* § 5 Abs 1 bis 4, 7 bis 8 (Antrag, Einladung, Zusammensetzung der Kommission, Bescheid und Beschwerde): Verfahrensregeln; sie ändern die hier modellierten Ergebnisse nicht, aber § 5 Abs 8 (Bescheid über die fehlenden Voraussetzungen) ist eine eigene Rechtsfolge, die das Modul nicht ausspricht.
* § 5 Abs 9 und 10 (Gebührenfreiheit und Bundesverwaltungsabgaben): Befreiung nach dem Gebührengesetz 1957 und der Bundesverwaltungsabgabenverordnung 1983, nicht geprüft.
* § 6 (land- und forstwirtschaftliche Zertifizierung durch den Bundesminister und die Hochschule für Agrar- und Umweltpädagogik): eigenes Verfahren, nicht modelliert.
* § 9 Abs 1 und 3 (Höhe der Taxe und der Funktionsentschädigung): Verordnungen; Höhe und Aufteilung in `Durchfuehrung2018.taxe`.
* § 10 (Führung der Bezeichnung „Ing.“): Recht ohne Rechtsfolge-Frage.
* § 12 Strafbemessung, Verwaltungsstrafverfahren und Verjährung (VStG §§ 22, 31): nicht modelliert; die Frage der Verjährung ist im VStG zu prüfen.
* § 13 Abs 2 und 3 (Verfahren nach dem Ingenieurgesetz 2006, Altbestand): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 5 Abs 5 und 6, 9 Abs 2, 12 IngG 2017 (Zulassung, Wiederholung, Befangenheit, Rückzahlung der Taxe, Strafrahmen) | `beispiel_praxis`, `beispiel_rueckzahlung`, `beispiel_verstoss_strafe`

namespace AustrianLawLean.IngG.Ingenieurgesetz2017

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Ausbildung nach § 2 Z 1 bis 3. Jede Alternative trägt ihre Wertung: Zweig, Gleichwertigkeit oder Vergleichbarkeit sind Rechtsfragen. -/
inductive Ausbildung where
  /-- § 2 Z 1 lit a: Reife- und Diplomprüfung an einer inländischen höheren technischen, gewerblichen, land- und forstwirtschaftlichen oder umweltbezogenen Lehranstalt oder einer vergleichbaren berufsbildenden höheren Schule (Wertung: der Ausbildungszweig passt; die Schulliste der IngG-DV 2018 § 1 ist nicht modelliert). -/
  | reifeDiplom (zweig : Wertung)
  /-- § 2 Z 2 lit a: Abschlussprüfung im Ausland, die einer Reife- und Diplomprüfung nach Z 1 lit a entspricht (Wertung). -/
  | ausland (entspricht : Wertung)
  /-- § 2 Z 3 lit a: Reifeprüfung und fachlich vergleichbare Qualifikation (Wertung). -/
  | reifeVergleich (vergleichbar : Wertung)

/-- Die fachbezogene Praxistätigkeit nach § 2 Z 1 lit b (auch Z 2 lit b und Z 3 lit b). Alle Angaben sind Tatsachen bis auf `fachbezogen`. -/
structure Praxis where
  /-- Vollendete Monate der Praxistätigkeit (Tatsache). -/
  monate : Nat
  /-- Durchschnittliche Wochenstunden über die gesamte Praxistätigkeit (Tatsache). -/
  stunden : Rat
  /-- Die Tätigkeit ist fachbezogen im Sinn des § 2 (Wertung; der Katalog der Tätigkeiten steht in § 2 der Durchführungsverordnung und wird nicht geprüft). -/
  fachbezogen : Wertung
  /-- Die Praxis liegt nach dem Abschluss der Reife- und Diplomprüfung (Tatsache, „nachfolgende“). -/
  nachAbschluss : Bool

/-- § 2 Z 1 lit b, Z 2 lit b: mindestens drei Jahre (36 Monate); § 2 Z 3 lit b: mindestens sechs Jahre (72 Monate). -/
def mindestMonate : Ausbildung → Nat
  | .reifeVergleich _ => 72
  | _ => 36

/-- Die Wertung der Ausbildung selbst. -/
def ausbildungWertung : Ausbildung → Wertung
  | .reifeDiplom z => z
  | .ausland e => e
  | .reifeVergleich v => v

/-- § 2 Z 1 lit b: Dauer (Monate), Stunden (mindestens 20) und fachbezogen. Fehlt Dauer oder Stunden, ist es `nein` (Tatsache). Liegt die Praxis vor dem Abschluss der Prüfung, ist es `offen` (VwGH 8. 5. 2013 und 6. 3. 2013 bei § 2 Z 1 lit b IngG 2006; **Analogie**). Sonst entscheidet die Fachbezogenheit. -/
def praxisWertung (a : Ausbildung) (p : Praxis) : Wertung :=
  let zeit : Wertung := if p.monate < mindestMonate a || p.stunden < 20 then .nein else .ja
  let nachher : Wertung := if p.nachAbschluss then .ja else .offen
  Wertung.und (Wertung.und zeit nachher) p.fachbezogen

/-- § 2 Abs 1: Der Antrag auf das Zertifizierungsverfahren kann gestellt werden, wenn die Voraussetzungen einer der drei Alternativen erfüllt sind. Das ist eine notwendige Bedingung für das Verfahren, nicht die Verleihung des Titels (Befund). -/
def zulassung (a : Ausbildung) (p : Praxis) : Wertung :=
  Wertung.und (ausbildungWertung a) (praxisWertung a p)

/-- § 5 Abs 5 Satz 7: Das Fachgespräch kann einmal wiederholt werden. `bisherigeVersuche` ist die Zahl der bisher durchgeführten Fachgespräche desselben Antragsverfahrens; `bestanden` sagt, ob das letzte erfolgreich war (Satz 6: nur bei Nichtbestehen). Nach dem ersten nicht bestandenen kann einmal wiederholt werden, nach dem zweiten nicht mehr. -/
def wiederholungZulaessig (bisherigeVersuche : Nat) (bestanden : Bool) : Bool :=
  !bestanden && bisherigeVersuche == 1

/-- § 5 Abs 6: Befangen ist, wer in einem Naheverhältnis steht oder in den vergangenen zwei Jahren stand. `naheAktuell` ist die Wertung, ob das Naheverhältnis besteht oder bestand (Rechtsfrage). `monateSeitEnde` sind die vollendeten Monate seit dem Ende, nur wenn es nicht mehr besteht (Tatsache, Lesart: 24 Monate). Besteht es, ist es die Wertung. -/
def befangenheit (naheAktuell : Wertung) (monateSeitEnde : Option Nat) : Wertung :=
  match monateSeitEnde with
  | none => naheAktuell
  | some m => if m < 24 then naheAktuell else .nein

/-- Die Verleihung nach § 2 gilt für Verfahren nach dem Ingenieurgesetz 2017, seit dem 1. Mai 2017 (§ 13 Abs 1). Vor diesem Tag antwortet das Modell nicht (`none`; Verfahren nach dem Ingenieurgesetz 2006 bleiben außen vor, § 13 Abs 2). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2017, 5, 1⟩

/-- `zulassung` am Tag `tag` (Stichtag der Verfahrenseinleitung): `none` vor `giltAb`. -/
def zulassungAm (tag : AustrianLawLean.Grundlagen.Datum) (a : Ausbildung) (p : Praxis) : Option Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt tag giltAb then none else some (zulassung a p)

/-- § 9 Abs 2: Ergebnis der Rückzahlung des Funktionsanteils der Taxe. -/
inductive Rueckzahlung where
  /-- Die Summe in Cent wird zurückbezahlt (0 Cent: nichts zurück). -/
  | betrag (cent : Nat)
  /-- Der Betrag verfällt. -/
  | verfallen
  /-- Das Modell kann es nicht entscheiden: das Verschulden ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Rückzahlung des auf die Funktionsentschädigung entfallenden Teils der Taxe (`anteilCent`, Eingabe: im Verfahren nach § 5 nicht in der Verordnung geregelt, im Verfahren nach § 6 die Hälfte der Taxe nach § 3 IngG-DV 2018). `fachgespraechFand`: das Fachgespräch hat stattgefunden (dann gibt es nichts zurück). `terminVersaeumt`: die Antragstellerin oder der Antragsteller hat den Termin nicht wahrgenommen; ohne Fachgespräch und ohne Versäumnis (etwa Absage durch die Behörde) wird zurückgezahlt (Lesart, der Verfall-Satz nennt nur das Versäumnis). Beides zugleich `true` ist kein sinnvoller Fall. `tageVorTermin`: Wie viele Tage vor dem Termin die Mitteilung einging (Tatsache; mindestens 7). `ohneVerschulden`: Die Teilnahme ist ohne Verschulden nicht möglich (Wertung). -/
def rueckzahlung (anteilCent : Nat) (fachgespraechFand terminVersaeumt : Bool) (tageVorTermin : Nat)
    (ohneVerschulden : Wertung) : Rueckzahlung :=
  let anteil := anteilCent
  if fachgespraechFand then .betrag 0
  else if !terminVersaeumt then .betrag anteil
  else if 7 ≤ tageVorTermin then .betrag anteil
  else match ohneVerschulden with
    | .ja => .betrag anteil
    | .nein => .verfallen
    | .offen => .offen

/-- § 12 Z 1 bis 5: Die Tatbestände der Verwaltungsübertretung. -/
inductive Verstoss where
  /-- Z 1: Führen der Qualifikationsbezeichnung ohne Berechtigung. -/
  | fuehrenOhneBerechtigung
  /-- Z 2: Führen der Standesbezeichnung ohne Berechtigung. -/
  | standesbezeichnungOhne
  /-- Z 3: Führen von „Diplom-HTL-Ingenieur“ oder „Diplom-HLFL-Ingenieur“ ohne Berechtigung. -/
  | htlOhne
  /-- Z 4: „Diplom-HTL-Ingenieur“ so führen, dass ein akademischer Grad vorgetäuscht wird. -/
  | htlTaeuschung
  /-- Z 5: Zeugnisse oder Bestätigungen über Praxistätigkeiten ausstellen, die unwahr sind. -/
  | unwahreBescheinigung
  deriving DecidableEq, Repr

/-- § 12: Ob der Tatbestand erfüllt ist. Z 1 bis 3 setzen die fehlende Berechtigung voraus, Z 4 die Täuschung, Z 5 die Unwahrheit. -/
def verstossWertung (v : Verstoss) (berechtigt taeuscht : Wertung) (unwahr : Bool) : Wertung :=
  match v with
  | .fuehrenOhneBerechtigung | .standesbezeichnungOhne | .htlOhne =>
      Wertung.nicht berechtigt
  | .htlTaeuschung => taeuscht
  | .unwahreBescheinigung => Wertung.ofBool unwahr

/-- § 12 Eingang: Geldstrafe von 200 Euro bis zu 15 000 Euro (in Cent), von der Bezirksverwaltungsbehörde zu verhängen. -/
def strafrahmenCent : Nat × Nat := (20000, 1500000)

/-- § 2 Z 1 lit b: Die Dauer ist in Monaten zu rechnen. Mit 35 Monaten fehlt die Voraussetzung, mit 36 genügt sie (bei sonst erfüllten Angaben). -/
theorem praxis_drei_jahre (a : Ausbildung) (h : a = .reifeDiplom .ja) :
    praxisWertung a ⟨35, 20, .ja, true⟩ = .nein ∧ praxisWertung a ⟨36, 20, .ja, true⟩ = .ja := by
  subst h
  decide

/-- § 2 Z 1 lit b: Die Stunden sind ein Durchschnitt; 19 Stunden genügen nicht, 20 schon. -/
theorem praxis_zwanzig_stunden :
    praxisWertung (.reifeDiplom .ja) ⟨36, 19, .ja, true⟩ = .nein ∧
    praxisWertung (.reifeDiplom .ja) ⟨36, 20, .ja, true⟩ = .ja := by
  decide

/-- Vor dem Abschluss begonnene Praxis ist nie `ja`: Der VwGH verlangt gehobene Kenntnisse, und der Wortlaut „nachfolgend“ spricht dagegen. -/
theorem praxis_vor_abschluss_nicht_ja (a : Ausbildung) (p : Praxis) (h : p.nachAbschluss = false) :
    praxisWertung a p ≠ .ja := by
  simp only [praxisWertung, h]
  cases p.fachbezogen <;> split <;> simp [Wertung.und]

/-- § 5 Abs 5 Satz 7: Nach einem nicht bestandenen ersten Fachgespräch ist eine Wiederholung zulässig, nach dem zweiten nicht mehr; nach einem bestandenen nicht. -/
theorem hoechstens_eine_wiederholung : wiederholungZulaessig 1 false = true ∧ wiederholungZulaessig 2 false = false ∧ wiederholungZulaessig 0 false = false ∧ wiederholungZulaessig 1 true = false := by
  decide

/-- § 5 Abs 6: Liegt das Ende des Naheverhältnisses 24 Monate oder mehr zurück, ist die Wertung `nein`, auch wenn die Frage der Nähe offen ist. -/
theorem befangenheit_nach_zwei_jahren (naheAktuell : Wertung) : befangenheit naheAktuell (some 24) = .nein := by
  simp [befangenheit]

/-- § 5 Abs 6: Vor zwei Jahren endet die Befangenheit nicht, bevor 24 Monate vergangen sind (Lesart). -/
theorem befangenheit_innerhalb_zwei_jahren (naheAktuell : Wertung) : befangenheit naheAktuell (some 23) = naheAktuell := by
  simp [befangenheit]

/-- § 9 Abs 2 Satz 2: Findet das Fachgespräch statt, gibt es nichts zurück. -/
theorem rueckzahlung_fachgespraech (t : Nat) (v : Bool) (tage : Nat) (w : Wertung) :
    rueckzahlung t true v tage w = .betrag 0 := by
  simp [rueckzahlung]

/-- § 9 Abs 2 Satz 3: Wer rechtzeitig (mindestens eine Woche vorher) absagt, verliert den Betrag nicht. -/
theorem rueckzahlung_rechtzeitig (t : Nat) (tage : Nat) (w : Wertung) (h : 7 ≤ tage) :
    rueckzahlung t false true tage w = .betrag t := by
  simp [rueckzahlung, h]

/-- § 9 Abs 2 Satz 3: Wer den Termin ohne rechtzeitige Absage und ohne fehlendes Verschulden versäumt, verliert den Betrag. Sechs Tage sind zu wenig. -/
theorem rueckzahlung_verfall : rueckzahlung 100000 false true 6 .nein = .verfallen := by
  decide

/-- § 9 Abs 2 Satz 3: Ohne Verschulden bleibt der Betrag, also nicht `verfallen`. -/
theorem rueckzahlung_ohne_verschulden (t : Nat) (tage : Nat) (h : tage < 7) :
    rueckzahlung t false true tage .ja = .betrag t := by
  simp [rueckzahlung, Nat.not_le.mpr h]

/-- § 12 Z 4: Die Täuschung hängt nicht an der Berechtigung. -/
theorem htlTaeuschung_unabhaengig (b : Wertung) (t : Wertung) (u : Bool) :
    verstossWertung .htlTaeuschung b t u = t := by
  rfl

/-- § 12 Z 5: Ist die Bescheinigung unwahr, ist der Tatbestand erfüllt (Verschulden und Verjährung nicht geprüft). -/
theorem unwahr_strafbar (b t : Wertung) : verstossWertung .unwahreBescheinigung b t true = .ja := by
  rfl

/-- § 12 Z 1 bis 3: Wer berechtigt ist, begeht den Verstoß nicht. -/
theorem berechtigt_kein_verstoss (v : Verstoss) (t : Wertung) (u : Bool) (h : v = .fuehrenOhneBerechtigung ∨ v = .standesbezeichnungOhne ∨ v = .htlOhne) :
    verstossWertung v .ja t u = .nein := by
  rcases h with rfl | rfl | rfl <;> rfl

/-- Vor dem 1. Mai 2017 antwortet das Modell für § 2 nicht (`none`). -/
theorem zulassungAm_vor_giltAb (a : Ausbildung) (p : Praxis) : zulassungAm ⟨2017, 4, 30⟩ a p = none := by
  simp [zulassungAm, giltAb, show AustrianLawLean.Grundlagen.Datum.lt ⟨2017, 4, 30⟩ ⟨2017, 5, 1⟩ = true from by decide]

/-- Beispiele (Nicht-Leerheit): Die Tatbestände mit einem Ergebnis; die Berechtigung offen gibt `offen`. -/
theorem beispiel_verstoss_strafe :
    verstossWertung .fuehrenOhneBerechtigung .nein .nein false = .ja ∧
    verstossWertung .htlOhne .offen .nein false = .offen ∧
    verstossWertung .htlTaeuschung .nein .ja false = .ja ∧
    verstossWertung .standesbezeichnungOhne .nein .nein false = .ja ∧
    verstossWertung .unwahreBescheinigung .nein .nein false = .nein ∧
    strafrahmenCent = (20000, 1500000) := by
  decide

/-- Beispiele (Nicht-Leerheit): Eine Praxis von 36 Monaten mit 20 Stunden nach dem Abschluss ist zulassungsfähig, sofern die Tätigkeit fachbezogen ist; dieselbe Praxis vor dem Abschluss ist `offen`. -/
theorem beispiel_praxis :
    zulassung (.reifeDiplom .ja) ⟨36, 20, .ja, true⟩ = .ja ∧
    zulassung (.reifeDiplom .ja) ⟨36, 20, .ja, false⟩ = .offen ∧
    zulassung (.reifeVergleich .ja) ⟨71, 20, .ja, true⟩ = .nein ∧
    zulassung (.ausland .nein) ⟨60, 25, .ja, true⟩ = .nein := by
  decide

theorem beispiel_rueckzahlung :
    rueckzahlung 50000 false true 3 .ja = .betrag 50000 ∧
    rueckzahlung 50000 false true 3 .offen = .offen := by
  decide

end AustrianLawLean.IngG.Ingenieurgesetz2017
