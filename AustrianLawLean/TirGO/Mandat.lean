import AustrianLawLean.TirGO.Vorstand

/-!
# Tiroler Gemeindeordnung 2001: Größe des Gemeinderates, Ersatzwahl, Ausschüsse, vorübergehender Verzicht und Mandatsverzicht

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Tiroler Gemeindeordnung 2001, Gesetzesnummer 20000101, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 22 (`LTI40056171`, seit 14. November 2026; davor `LTI40016987`), § 23 (`LTI40040211`), § 24 (`LTI40046603`, seit 20. November 2021),
§ 26 (`LTI40046604`, seit 20. November 2021).

Zitate:
* **§ 22 Abs 1:** „Der Gemeinderat besteht in Gemeinden mit a) höchstens 100 Einwohnern aus 7, b) 101 bis 200 Einwohnern aus 9, c) 201 bis
  1000 Einwohnern aus 11, d) 1001 bis 2000 Einwohnern aus 13, e) 2001 bis 4000 Einwohnern aus 15, f) 4001 bis 6000 Einwohnern aus 17, g) 6001
  bis 10.000 Einwohnern aus 19 und h) mehr als 10.000 Einwohnern aus 21 Mitgliedern.“
* **Art II Abs 2 LGBl. Nr. 92/2026** (abgedruckt in der RIS-Gesamtfassung; ohne eigene Dokumentnummer, daher hier in eigenen Worten): Die
  Mitgliederzahl der bei Inkrafttreten amtierenden Gemeinderäte und Gemeindevorstände bleibt, bis sich der Gemeinderat konstituiert, der nach
  dem Inkrafttreten bei den allgemeinen Wahlen des Gemeinderates und des Bürgermeisters gewählt wird.
* **§ 22 Abs 2:** „Für die Ermittlung der Einwohnerzahl ist das letzte vor dem Tag der Wahlausschreibung für die Wahl des Gemeinderates
  kundgemachte endgültige Ergebnis der letzten Volkszählung heranzuziehen.“
* **§ 23 Abs 6:** „Ist ein Mitglied des Gemeindevorstandes nur vorübergehend, voraussichtlich aber länger als drei Monate an der Ausübung seines
  Amtes verhindert und ist kein Ersatzmitglied (mehr) vorhanden, so hat der Gemeinderat unverzüglich nach dem Bekanntwerden dieser
  Verhinderung für die restliche Dauer ein Ersatzmitglied zu wählen.“ (§ 24 Abs 2a gleichlautend für Ausschüsse)
* **§ 24 Abs 2:** „In den Überprüfungsausschuss und in Ausschüsse nach § 21 Abs. 1 lit. c dürfen nur Mitglieder des Gemeinderates gewählt
  werden.“
* **§ 26 Abs 2:** „Die Erklärung ist an den (ersten) Bürgermeister-Stellvertreter zur richten und spätestens bis einen Monat vor dem
  beabsichtigten Beginn beim Gemeindeamt einzubringen.“; lit a „für einen Zeitraum von frühestens acht Wochen vor der voraussichtlichen
  Entbindung bis längstens zum Ablauf des ersten Lebensjahres des Kindes“; „kann die Dauer einmal, höchstens jedoch bis zum Ablauf des
  möglichen Zeitraumes, verlängert werden.“
* **§ 26 Abs 4 und 5:** „Der Verzicht wird eine Woche nach dem Einlangen der Erklärung beim Gemeindeamt wirksam und unwiderruflich.“

## Geltungsbeginn

§ 22 in der heutigen Fassung gilt seit 14. November 2026, für die Größe der Gemeinderäte aber erst mit dem bei den nächsten allgemeinen Wahlen
neu gewählten Gemeinderat (Art II Abs 2 LGBl. Nr. 92/2026). Eine Wahl, die seit diesem Tag ausgeschrieben wird und keine allgemeine Wahl ist
(Neuwahl in einer einzelnen Gemeinde), beantwortet das Modell nur, wo alte und neue Tabelle (`LTI40016987`, `LTI40056171`) übereinstimmen;
sonst `none` (**Lesart**: Ob Art II Abs 2 auch den außerhalb der allgemeinen Wahlen neu gewählten Gemeinderat erfasst, sagt der Wortlaut nicht
ausdrücklich). Der Tag der Wahlausschreibung wählt die Tabelle (**Lesart**, gestützt auf § 22 Abs 2 und Art II Abs 2; eine vor dem
14. November 2026 ausgeschriebene Wahl folgt der früheren Tabelle). Vor dem 1. Juli 2001 `none`. Die §§ 24 und 26 sind erst ab 20. November 2021
modelliert, § 23 Abs 6 ab 25. August 2017; davor `none` bzw. `offen`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen (VwGH, VfGH, LVwG) zu ‚GdO Tir 2001‘ §§ 22, 23, 24 und 26: kein Treffer. Die Entscheidungstexte
wurden nicht durchsucht.

## Lesarten

* **§ 26 Abs 2, Monatsfrist.** Der letzte Tag ist der gleichbezeichnete Tag des Vormonats (fehlt er, dessen letzter Tag). Fällt er auf einen
  freien Tag, sind die Tage zwischen dem vorangehenden Werktag und diesem Tag `offen` (zurückberechnete Frist, `Grundlagen.Fristende`).
* **§ 26 Abs 2, ‚Ablauf des ersten Lebensjahres‘.** Ein Ende am Tag vor dem ersten Geburtstag liegt sicher im Zeitraum, ein Ende am ersten
  Geburtstag ist `offen`, danach nein. Die acht Wochen in lit a sind 56 Tage vor dem voraussichtlichen Entbindungstag.
* **§ 26 Abs 4 und 5.** Am siebenten Tag nach dem Einlangen ist `offen`, ob der Verzicht schon wirkt; davor nein, danach ja. Eine
  Verschiebung an freien Tagen wird nicht gerechnet: Es läuft nur Zeit ab, niemand muss handeln (**Lesart**).

## Befunde

* **Gemeinden bis 100 Einwohner bekommen erst ab den nächsten allgemeinen Wahlen sieben statt neun Gemeinderatsmitglieder
  (`TirGO.Mandat.aenderung_gdw`); im verkleinerten Gemeinderat ist dann höchstens ein weiteres Vorstandsmitglied zulässig
  (`TirGO.Mandat.kleine_gemeinde_ein_weiteres`). Die Größe amtierender Gemeinderäte und Vorstände bleibt unberührt.**

## Nicht modelliert

* § 22 Abs 3 (Nachrücken der Ersatzmitglieder) und § 23 Abs 1, 2 und 5; § 24 Abs 1, 3 bis 5 (Einrichtung, Zuhörer, beratende
  Mitglieder, Wahl des Obmannes).
* § 26 Abs 1 (Beurlaubung) und Abs 3 (Vertretung); die Form der Erklärung; der Widerruf des vorübergehenden Verzichts.
* Die Wahl des Ersatzmitgliedes nach § 79 TGWO 1994.
* Neuwahlen in einzelnen Gemeinden bis 100 Einwohner nach den nächsten allgemeinen Wahlen: Das Modell bleibt bei `none`, auch wenn
  Art II Abs 2 LGBl. Nr. 92/2026 dann verbraucht ist, weil es den Termin dieser Wahlen nicht kennt.
-/

-- Modultabelle: §§ 22, 23 Abs 6, 24 Abs 2 und 2a, 26 Abs 2, 4 und 5 TirGO 2001 | `mitglieder_monoton`, `kleine_gemeinde_ein_weiteres`, `monatsfrist_grenze`

namespace AustrianLawLean.TirGO.Mandat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 22: Zahl der Mitglieder -/

/-- Beginn der Fassung mit sieben Mitgliedern. -/
def beginn22 : Datum := ⟨2026, 11, 14⟩

/-- Inkrafttreten der Gemeindeordnung. -/
def beginnGO : Datum := ⟨2001, 7, 1⟩

/-- § 22 Abs 1 in der Fassung vor dem 14. November 2026 (`LTI40016987`). -/
def tabelleAlt (e : Nat) : Nat :=
  if e ≤ 200 then 9 else if e ≤ 1000 then 11 else if e ≤ 2000 then 13 else if e ≤ 4000 then 15
  else if e ≤ 6000 then 17 else if e ≤ 10000 then 19 else 21

/-- § 22 Abs 1 in der geltenden Fassung (`LTI40056171`). -/
def tabelleNeu (e : Nat) : Nat := if e ≤ 100 then 7 else tabelleAlt e

/-- § 22 Abs 1 und 2 mit Art II Abs 2 LGBl. Nr. 92/2026: Zahl der Gemeinderatsmitglieder nach dem Tag der Wahlausschreibung und der
    Einwohnerzahl aus der letzten Volkszählung. `allgemeineWahl`: Es sind die allgemeinen Wahlen des Gemeinderates und des Bürgermeisters.
    Eine andere seit dem 14. November 2026 ausgeschriebene Wahl ist nur beantwortet, wo beide Tabellen dasselbe ergeben (Lesart, siehe Kopf). -/
def mitgliederZahl (ausschreibung : Datum) (allgemeineWahl : Bool) (einwohner : Nat) : Option Nat :=
  if Datum.lt ausschreibung beginnGO then none
  else if Datum.lt ausschreibung beginn22 then some (tabelleAlt einwohner)
  else if allgemeineWahl || tabelleNeu einwohner == tabelleAlt einwohner then some (tabelleNeu einwohner)
  else none

/-- Mehr Einwohner ergeben nie einen kleineren Gemeinderat (alte Tabelle). -/
theorem tabelleAlt_monoton {a b : Nat} (h : a ≤ b) : tabelleAlt a ≤ tabelleAlt b := by
  unfold tabelleAlt
  repeat' split
  all_goals omega

/-- **Mehr Einwohner ergeben nie einen kleineren Gemeinderat** (geltende Tabelle). -/
theorem mitglieder_monoton {a b : Nat} (h : a ≤ b) : tabelleNeu a ≤ tabelleNeu b := by
  unfold tabelleNeu tabelleAlt
  repeat' split
  all_goals omega

example : tabelleNeu 100 ≤ tabelleNeu 101 := mitglieder_monoton (by omega)
example : tabelleAlt 6000 ≤ tabelleAlt 6001 := tabelleAlt_monoton (by omega)

/-- Jede Zahl der Tabelle ist ungerade und liegt zwischen 7 und 21. -/
theorem mitglieder_ungerade (e : Nat) : tabelleNeu e % 2 = 1 ∧ 7 ≤ tabelleNeu e ∧ tabelleNeu e ≤ 21 := by
  unfold tabelleNeu tabelleAlt
  repeat' split
  all_goals omega

/-- **Die Änderung trifft genau die Gemeinden bis 100 Einwohner.** -/
theorem aenderung_gdw (e : Nat) : tabelleNeu e ≠ tabelleAlt e ↔ e ≤ 100 := by
  unfold tabelleNeu tabelleAlt
  repeat' split
  all_goals omega

example : tabelleNeu 90 ≠ tabelleAlt 90 := (aenderung_gdw 90).mpr (by omega)

/-- Beide Seiten der Stufen und beider Stichtage. -/
example : mitgliederZahl ⟨2027, 12, 1⟩ true 100 = some 7 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 101 = some 9 ∧
    mitgliederZahl ⟨2026, 11, 13⟩ true 100 = some 9 ∧ mitgliederZahl ⟨2026, 11, 14⟩ true 100 = some 7 ∧
    mitgliederZahl ⟨2027, 12, 1⟩ true 200 = some 9 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 201 = some 11 ∧
    mitgliederZahl ⟨2027, 12, 1⟩ true 1000 = some 11 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 1001 = some 13 ∧
    mitgliederZahl ⟨2027, 12, 1⟩ true 2000 = some 13 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 2001 = some 15 ∧
    mitgliederZahl ⟨2027, 12, 1⟩ true 4000 = some 15 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 4001 = some 17 ∧
    mitgliederZahl ⟨2027, 12, 1⟩ true 6000 = some 17 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 6001 = some 19 ∧
    mitgliederZahl ⟨2027, 12, 1⟩ true 10000 = some 19 ∧ mitgliederZahl ⟨2027, 12, 1⟩ true 10001 = some 21 ∧
    mitgliederZahl ⟨2001, 6, 30⟩ true 100 = none ∧ mitgliederZahl ⟨2001, 7, 1⟩ true 100 = some 9 ∧
    mitgliederZahl ⟨2027, 3, 1⟩ false 90 = none ∧ mitgliederZahl ⟨2027, 3, 1⟩ false 150 = some 9 ∧
    mitgliederZahl ⟨2026, 11, 13⟩ false 90 = some 9 := by decide +kernel

/-- Gemeinden bis 100 Einwohner haben nach der geltenden Tabelle mit § 23 Abs 4 höchstens ein weiteres stimmberechtigtes
    Vorstandsmitglied; genau eines ist zulässig. -/
theorem kleine_gemeinde_ein_weiteres (e w : Nat) (he : e ≤ 100) (stichtag : Datum) :
    Vorstand.weitereZulaessig stichtag w (tabelleNeu e) = some true → w = 1 := by
  have h7 : tabelleNeu e = 7 := by simp [tabelleNeu, he]
  unfold Vorstand.weitereZulaessig seit
  rw [h7]
  intro h
  split at h
  · simp at h
    omega
  · simp at h

example : Vorstand.weitereZulaessig ⟨2028, 3, 1⟩ 1 (tabelleNeu 80) = some true ∧
    Vorstand.weitereZulaessig ⟨2028, 3, 1⟩ 2 (tabelleNeu 80) = some false ∧
    Vorstand.weitereZulaessig ⟨2028, 3, 1⟩ 2 (tabelleAlt 80) = some true := by decide +kernel

example : (1 : Nat) = 1 :=
  kleine_gemeinde_ein_weiteres 80 1 (by omega) ⟨2028, 3, 1⟩ (by decide +kernel)

/-! ## § 23 Abs 6 und § 24 Abs 2a: Ersatzwahl bei längerer Verhinderung -/

/-- Beginn der modellierten Fassung des § 23. -/
def beginn23 : Datum := Vorstand.beginn23

/-- Beginn der modellierten Fassungen der §§ 24 und 26. -/
def beginn24 : Datum := ⟨2021, 11, 20⟩

/-- Das Organ, dessen Mitglied verhindert ist. -/
inductive Organ where
  | vorstand
  | ausschuss
  deriving DecidableEq, Repr

/-- § 23 Abs 6 (Vorstand) und § 24 Abs 2a (Ausschuss): Muss der Gemeinderat ein Ersatzmitglied wählen? Die Pflicht besteht, wenn
    die Verhinderung nur vorübergehend ist, voraussichtlich länger als drei Monate dauert und kein Ersatzmitglied (mehr) vorhanden ist.
    `ja` heißt: nach dieser Vorschrift zu wählen; `nein`: nach dieser Vorschrift nicht (andere Gründe sind nicht geprüft). -/
def ersatzwahlPflicht (organ : Organ) (stichtag : Datum) (voruebergehend laengerAlsDreiMonate : Wertung) (ersatzVorhanden : Bool) :
    Option Wertung :=
  seit (match organ with | .vorstand => beginn23 | .ausschuss => beginn24) stichtag
    (if ersatzVorhanden then .nein else voruebergehend.und laengerAlsDreiMonate)

/-- Mit vorhandenem Ersatzmitglied besteht die Pflicht nie. -/
theorem ersatz_vorhanden_keine_wahl (organ : Organ) (stichtag : Datum) (a b : Wertung) (w : Wertung)
    (h : ersatzwahlPflicht organ stichtag a b true = some w) : w = .nein := by
  cases organ <;> simp [ersatzwahlPflicht, seit] at h <;> exact h.2.symm

example : ersatzwahlPflicht .vorstand ⟨2027, 1, 7⟩ .ja .ja false = some .ja ∧
    ersatzwahlPflicht .vorstand ⟨2027, 1, 7⟩ .ja .ja true = some .nein ∧
    ersatzwahlPflicht .vorstand ⟨2027, 1, 7⟩ .ja .nein false = some .nein ∧
    ersatzwahlPflicht .vorstand ⟨2027, 1, 7⟩ .offen .ja false = some .offen ∧
    ersatzwahlPflicht .vorstand ⟨2017, 8, 24⟩ .ja .ja false = none ∧
    ersatzwahlPflicht .vorstand ⟨2020, 1, 7⟩ .ja .ja false = some .ja ∧
    ersatzwahlPflicht .ausschuss ⟨2020, 1, 7⟩ .ja .ja false = none ∧
    ersatzwahlPflicht .ausschuss ⟨2021, 11, 20⟩ .ja .ja false = some .ja := by decide +kernel

example : (Wertung.nein : Wertung) = .nein :=
  ersatz_vorhanden_keine_wahl .vorstand ⟨2027, 1, 7⟩ .ja .ja .nein (by decide +kernel)

/-! ## § 24 Abs 2: Wer in Ausschüsse gewählt werden darf -/

/-- Die Ausschussarten, die § 24 Abs 2 unterscheidet. -/
inductive Ausschussart where
  /-- Überprüfungsausschuss. -/
  | ueberpruefung
  /-- Ausschüsse nach § 21 Abs 1 lit c. -/
  | litC
  /-- Die übrigen Ausschüsse. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 24 Abs 2: Wählbar in den Ausschuss nach dem Kreis, aus dem gewählt wird. Personen mit beratender Stimme (Abs 4) sind nicht erfasst,
    ebenso wenig die Ausschlüsse vom Überprüfungsausschuss nach § 109 Abs 1 (`TirGO.Aufsicht.darfImAusschuss`). -/
def waehlbar (art : Ausschussart) (mitgliedGR ersatzmitgliedGR : Bool) : Bool :=
  match art with
  | .sonstiger => mitgliedGR || ersatzmitgliedGR
  | _ => mitgliedGR

/-- **In den Überprüfungsausschuss kommt kein bloßes Ersatzmitglied**, in andere Ausschüsse schon. -/
theorem ersatzmitglied_nur_sonstige (art : Ausschussart) : waehlbar art false true = true ↔ art = .sonstiger := by
  cases art <;> simp [waehlbar]

example : waehlbar .ueberpruefung false true = false ∧ waehlbar .sonstiger false true = true ∧ waehlbar .litC true false = true ∧
    waehlbar .sonstiger false false = false := by decide

/-! ## § 26 Abs 2: Vorübergehender Verzicht bei Geburt oder Adoption -/

/-- Die drei Fälle des § 26 Abs 2. -/
inductive Anlass where
  /-- lit a: die Bürgermeisterin, die ein Kind erwartet. -/
  | erwartung
  /-- lit b: der Bürgermeister nach der Geburt. -/
  | geburtVater
  /-- lit c: Adoption. -/
  | adoption
  deriving DecidableEq, Repr

/-- Die Eingaben für § 26 Abs 2. `ereignis` ist in lit a der voraussichtliche Entbindungstag, in lit b der Geburtstag, in lit c der Tag der
    Adoption; `geburt` ist der Geburtstag des Kindes (in lit a bei noch nicht geborenem Kind der voraussichtliche Tag). -/
structure Verzicht where
  anlass : Anlass
  ereignis : Datum
  geburt : Datum
  beginn : Datum
  ende : Datum
  gemeinsamerHaushalt : Bool
  andererElternteilInKarenz : Bool
  /-- Tag, an dem die Erklärung beim Gemeindeamt eingebracht wurde. -/
  eingebracht : Datum

/-- § 26 Abs 2 lit a bis c: Liegt das Ende im Zeitraum bis zum Ablauf des ersten Lebensjahres? Am ersten Geburtstag offen (Lesart). -/
def endeImLebensjahr (geburt ende : Datum) : Wertung :=
  if Datum.lt ende (geburt.plusJahre 1) then .ja else if ende = geburt.plusJahre 1 then .offen else .nein

/-- § 26 Abs 2: Frühester Beginn: in lit a höchstens 56 Tage vor dem voraussichtlichen Entbindungstag, sonst ab dem Ereignis. -/
def beginnZulaessig (v : Verzicht) : Bool :=
  match v.anlass with
  | .erwartung => decide (v.ereignis.toTag ≤ v.beginn.toTag + 56)
  | _ => Datum.le v.ereignis v.beginn

/-- § 26 Abs 2 lit b und c: Gemeinsamer Haushalt und der andere Elternteil nicht gleichzeitig in Karenz. Lit a verlangt beides nicht. -/
def haushaltErfuellt (v : Verzicht) : Bool :=
  match v.anlass with
  | .erwartung => true
  | _ => v.gemeinsamerHaushalt && !v.andererElternteilInKarenz

/-- Der gleichbezeichnete Tag des Vormonats (fehlt er, dessen letzter Tag). -/
def einMonatVorher (d : Datum) : Datum :=
  if d.monat = 1 then ⟨d.jahr - 1, 12, d.tag⟩
  else ⟨d.jahr, d.monat - 1, min d.tag (Datum.tageImMonat d.jahr (d.monat - 1))⟩

/-- § 26 Abs 2: Ist die Erklärung „spätestens bis einen Monat vor dem beabsichtigten Beginn“ beim Gemeindeamt eingebracht? -/
def erklaerungRechtzeitig (beginn eingebracht : Datum) : Wertung :=
  if eingebracht.jahr < 2000 ∨ beginn.jahr < 2001 ∨ Datum.lt beginn beginn24 then .offen
  else (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (einMonatVorher beginn).toTag).rechtzeitig eingebracht.toTag

/-- Ein Monat vor dem 1. März ist der 1. Februar, vor dem 31. März der 28. Februar (2027); der 3. Mai 2027 ist ein Montag, der 3. April 2027 ein
    Samstag (offen ab Freitag, 2. April). -/
theorem monatsfrist_grenze :
    erklaerungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧ erklaerungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 2⟩ = .nein ∧
    erklaerungRechtzeitig ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ = .nein ∧ einMonatVorher ⟨2027, 3, 31⟩ = ⟨2027, 2, 28⟩ ∧
    einMonatVorher ⟨2027, 1, 15⟩ = ⟨2026, 12, 15⟩ ∧
    erklaerungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 4, 2⟩ = .ja ∧ erklaerungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 4, 3⟩ = .offen ∧
    erklaerungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 4, 4⟩ = .nein := by decide +kernel

/-- § 26 Abs 2: Ist der vorübergehende Verzicht für diesen Zeitraum zulässig und rechtzeitig erklärt? `none` vor dem 20. November 2021. -/
def verzichtZulaessig (stichtag : Datum) (v : Verzicht) : Option Wertung :=
  seit beginn24 stichtag
    (if beginnZulaessig v && haushaltErfuellt v && Datum.le v.beginn v.ende then
      (endeImLebensjahr v.geburt v.ende).und (erklaerungRechtzeitig v.beginn v.eingebracht) else .nein)

/-- Lit a braucht weder den gemeinsamen Haushalt noch den Verzicht des anderen Elternteils auf Karenz. -/
theorem erwartung_ohne_haushalt (stichtag : Datum) (v : Verzicht) (h : v.anlass = .erwartung) (a b : Bool) :
    verzichtZulaessig stichtag { v with gemeinsamerHaushalt := a, andererElternteilInKarenz := b } = verzichtZulaessig stichtag v := by
  simp [verzichtZulaessig, haushaltErfuellt, beginnZulaessig, h]

/-- Beispiel: Geburt am 1. März 2027 (lit a, voraussichtlich derselbe Tag). -/
def beispielMutter : Verzicht :=
  { anlass := .erwartung, ereignis := ⟨2027, 3, 1⟩, geburt := ⟨2027, 3, 1⟩, beginn := ⟨2027, 1, 4⟩, ende := ⟨2028, 2, 29⟩,
    gemeinsamerHaushalt := false, andererElternteilInKarenz := true,
    eingebracht := ⟨2026, 12, 1⟩ }

/-- Beispiel: Vater, Geburt am 1. März 2027. -/
def beispielVater : Verzicht :=
  { anlass := .geburtVater, ereignis := ⟨2027, 3, 1⟩, geburt := ⟨2027, 3, 1⟩, beginn := ⟨2027, 3, 1⟩, ende := ⟨2027, 9, 1⟩,
    gemeinsamerHaushalt := true, andererElternteilInKarenz := false,
    eingebracht := ⟨2027, 1, 4⟩ }

/-- Beispiele zu beiden Seiten: 56 Tage vor dem 1. März 2027 ist der 4. Jänner 2027; das erste Lebensjahr endet vor dem 1. März 2028. -/
example : verzichtZulaessig ⟨2027, 1, 4⟩ beispielMutter = some .ja ∧
    verzichtZulaessig ⟨2027, 1, 4⟩ { beispielMutter with beginn := ⟨2027, 1, 3⟩ } = some .nein ∧
    verzichtZulaessig ⟨2027, 1, 4⟩ { beispielMutter with ende := ⟨2028, 3, 1⟩ } = some .offen ∧
    verzichtZulaessig ⟨2027, 1, 4⟩ { beispielMutter with ende := ⟨2028, 3, 2⟩ } = some .nein ∧
    verzichtZulaessig ⟨2027, 3, 1⟩ beispielVater = some .ja ∧
    verzichtZulaessig ⟨2027, 3, 1⟩ { beispielVater with beginn := ⟨2027, 2, 28⟩ } = some .nein ∧
    verzichtZulaessig ⟨2027, 3, 1⟩ { beispielVater with gemeinsamerHaushalt := false } = some .nein ∧
    verzichtZulaessig ⟨2027, 3, 1⟩ { beispielVater with andererElternteilInKarenz := true } = some .nein ∧
    verzichtZulaessig ⟨2027, 3, 1⟩ { beispielVater with anlass := .adoption } = some .ja ∧
    verzichtZulaessig ⟨2027, 3, 1⟩ { beispielVater with ende := ⟨2027, 2, 1⟩ } = some .nein ∧
    verzichtZulaessig ⟨2027, 1, 4⟩ { beispielMutter with eingebracht := ⟨2026, 12, 7⟩ } = some .nein ∧
    verzichtZulaessig ⟨2021, 11, 19⟩ beispielVater = none := by decide +kernel

example : verzichtZulaessig ⟨2027, 1, 4⟩ { beispielMutter with gemeinsamerHaushalt := true, andererElternteilInKarenz := false } =
    verzichtZulaessig ⟨2027, 1, 4⟩ beispielMutter :=
  erwartung_ohne_haushalt ⟨2027, 1, 4⟩ beispielMutter rfl true false

/-- § 26 Abs 2 letzter Satz: Verlängerung einer kürzeren Dauer, einmal und höchstens bis zum Ende des möglichen Zeitraums.
    `none` vor dem 20. November 2021. -/
def verlaengerungZulaessig (stichtag : Datum) (schonVerlaengert : Bool) (erklaertesEnde moeglichesEnde neuesEnde : Datum) : Option Bool :=
  seit beginn24 stichtag
    (!schonVerlaengert && Datum.lt erklaertesEnde moeglichesEnde && Datum.lt erklaertesEnde neuesEnde && Datum.le neuesEnde moeglichesEnde)

/-- Eine zweite Verlängerung gibt es nicht. -/
theorem verlaengerung_nur_einmal (s a b c : Datum) (w : Bool) (h : verlaengerungZulaessig s true a b c = some w) : w = false := by
  unfold verlaengerungZulaessig seit at h
  split at h <;> simp at h
  exact h

example : verlaengerungZulaessig ⟨2027, 3, 1⟩ false ⟨2027, 6, 1⟩ ⟨2028, 2, 29⟩ ⟨2028, 2, 29⟩ = some true ∧
    verlaengerungZulaessig ⟨2027, 3, 1⟩ false ⟨2027, 6, 1⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ = some false ∧
    verlaengerungZulaessig ⟨2027, 3, 1⟩ false ⟨2028, 2, 29⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ = some false ∧
    verlaengerungZulaessig ⟨2027, 3, 1⟩ true ⟨2027, 6, 1⟩ ⟨2028, 2, 29⟩ ⟨2028, 2, 29⟩ = some false ∧
    verlaengerungZulaessig ⟨2027, 3, 1⟩ false ⟨2027, 6, 1⟩ ⟨2028, 2, 29⟩ ⟨2027, 6, 1⟩ = some false ∧
    verlaengerungZulaessig ⟨2021, 11, 19⟩ false ⟨2021, 6, 1⟩ ⟨2022, 2, 28⟩ ⟨2022, 2, 28⟩ = none := by decide +kernel

/-! ## § 26 Abs 4 und 5: Verzicht auf Mandat oder Amt -/

/-- § 26 Abs 4 und 5: Wirkt der Verzicht am Tag `tag`, wenn die Erklärung am Tag `einlangen` beim Gemeindeamt eingelangt ist? Am
    siebenten Tag danach offen (Lesart). `none` vor dem 20. November 2021. -/
def verzichtWirksam (einlangen tag : Datum) : Option Wertung :=
  seit beginn24 einlangen
    (if tag.toTag < einlangen.toTag + 7 then .nein else if einlangen.toTag + 7 < tag.toTag then .ja else .offen)

/-- **Vor dem siebenten Tag nach dem Einlangen wirkt kein Verzicht**, nach dem siebenten Tag sicher. -/
theorem mandatsverzicht_grenzen (einlangen tag : Datum) (h : Datum.le beginn24 einlangen = true) :
    (verzichtWirksam einlangen tag = some .nein ↔ tag.toTag < einlangen.toTag + 7) ∧
    (verzichtWirksam einlangen tag = some .ja ↔ einlangen.toTag + 7 < tag.toTag) := by
  unfold verzichtWirksam seit
  rw [ite_eq_left h]
  repeat' split
  all_goals simp
  all_goals omega

example : verzichtWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ = some .nein ∧ verzichtWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .offen ∧
    verzichtWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .ja ∧ verzichtWirksam ⟨2021, 11, 19⟩ ⟨2021, 12, 9⟩ = none := by
  decide +kernel

example : verzichtWirksam ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .ja :=
  (mandatsverzicht_grenzen ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ (by decide)).2.mpr (by decide +kernel)

end AustrianLawLean.TirGO.Mandat
