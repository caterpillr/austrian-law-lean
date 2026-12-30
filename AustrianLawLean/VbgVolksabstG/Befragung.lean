import AustrianLawLean.VbgVolksabstG.Gemeinde

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: Volksbefragung im Land und in der Gemeinde, Anhörung und Kostenpauschale

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
29. Dezember 2026, CC BY 4.0. Fassung: § 72 (`LVB40001096`), § 73 (`LVB40042153`), § 74 (`LVB40001098`), § 75 (`LVB40035782`),
§ 76 (`LVB40035783`), § 85 (`LVB40042403`), § 86 (`LVB40042155`), § 89 (`LVB40044189`), § 90 (`LVB40042157`), § 93 (`LVB40044190`).

Wortlaut (Auszug):

* § 72 Abs 1: „Gleichzeitig mit der Überreichung des Antrages nach § 71 ist ein Betrag von 720 Euro zu hinterlegen“.
* § 73 Abs 2: „… eine Frist von zehn Wochen festzusetzen …“; „Die Frist ist so festzusetzen, dass sie spätestens vier Wochen nach der Entscheidung
  beginnt.“
* § 74 Abs 1: „Der Antrag auf Durchführung einer Volksbefragung muss von wenigstens 5000 Antragsberechtigten (§ 2 Abs. 2) unterstützt werden.“
* § 76 Abs 4: „Wenn innerhalb eines Zeitraumes von sechs Monaten von mindestens zehn Gemeinden inhaltlich gleiche Anträge eingebracht und für
  zulässig erklärt wurden, …“
* § 85 Abs 1: „Für die Hinterlegung einer Kaution, für die Entscheidung über die Zulässigkeit des Antrages und für die Unterstützungserklärungen
  gelten die §§ 59 bis 61 sinngemäß.“
* § 86 Abs 1: „… c) die Gemeindevertretung es abgelehnt hat, einem Volksbegehren, das von wenigstens 25 % der Stimmberechtigten der Gemeinde
  gestellt wurde, Rechnung zu tragen (§ 21 Abs. 4 des Gemeindegesetzes) oder d) die Gemeindevertretung die Durchführung einer Volksabstimmung gemäß
  § 62 Abs. 5 abgelehnt hat.“
* § 89 Abs 5: „… spätestens innerhalb von drei Monaten nach seiner Veröffentlichung unter einem eigenen Tagesordnungspunkt behandelt wird.“
* § 90 Abs 2: „Wenn die Anzahl der anzuhörenden Bürger weniger als 20 beträgt, kann die Landesregierung von der Durchführung eines Verfahrens im
  Sinne des Abs. 1 absehen“.
* § 93 Abs 2: „… eine Pauschalentschädigung in der Höhe von 0,40 Euro und bei den Volksabstimmungen und Volksbefragungen nach dem IV., VI. und VIII.
  Hauptstück eine Pauschalentschädigung in der Höhe von 0,86 Euro für jeden Stimmberechtigten, der im abgeschlossenen Wählerverzeichnis eingetragen
  ist, zu leisten.“

## Geltungsbeginn

§ 85 gilt seit 1. Jänner 2022 (§ 98 Abs 1), §§ 73, 86 und 90 in der heutigen Fassung seit 1. Juli 2022, § 74 seit 14. Mai 2014, §§ 75 und 76 seit
1. Jänner 2019, § 72 seit 1. Jänner 2002, §§ 89 und 93 seit 1. Jänner 2025. Die `…Ab`-Funktionen antworten erst ab dem späteren der hier
genannten Fassungsdaten (`fassungGemeinde`, 1. Juli 2022, für die Befragung; 1. Jänner 2025 für § 93) und davor mit `none`. Verfahren im Frühjahr
2020 fallen nicht unter diese Fassungen.

## Lesarten

* **Fristen:** wie in `Gemeinde` (Ende an einem Sonntag oder dienstfreien Tag: `offen` bis zum nächsten Werktag; Beginntag zählt bei Wochenfristen
  mit).
* **Sechs Monate (§ 76 Abs 4):** Die ersten und zehnten Anträge liegen sicher im Zeitraum, wenn der zehnte vor dem Tag sechs Monate nach dem ersten
  eingebracht wird; an diesem Tag und, wenn er ein freier Tag ist, bis zum nächsten Werktag ist `offen`, danach `nein`, bei mehr als zehn
  Anträgen `offen`. Ob auch die Zulässigkeitserklärungen in die sechs Monate fallen müssen, sagt der Text nicht eindeutig: Liegt eine
  danach oder ist das offen (`zulaessigImZeitraum` nicht `.ja`), ist das Ergebnis statt `ja` nur `offen`.
* **Pauschale (§ 93 Abs 3):** Der Betrag folgt dem Verbraucherpreisindex erst, wenn die Änderung zehn Prozent übersteigt. Ob und wann das seit 2025
  geschehen ist, ist nicht gelesen; die Nennbeträge gelten nur, solange `angepasst` `.nein` ist. Die neuen Beträge sind auf ganze Cent zu runden,
  eine Rundungsrichtung nennt der Text nicht (nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 74 Abs 1 Satz 3 lässt Unterschriften während der ganzen Frist des § 73 Abs 2 (zehn Wochen) gelten; die Bestätigung nach Abs 2 setzt Unterschrift
  und Einlangen während der ersten acht Wochen voraus. Für die ganze Frist entscheidet `befragungDurchzufuehren` nur über bestätigte Erklärungen.

## Rechtsprechung

Abfragen (29. Dezember 2026): Norm ‚VAbstG Vlbg 1987‘ bei Vwgh 0, Lvwg 2 (zu § 60 Abs 1, siehe `Gemeinde`), Vfgh 0, Justiz 0 Treffer. Zu den hier
modellierten Bestimmungen keine Entscheidung gefunden.

## Befunde

* **Zwei Unterstützungsschwellen:** Im Land genügen zur Volksbefragung 5 000 Antragsberechtigte (§ 74 Abs 1), zur Volksabstimmung 10 000
  (§ 34 Abs 1); in der Gemeinde ist es dieselbe Staffel wie bei der Volksabstimmung (§ 85 Abs 1 mit § 61 Abs 1).
* **Volksbefragung als Folge (§ 86 Abs 1 lit d):** Eine abgelehnte Volksabstimmung nach § 62 Abs 5 wird zur Volksbefragung
  (so der Wortlaut; `vbgBefr_nach_ablehnung` entfaltet nur die Definition).

## Nicht modelliert

* § 79 Abs 3 Satz 2 (Zusendung der Broschüren an die Gemeinden mindestens drei Wochen vor dem Abstimmungstag) und die
  Voraussetzungen des § 84 Abs 1 für den Beschluss nach § 86 Abs 1 lit b.
* §§ 70, 71, 77 bis 84, 87, 88: Frage und Antragsform, Weiterleitung, Anordnung im Land, Abstimmungsverfahren (§ 87 Abs 3: Frist wie
  `broschuereRechtzeitig`), Stimmzettel.
* § 72 Abs 3, § 73 Abs 1 Satz 2 bis 4 und Abs 3, § 74 Abs 2 (Bestätigung binnen zwei Wochen; Einlangen in den ersten acht Wochen wie
  `einlangenRechtzeitig`), § 75 Abs 1 Satz 3 (Entscheidung binnen drei Wochen), Abs 2 (Monatsfrist wie `nachreichungRechtzeitig`) und 3, § 76
  Abs 1, 2, 3 (Entscheidung binnen drei Wochen) und die drei Wochen in Abs 4, § 85 Abs 2 Satz 3, § 86 Abs 2 und 3 (§ 64 Abs 3 bis 6), § 89 Abs 1
  bis 4, § 90 Abs 1 und Abs 2 Satz 2, § 93 Abs 1, Abs 3 Rundung.
* @nicht-modelliert 20000076/p73/abs1: Entscheidung über die Zulässigkeit.
* @nicht-modelliert 20000076/p73/abs3: Kundmachung und Einsicht.
* @nicht-modelliert 20000076/p74/abs2: Bestätigung durch den Bürgermeister (Einlangen wie `einlangenRechtzeitig`).
* @nicht-modelliert 20000076/p76/abs1: Antrag einer Gemeinde.
* @nicht-modelliert 20000076/p76/abs2: Form des Antrags und Zurückziehung.
* @nicht-modelliert 20000076/p76/abs3: Entscheidung der Landeswahlbehörde binnen drei Wochen.
* @nicht-modelliert 20000076/p93/abs1: Tragung der Kosten dem Grunde nach.
* @nicht-modelliert 20000076/p72/abs3: Verfall der Kaution.
* @nicht-modelliert 20000076/p75/abs3: Bescheid und Zustellung.
* @nicht-modelliert 20000076/p75/abs4: Zusammenfassung gleichartiger Anträge.
* @nicht-modelliert 20000076/p85/abs3: Mitteilung der stattgebenden Entscheidung an den Bürgermeister.
* @nicht-modelliert 20000076/p86/abs2: Verweis auf § 64 für Anordnung und Abstimmungstag.
* @nicht-modelliert 20000076/p86/abs3: § 64 Abs 3 bis 6 sinngemäß (Abstimmungstag wie `abstimmungstagGemeinde`, hier nicht eigens geführt).
* @nicht-modelliert 20000076/p90/abs1: Verfahren der Anhörung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 72 bis 76, 85, 86, 89, 90, 93 Vbg LVolksabstG (Volksbefragung, Anhörung, Kostenpauschale) | `vbgBefr_viertel_grenze`, `vbgBefr_zehn_gemeinden_grenze`, `vbgBefr_index_grenze`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-! ## Volksbefragung im Land -/

/-- § 72 Abs 2: Rückerstattung der Kaution (720 Euro) der Volksbefragung im Land: ganz, wenn die Volksbefragung durchzuführen ist (`durchzufuehren`,
    § 75) oder der Antrag zurückgezogen wird, halb bei Unzulässigkeit oder wenigstens der Hälfte der erforderlichen 5 000 Erklärungen innerhalb der
    Frist, sonst nichts.
    @key 20000076/p72/abs2
    @key 20000076/p72/abs1 -/
def kautionErstattungBefragung (durchzufuehren zurueckgezogen unzulaessig : Bool) (vorgelegt : Nat) : Nat :=
  if durchzufuehren || zurueckgezogen then kaution
  else if unzulaessig || halbeErreicht 5000 vorgelegt then kaution / 2
  else 0

/-- § 73 Abs 2 Satz 2: Die Zehn-Wochen-Frist beginnt spätestens vier Wochen (28 Tage) nach der Entscheidung und nicht vor ihr.
    @key 20000076/p73/abs2 -/
def beginnBefragungZulaessig (entscheidung beginn : Datum) : Wertung :=
  if Datum.lt beginn entscheidung then .nein
  else AustrianLawLean.Grundlagen.GrundverkehrFrist.behoerdenfrist entscheidung (Datum.plusTage entscheidung 28) beginn

/-- § 74 Abs 1 und § 75 Abs 1 und 2: Die Volksbefragung ist durchzuführen, wenn mindestens 5 000 Erklärungen samt Bestätigung innerhalb der Frist
    (`vorlageRechtzeitig`) vorgelegt werden. Fehlt die Zahl wegen ungültiger Erklärungen und läuft die Nachreichung des § 75 Abs 2 noch
    (`nachreichungMoeglich`), ist `offen`. `vorlage` ist der Tag der ersten Vorlage, `vorgelegt` zählt auch rechtzeitig Nachgereichtes.
    @key 20000076/p74/abs1
    @key 20000076/p75/abs1
    @key 20000076/p75/abs2 -/
def befragungDurchzufuehren (vorgelegt : Nat) (beginn vorlage : Datum) (nachreichungMoeglich : Bool) : Wertung :=
  if decide (vorgelegt < 5000) && nachreichungMoeglich then .offen
  else Wertung.und (Wertung.ofBool (decide (5000 ≤ vorgelegt))) (vorlageRechtzeitig beginn vorlage)

/-- § 76 Abs 4: Haben mindestens zehn Gemeinden inhaltlich gleiche, für zulässig erklärte Anträge eingebracht, wobei `erster` und `zehnter` die
    Einbringungstage des ersten und des zehnten sind, so ist die Volksbefragung durchzuführen. Weniger als zehn: `nein`. Sind es mehr als zehn und
    liegen der erste und der zehnte nicht sicher im Zeitraum, können spätere zehn darin liegen: `offen`. `zehnter` vor `erster` ist eine unmögliche
    Eingabe (`none`). `zulaessigImZeitraum`: Wurden auch alle zehn Anträge innerhalb der sechs Monate für zulässig erklärt? Wenn nicht, ist offen,
    ob die rechtzeitige Einbringung genügt.
    @key 20000076/p76/abs4 -/
def zehnGemeinden (anzahl : Nat) (erster zehnter : Datum) (zulaessigImZeitraum : Wertung) : Option Wertung :=
  if Datum.lt zehnter erster then none
  else some <|
    if anzahl < 10 then .nein
    else if Datum.lt zehnter (Datum.plusMonate erster 6) then
      match zulaessigImZeitraum with
      | .ja => .ja
      | _ => .offen
    else if 10 < anzahl then .offen
    else match rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate erster 6) zehnter with
      | .nein => .nein
      | _ => .offen

/-- § 76 Abs 4: erster Antrag am 1. März 2027: der zehnte am 31. August `ja`, am 1. September `offen`, am 2. September `nein`; neun genügen nie, bei
    elf ist es offen. Erster Antrag am 2. April 2027: Der 2. Oktober ist ein Samstag, am Montag danach noch `offen`.
    Wurde der zehnte Antrag erst nach den sechs Monaten für zulässig erklärt, ist auch der 31. August `offen`. -/
theorem vbgBefr_zehn_gemeinden_grenze :
    zehnGemeinden 10 ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ .ja = some .ja ∧ zehnGemeinden 10 ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ .ja = some .offen ∧
      zehnGemeinden 10 ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ .ja = some .nein ∧ zehnGemeinden 9 ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = some .nein ∧
      zehnGemeinden 11 ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ .ja = some .offen ∧ zehnGemeinden 10 ⟨2027, 4, 2⟩ ⟨2027, 10, 4⟩ .ja = some .offen ∧
      zehnGemeinden 10 ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ .ja = none ∧
      zehnGemeinden 10 ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ .nein = some .offen := by decide +kernel

/-- § 74 Abs 1, § 75 Abs 1 und 2: Beginn am 1. März 2027: 5 000 Erklärungen bis 9. Mai genügen, 4 999 nicht (außer die Nachreichung läuft);
    Vorlage am 1. Juni führt nicht zur Durchführung. -/
theorem vbgBefr_durchfuehrung_grenze :
    befragungDurchzufuehren 5000 ⟨2027, 3, 1⟩ ⟨2027, 5, 9⟩ false = .ja ∧ befragungDurchzufuehren 4999 ⟨2027, 3, 1⟩ ⟨2027, 5, 9⟩ false = .nein ∧
      befragungDurchzufuehren 4999 ⟨2027, 3, 1⟩ ⟨2027, 5, 9⟩ true = .offen ∧
      befragungDurchzufuehren 4999 ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ true = .offen ∧
      befragungDurchzufuehren 5000 ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ false = .nein := by decide +kernel

/-- § 73 Abs 2: Entscheidung am 1. März 2027: Beginn spätestens am 29. März (Ostermontag), am 30. März `offen`, am 31. März `nein`. -/
theorem vbgBefr_beginn_grenze :
    beginnBefragungZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧ beginnBefragungZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
      beginnBefragungZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

/-- § 72 Abs 2: halbe Kaution ab 2 500 Erklärungen, bei 2 499 nichts. -/
theorem vbgBefr_kaution_grenze :
    kautionErstattungBefragung true false false 0 = 720 ∧ kautionErstattungBefragung false false false 2500 = 360 ∧
      kautionErstattungBefragung false false false 2499 = 0 ∧ kautionErstattungBefragung false false true 0 = 360 := by decide

/-! ## Volksbefragung in der Gemeinde -/

/-- § 85 Abs 1 mit § 59 Abs 2: Kaution der Volksbefragung in der Gemeinde (360 Euro), sinngemäß wie bei der Volksabstimmung. `festgestellt`: Die
    Gemeindewahlbehörde hat nach § 85 Abs 2 entschieden, dass die Befragung durchzuführen ist (auch mit Nachreichung nach § 62 Abs 2);
    `vorgelegtInFrist` sind nur die innerhalb der Frist vorgelegten Erklärungen. Unzulässig und zugleich festgestellt: `none`.
    @key 20000076/p85/abs1 -/
def kautionErstattungBefragungGemeinde (stimmberechtigte vorgelegtInFrist : Nat) (festgestellt zurueckgezogen unzulaessig : Bool) : Option Nat :=
  kautionErstattungAbstimmungGemeinde stimmberechtigte vorgelegtInFrist festgestellt zurueckgezogen unzulaessig false

/-- § 85 Abs 2: Die Volksbefragung ist durchzuführen, wenn die Staffel des § 61 Abs 1 (sinngemäß) innerhalb der Frist erreicht ist; die
    Nachreichung des § 62 Abs 2 gilt sinngemäß.
    @key 20000076/p85/abs2 -/
def befragungGemeindeDurchzufuehren (stimmberechtigte vorgelegt : Nat) (beginn vorlage : Datum) (nachreichungMoeglich : Bool) : Wertung :=
  durchfuehrungFestzustellen stimmberechtigte vorgelegt beginn vorlage nachreichungMoeglich

/-- § 85 Abs 1: bei 2 000 Stimmberechtigten halbe Kaution (180 Euro) bei 188 rechtzeitigen Erklärungen, die ganze (360 Euro) erst mit der
    Entscheidung, dass die Befragung durchzuführen ist, auch bei 371 rechtzeitigen und 5 nachgereichten. -/
theorem vbgBefr_kaution_gemeinde :
    kautionErstattungBefragungGemeinde 2000 188 false false false = some 180 ∧
      kautionErstattungBefragungGemeinde 2000 371 true false false = some 360 ∧
      kautionErstattungBefragungGemeinde 2000 371 false false false = some 180 ∧
      kautionErstattungBefragungGemeinde 2000 371 true false true = none := by decide

/-- § 86 Abs 1: Gründe, aus denen der Bürgermeister eine Volksbefragung anzuordnen hat. -/
structure BefragungsGrund where
  /-- lit a: Die Gemeindewahlbehörde hat entschieden, dass eine Befragung durchzuführen ist. -/
  gemeindewahlbehoerde : Bool
  /-- lit b: Die Gemeindevertretung hat sie beschlossen. Vorausgesetzt ist, dass der Beschluss § 84 Abs 1 erster bis dritter Satz
      sinngemäß entspricht (Inhalt, eine Angelegenheit des eigenen Wirkungsbereichs, Frageform); das prüft das Modell nicht. -/
  vertretungBeschlossen : Bool
  /-- lit c: Die Gemeindevertretung hat abgelehnt, einem Volksbegehren Rechnung zu tragen. -/
  begehrenAbgelehnt : Bool
  /-- lit c: Stimmberechtigte der Gemeinde. -/
  stimmberechtigte : Nat
  /-- lit c: gültige Eintragungen für das Volksbegehren. -/
  eintragungen : Nat
  /-- lit d: Die Gemeindevertretung hat die Volksabstimmung nach § 62 Abs 5 abgelehnt. -/
  abstimmungAbgelehnt : Bool

/-- § 86 Abs 1: Die Volksbefragung ist anzuordnen, wenn einer der vier Gründe vorliegt.
    @key 20000076/p86/abs1 -/
def befragungAnzuordnen (g : BefragungsGrund) : Bool :=
  g.gemeindewahlbehoerde || g.vertretungBeschlossen ||
    (g.begehrenAbgelehnt && viertelErreicht g.stimmberechtigte g.eintragungen) || g.abstimmungAbgelehnt

/-- Ohne einen der vier Gründe und nur mit einem Volksbegehren unter 25 % (auch wenn abgelehnt) ist nichts anzuordnen. -/
def beispielUnterViertel : BefragungsGrund := ⟨false, false, true, 1000, 249, false⟩

/-- § 86 Abs 1 lit c: Die Grenze der 25 %. -/
theorem vbgBefr_viertel_grenze :
    befragungAnzuordnen beispielUnterViertel = false ∧ befragungAnzuordnen { beispielUnterViertel with eintragungen := 250 } = true := by decide

/-- Ausgewiesene Entfaltung der Definitionen. § 62 Abs 5 und § 86 Abs 1 lit d: Lehnt die Gemeindevertretung die Volksabstimmung ab, so ist unabhängig von den übrigen Gründen die
    Volksbefragung anzuordnen. -/
theorem vbgBefr_nach_ablehnung (g : BefragungsGrund) (v : Bool) (h : g.abstimmungAbgelehnt = (gvFolge v .ablehnen == .volksbefragungStattdessen)) :
    befragungAnzuordnen g = true := by
  have : g.abstimmungAbgelehnt = true := by rw [h]; rfl
  simp [befragungAnzuordnen, this]

example : befragungAnzuordnen ⟨false, false, false, 1000, 0, true⟩ = true := vbgBefr_nach_ablehnung _ false rfl

/-! ## Anhörung und Kostenpauschale -/

/-- § 90 Abs 2: Die Landesregierung darf vom Anhörungsverfahren absehen, wenn weniger als 20 Bürger anzuhören sind („kann“: eine Befugnis, keine
    Pflicht). Das Abstimmungsgeheimnis ist auch dann zu wahren.
    @key 20000076/p90/abs2 -/
def absehenVomVerfahrenZulaessig (anzuhoerende : Nat) : Bool := decide (anzuhoerende < 20)

/-- Die Grenze liegt bei 19 und 20. -/
theorem vbgBefr_anhoerung_grenze : absehenVomVerfahrenZulaessig 19 = true ∧ absehenVomVerfahrenZulaessig 20 = false := by decide

/-- Die Verfahrensarten, an die § 93 die Kosten knüpft. -/
inductive Verfahren where
  /-- II. Hauptstück. -/
  | volksbegehrenLand
  /-- IV., VI. und VIII. Hauptstück. -/
  | abstimmungOderBefragungLand
  /-- III., V. und VII. Hauptstück. -/
  | gemeindeebene
  deriving DecidableEq, Repr

/-- § 93 Abs 1 und 2: Pauschalentschädigung des Landes an die Gemeinde in Cent je Stimmberechtigtem im abgeschlossenen Wählerverzeichnis. Auf der
    Gemeindeebene trägt die Gemeinde ihre Kosten selbst (`some 0`). Wurde der Betrag nach Abs 3 angepasst oder ist das offen, gibt es `none`.
    @key 20000076/p93/abs2 -/
def pauschaleCent (angepasst : Wertung) (art : Verfahren) (stimmberechtigte : Nat) : Option Nat :=
  match art with
  | .gemeindeebene => some 0
  | .volksbegehrenLand => if angepasst == .nein then some (40 * stimmberechtigte) else none
  | .abstimmungOderBefragungLand => if angepasst == .nein then some (86 * stimmberechtigte) else none

/-- § 93 Abs 3: Eine Änderung der Indexzahl zählt erst, wenn sie zehn Prozent der Bemessungsgrundlage übersteigt. Indexzahlen als Zehntelpunkte.
    @key 20000076/p93/abs3 -/
def indexAendert (grundlage aktuell : Nat) : Bool := decide (grundlage < 10 * (max grundlage aktuell - min grundlage aktuell))

/-- § 93 Abs 3: genau zehn Prozent ändern nichts, mehr schon, in beide Richtungen (Grundlage 1 000 Zehntel). -/
theorem vbgBefr_index_grenze :
    indexAendert 1000 1100 = false ∧ indexAendert 1000 1101 = true ∧ indexAendert 1000 900 = false ∧ indexAendert 1000 899 = true := by decide

/-- § 93 Abs 2: 1 000 Stimmberechtigte: 400 Euro beim Volksbegehren, 860 Euro bei Abstimmung oder Befragung, nichts auf der Gemeindeebene. -/
theorem vbgBefr_pauschale_beispiel :
    pauschaleCent .nein .volksbegehrenLand 1000 = some 40000 ∧ pauschaleCent .nein .abstimmungOderBefragungLand 1000 = some 86000 ∧
      pauschaleCent .nein .gemeindeebene 1000 = some 0 ∧ pauschaleCent .offen .volksbegehrenLand 1000 = none := by decide

/-! ## Fassungsgrenzen -/

/-- § 76 Abs 4 ab `fassungGemeinde` (1. Juli 2022). -/
def zehnGemeindenAb (stichtag : Datum) (anzahl : Nat) (erster zehnter : Datum) (zulaessigImZeitraum : Wertung) : Option Wertung :=
  if Datum.le fassungGemeinde stichtag then zehnGemeinden anzahl erster zehnter zulaessigImZeitraum else none

/-- §§ 74 und 75 ab `fassungGemeinde` (1. Juli 2022). -/
def befragungDurchzufuehrenAb (stichtag : Datum) (vorgelegt : Nat) (beginn vorlage : Datum) (nachreichungMoeglich : Bool) : Option Wertung :=
  mitFassung fassungGemeinde stichtag (befragungDurchzufuehren vorgelegt beginn vorlage nachreichungMoeglich)

/-- §§ 85 und 61 ab `fassungGemeinde`. -/
def befragungGemeindeDurchzufuehrenAb (stichtag : Datum) (stimmberechtigte vorgelegt : Nat) (beginn vorlage : Datum)
    (nachreichungMoeglich : Bool) : Option Wertung :=
  mitFassung fassungGemeinde stichtag (befragungGemeindeDurchzufuehren stimmberechtigte vorgelegt beginn vorlage nachreichungMoeglich)

/-- § 93 Abs 2 in der Fassung seit 1. Jänner 2025. -/
def pauschaleCentAb (stichtag : Datum) (angepasst : Wertung) (art : Verfahren) (stimmberechtigte : Nat) : Option Nat :=
  if Datum.le ⟨2025, 1, 1⟩ stichtag then pauschaleCent angepasst art stimmberechtigte else none

/-- Vor den Fassungsdaten keine Antwort. -/
theorem vbgBefr_fassung_grenze :
    pauschaleCentAb ⟨2024, 12, 31⟩ .nein .volksbegehrenLand 1000 = none ∧ pauschaleCentAb ⟨2025, 1, 1⟩ .nein .volksbegehrenLand 1000 = some 40000 ∧
      befragungDurchzufuehrenAb ⟨2022, 6, 30⟩ 5000 ⟨2027, 3, 1⟩ ⟨2027, 5, 9⟩ false = none := by decide +kernel

end AustrianLawLean.VbgVolksabstG
