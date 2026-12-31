import AustrianLawLean.KtnLGlBG.Entschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Landes-Gleichbehandlungsgesetz 2022: beruflicher Aufstieg, Gutachten der Kommission, Anträge von Beamtinnen, Fristenhemmung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20000387). Quellen (RIS, Landesnormen, CC BY 4.0): § 22
(LKT40015895), § 23 (LKT40015896), § 33 (LKT40015906), § 34 (LKT40015907), § 35 (LKT40015908), § 56 (LKT40019521, seit 1. 5.
2024; vorher LKT40015929).

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2022. Funktionen mit dem Datum des Vorfalls ergeben davor `none`; das K-LGBG 1994 und die Übergangsbestimmungen des § 79 sind nicht
modelliert. § 56 wurde zum 1. 5. 2024 geändert: Die Fristen von einem Jahr (Abs 4), sechs Monaten und einem Jahr (Abs 6 und 7)
standen schon in der Fassung davor; neu ist unter anderem, dass die Leiterin der Gleichbehandlungsstelle die Zustimmung nach
Abs 3 braucht. Diese Abweichung ist hier nicht modelliert.

Die Fristenunterbrechungen des Frühjahrs 2020 (COVID-19) spielen keine Rolle: Das Gesetz gilt erst ab dem 1. 1. 2022.

**Fristende am freien Tag:** Für den Antrag an die Kommission ordnet § 53 Abs 2 die §§ 32 und 33 AVG an: Das Ende rückt nach
§ 33 Abs 2 AVG (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember), und die Tage des Postlaufs zählen nicht (§ 33 Abs 3);
der Tag `antrag` ist der danach maßgebende Tag. Für die übrigen Anträge und Klagen ist offen zwischen § 33 Abs 2 AVG und Art 5
EuFrÜb gerechnet (`rechtzeitigAvgOderArt5`, Annahme). Für Höchstfristen, die Dienstgeber, Kommission oder Organe binden, ist
es eine offene Lesart, ob sie sich verschieben: zwischen rechnerischem und verschobenem Ende `offen`
(`rechtzeitigMitOderOhneVerschiebung`).

## Anwendungsbereich (Annahme)

Für Landeslehrpersonen an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen gilt das
Gesetz nach § 2 Abs 2 nicht (Ausnahme: das 5. und 6. Hauptstück, soweit ausdrücklich vorgesehen; ihre Gutachten erstellt
Senat II nach bundesrechtlichen Vorschriften): Die Funktionen dieses Moduls sind auf sie nicht anzuwenden. Gerechnet wird
Senat I.

Funktionen ohne Datum des Vorfalls prüfen den Geltungsbeginn nicht; sie gelten nur für Vorgänge ab dem 1. 1. 2022.

## Befunde

* **Kärnten setzt beim Aufstieg zwei Untergrenzen.** Zwölf Monate Differenz für die, die aufgestiegen wäre, drei Monate auch für
  die schlechter Geeignete (§§ 22 und 23 Abs 2: beide Male „mindestens“). Tirol und das Burgenland geben der zweiten Gruppe
  nur „bis zu“ drei Monate.
* **Belästigung einer Beamtin: ein Jahr** (§ 34), gegen die Belästigerin wie gegen die Dienstgeberin.
* **Nach der Zustellung mindestens drei Monate (§ 35 Abs 2).** War die ursprüngliche Frist kürzer, bleibt nur diese.

## Rechtsprechung

Keine Rechtssätze gefunden: VwGH, OGH und Verwaltungsgericht Kärnten (Suchworte bzw. Norm ‚K-LGlBG‘) ohne Treffer (30. 12. 2026).

## Spannungen

Keine bekannt.

## Nicht modelliert

* Die Zustimmung nach § 56 Abs 3, das Verfahren der Kommission und die Senate (§§ 50 bis 55), Senat II
  (die Funktionsperiode und das Ruhen der Ämter stehen in `KtnLGlBG.Organe`).
* Die Verjährung nach § 1486 oder § 1489 ABGB (§ 33 Abs 3 Z 4): nur die Dauer, ohne Beginn.
* Die Länge der Hemmung; § 35 Abs 2 rechnet nur die Frist nach einer Zustellung.
-/

-- Modultabelle: §§ 22, 23, 32 Abs 2 Z 1, 33 Abs 3, 34, 35 Abs 2, 56 K-LGlBG 2022 | `aufstiegErsatzKtn`, `antragKommissionKtn`, `beamtenRechtzeitigKtn`, `fristNachZustellung`

namespace AustrianLawLean.KtnLGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20000387/p22@LKT40015895/abs1: Tatbestand und Umfang des Ersatzes, Eingabe `Aufstiegsfall`.
@nicht-modelliert 20000387/p23@LKT40015896/abs1: Tatbestand und Umfang des Ersatzes, Eingabe `Aufstiegsfall`.
@nicht-modelliert 20000387/p32@LKT40015905/abs1: welche Ansprüche vor Gericht gehören.
@nicht-modelliert 20000387/p32@LKT40015905/abs2/satz1: Einleitungssatz der Fristen.
@nicht-modelliert 20000387/p32@LKT40015905/abs2/z2: Anfechtung und Feststellungsklage (14 Tage), Dauer in `KtnLGlBG.fristFuer`.
@nicht-modelliert 20000387/p32@LKT40015905/abs2/z3: übrige Ansprüche aus der Kündigung und Belästigung (sechs Monate, ein Jahr), Dauer in `KtnLGlBG.fristFuer`.
@nicht-modelliert 20000387/p32@LKT40015905/abs2/z4: Verjährung nach § 1486 oder § 1489 ABGB.
@nicht-modelliert 20000387/p32@LKT40015905/abs3: Verjährung bei § 28 in Verbindung mit § 14, nicht modelliert.
@nicht-modelliert 20000387/p33@LKT40015906/abs1: welche Ansprüche bei der Dienstbehörde geltend zu machen sind.
@nicht-modelliert 20000387/p33@LKT40015906/abs2: zuständige Dienstbehörde.
@nicht-modelliert 20000387/p56@LKT40019521/abs1: Gegenstände des Gutachtens.
@nicht-modelliert 20000387/p56@LKT40019521/abs2: Antragsberechtigte.
@nicht-modelliert 20000387/p56@LKT40019521/abs3: Zustimmung bei Anträgen für eine einzelne Person, nicht modelliert.
@nicht-modelliert 20000387/p56@LKT40019521/abs5: Benachrichtigung binnen zwei Wochen, Behördenfrist ohne Folge für Antragstellende.
@nicht-modelliert 20000387/p56@LKT40019521/abs8: entfallen.
@nicht-modelliert 20000387/p56@LKT40019521/abs9: Vorschlag und Aufforderung der Kommission.
-/

/-! ## Beruflicher Aufstieg (§§ 22 und 23) -/

/-- Der Fall des § 22 Abs 2 oder § 23 Abs 2 (Tatfrage). -/
inductive Aufstiegsfall where
  /-- Z 1: bei diskriminierungsfreier Auswahl wäre die Person aufgestiegen. -/
  | waereAufgestiegen
  /-- Z 2: im Verfahren diskriminiert, aber wegen besserer Eignung auch sonst nicht zum Zug gekommen. -/
  | bessereEignungAnderer
  /-- Weder Z 1 noch Z 2. -/
  | keinerDerBeiden
  deriving DecidableEq, Repr

/-- Ergebnis des Aufstiegsersatzes: in Kärnten nur Untergrenzen. -/
inductive Aufstiegsersatz where
  | mindestens (cent : Nat)
  | nachAllgemeinem
  deriving DecidableEq, Repr

/-- § 22 Abs 2 und § 23 Abs 2 in Cent: die Differenz zum Entgelt oder Bezug nach dem Aufstieg für zwölf beziehungsweise drei
Monate, je als Untergrenze. `none`: der erreichbare Betrag liegt unter dem tatsächlichen.
@key 20000387/p22@LKT40015895/abs2
@key 20000387/p23@LKT40015896/abs2 -/
def aufstiegErsatzKtn (fall : Aufstiegsfall) (erreichbar tatsaechlich : Nat) : Option Aufstiegsersatz :=
  if erreichbar < tatsaechlich then none
  else some (match fall with
    | .waereAufgestiegen => .mindestens (12 * (erreichbar - tatsaechlich))
    | .bessereEignungAnderer => .mindestens (3 * (erreichbar - tatsaechlich))
    | .keinerDerBeiden => .nachAllgemeinem)

example : aufstiegErsatzKtn .waereAufgestiegen 450000 400000 = some (.mindestens 600000) := by decide
example : aufstiegErsatzKtn .bessereEignungAnderer 450000 400000 = some (.mindestens 150000) := by decide
example : aufstiegErsatzKtn .keinerDerBeiden 450000 400000 = some .nachAllgemeinem := by decide
example : aufstiegErsatzKtn .waereAufgestiegen 400000 400001 = none := by decide

/-- **Satz (Vierfaches):** Wer aufgestiegen wäre, hat in Kärnten eine viermal so hohe Untergrenze wie die schlechter Geeignete. -/
theorem aufstieg_vierfach_kaernten (e t : Nat) (h : ¬ e < t) :
    ∃ n, aufstiegErsatzKtn .bessereEignungAnderer e t = some (.mindestens n) ∧
      aufstiegErsatzKtn .waereAufgestiegen e t = some (.mindestens (4 * n)) :=
  ⟨3 * (e - t), by simp [aufstiegErsatzKtn, h], by
    simp only [aufstiegErsatzKtn, h, ite_false]
    exact congrArg (fun m => some (Aufstiegsersatz.mindestens m)) (by omega)⟩

example : ∃ n, aufstiegErsatzKtn .bessereEignungAnderer 500000 420000 = some (.mindestens n) ∧
    aufstiegErsatzKtn .waereAufgestiegen 500000 420000 = some (.mindestens (4 * n)) :=
  aufstieg_vierfach_kaernten 500000 420000 (by decide)

/-! ## Gutachten der Kommission (§ 56) -/

/-- § 56 Abs 4: Der Antrag ist „binnen einem Jahr ab Kenntnis“ zulässig. `dauertAn`: Die behauptete Diskriminierung (etwa eine
Belästigung) dauert an; ob das Jahr dann mit der ersten Kenntnis beginnt, sagt der Text nicht, darum nach dem Fristende `offen`.
`none`: Vorfall vor dem 1. 1. 2022 oder Kenntnis vor dem Vorfall. Für den Antrag nennt das Gesetz keine Hemmung. `nein`
betrifft nur den Antrag an die Kommission; andere Ansprüche (etwa nach dem ABGB) prüft das Modul nicht.
@key 20000387/p56@LKT40019521/abs4 -/
def antragKommissionKtn (dauertAn : Bool) (vorfall kenntnis antrag : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || !Datum.le vorfall kenntnis then none
  else some (if Datum.le antrag (fristendeAvg33 (Datum.plusJahre kenntnis 1)) then .ja
    else if dauertAn then .offen else .nein)

example : antragKommissionKtn false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja := by decide +kernel
example : antragKommissionKtn false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel
example : antragKommissionKtn true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .offen := by decide +kernel
example : antragKommissionKtn true ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja := by decide +kernel
/-- Kenntnis am 2. 1. 2026: ein Jahr endet am Samstag, 2. 1. 2027; der Montag darauf ist rechtzeitig. -/
example : antragKommissionKtn false ⟨2026, 1, 2⟩ ⟨2026, 1, 2⟩ ⟨2027, 1, 4⟩ = some .ja := by decide +kernel
example : antragKommissionKtn false ⟨2021, 12, 31⟩ ⟨2022, 1, 3⟩ ⟨2022, 6, 1⟩ = none := by decide

/-- § 56 Abs 6 und 7: letzter Tag für das Gutachten. Verlängert wird nur, wenn Umfang oder Komplexität die sechs Monate
ausschließen (`erstreckt`); dann bis zu einem Jahr. Die Frist zählt ab Einlangen des Antrags. -/
def gutachtenEndeKtn (einlangen : Datum) (erstreckt : Bool) : Datum :=
  if erstreckt then Datum.plusJahre einlangen 1 else Datum.plusMonate einlangen 6

/-- Ist das Gutachten am Tag `erstattet` rechtzeitig? Es ist „ohne unnötigen Aufschub“ (`ohneAufschub`), jedenfalls aber
innerhalb von sechs Monaten zu erstatten; darüber bis zu einem Jahr nur, wenn die Gründe für die Erstreckung (`umfang`)
vorliegen. Hat die Verständigung vor Ablauf der sechs Monate gefehlt, sagt das Gesetz nicht, ob die Erstreckung trotzdem wirkt:
`offen`.
@key 20000387/p56@LKT40019521/abs6
@key 20000387/p56@LKT40019521/abs7 -/
def gutachtenRechtzeitigKtn (einlangen erstattet : Datum) (ohneAufschub umfang verstaendigtVorAblauf : Wertung) : Wertung :=
  let frist :=
    match rechtzeitigMitOderOhneVerschiebung (gutachtenEndeKtn einlangen false) erstattet with
    | .ja => Wertung.ja
    | w =>
      let bisJahr := Wertung.und (rechtzeitigMitOderOhneVerschiebung (gutachtenEndeKtn einlangen true) erstattet) umfang
      match bisJahr, verstaendigtVorAblauf with
      | .nein, _ => if w == .nein then .nein else .offen
      | .ja, .ja => .ja
      | _, _ => .offen
  Wertung.und ohneAufschub frist

/-- Am 2. 7. 2027 rechtzeitig, wenn ohne unnötigen Aufschub; die sechs Monate enden rechnerisch am Sonntag, 4. 7. 2027. -/
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2027, 7, 2⟩ .ja .nein .nein = .ja := by decide +kernel
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2027, 7, 2⟩ .nein .nein .nein = .nein := by decide +kernel
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ .ja .nein .nein = .offen := by decide +kernel
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ .ja .nein .ja = .nein := by decide +kernel
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ .ja .ja .ja = .ja := by decide +kernel
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ .ja .ja .nein = .offen := by decide +kernel
example : gutachtenRechtzeitigKtn ⟨2027, 1, 4⟩ ⟨2028, 1, 5⟩ .ja .ja .ja = .nein := by decide +kernel

/-- § 56 Abs 10: Kommen Organe von Gemeinden und Gemeindeverbänden den Vorschlägen nicht innerhalb von zwei Monaten nach, ist
dies dem Gemeinderat zu berichten. `nichtGeregelt`: kein Gemeindeorgan. -/
inductive Gemeinderatsbericht where
  | berichten
  | nochNicht
  | nein
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 56 Abs 10 am Tag `heute`. `befolgt`: **innerhalb der zwei Monate** nachgekommen. Die zwei Monate zählen ab dem Tag des
Vorschlags (Lesart, der Text nennt den Beginn nicht).
@key 20000387/p56@LKT40019521/abs10 -/
def gemeinderatsberichtKtn (gemeindeOrgan : Bool) (vorschlag heute : Datum) (befolgt : Wertung) : Gemeinderatsbericht :=
  if !gemeindeOrgan then .nichtGeregelt
  else match befolgt with
    | .ja => .nein
    | w =>
      match rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vorschlag 2) heute with
      | .ja => .nochNicht
      | .nein => if w == .nein then .berichten else .offen
      | .offen => .offen

example : gemeinderatsberichtKtn true ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .nein = .berichten := by decide +kernel
example : gemeinderatsberichtKtn true ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .offen = .nochNicht := by decide +kernel
example : gemeinderatsberichtKtn false ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .nein = .nichtGeregelt := by decide

/-! ## Anträge von Beamtinnen (§ 33 Abs 3 und § 34) -/

/-- Die Ansprüche bei der Dienstbehörde. -/
inductive BeamtenAnspruch where
  /-- § 33 Abs 3 Z 1: § 23 (beruflicher Aufstieg). -/
  | aufstieg
  /-- Z 2: § 25, Rechtsunwirksamkeit der Kündigung einer provisorischen Beamtin. -/
  | kuendigungUnwirksam
  /-- Z 3: § 25 Abs 3, Ansprüche, wenn die Kündigung gegen sich gelten gelassen wird. -/
  | kuendigungSonstige
  /-- Z 4: §§ 20, 21, 24, 38 Abs 3 und 5 (Verjährung nach ABGB). -/
  | arbeitsbedingungen
  /-- § 34: Belästigung, gegen Belästigerin (Gericht) und Dienstgeberin (Dienstbehörde). -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Letzter rechnerischer Tag ab `beginn` (Kenntnis bei Z 1 und 2, Zugang bei Z 3, Ende der Belästigung bei § 34). `none`:
Verjährung nach ABGB, das Gesetz nennt hier keinen Beginn. -/
def beamtenEndeKtn : BeamtenAnspruch → Datum → Option Datum
  | .aufstieg, beginn => some (Datum.plusMonate beginn 6)
  | .kuendigungUnwirksam, beginn => some (Datum.plusTage beginn 14)
  | .kuendigungSonstige, beginn => some (Datum.plusMonate beginn 6)
  | .arbeitsbedingungen, _ => none
  | .belaestigung, beginn => some (Datum.plusJahre beginn 1)

/-- `beginn` ist bei der Belästigung (§ 34) ihr Ende; dauert sie an, der Tag des Antrags. `nein` betrifft nur die Ansprüche
nach diesem Gesetz; andere Ansprüche prüft das Modul nicht.
@key 20000387/p33@LKT40015906/abs3
@key 20000387/p34@LKT40015907/abs1
@key 20000387/p34@LKT40015907/abs2
@key 20000387/p35@LKT40015908/abs1
`hemmung`: Ist ein Antrag auf ein Gutachten gestellt oder wird die Kommission von Amts wegen tätig (§ 35 Abs 1)? Steht das
nicht fest auf `nein`, bleibt ein Antrag nach Fristende offen. Bei der Verjährung nach ABGB `ja`, solange drei Jahre ab dem
Vorfall laufen, danach `offen`. `none` auch, wenn die Frist einen Beginn hat und `beginn` vor dem Vorfall liegt (unmögliche Eingabe). -/
def beamtenRechtzeitigKtn (a : BeamtenAnspruch) (vorfall beginn antrag : Datum) (hemmung : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || ((beamtenEndeKtn a beginn).isSome && !Datum.le vorfall beginn) then none
  else some (match beamtenEndeKtn a beginn with
    | none =>
      match rechtzeitigAvgOderArt5 (Datum.plusJahre vorfall 3) antrag with
      | .ja => .ja
      | _ => .offen
    | some ende =>
      match rechtzeitigAvgOderArt5 ende antrag, hemmung with
      | .nein, .nein => .nein
      | .nein, _ => .offen
      | w, _ => w)

example : beamtenRechtzeitigKtn .belaestigung ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .nein = some .ja := by decide +kernel
example : beamtenRechtzeitigKtn .belaestigung ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .nein = some .nein := by
  decide +kernel
example : beamtenRechtzeitigKtn .aufstieg ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .nein = some .nein := by decide +kernel
example : beamtenRechtzeitigKtn .kuendigungUnwirksam ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ .nein = some .ja := by
  decide +kernel
example : beamtenRechtzeitigKtn .kuendigungSonstige ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 8, 3⟩ .nein = some .nein := by
  decide +kernel
example : beamtenRechtzeitigKtn .arbeitsbedingungen ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2035, 1, 1⟩ .nein = some .offen := by decide
example : beamtenRechtzeitigKtn .belaestigung ⟨2021, 12, 31⟩ ⟨2021, 12, 31⟩ ⟨2022, 1, 3⟩ .nein = none := by decide

/-- § 32 Abs 2 Z 1: Vertraglich Bedienstete klagen den Ersatz für den nicht erreichten Aufstieg (§ 22) binnen sechs Monaten
ab Ablauf des Tages der Kenntnis bei Gericht ein; Hemmung nach § 35 Abs 1. Dauer und Beginn wie beim Antrag der Beamtin.
@key 20000387/p32@LKT40015905/abs2/z1 -/
def vertragAufstiegRechtzeitigKtn (vorfall kenntnis klage : Datum) (hemmung : Wertung) : Option Wertung :=
  beamtenRechtzeitigKtn .aufstieg vorfall kenntnis klage hemmung

example : vertragAufstiegRechtzeitigKtn ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ .nein = some .ja := by decide +kernel
example : vertragAufstiegRechtzeitigKtn ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .nein = some .nein := by decide +kernel
example : vertragAufstiegRechtzeitigKtn ⟨2021, 12, 31⟩ ⟨2022, 1, 3⟩ ⟨2022, 3, 1⟩ .nein = none := by decide

/-! ## Die Frist nach der Zustellung (§ 35 Abs 2) -/

/-- § 35 Abs 2: letzter rechnerischer Tag, nachdem eine Zustellung die Hemmung beendet hat. `ende` ist das ursprüngliche Fristende
ohne Hemmung, `beginn` der Tag, ab dem die Frist läuft, `hemmungAb` der Tag, an dem die Hemmung begann, `zustellung` der Tag der Zustellung, `dauer` die ursprüngliche
Dauer. Der Rest der Frist läuft weiter (Lesart: in Tagen gezählt, `ende − hemmungAb`); mindestens stehen drei Monate offen,
bei einer kürzeren ursprünglichen Frist diese in voller Dauer (Lesart zu „nur diese Frist“; die Gegenlesart, dass nur der Rest
bleibt, ergäbe im Beispiel mit 14 Tagen den 6. 3. statt des 15. 3. 2027). `none`: nicht gerechnet, weil die Hemmung vor dem
1. 1. 2022 oder nach dem rechnerischen Fristende begann (auch wenn dieses auf einem freien Tag liegt) oder die Zustellung vor
ihrem Beginn liegt, ebenso wenn die Hemmung schon vor dem Fristbeginn lief (etwa Antrag während der Belästigung).
@key 20000387/p35@LKT40015908/abs2 -/
def fristNachZustellung (dauer : Frist) (beginn ende hemmungAb zustellung : Datum) : Option Datum :=
  if !Datum.le beginn hemmungAb || !Datum.le geltungsbeginn hemmungAb || !Datum.le hemmungAb ende || !Datum.le hemmungAb zustellung then none
  else
    let rest := Datum.plusTage zustellung (ende.toTag - hemmungAb.toTag)
    let mindest :=
      match dauer with
      | .tage n => if n < 90 then Datum.plusTage zustellung n else Datum.plusMonate zustellung 3
      | .monate m => Datum.plusMonate zustellung (min m 3)
    some (if Datum.le rest mindest then mindest else rest)

/-- Sechs Monate, Gutachtensantrag zehn Tage vor Ende, Zustellung am 1. 3. 2027: drei Monate. -/
example : fristNachZustellung (.monate 6) ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ ⟨2026, 8, 23⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 6, 1⟩ := by decide +kernel
/-- 14 Tage: nur 14 Tage nach der Zustellung. -/
example : fristNachZustellung (.tage 14) ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ ⟨2027, 2, 10⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 15⟩ := by decide +kernel
/-- Ein Jahr, Antrag am ersten Tag: der Rest ist länger als drei Monate und zählt. -/
example : fristNachZustellung (.monate 12) ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ = some ⟨2028, 2, 29⟩ := by decide +kernel
/-- Hemmung erst nach Fristende: keine Frist mehr. -/
example : fristNachZustellung (.monate 6) ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ ⟨2026, 9, 3⟩ ⟨2027, 3, 1⟩ = none := by decide
/-- Gutachten schon während der Belästigung beantragt (Fristbeginn erst am 2. 3. 2027): nicht gerechnet. -/
example : fristNachZustellung (.monate 12) ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ = none := by decide

/-! ## Ränder -/

example : antragKommissionKtn false geltungsbeginn geltungsbeginn geltungsbeginn = some .ja := by decide +kernel
example : antragKommissionKtn false ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2027, 4, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.KtnLGlBG
