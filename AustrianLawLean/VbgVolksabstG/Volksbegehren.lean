import AustrianLawLean.VbgVolksabstG.Abstimmung
import AustrianLawLean.VbgVolksabstG.Gemeinde

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: ungültige Eintragungen und Volksbegehren auf Antrag von Gemeinden (§§ 14, 19 bis 23)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 14 `LVB40001053`, § 19 `LVB40001055`, § 20 `LVB40035774`, § 21 `LVB40001057`,
§ 22 `LVB40001058`, § 23 `LVB40001059`.

Wortlaut (Auszug):

* § 14 Abs 2: „Ungültig sind Eintragungen,“ „die verspätet eingelangt sind,“ „die von nicht stimmberechtigten Personen stammen,“ „die von bereits
  eingetragenen Personen stammen,“ „die nicht alle im Formular nach § 11 Abs. 3 verlangten Angaben und die während der Eintragungsfrist erfolgte
  Unterschrift des Stimmberechtigten enthalten.“
* § 14 Abs 5: „… eine Ausfertigung derselben ohne unnötigen Aufschub, spätestens innerhalb von drei Wochen nach Ablauf der Eintragungsfrist an die
  Landeswahlbehörde weiterzuleiten.“
* § 19 Abs 1 Satz 1: „Wenn eine Gemeindevertretung beschließt, ein Volksbegehren in Angelegenheiten der Gesetzgebung oder der Verwaltung zu stellen,
  hat der Bürgermeister den Antrag samt einem Auszug aus der Verhandlungsschrift über die Gemeindevertretungssitzung der Landeswahlbehörde
  vorzulegen.“ Satz 2: „Dieser Auszug muss nach den Bestimmungen des Gemeindegesetzes über die Unterfertigung von Verhandlungsschriften unterfertigt
  sein.“ Abs 2 Satz 1 und 2: „Ein Antrag nach Abs. 1 darf jeweils nur ein einziges, genau zu bezeichnendes Begehren enthalten. Im Antrag ist
  anzugeben, ob es sich um ein Volksbegehren in Angelegenheiten der Gesetzgebung oder in Angelegenheiten der Verwaltung handelt.“ Abs 3: „Bis zur
  Entscheidung über Volksbegehren gemäß § 21 kann jede antragstellende Gemeinde ihren Antrag zurückziehen.“
* § 20: „Die Landeswahlbehörde hat ohne unnötigen Aufschub, spätestens innerhalb von vier Wochen nach Einlangen des Antrages gemäß § 19 zu
  entscheiden. Dem Antrag ist stattzugeben, wenn das Begehren nach den Bestimmungen der Landesverfassung zulässig ist, der begehrte Akt
  übergeordnetem Recht nicht offensichtlich widerspricht und die Voraussetzungen des § 19 erfüllt sind. Andernfalls ist der Antrag abzuweisen.“
* § 21 Abs 1: „Wenn innerhalb eines Zeitraumes von sechs Monaten den Anträgen von mindestens zehn Gemeinden mit dem inhaltlich gleichen Begehren
  stattgegeben wird, hat die Landeswahlbehörde zu entscheiden, dass ein Volksbegehren nach den Bestimmungen der Landesverfassung vorliegt.“
* § 22 Abs 1: „… spätestens innerhalb einer Woche der Landesregierung vorzulegen.“ Abs 2: „Liegt ein Volksbegehren in einer Angelegenheit der
  Verwaltung vor, muss die Landesregierung es innerhalb von drei Monaten nach Einlangen behandeln. Davor sind die Antragsteller zur mündlichen
  Anhörung einzuladen.“ Abs 3: „… dem Bevollmächtigten, seinem Stellvertreter sowie einer vom Bevollmächtigten zu bestimmenden Gruppe von höchstens
  drei weiteren stimmberechtigten Personen und im Fall eines Antrags von Gemeinden dem Bürgermeister zu.“
* § 23 Abs 1: „Die Landesregierung hat ein Volksbegehren in Angelegenheiten der Gesetzgebung binnen zwei Monaten nach Einlangen dem Landtag zur
  geschäftsordnungsmäßigen Behandlung vorzulegen.“ Abs 2: „Die Landesregierung hat ein Volksbegehren in Angelegenheiten der Gebarungskontrolle
  binnen einer Woche dem Landtagspräsidenten vorzulegen.“

## Geltungsbeginn

§ 14 gilt in dieser Fassung seit 14. Mai 2014, § 19 seit 16. Juli 1999, § 20 seit 1. Jänner 2019, §§ 21 und 22 seit 14. Mai 2014, § 23 seit
16. Juli 1999. Die datierten Funktionen nehmen den Tag der Handlung oder des Ereignisses als `stichtag` und geben davor `none`.

## Lesarten (nicht im Wortlaut entschieden)

* **Sechs Monate (§ 21 Abs 1).** Gezählt ab der ersten stattgebenden Entscheidung: Liegt die zehnte vor dem Tag sechs Monate danach, `ja`; am Tag
  selbst `offen`; bei genau zehn und später `nein`; bei mehr als zehn und später `offen`, weil zehn spätere in einem Zeitraum liegen können. Es ist
  keine Handlungsfrist und wird nicht auf einen Werktag verschoben.
* **Behördenfristen.** Der Tag des Ereignisses zählt nicht mit. Ob ein Ende am freien Tag auf den nächsten Werktag rückt, lässt der Text offen
  (§ 6 Abs 1 verweist auf das AVG, § 7 verlangt an solchen Tagen Amtsstunden): dazwischen `offen`, ebenso die Unsicherheit aus dem Frühjahr 2020
  (`behoerdenfrist`, `entscheidungInnerhalb`, `behandlungInDreiMonaten`). Weil die Tage des Postenlaufes einzurechnen sind (§ 6 Abs 1 Satz 2), ist
  `weiterleitung` bzw. `vorlage` der Tag des Einlangens. Eine versäumte Frist der Behörde nennt im Gesetz keine Folge.
* **‚Ohne unnötigen Aufschub‘ und ‚unverzüglich‘ (§§ 14, 20, 22).** Das Modell prüft nur die Höchstfrist. Ein `ja` sagt nicht, dass ohne Aufschub
  gehandelt wurde.
* **Reihenfolge.** Eine Handlung vor dem Ereignis, das die Frist auslöst, ist eine unmögliche Eingabe (`none`).
* **Antrag an die Landeswahlbehörde (§ 20).** Jede fehlende Voraussetzung führt zur Abweisung; eine offene Wertung bleibt `offen`.
  Ob vorher ein Verbesserungsauftrag nach § 13 Abs 3 AVG zu erteilen ist, ist hier nicht geprüft; `nein` meint den unverbesserten Antrag.

## Befunde

* **Zehn Gemeinden:** Neun stattgebende Entscheidungen genügen nie, auch nicht innerhalb eines Tages.
* **Angaben zum Antrag:** § 20 verlangt die Voraussetzungen des § 19; fehlt eine, ist der unverbesserte Antrag abzuweisen.

## Nicht modelliert

* @nicht-modelliert 20000076/p14/abs1: Zählvorgang (Summe der Stimmberechtigten aus der Wählerkartei und der gültigen Eintragungen).
* @nicht-modelliert 20000076/p14/abs3: Versiegelung und zweijährige Aufbewahrung; der Text nennt keinen Beginn der zwei Jahre.
* @nicht-modelliert 20000076/p14/abs4: Einsicht des Bevollmächtigten und neuerliche Versiegelung (Vorgang ohne Frist und ohne Entscheidung).
* @nicht-modelliert 20000076/p19/abs2/satz3: Befugnis, den Antrag zu begründen und als Anregung oder Entwurf zu stellen.
* @nicht-modelliert 20000076/p21/abs2: Kundmachung der Entscheidung im Amtsblatt.
* @nicht-modelliert 20000076/p23/abs1/satz2: Befugnis der Landesregierung zu einer Stellungnahme.
* @nicht-modelliert 20000076/p20/t1/satz4: Zustellung des Bescheides an die Gemeinde.
* @nicht-modelliert 20000076/p20/t1/satz5: Fassungsvermerk am Ende der Bestimmung, kein Normtext.

-/

-- Modultabelle: §§ 14, 19 bis 23 Vbg LVolksabstG: ungültige Eintragungen, Volksbegehren von Gemeinden, Vorlage an Landesregierung und Landtag | `zehnAntraegeBegehren_grenze`, `vorlage_und_behandlung_grenze`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 14 Abs 2 lit a bis d: Eine Eintragung ist gültig, wenn sie nicht verspätet ist, von einer stimmberechtigten Person stammt, die nicht schon
    eingetragen ist, und alle verlangten Angaben samt der während der Eintragungsfrist geleisteten Unterschrift enthält. `stichtag`: Ende der
    Eintragungsfrist.
    @key 20000076/p14/abs2 -/
def eintragungGueltig (stichtag : Datum) (verspaetet stimmberechtigt bereitsEingetragen angabenUndUnterschrift : Wertung) : Option Wertung :=
  mitFassung ⟨2014, 5, 14⟩ stichtag
    (Wertung.und verspaetet.nicht (Wertung.und stimmberechtigt (Wertung.und bereitsEingetragen.nicht angabenUndUnterschrift)))

/-- § 14 Abs 5: Weiterleitung an die Landeswahlbehörde spätestens drei Wochen nach Ablauf der Eintragungsfrist.
    @key 20000076/p14/abs5 -/
def weiterleitungRechtzeitig (fristablauf weiterleitung : Datum) : Option Wertung :=
  if Datum.lt weiterleitung fristablauf then none
  else mitFassung ⟨2014, 5, 14⟩ fristablauf (entscheidungInnerhalb fristablauf weiterleitung 21)

/-- § 19 Abs 1 und Abs 2 Satz 1 und 2: Beschluss der Gemeindevertretung, Vorlage durch den Bürgermeister samt Auszug, Unterfertigung des Auszugs und
    Inhalt des Antrags.
    @key 20000076/p19/abs1/satz1-2
    @key 20000076/p19/abs2/satz1-2 -/
def antragParagraph19 (beschlossen vomBuergermeisterMitAuszugVorgelegt auszugUnterfertigt einBegehrenGenauBezeichnet artAngegeben : Wertung) :
    Wertung :=
  Wertung.und (Wertung.und beschlossen vomBuergermeisterMitAuszugVorgelegt)
    (Wertung.und auszugUnterfertigt (Wertung.und einBegehrenGenauBezeichnet artAngegeben))

/-- § 19 Abs 3: Zurückziehung bis zur Entscheidung nach § 21.
    @key 20000076/p19/abs3 -/
def ruecknahmeZulaessig (stichtag : Datum) (entschiedenNach21 : Wertung) : Option Wertung :=
  mitFassung ⟨1999, 7, 16⟩ stichtag entschiedenNach21.nicht

/-- § 20 Satz 2 und 3: Dem Antrag ist stattzugeben, wenn er zulässig ist, nicht offensichtlich übergeordnetem Recht widerspricht und § 19
    erfüllt ist; sonst ist er abzuweisen.
    @key 20000076/p20/t1/satz2-3 -/
def antragStattzugeben (stichtag : Datum) (zulaessig offensichtlichWidersprechend paragraph19 : Wertung) : Option Wertung :=
  mitFassung ⟨2019, 1, 1⟩ stichtag (Wertung.und zulaessig (Wertung.und offensichtlichWidersprechend.nicht paragraph19))

/-- § 20 Satz 1: Entscheidung spätestens vier Wochen nach Einlangen.
    @key 20000076/p20/t1/satz1 -/
def entscheidungGemeindeantrag (einlangen entscheidung : Datum) : Option Wertung :=
  if Datum.lt entscheidung einlangen then none
  else mitFassung ⟨2019, 1, 1⟩ einlangen (entscheidungInnerhalb einlangen entscheidung 28)

/-- § 21 Abs 1: `anzahl` stattgebende Entscheidungen mit inhaltlich gleichem Begehren; `erste` und `zehnte` sind die Tage der ersten und der zehnten.
    Zurückgezogene Anträge (§ 19 Abs 3) zählt der Aufrufer in `anzahl` nicht
    mit. `zehnte` vor `erste` ist eine unmögliche Eingabe (`none`).
    @key 20000076/p21/abs1 -/
def zehnAntraegeBegehren (anzahl : Nat) (erste zehnte : Datum) : Option Wertung :=
  if Datum.lt zehnte erste then none
  else mitFassung ⟨2014, 5, 14⟩ erste <|
    if anzahl < 10 then .nein
    else if Datum.lt zehnte (Datum.plusMonate erste 6) then .ja
    else if 10 < anzahl then .offen
    else if zehnte = Datum.plusMonate erste 6 then .offen
    else .nein

/-- § 22 Abs 1: Vorlage an die Landesregierung spätestens eine Woche nach der Entscheidung.
    @key 20000076/p22/abs1 -/
def vorlageAnLandesregierung (entscheidung vorlage : Datum) : Option Wertung :=
  if Datum.lt vorlage entscheidung then none
  else mitFassung ⟨2014, 5, 14⟩ entscheidung (entscheidungInnerhalb entscheidung vorlage 7)

/-- § 22 Abs 2: Ein Volksbegehren in Verwaltungsangelegenheiten ist innerhalb von drei Monaten nach Einlangen zu behandeln, nach Einladung zur
    mündlichen Anhörung.
    @key 20000076/p22/abs2 -/
def behandlungVerwaltungsbegehren (einlangen behandlung : Datum) (einladungZuvor : Wertung) : Option Wertung :=
  if Datum.lt behandlung einlangen then none
  else mitFassung ⟨2014, 5, 14⟩ einlangen (Wertung.und (behandlungInDreiMonaten einlangen behandlung) einladungZuvor)

/-- Wer im Anhörungsverfahren nach § 22 Abs 3 ein Recht hat. -/
inductive Anzuhoerende where
  | bevollmaechtigter
  | stellvertreter
  /-- Eine der vom Bevollmächtigten bestimmten weiteren Personen; `nummer` zählt ab 1. -/
  | weiterePerson (nummer : Nat) (stimmberechtigt : Wertung)
  | buergermeister

/-- § 22 Abs 3: bei Anträgen von Landtagswählern der Bevollmächtigte, der Stellvertreter und höchstens drei weitere Stimmberechtigte, bei Anträgen von
    Gemeinden der Bürgermeister.
    @key 20000076/p22/abs3 -/
def anhoerungsrecht (vonGemeinden : Bool) : Anzuhoerende → Wertung
  | .bevollmaechtigter => Wertung.ofBool (!vonGemeinden)
  | .stellvertreter => Wertung.ofBool (!vonGemeinden)
  | .weiterePerson n s => Wertung.und (Wertung.ofBool (!vonGemeinden && decide (1 ≤ n ∧ n ≤ 3))) s
  | .buergermeister => Wertung.ofBool vonGemeinden

/-- Gegenstand eines Volksbegehrens für die Vorlage an den Landtag (§ 23). -/
inductive Gegenstand where
  | gesetzgebung
  | gebarungskontrolle
  | verwaltung

/-- § 23 Abs 1 und 2: Vorlage an den Landtag (Gesetzgebung: zwei Monate; Gebarungskontrolle: eine Woche an den Landtagspräsidenten). Bei
    Verwaltungsangelegenheiten gilt § 22 Abs 2 (`none`).
    @key 20000076/p23/abs1/satz1
    @key 20000076/p23/abs2 -/
def vorlageAnLandtag (g : Gegenstand) (einlangen vorlage : Datum) : Option Wertung :=
  if Datum.lt vorlage einlangen then none
  else match g with
  | .gesetzgebung =>
      mitFassung ⟨1999, 7, 16⟩ einlangen
        (AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist einlangen (Datum.plusMonate einlangen 2) vorlage)
  | .gebarungskontrolle => mitFassung ⟨1999, 7, 16⟩ einlangen (entscheidungInnerhalb einlangen vorlage 7)
  | .verwaltung => none

/-- § 14 Abs 2: Jeder der vier Gründe allein macht eine Eintragung ungültig, auch wenn die übrigen Merkmale offen sind. -/
theorem eintragung_gruende :
    eintragungGueltig ⟨2027, 3, 1⟩ .nein .ja .nein .ja = some .ja ∧ eintragungGueltig ⟨2027, 3, 1⟩ .ja .offen .offen .offen = some .nein ∧
      eintragungGueltig ⟨2027, 3, 1⟩ .offen .nein .offen .offen = some .nein ∧
      eintragungGueltig ⟨2027, 3, 1⟩ .offen .offen .ja .offen = some .nein ∧
      eintragungGueltig ⟨2027, 3, 1⟩ .offen .offen .offen .nein = some .nein ∧
      eintragungGueltig ⟨2014, 5, 13⟩ .nein .ja .nein .ja = none := by decide

/-- § 14 Abs 5: Fristablauf 1. März 2027: Weiterleitung am 22. März `ja`, am 23. März `nein`. -/
theorem vbgvolksabstg_weiterleitung_grenze :
    weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧ weiterleitungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = some .nein := by
  decide +kernel

/-- Ohne erfüllte Voraussetzungen des § 19 wird dem Antrag nie stattgegeben, auch wenn er zulässig ist und nicht widerspricht. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem antragStattzugeben_nein_ohne_paragraph_19 (s : Datum) (hs : Datum.le ⟨2019, 1, 1⟩ s = true) (z w : Wertung) :
    antragStattzugeben s z w .nein = some .nein := by
  unfold antragStattzugeben mitFassung
  rw [hs]
  cases z <;> cases w <;> rfl

/-- Beispiel zu jeder Voraussetzung: Fehlt eine, ist § 19 nicht erfüllt. -/
example : antragParagraph19 .ja .ja .ja .ja .ja = .ja ∧ antragParagraph19 .nein .ja .ja .ja .ja = .nein ∧
    antragParagraph19 .ja .nein .ja .ja .ja = .nein ∧ antragParagraph19 .ja .ja .nein .ja .ja = .nein ∧
    antragParagraph19 .ja .ja .ja .nein .ja = .nein ∧ antragParagraph19 .ja .ja .ja .ja .nein = .nein ∧
    antragStattzugeben ⟨2027, 3, 1⟩ .ja .nein (antragParagraph19 .ja .ja .ja .ja .ja) = some .ja ∧
    antragStattzugeben ⟨2027, 3, 1⟩ .ja .ja (antragParagraph19 .ja .ja .ja .ja .ja) = some .nein := by decide

/-- § 19 Abs 3 und § 20 Satz 1: Zurückziehung bis zur Entscheidung; Einlangen 1. März 2027: Entscheidung am 29. März `ja`, am 30. März `offen`
    (Verschiebung: der 29. ist Ostermontag), am 2. April `nein`. -/
theorem antrag_ruecknahme_und_entscheidung :
    ruecknahmeZulaessig ⟨2027, 3, 1⟩ .nein = some .ja ∧ ruecknahmeZulaessig ⟨2027, 3, 1⟩ .ja = some .nein ∧
      entscheidungGemeindeantrag ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some .ja ∧
      entscheidungGemeindeantrag ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .offen ∧
      entscheidungGemeindeantrag ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein := by
  decide +kernel

/-- § 21 Abs 1: Neun Gemeinden genügen nie. Ausgewiesen: folgt im Wesentlichen aus der Definition. -/
theorem zehnAntraegeBegehren_unter_zehn (n : Nat) (hn : n < 10) (a b : Datum) (h : Datum.lt b a = false)
    (hf : Datum.le ⟨2014, 5, 14⟩ a = true) : zehnAntraegeBegehren n a b = some .nein := by
  unfold zehnAntraegeBegehren mitFassung
  rw [h, hf]
  simp [hn]

/-- § 21 Abs 1: erste Stattgebung 1. März 2027: zehnte am 31. August `ja`, am 1. September `offen`, am 2. September `nein`; bei elf ist es danach
    offen. -/
theorem zehnAntraegeBegehren_grenze :
    zehnAntraegeBegehren 10 ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = some .ja ∧ zehnAntraegeBegehren 10 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some .offen ∧
      zehnAntraegeBegehren 10 ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .nein ∧ zehnAntraegeBegehren 11 ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .offen ∧
      zehnAntraegeBegehren 9 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = some .nein ∧
      zehnAntraegeBegehren 10 ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none := by decide +kernel

/-- § 22 Abs 1 und 2: Entscheidung 1. März 2027: Vorlage bis 8. März `ja`, am 9. März `nein`; Verwaltungsbegehren ohne vorherige Einladung im
    Beispiel `nein`. -/
theorem vorlage_und_behandlung_grenze :
    vorlageAnLandesregierung ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧ vorlageAnLandesregierung ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
      behandlungVerwaltungsbegehren ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .ja = some .ja ∧
      behandlungVerwaltungsbegehren ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ .ja = some .nein ∧
      behandlungVerwaltungsbegehren ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ .nein = some .nein := by decide +kernel

/-- § 22 Abs 3: Eine vierte weitere Person hat kein Anhörungsrecht; bei Gemeindeanträgen nur der Bürgermeister. -/
theorem anhoerungsrecht_grenze :
    anhoerungsrecht false (.weiterePerson 3 .ja) = .ja ∧ anhoerungsrecht false (.weiterePerson 4 .ja) = .nein ∧
      anhoerungsrecht false (.weiterePerson 0 .ja) = .nein ∧ anhoerungsrecht false (.weiterePerson 1 .nein) = .nein ∧
      anhoerungsrecht false .bevollmaechtigter = .ja ∧ anhoerungsrecht false .stellvertreter = .ja ∧
      anhoerungsrecht false .buergermeister = .nein ∧ anhoerungsrecht true .buergermeister = .ja ∧
      anhoerungsrecht true .bevollmaechtigter = .nein := by decide

/-- § 23: Einlangen 1. März 2027: Gesetzgebung bis 1. Mai `ja` (ein Samstag und Feiertag), am 3. Mai `offen` (Verschiebung), am 4. Mai `nein`;
    Gebarungskontrolle bis 8. März `ja`. -/
theorem vorlageAnLandtag_grenze :
    vorlageAnLandtag .gesetzgebung ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = some .ja ∧
      vorlageAnLandtag .gesetzgebung ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = some .ja ∧
      vorlageAnLandtag .gesetzgebung ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ = some .offen ∧
      vorlageAnLandtag .gesetzgebung ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ = some .nein ∧
      vorlageAnLandtag .gebarungskontrolle ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some .ja ∧
      vorlageAnLandtag .gebarungskontrolle ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .nein ∧
      vorlageAnLandtag .verwaltung ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none := by decide +kernel

/-- Eine Handlung vor dem auslösenden Ereignis ist eine unmögliche Eingabe: keine Antwort. -/
theorem vbgvolksabstg_reihenfolge_unmoeglich :
    weiterleitungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none ∧ entscheidungGemeindeantrag ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none ∧
      vorlageAnLandesregierung ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none ∧ behandlungVerwaltungsbegehren ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ .ja = none ∧
      vorlageAnLandtag .gesetzgebung ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none ∧
      vorlageAnLandtag .gebarungskontrolle ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = none := by decide +kernel

end AustrianLawLean.VbgVolksabstG
