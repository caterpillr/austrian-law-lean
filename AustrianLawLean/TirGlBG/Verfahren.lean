import AustrianLawLean.TirGlBG.Entschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Gleichbehandlungsgesetz: beruflicher Aufstieg, Gleichbehandlungskommission, Anträge von Beamtinnen und Beamten, Entgeltauskunft

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20001057). Quellen (RIS, Landesnormen, CC BY 4.0): § 11b
(LTI40056159), § 11c (LTI40056160), § 16 (LTI40054466), § 17 (LTI40054467), § 23 (LTI40056127; vorher LTI40054473), § 42
(LTI40056137; vorher LTI40054492), § 46 (LTI40056141; vorher LTI40054496, in Abs 1 noch ohne Eltern und pflegende Angehörige), § 56 (LTI40056147; die Literae b bis d kamen mit dem 12. 11. 2026, vorher LTI40054506), § 88 (LTI40056157).

## Geltungsbeginn

Das Gesetz gilt seit 1. 6. 2026 (§ 88 Abs 1). Funktionen mit dem Datum des Vorfalls ergeben davor `none`; das Vorgängergesetz ist nicht modelliert. § 11b
(Auskunft über Entgelthöhen) wird hier erst ab 12. 11. 2026 angewendet, dem Beginn der im RIS geführten Fassung; eine frühere
Fassung führt das RIS nicht. Seit 12. 11. 2026 nennt § 42 Abs 1 auch die Verletzung des Diskriminierungsverbotes für Eltern und
pflegende Angehörige (lit e); die frühere Fassung (LTI40054492) hatte diese Litera nicht.

Die Fristenunterbrechungen des Frühjahrs 2020 (COVID-19) spielen keine Rolle: Das Gesetz gilt erst ab dem 1. 6. 2026.

**Fristende am freien Tag:** Für den Antrag an die Kommission ordnet § 43 Abs 1 die §§ 32 und 33 AVG an: Das Ende rückt nach
§ 33 Abs 2 AVG (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember), und die Tage des Postlaufs zählen nicht (§ 33 Abs 3);
der Tag `antrag` ist der danach maßgebende Tag. Für die übrigen Anträge und Klagen ist offen zwischen § 33 Abs 2 AVG und Art 5
EuFrÜb gerechnet (`rechtzeitigAvgOderArt5`, Annahme). Für Höchstfristen, die Dienstgeber, Kommission oder Organe binden, ist
es eine offene Lesart, ob sie sich verschieben: zwischen rechnerischem und verschobenem Ende `offen`
(`rechtzeitigMitOderOhneVerschiebung`).

## Anwendungsbereich (Annahme)

Lehrer an öffentlichen Pflichtschulen und an öffentlichen land- und forstwirtschaftlichen Berufs- und
Fachschulen fallen nicht unter das 1. Hauptstück (§ 1 Abs 2); für den Gemeindedienst gilt es sinngemäß mit den Abweichungen des
§ 56, von denen hier nur die zum Entgeltbericht gerechnet sind.

Funktionen ohne Datum des Vorfalls prüfen den Geltungsbeginn nicht; sie gelten nur für Vorgänge ab dem 1. 6. 2026.

## Befunde

* **Aufstieg: einmal Untergrenze, einmal Obergrenze.** Wer bei diskriminierungsfreier Auswahl aufgestiegen wäre, hat die
  Differenz „für mindestens drei Monate“; wer ohnehin schlechter geeignet war, „bis zu drei Monate“ (§§ 16 und 17 Abs 2).
* **Antrag an die Kommission: Belästigung drei Jahre, sonst sechs Monate (§ 42 Abs 2).** Die Frist für die Belästigung läuft ab der
  behaupteten Belästigung, die andere ab Kenntnis. Für diese Frist nennt das Gesetz keine Hemmung; § 23 Abs 11 hemmt nur die
  Fristen des § 23 Abs 1 bis 9.
* **Entgeltbericht: kleine Gemeinden sind ausgenommen (§ 56 lit c und d, § 88 Abs 4).** Unter 100 Bediensteten gilt § 11c nicht;
  100 bis 149 berichten erstmals für 2030, 150 bis 249 erstmals für 2026, beide dann alle drei Jahre.

## Rechtsprechung

Die Normsuche des VwGH zum Vorgängergesetz (Tiroler Landes-Gleichbehandlungsgesetz 2005, außer Kraft seit 1. 6. 2026, § 88 Abs 2)
ergab sechs Rechtssätze zu drei Geschäftszahlen; ihre Paragraphenangaben meinen dieses Gesetz. Bestätigt sind am 30. 12. 2026 die
unten genannten Fundstellen und ihre Normangaben (Suche nach den Geschäftszahlen); ihr Inhalt ist nicht nachgelesen, darum
folgt daraus kein eigener Satz.

* VwGH 15. 9. 2025, Ra 2024/12/0055 (ECLI:AT:VWGH:2025:RA2024120055.L01), und VwGH 14. 5. 2025, Ra 2024/12/0082
  (ECLI:AT:VWGH:2025:RA2024120082.L04): Der Ersatz nach § 17 Abs 2 lit a setzt voraus, dass die Beamtin oder der Beamte bei
  diskriminierungsfreier Auswahl aufgestiegen wäre; die Dienstbehörde kann das auch mit Beweisen widerlegen, die erst im
  Schadenersatzverfahren gewonnen wurden. Im Modell ist das die Wahl des `Aufstiegsfall`.
* VwGH 24. 10. 2023, Ra 2022/12/0080 (ECLI:AT:VWGH:2023:RA2022120080.L01 und L02): Das Gutachten der Gleichbehandlungskommission
  ist ein Beweismittel; die Beweislastregel des § 24 gilt nur im ordentlichen Rechtsweg. Beides ist hier nicht modelliert.
* VwGH 14. 5. 2025, Ra 2024/12/0082 (erster Rechtssatz): zur Begründung der Entscheidung über die bessere Eignung
  (Verfahrensrecht, nicht modelliert).

## Spannungen

Keine bekannt.

## Nicht modelliert

* Die Länge der Hemmung nach § 23 Abs 11: Ist sie nicht ausgeschlossen, bleibt ein Antrag nach Fristende `offen`.
* Andauernde Belästigung: Ob die drei Jahre des § 42 Abs 2 mit dem ersten oder dem letzten Tag beginnen, sagt der Text nicht;
  nach dem ersten Fristende ist das Ergebnis offen.
* Die Dienstrechtsgesetze, auf die § 42 Abs 1 lit e und § 46 Abs 1 verweisen; das Verfahren der Kommission (§§ 39 bis 41, 43);
  die Vertrauenspersonen (§ 47, § 88 Abs 6); die statistischen Erhebungen (§ 11e); der Bericht nach § 11c Abs 1 lit a bis g.
* Ob eine Auskunft vollständig und richtig ist (§ 11b Abs 2) und ob Entgeltunterschiede gerechtfertigt sind (§ 11c Abs 5):
  Wertungen.
-/

-- Modultabelle: §§ 11b, 11c, 16, 17, 23 Abs 3 und 6 bis 9, 42, 46, 56 lit c und d, 88 Abs 4 Tir. GlBG | `aufstiegErsatzTir`, `antragKommissionTir`, `beamtenRechtzeitigTir`, `berichtPflichtTir`

namespace AustrianLawLean.TirGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20001057/p11b@LTI40056159/abs1: Gegenstand der Auskunft und Weg über die Vertretung; keine Frist.
@nicht-modelliert 20001057/p11b@LTI40056159/abs2/satz2: barrierefreie Form, keine Rechtsfolge im Modell.
@nicht-modelliert 20001057/p11b@LTI40056159/abs3: jährliche Information durch den Dienstgeber, ohne Frist und Folge.
@nicht-modelliert 20001057/p11b@LTI40056159/abs4: Bescheid bei Verweigerung, Verfahren.
@nicht-modelliert 20001057/p11b@LTI40056159/abs5: Verbot, die Offenlegung des eigenen Entgelts zu hindern; keine Frist oder Zahl.
@nicht-modelliert 20001057/p11c@LTI40056160/abs1: Inhalt des Berichts (Kennzahlen).
@nicht-modelliert 20001057/p11c@LTI40056160/abs2/satz2: Stellungnahme der Vertretungen vor Fertigstellung, ohne Frist.
@nicht-modelliert 20001057/p11c@LTI40056160/abs3: Weitergabe der Angaben nach lit g, ohne Frist.
@nicht-modelliert 20001057/p11c@LTI40056160/abs4/satz1: Wer Klarstellungen verlangen darf; Frist in Satz 2.
@nicht-modelliert 20001057/p16@LTI40054466/abs1: Tatbestand und Umfang des Ersatzes (Vermögen und Beeinträchtigung), Eingabe `Aufstiegsfall`.
@nicht-modelliert 20001057/p16@LTI40054466/abs2/satz1: Einleitungssatz der Höhe, in `aufstiegErsatzTir`.
@nicht-modelliert 20001057/p17@LTI40054467/abs1: Tatbestand und Umfang des Ersatzes, Eingabe `Aufstiegsfall`.
@nicht-modelliert 20001057/p17@LTI40054467/abs2/satz1: Einleitungssatz der Höhe, in `aufstiegErsatzTir`.
@nicht-modelliert 20001057/p23@LTI40056127/abs1: Frist der Bewerberinnen (sechs Monate), Dauer in `TirGlBG.fristFuer`, Fristende nicht gerechnet.
@nicht-modelliert 20001057/p23@LTI40056127/abs2: Verjährung der Ansprüche nach §§ 13 bis 15 und 18, Dauer in `TirGlBG.fristFuer`.
@nicht-modelliert 20001057/p23@LTI40056127/abs4: Kündigung Vertragsbediensteter (14 Tage, sechs Monate), Dauer in `TirGlBG.fristFuer`, Fristende nicht gerechnet.
@nicht-modelliert 20001057/p23@LTI40056127/abs5: Belästigung Vertragsbediensteter (drei Jahre), Dauer in `TirGlBG.fristFuer`, Fristende nicht gerechnet.
@nicht-modelliert 20001057/p23@LTI40056127/abs10: Zuständigkeit der Dienstbehörde (DVG).
@nicht-modelliert 20001057/p42@LTI40056137/abs1/satz1: Wer den Antrag stellen darf und worüber die Kommission befindet; Gegenstände als Eingabe.
@nicht-modelliert 20001057/p42@LTI40056137/abs1/lita: Gegenstand, Eingabe `Gegenstand.gebot`.
@nicht-modelliert 20001057/p42@LTI40056137/abs1/litc: Gegenstand, Eingabe `Gegenstand.gebot`.
@nicht-modelliert 20001057/p42@LTI40056137/abs1/litd: Gegenstand, Eingabe `Gegenstand.gebot`.
@nicht-modelliert 20001057/p42@LTI40056137/abs1/lite: Gegenstand, Eingabe `Gegenstand.elternPflege`.
@nicht-modelliert 20001057/p42@LTI40056137/abs4: Vorschlag und Aufforderung der Kommission, Verfahren ohne Frist.
@nicht-modelliert 20001057/p42@LTI40056137/abs5/satz2: Recht der Kommission zur Disziplinaranzeige, Ermessen.
@nicht-modelliert 20001057/p46@LTI40056141/abs2: Namhaftmachung durch den Dienstgeber, ohne Frist.
@nicht-modelliert 20001057/p46@LTI40056141/abs3: Gutachtensantrag nach § 42 nach gescheiterter Schlichtung, ohne eigene Frist.
@nicht-modelliert 20001057/p46@LTI40056141/abs4: weiteres Gespräch nach dem Gutachten, Kann-Vorschrift.
@nicht-modelliert 20001057/p46@LTI40056141/abs6: Gehör im Verfahren.
@nicht-modelliert 20001057/p56@LTI40056147/t1: Sinngemäße Anwendung für Gemeinden; die Bezeichnungen treten an die Stelle der Landesbezeichnungen.
@nicht-modelliert 20001057/p56@LTI40056147/lita: Ausnahme der §§ 1, 45 Abs 10 und 52, hier nicht berührt.
@nicht-modelliert 20001057/p56@LTI40056147/litb: Entgeltentwicklung nach § 11a, nicht modelliert (Gemeinden unter 50).
@nicht-modelliert 20001057/p56@LTI40056147/lite: Frauenförderungsprogramm (mehr als 20 Bedienstete), nicht modelliert.
@nicht-modelliert 20001057/p56@LTI40056147/litf: Zusammensetzung der Kommissionen für Gemeinden.
@nicht-modelliert 20001057/p56@LTI40056147/litg: Beschlussfähigkeit (drei Mitglieder) der Kommission Innsbruck.
@nicht-modelliert 20001057/p56@LTI40056147/lith: Kanzleigeschäfte.
@nicht-modelliert 20001057/p56@LTI40056147/liti: Zuständigkeit nach Dienstrecht.
@nicht-modelliert 20001057/p56@LTI40056147/litj: Zuständigkeit nach Dienstrecht.
@nicht-modelliert 20001057/p56@LTI40056147/litk: Verweis für lit e des § 42 auf Gemeindedienstrecht.
@nicht-modelliert 20001057/p56@LTI40056147/litl: Verweis auf Gemeindedienstrecht.
@nicht-modelliert 20001057/p56@LTI40056147/litm: Ersetzung des § 44.
@nicht-modelliert 20001057/p56@LTI40056147/litn: Aufgaben der Beauftragten in Innsbruck durch Verordnung.
@nicht-modelliert 20001057/p56@LTI40056147/lito: Verweis auf Gemeindedienstrecht.
@nicht-modelliert 20001057/p56@LTI40056147/litp: Verweis für das Schlichtungsverfahren; die Fristen des § 46 gelten sinngemäß.
@nicht-modelliert 20001057/p56@LTI40056147/litq: Vertrauenspersonen (vier Wochen Vorschlagsfrist der Dienstnehmervertretung), nicht modelliert.
@nicht-modelliert 20001057/p56@LTI40056147/litr: Aufgaben der Vertrauenspersonen.
@nicht-modelliert 20001057/p56@LTI40056147/lits: Unvereinbarkeit der Beauftragten.
@nicht-modelliert 20001057/p88@LTI40056157/abs1: Inkrafttreten, `geltungsbeginn` des Moduls `TirGlBG.Entschaedigung`.
@nicht-modelliert 20001057/p88@LTI40056157/abs2: Außerkrafttreten der Vorgängergesetze.
@nicht-modelliert 20001057/p88@LTI40056157/abs3: Funktionsträger bleiben im Amt.
@nicht-modelliert 20001057/p88@LTI40056157/abs5: statistische Erhebungen (31. März 2028), § 11e nicht modelliert.
@nicht-modelliert 20001057/p88@LTI40056157/abs6: Bestellung der Vertrauenspersonen (1. Juli 2027).
-/

/-! ## Beruflicher Aufstieg (§§ 16 und 17) -/

/-- Der Fall des § 16 Abs 2 oder § 17 Abs 2 (Tatfrage). -/
inductive Aufstiegsfall where
  /-- lit a: bei diskriminierungsfreier Auswahl wäre die Person aufgestiegen oder betraut worden. -/
  | waereAufgestiegen
  /-- lit b: im Verfahren diskriminiert, aber wegen besserer Eignung auch sonst nicht zum Zug gekommen. -/
  | bessereEignungAnderer
  /-- Weder lit a noch lit b. -/
  | keinerDerBeiden
  deriving DecidableEq, Repr

/-- § 16 Abs 2 (vertraglich Bedienstete) und § 17 Abs 2 (Beamtinnen und Beamte) in Cent: die Differenz zwischen dem Monatsentgelt
oder -bezug nach dem Aufstieg (`erreichbar`) und dem tatsächlichen, mal drei. `none`, wenn der erreichbare Betrag unter dem
tatsächlichen liegt (dann gibt es keine Differenz, die das Gesetz meint).
@key 20001057/p16@LTI40054466/abs2
@key 20001057/p17@LTI40054467/abs2 -/
def aufstiegErsatzTir (fall : Aufstiegsfall) (erreichbar tatsaechlich : Nat) : Option Ersatz :=
  if erreichbar < tatsaechlich then none
  else some (match fall with
    | .waereAufgestiegen => .mindestens (3 * (erreichbar - tatsaechlich))
    | .bessereEignungAnderer => .hoechstens (3 * (erreichbar - tatsaechlich))
    | .keinerDerBeiden => .nachAllgemeinem)

example : aufstiegErsatzTir .waereAufgestiegen 450000 400000 = some (.mindestens 150000) := by decide
example : aufstiegErsatzTir .bessereEignungAnderer 450000 400000 = some (.hoechstens 150000) := by decide
example : aufstiegErsatzTir .keinerDerBeiden 450000 400000 = some .nachAllgemeinem := by decide
example : aufstiegErsatzTir .waereAufgestiegen 400000 400001 = none := by decide

/-- **Satz (Aufstieg, Untergrenze und Obergrenze treffen sich):** Bei denselben Beträgen ist die Untergrenze nach lit a genau die
Obergrenze nach lit b. -/
theorem aufstieg_grenzen_gleich_tirol (e t : Nat) (h : ¬ e < t) :
    ∃ n, aufstiegErsatzTir .waereAufgestiegen e t = some (.mindestens n) ∧
      aufstiegErsatzTir .bessereEignungAnderer e t = some (.hoechstens n) :=
  ⟨3 * (e - t), by simp [aufstiegErsatzTir, h], by simp [aufstiegErsatzTir, h]⟩

example : ∃ n, aufstiegErsatzTir .waereAufgestiegen 500000 420000 = some (.mindestens n) ∧
    aufstiegErsatzTir .bessereEignungAnderer 500000 420000 = some (.hoechstens n) :=
  aufstieg_grenzen_gleich_tirol 500000 420000 (by decide)

/-! ## Antrag an die Gleichbehandlungskommission (§ 42) -/

/-- Womit sich der Antrag befasst (§ 42 Abs 1). -/
inductive Gegenstand where
  /-- lit b: Belästigung (§§ 9, 10, 34). `ende`: der letzte Tag der Belästigung; `none`: sie dauert noch an. -/
  | belaestigung (ende : Option Datum)
  /-- lit a, c, d: Gleichbehandlungs-, Frauenförderungs- oder Behindertenförderungsgebot. -/
  | gebot
  /-- lit e: Diskriminierungsverbot für Eltern und pflegende Angehörige (seit 12. 11. 2026). -/
  | elternPflege
  deriving DecidableEq, Repr

/-- § 42 Abs 2: letzter rechnerischer Tag. `beginn` ist bei Belästigung der (erste) Tag der behaupteten Belästigung, sonst der
Tag der Kenntnis. -/
def antragKommissionEndeTir (g : Gegenstand) (beginn : Datum) : Datum :=
  match g with
  | .belaestigung _ => Datum.plusJahre beginn 3
  | _ => Datum.plusMonate beginn 6

/-- Die Antwort für die Belästigung: `ja`, solange drei Jahre ab dem ersten Tag laufen; danach offen, ob die Frist mit dem
Ende der Belästigung beginnt (dann `nein` erst drei Jahre nach dem Ende; bei andauernder Belästigung nie `nein`). -/
def belaestigungRechtzeitigTir (vorfall : Datum) (ende : Option Datum) (antrag : Datum) : Wertung :=
  if Datum.le antrag (fristendeAvg33 (Datum.plusJahre vorfall 3)) then .ja
  else match ende with
    | some e => if Datum.le antrag (fristendeAvg33 (Datum.plusJahre e 3)) then .offen else .nein
    | none => .offen

/-- § 42 Abs 2 und Abs 3: Ist der Antrag am Tag `antrag` zulässig, was die Frist betrifft? `vorfall` ist der Tag der behaupteten
Verletzung (bei Belästigung ihr erster Tag); `beginn` der Tag, ab dem die Frist läuft. `none`: Vorfall vor dem Geltungsbeginn,
bei lit e vor dem 12. 11. 2026, die Kenntnis oder das Ende der Belästigung liegt vor dem Vorfall (unmögliche Eingabe), oder bei
Belästigung ist `beginn` nicht der Tag der Belästigung. `nein` betrifft nur den Antrag an die Kommission; andere Ansprüche
(etwa nach dem ABGB gegen die belästigende Person) prüft das Modul nicht.
@key 20001057/p42@LTI40056137/abs1/litb
@key 20001057/p42@LTI40056137/abs2 -/
def antragKommissionTir (g : Gegenstand) (vorfall beginn antrag : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || (g == .elternPflege && !Datum.le pflichtverletzungBeginn vorfall)
      || !Datum.le vorfall beginn then none
  else match g with
    | .belaestigung ende =>
      if beginn != vorfall || (match ende with | some e => !Datum.le vorfall e | none => false) then none
      else some (belaestigungRechtzeitigTir vorfall ende antrag)
    | _ => some (Wertung.ofBool (Datum.le antrag (fristendeAvg33 (antragKommissionEndeTir g beginn))))

/-- § 42 Abs 3: Ein Antrag der oder des Gleichbehandlungsbeauftragten für eine einzelne Person braucht deren nachweisliche
Zustimmung; bei einer Personengruppe nicht.
@key 20001057/p42@LTI40056137/abs3 -/
def zustimmungNoetigTir (vomBeauftragten einzelperson : Bool) : Bool :=
  vomBeauftragten && einzelperson

example : zustimmungNoetigTir true true = true ∧ zustimmungNoetigTir true false = false ∧
    zustimmungNoetigTir false true = false := by decide

/-- Sechs Monate ab Kenntnis am 2. 7. 2026 enden am Samstag, 2. 1. 2027: § 33 Abs 2 AVG rückt auf Montag, 4. 1. 2027. -/
example : antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 4⟩ = some .ja := by decide +kernel
example : antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 5⟩ = some .nein := by decide +kernel
/-- Sechs Monate ab Kenntnis am 24. 6. 2027 enden am 24. Dezember; nach § 33 Abs 2 AVG zählt noch Montag, 27. 12. 2027. -/
example : antragKommissionTir .gebot ⟨2027, 6, 24⟩ ⟨2027, 6, 24⟩ ⟨2027, 12, 27⟩ = some .ja := by decide +kernel
example : antragKommissionTir .gebot ⟨2027, 6, 24⟩ ⟨2027, 6, 24⟩ ⟨2027, 12, 28⟩ = some .nein := by decide +kernel
/-- Belästigung an einem Tag: drei Jahre ab diesem Tag. -/
example : antragKommissionTir (.belaestigung (some ⟨2026, 7, 2⟩)) ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2029, 7, 2⟩ = some .ja := by
  decide +kernel
example : antragKommissionTir (.belaestigung (some ⟨2026, 7, 2⟩)) ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2029, 7, 3⟩ = some .nein := by
  decide +kernel
/-- Bis Juli 2027 oder noch andauernd: nach dem Juli 2029 offen, ob schon die Frist ab dem ersten Tag abgelaufen ist. -/
example : antragKommissionTir (.belaestigung (some ⟨2027, 7, 2⟩)) ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2030, 7, 2⟩ = some .offen := by
  decide +kernel
example : antragKommissionTir (.belaestigung (some ⟨2027, 7, 2⟩)) ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2030, 7, 3⟩ = some .nein := by
  decide +kernel
example : antragKommissionTir (.belaestigung none) ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2035, 1, 1⟩ = some .offen := by
  decide +kernel
example : antragKommissionTir (.belaestigung (some ⟨2026, 7, 1⟩)) ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2026, 8, 1⟩ = none := by decide
/-- lit e gibt es erst für Vorfälle ab dem 12. 11. 2026. -/
example : antragKommissionTir .elternPflege ⟨2026, 11, 11⟩ ⟨2026, 11, 11⟩ ⟨2026, 12, 1⟩ = none := by decide
example : antragKommissionTir .elternPflege ⟨2026, 11, 12⟩ ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
/-- Belästigung mit einem anderen Fristbeginn als dem Tag der Belästigung, oder Beamtenfrist mit Beginn vor dem Vorfall: kein
Ergebnis. -/
example : antragKommissionTir (.belaestigung none) ⟨2026, 7, 2⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ = none := by decide
/-- Vor dem 1. 6. 2026 und bei Kenntnis vor dem Vorfall: kein Ergebnis. -/
example : antragKommissionTir .gebot ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = none := by decide
example : antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ = none := by decide

/-- § 42 Abs 5: Die Mitteilung zum Vorschlag der Kommission ist binnen angemessener Frist, „längstens jedoch binnen drei
Monaten“, zu erstatten. `angemessen` wird nur innerhalb der drei Monate gebraucht; der Beginn ist der Zugang des Vorschlags
(Lesart, der Text nennt ihn nicht).
@key 20001057/p42@LTI40056137/abs5/satz1 -/
def mitteilungRechtzeitigTir (vorschlag mitteilung : Datum) (angemessen : Wertung) : Wertung :=
  Wertung.und (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vorschlag 3) mitteilung) angemessen

example : mitteilungRechtzeitigTir ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ .ja = .nein := by decide +kernel
example : mitteilungRechtzeitigTir ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .offen = .offen := by decide +kernel
example : mitteilungRechtzeitigTir ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .ja = .ja := by decide +kernel

/-! ## Schlichtungsverfahren (§ 46) -/

/-- § 46 Abs 1: Das erste Schlichtungsgespräch ist binnen vier Wochen ab Antragstellung durchzuführen.
@key 20001057/p46@LTI40056141/abs1 -/
def erstesGespraechRechtzeitigTir (antrag gespraech : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusTage antrag 28) gespraech

example : erstesGespraechRechtzeitigTir ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : erstesGespraechRechtzeitigTir ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- § 46 Abs 5 und 7: Das Verfahren endet mit Zurückziehung oder Einigung, spätestens mit dem Ende des zweiten Gesprächs.
`informationspflicht`: nach dem zweiten Gespräch ohne Einigung ist über die Geltendmachung von Ansprüchen zu informieren. -/
inductive Schlichtung where
  | laeuft
  | beendet (informationspflicht : Bool)
  deriving DecidableEq, Repr

/-- `beendeteGespraeche` zählt die abgehaltenen Gespräche. `none` bei mehr als zwei (§ 46 Abs 5 lässt kein drittes zu).
@key 20001057/p46@LTI40056141/abs5
@key 20001057/p46@LTI40056141/abs7 -/
def schlichtungTir (zurueckgezogen einigung : Bool) (beendeteGespraeche : Nat) : Option Schlichtung :=
  if 2 < beendeteGespraeche then none
  else if einigung then some (.beendet false)
  else if beendeteGespraeche == 2 then some (.beendet true)
  else if zurueckgezogen then some (.beendet false)
  else some .laeuft

example : schlichtungTir false false 1 = some .laeuft := by decide
example : schlichtungTir false false 2 = some (.beendet true) := by decide
example : schlichtungTir true false 1 = some (.beendet false) := by decide
example : schlichtungTir true false 2 = some (.beendet true) := by decide
example : schlichtungTir false false 3 = none := by decide

/-! ## Anträge von Beamtinnen und Beamten (§ 23 Abs 6 bis 9) -/

/-- Die Ansprüche des § 23 Abs 6 bis 9. -/
inductive BeamtenAnspruch where
  /-- Abs 6: §§ 13, 14, 15, 18 (Entgelt, Sozialleistungen, Ausbildung, Arbeitsbedingungen). -/
  | arbeitsbedingungen
  /-- Abs 7: § 17 (beruflicher Aufstieg). -/
  | aufstieg
  /-- Abs 8: Rechtsunwirksamkeit der Kündigung einer provisorischen Beamtin oder eines provisorischen Beamten (§ 19 erster Satz). -/
  | kuendigungProvisorisch
  /-- Abs 9: Belästigung (§ 20), gegen das Land bei der Dienstbehörde oder gegen den Belästiger bei Gericht. -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Letzter rechnerischer Tag ab `beginn` (Kenntnis bei Aufstieg und Kündigung, Ende der Belästigung). `none`: das Gesetz nennt
für die Frist keinen Beginn (Abs 6). -/
def beamtenEndeTir : BeamtenAnspruch → Datum → Option Datum
  | .arbeitsbedingungen, _ => none
  | .aufstieg, beginn => some (Datum.plusMonate beginn 6)
  | .kuendigungProvisorisch, beginn => some (Datum.plusTage beginn 14)
  | .belaestigung, beginn => some (Datum.plusJahre beginn 3)

/-- Ist der Antrag rechtzeitig? `beginn` ist bei der Belästigung ihr Ende; dauert sie an, der Tag des Antrags (die Frist läuft
dann noch nicht). `nein` betrifft nur die Ansprüche nach diesem Gesetz; andere Ansprüche (etwa nach dem ABGB gegen die
belästigende Person) prüft das Modul nicht. `vorfall` begrenzt die Geltung (ab 1. 6. 2026). `hemmung`: Wurde ein Schlichtungsverfahren oder
eine Prüfung durch die Kommission beantragt (§ 23 Abs 11)? Steht das nicht fest auf `nein`, ist ein Antrag nach Fristende offen
(die Länge der Hemmung wird nicht gerechnet). Beim Anspruch ohne genannten Beginn (Abs 6) `ja`, solange drei Jahre ab dem Vorfall laufen (früher kann die Frist nicht
beginnen), danach `offen`. `none` auch, wenn die Frist einen Beginn hat und `beginn` vor dem Vorfall liegt (unmögliche Eingabe).
@key 20001057/p23@LTI40056127/abs6
@key 20001057/p23@LTI40056127/abs7
@key 20001057/p23@LTI40056127/abs8
@key 20001057/p23@LTI40056127/abs9
@key 20001057/p23@LTI40056127/abs11 -/
def beamtenRechtzeitigTir (a : BeamtenAnspruch) (vorfall beginn antrag : Datum) (hemmung : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || ((beamtenEndeTir a beginn).isSome && !Datum.le vorfall beginn) then none
  else some (match beamtenEndeTir a beginn with
    | none =>
      match rechtzeitigAvgOderArt5 (Datum.plusJahre vorfall 3) antrag with
      | .ja => .ja
      | _ => .offen
    | some ende =>
      match rechtzeitigAvgOderArt5 ende antrag, hemmung with
      | .nein, .nein => .nein
      | .nein, _ => .offen
      | w, _ => w)

/-- Ablehnung am Dienstag, 1. 9. 2026 bekannt: sechs Monate bis Montag, 1. 3. 2027. -/
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja := by decide +kernel
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .nein = some .nein := by decide +kernel
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .offen = some .offen := by decide +kernel
/-- 14 Tage für die Kündigung einer provisorischen Beamtin. -/
example : beamtenRechtzeitigTir .kuendigungProvisorisch ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ .nein = some .ja := by
  decide +kernel
example : beamtenRechtzeitigTir .kuendigungProvisorisch ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ .nein = some .nein := by
  decide +kernel
example : beamtenRechtzeitigTir .arbeitsbedingungen ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ .nein = some .ja := by
  decide +kernel
example : beamtenRechtzeitigTir .arbeitsbedingungen ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2035, 1, 1⟩ .nein = some .offen := by decide
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 2⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 3⟩ .nein = none := by decide
example : beamtenRechtzeitigTir .belaestigung ⟨2026, 5, 31⟩ ⟨2026, 5, 31⟩ ⟨2026, 7, 1⟩ .nein = none := by decide

/-- § 23 Abs 3: Vertraglich Bedienstete klagen den Ersatz für den nicht erreichten Aufstieg binnen sechs Monaten ab Ablauf des
Tages der Kenntnis von der Ablehnung bei Gericht ein. Dauer und Beginn sind dieselben wie beim Antrag nach Abs 7; die Hemmung
nach Abs 11 wirkt ebenso. `none` wie beim Antrag der Beamtin.
@key 20001057/p23@LTI40056127/abs3 -/
def vertragAufstiegRechtzeitigTir (vorfall kenntnis klage : Datum) (hemmung : Wertung) : Option Wertung :=
  beamtenRechtzeitigTir .aufstieg vorfall kenntnis klage hemmung

example : vertragAufstiegRechtzeitigTir ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja := by decide +kernel
example : vertragAufstiegRechtzeitigTir ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .nein = some .nein := by decide +kernel
example : vertragAufstiegRechtzeitigTir ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .offen = some .offen := by decide +kernel
example : vertragAufstiegRechtzeitigTir ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ .nein = none := by decide

/-! ## Entgeltauskunft (§ 11b) und Entgeltbericht (§ 11c, § 56, § 88 Abs 4) -/

/-- § 11b Abs 2: erste Auskunft binnen vier Wochen, die Klarstellung binnen 14 Tagen nach dem Verlangen. -/
inductive Verlangen where
  | auskunft
  | klarstellung
  deriving DecidableEq, Repr

/-- Der letzte rechnerische Tag für die schriftliche Antwort. -/
def auskunftEndeTir (v : Verlangen) (verlangt : Datum) : Datum :=
  match v with
  | .auskunft => Datum.plusTage verlangt 28
  | .klarstellung => Datum.plusTage verlangt 14

/-- Ist die Antwort am Tag `antwort` rechtzeitig? `none`: Verlangen vor dem 12. 11. 2026.
@key 20001057/p11b@LTI40056159/abs2/satz1
@key 20001057/p11b@LTI40056159/abs2/satz3 -/
def auskunftRechtzeitigTir (v : Verlangen) (verlangt antwort : Datum) : Option Wertung :=
  if !Datum.le pflichtverletzungBeginn verlangt then none
  else some (rechtzeitigMitOderOhneVerschiebung (auskunftEndeTir v verlangt) antwort)

example : auskunftRechtzeitigTir .auskunft ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = some .ja := by decide +kernel
example : auskunftRechtzeitigTir .auskunft ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein := by decide +kernel
example : auskunftRechtzeitigTir .klarstellung ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = some .ja := by decide +kernel
example : auskunftRechtzeitigTir .klarstellung ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = some .nein := by decide +kernel
example : auskunftRechtzeitigTir .auskunft ⟨2026, 11, 11⟩ ⟨2026, 11, 20⟩ = none := by decide

/-- Wer berichten muss: das Land Tirol oder eine Gemeinde beziehungsweise ein Gemeindeverband mit `bedienstete` Bediensteten. -/
inductive Traeger where
  | land
  | gemeinde (bedienstete : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis der Berichtspflicht für ein Kalenderjahr. `faellig`: der Bericht ist bis zu diesem Tag der Überwachungsstelle zu
übermitteln (§ 11c Abs 2). `keiner`: für dieses Jahr verlangt das Gesetz keinen Bericht. -/
inductive Bericht where
  | faellig (bis : Datum)
  | keiner
  deriving DecidableEq, Repr

/-- § 11c Abs 2, § 56 lit c und d, § 88 Abs 4. Gemeinden ab 250 Bediensteten berichten jährlich (§ 56 Einleitung in Verbindung
mit § 11c Abs 2), 150 bis 249 für 2026, 2029, 2032 und so weiter, 100 bis 149 für 2030, 2033 und so weiter; unter 100 nie. Die
Zahl der Bediensteten ist eine Eingabe (das Gesetz nennt keinen Stichtag der Zählung).
@key 20001057/p11c@LTI40056160/abs2/satz1
@key 20001057/p56@LTI40056147/litc
@key 20001057/p56@LTI40056147/litd
@key 20001057/p88@LTI40056157/abs4 -/
def berichtPflichtTir (t : Traeger) (jahr : Nat) : Bericht :=
  if jahr < 2026 then .keiner
  else match t with
    | .land => .faellig ⟨jahr + 1, 6, 7⟩
    | .gemeinde n =>
      if n < 100 then .keiner
      else if 250 ≤ n then .faellig ⟨jahr + 1, 6, 7⟩
      else if 150 ≤ n then
        if (jahr - 2026) % 3 == 0 then .faellig ⟨jahr + 1, 6, 7⟩ else .keiner
      else
        if 2030 ≤ jahr && (jahr - 2030) % 3 == 0 then .faellig ⟨jahr + 1, 6, 7⟩ else .keiner

example : berichtPflichtTir .land 2026 = .faellig ⟨2027, 6, 7⟩ := by decide
example : berichtPflichtTir .land 2025 = .keiner := by decide
example : berichtPflichtTir (.gemeinde 99) 2030 = .keiner := by decide
example : berichtPflichtTir (.gemeinde 100) 2026 = .keiner ∧ berichtPflichtTir (.gemeinde 100) 2030 = .faellig ⟨2031, 6, 7⟩ ∧
    berichtPflichtTir (.gemeinde 149) 2031 = .keiner ∧ berichtPflichtTir (.gemeinde 149) 2033 = .faellig ⟨2034, 6, 7⟩ := by
  decide
example : berichtPflichtTir (.gemeinde 150) 2026 = .faellig ⟨2027, 6, 7⟩ ∧ berichtPflichtTir (.gemeinde 249) 2028 = .keiner ∧
    berichtPflichtTir (.gemeinde 249) 2029 = .faellig ⟨2030, 6, 7⟩ := by decide
example : berichtPflichtTir (.gemeinde 250) 2027 = .faellig ⟨2028, 6, 7⟩ := by decide

/-- **Satz (kleine Gemeinden):** Eine Gemeinde mit weniger als 100 Bediensteten muss für kein Jahr berichten. -/
theorem kein_bericht_unter_100_tirol (n jahr : Nat) (h : n < 100) : berichtPflichtTir (.gemeinde n) jahr = .keiner := by
  by_cases hj : jahr < 2026
  · simp [berichtPflichtTir, hj]
  · simp [berichtPflichtTir, hj, h]

example : berichtPflichtTir (.gemeinde 40) 2040 = .keiner := kein_bericht_unter_100_tirol 40 2040 (by decide)

/-- § 11c Abs 4: Klarstellungen zu den Angaben des Berichts (Abs 1 lit g) sind binnen vier Wochen ab dem Verlangen zu
beantworten. `none`: Verlangen vor dem 12. 11. 2026 oder Gemeinde mit weniger als 100 Bediensteten (§ 56 lit d).
@key 20001057/p11c@LTI40056160/abs4/satz2 -/
def berichtKlarstellungRechtzeitigTir (t : Traeger) (verlangt antwort : Datum) : Option Wertung :=
  if !Datum.le pflichtverletzungBeginn verlangt || (match t with | .gemeinde n => decide (n < 100) | .land => false) then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage verlangt 28) antwort)

example : berichtKlarstellungRechtzeitigTir .land ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = some .ja := by decide +kernel
example : berichtKlarstellungRechtzeitigTir .land ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein := by decide +kernel
example : berichtKlarstellungRechtzeitigTir (.gemeinde 99) ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ = none := by decide
example : berichtKlarstellungRechtzeitigTir (.gemeinde 100) ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ = some .ja := by decide +kernel
example : berichtKlarstellungRechtzeitigTir .land ⟨2026, 11, 11⟩ ⟨2026, 11, 12⟩ = none := by decide

/-- § 11c Abs 5: Ungerechtfertigte geschlechtsspezifische Entgeltunterschiede sind binnen sechs Monaten nach Berichtserstellung
zu beheben. `ja` heißt: die Abhilfepflicht besteht.
@key 20001057/p11c@LTI40056160/abs5 -/
def abhilfePflichtTir (unterschiede gerechtfertigt : Wertung) : Wertung :=
  Wertung.und unterschiede (Wertung.nicht gerechtfertigt)

/-- Der letzte rechnerische Tag der sechs Monate. -/
def abhilfeEndeTir (erstellt : Datum) : Datum := Datum.plusMonate erstellt 6

example : abhilfePflichtTir .ja .nein = .ja ∧ abhilfePflichtTir .ja .ja = .nein ∧ abhilfePflichtTir .nein .offen = .nein := by
  decide
example : abhilfeEndeTir ⟨2027, 5, 31⟩ = ⟨2027, 11, 30⟩ := by decide

/-! ## Ränder -/

example : antragKommissionTir .gebot geltungsbeginn geltungsbeginn geltungsbeginn = some .ja := by decide +kernel
example : berichtKlarstellungRechtzeitigTir .land pflichtverletzungBeginn pflichtverletzungBeginn = some .ja := by decide +kernel

end AustrianLawLean.TirGlBG
