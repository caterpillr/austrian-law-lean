import AustrianLawLean.Grundlagen.Datum

/-!
# Tirol: Anpassungslehrgang und Eignungsprüfung nach der Tiroler Verordnung über EU-Berufsqualifikationen (§§ 6, 8, 9)

Landesrecht Tirol, Gesetzesnummer 20000646 (RIS: EU-Berufsqualifikationen, Anpassungslehrgang und Ergänzungs- bzw. Eignungsprüfung
für bestimmte Berufe). Der Text nennt sich „diese Verordnung“ (§ 13), das RIS führt sie als Landesrecht. Fassung: alle Bestimmungen
seit 20. 8. 2016 (LTI40038764 u. a.); eine ältere Fassung gibt es nicht.

Modelliert sind die Obergrenzen der Dauer des Anpassungslehrganges für die Bergsportführerberufe (§ 6 Abs 1 lit a bis c), die
Wiederholung des Anpassungslehrganges im Sozialbetreuungsbereich (§ 8 Abs 5 mit dem Schlussteil) und die Wiederholung der
Eignungsprüfung (§ 9 Abs 5). Ein Wort über die Zuordnung: § 6 betrifft die Bergsportführer, §§ 8 und 9 die Sozialbetreuung.

Fassung: Gesetzesnummer 20000646. Quellen (RIS): § 6 (`LTI40038764`), § 8 (`LTI40038766`), § 9 (`LTI40038767`), jeweils seit 20. 8. 2016.

@nicht-modelliert 20000646/p6/abs2: Meldung an den Bergsportführerverband im Vorhinein, ohne Zahl; ohne Meldung rechnet das Modul nichts anderes.
@nicht-modelliert 20000646/p6/abs3: Bestätigung durch die Bezirksverwaltungsbehörde.
@nicht-modelliert 20000646/p8/abs1: Inhalt des Anpassungslehrganges.
@nicht-modelliert 20000646/p8/abs2: Durchführung im Ausbildungslehrgang.
@nicht-modelliert 20000646/p8/abs3: Beschränkung der Tätigkeiten im Lehrgang.
@nicht-modelliert 20000646/p8/abs4: Verweise auf das Tiroler Sozialbetreuungsberufegesetz und die Ausbildungsverordnung, hier nicht gelesen.
@nicht-modelliert 20000646/p9/abs1: Inhalt der Eignungsprüfung.
@nicht-modelliert 20000646/p9/abs2: Form der Prüfung.
@nicht-modelliert 20000646/p9/abs3: Prüfungskommission.
@nicht-modelliert 20000646/p9/abs4: Verweis auf die Ausbildungsverordnung, nicht gelesen.
@nicht-modelliert 20000646/p9/abs5/satz2: sinngemäße Anwendung von § 22 Abs 5 und 6 der Ausbildungsverordnung (nicht gelesen).

## Geltungsbeginn

Der Text gilt seit 20. 8. 2016 unverändert in den modellierten Bestimmungen. Die Funktion `ausuebungInnerhalbHoechstdauerAb`
gibt vor dem 20. 8. 2016 kein Ergebnis (`none`); die übrigen Funktionen haben keinen Datumsbezug.

## Lesarten

* **Höchstdauer der Ausübung (Lesart).** § 6 Abs 1 lit a bis c begrenzt die Ausübung unter Leitung und Aufsicht „im Ausmaß von
  höchstens vier Wochen“ bzw. „höchstens sechs Wochen“. Der Lehrgang insgesamt kann mit Ausbildungslehrgang und Prüfung länger
  sein. Das Modell nimmt Wochen als ganze Eingabe; Tage sind nicht erfasst (Annahme). Ein Mindestausmaß nennt der Text nicht.
* **Wiederholung (Lesart zum Schlussteil).** § 8 Abs 5 nennt die beiden Fälle a) und b) nach dem Wort „zumindest“; der Satzschluss (Wiederholung des Lehrgangs)
  gilt für beide. Es genügt also, wenn einer der beiden Fälle vorliegt.
* **Keine Wiederholung nötig heißt nicht „abgeschlossen“.** `keineWiederholungNoetig` sagt nur, dass der Scheitern-Fall des
  § 8 Abs 5 nicht vorliegt; ob der Lehrgang positiv abgeschlossen ist (§ 10 Abs 1), prüft das Modell nicht.
* **Keine Folge nach der letzten Wiederholung.** § 8 Abs 5 Satz 2 erlaubt „höchstens einmal“ eine Wiederholung. Was danach mit der
  Anerkennung geschieht, sagt die Verordnung nicht. Das Modell gibt dafür `keineWeitere`, nicht `nein` über die Anerkennung.

## Nicht modelliert

* § 2 und § 4 lit a: Anerkennung unter der Bedingung einer Ergänzungsprüfung (Schilehrer, Berg- und Schiführer), ohne Wahl.
* § 4 lit b und § 7: Anpassungslehrgang oder Ergänzungs- bzw. Eignungsprüfung nach Wahl des Antragstellers; die Wahl ist
  eine Entscheidung des Antragstellers.
* § 3 und § 5 (Inhalt und Durchführung der Ergänzungsprüfung; Verweis auf das Tiroler Schischulgesetz 1995 und das Tiroler
  Bergsportführergesetz): Prüfungsrecht des jeweiligen Gesetzes, nicht dieser Verordnung.
* § 6 Abs 2 (Meldung an den Tiroler Bergsportführerverband im Vorhinein) und Abs 3 (Bestätigung durch die Bezirksverwaltungsbehörde):
  keine Frist in Tagen.
* § 8 Abs 1 bis 4 und § 9 Abs 1 bis 4 (Inhalt, Sprache, Prüfungskommission, sinngemäße Anwendung der Ausbildungsverordnung
  Sozialbetreuung): Verweise auf andere Verordnungen, die hier nicht gelesen sind.
* § 10 (Bestätigung und Eintragung): Die Berechtigung entsteht mit der Eintragung durch die Landesregierung (§ 10 Abs 4); das ist
  eine Rechtsfolge ohne Zahl.
* Anlagen 1 bis 5 (Muster der Zeugnisse und Bestätigungen): Vordrucke, nicht formalisiert.
* § 9 Abs 5 Satz 2 (sinngemäße Anwendung von § 22 Abs 5 und 6 der Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung): nicht modelliert.
* Fristen in Tagen gibt es in den modellierten Bestimmungen nicht; die Frühjahr-2020-Regel betrifft sie deshalb nicht.
* Rechtsprechung: Eine Suche im RIS nach dem Titel (Vwgh, Lvwg, Vfgh) ergab keine Entscheidung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Tiroler Anpassungslehrgang und Eignungsprüfung (§ 6 Dauer, § 8 Abs 5 und § 9 Abs 5 Wiederholung) | `dauer_monoton`, `nach_wiederholung_keine_weitere`

namespace AustrianLawLean.TirBQAnpV

open AustrianLawLean.Grundlagen

/-- Die Bergsportführerberufe mit einem Anpassungslehrgang in § 6 Abs 1 lit a bis c. -/
inductive Bergberuf where
  | bergwanderfuehrer
  | schluchtenfuehrer
  | sportkletterlehrer
  deriving DecidableEq, Repr

/-- Die Höchstdauer der Ausübung unter Aufsicht in Wochen (§ 6 Abs 1 lit a: vier, lit b und c: sechs).
@key 20000646/p6/abs1/satz1
@key 20000646/p6/abs1/lita
@key 20000646/p6/abs1/litb
@key 20000646/p6/abs1/litc -/
def hoechstdauerWochen : Bergberuf → Nat
  | .bergwanderfuehrer => 4
  | .schluchtenfuehrer => 6
  | .sportkletterlehrer => 6

/-- Die Dauer ist zulässig, wenn sie die Höchstdauer nicht überschreitet (§ 6 Abs 1, Lesart: Obergrenze). -/
def ausuebungInnerhalbHoechstdauer (b : Bergberuf) (wochen : Nat) : Bool :=
  decide (wochen ≤ hoechstdauerWochen b)

/-- Die Fassung gilt seit dem 20. 8. 2016 (LTI40038764 u. a.). Vor diesem Tag gibt es kein Ergebnis (`none`). -/
def ausuebungInnerhalbHoechstdauerAb (inkraft datum : Datum) (b : Bergberuf) (wochen : Nat) : Option Bool :=
  if Datum.lt datum inkraft then none else some (ausuebungInnerhalbHoechstdauer b wochen)

/-- Ausgang eines Anpassungslehrganges der Sozialbetreuung nach § 8 Abs 5. Nicht entschieden ist, ob ein Lehrgang positiv
abgeschlossen ist (§ 10 Abs 1). -/
inductive Ausgang where
  /-- Kein Scheitern: nach § 8 Abs 5 ist keine Wiederholung nötig (ob der Lehrgang abgeschlossen ist, bleibt offen). -/
  | keineWiederholungNoetig
  /-- Scheitern, und noch keine Wiederholung: der Lehrgang ist zu wiederholen. -/
  | wiederholen
  /-- Scheitern nach einer Wiederholung: eine weitere ist nicht zulässig; die Verordnung regelt die Folge nicht. -/
  | keineWeitere
  deriving DecidableEq, Repr

/-- Scheitern nach § 8 Abs 5: Es genügt, dass zumindest a) (nicht genügend nach
    Ausschöpfen der Wiederholung) oder b) (ein wiederholtes Praktikum nicht bestanden) vorliegt.
@key 20000646/p8/abs5/satz1
@key 20000646/p8/abs5/lita
@key 20000646/p8/abs5/litb -/
def scheitern (nichtGenuegendNachAusschoepfung wiederholtesPraktikumNichtBestanden : Bool) : Bool :=
  nichtGenuegendNachAusschoepfung || wiederholtesPraktikumNichtBestanden

/-- Der nächste Schritt nach einem Anpassungslehrgang der Sozialbetreuung (§ 8 Abs 5). `wiederholungen` ist die Zahl der bisherigen
    Wiederholungen. Mehr als eine ist nach dem Wortlaut „höchstens einmal“ unmöglich: `none`.
@key 20000646/p8/abs5/s1 -/
def sozialLehrgangNaechsterSchritt (scheiterte : Bool) (wiederholungen : Nat) : Option Ausgang :=
  if 1 < wiederholungen then none
  else if !scheiterte then some .keineWiederholungNoetig
  else if wiederholungen = 0 then some .wiederholen
  else some .keineWeitere

/-- Eine weitere Wiederholung der Eignungsprüfung (§ 9 Abs 5: „höchstens zweimal“). `bisher` ist die Zahl der bisherigen
    Wiederholungen; mehr als zwei sind unmöglich (`none`).
@key 20000646/p9/abs5/satz1 -/
def eignungWiederholungZulaessig (bisher : Nat) : Option Bool :=
  if 2 < bisher then none else some (decide (bisher < 2))

/-- Beispiel: Die Fassung gilt ab dem 20. 8. 2016; einen Tag davor gibt es kein Ergebnis. -/
example : ausuebungInnerhalbHoechstdauerAb ⟨2016, 8, 20⟩ ⟨2016, 8, 19⟩ .bergwanderfuehrer 4 = none ∧
    ausuebungInnerhalbHoechstdauerAb ⟨2016, 8, 20⟩ ⟨2016, 8, 20⟩ .bergwanderfuehrer 4 = some true := by
  decide +kernel

/-- Ist eine Dauer zulässig, dann auch jede kürzere (§ 6 Abs 1 nennt nur Obergrenzen). -/
theorem dauer_monoton (b : Bergberuf) (k w : Nat) (hk : k ≤ w) (h : ausuebungInnerhalbHoechstdauer b w = true) :
    ausuebungInnerhalbHoechstdauer b k = true := by
  unfold ausuebungInnerhalbHoechstdauer at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Ausgewiesen (folgt aus der Definition): Eine Ausübung über der Höchstdauer ist nicht zulässig. -/
theorem dauer_ueber_hoechstdauer (b : Bergberuf) (w : Nat) (h : hoechstdauerWochen b < w) :
    ausuebungInnerhalbHoechstdauer b w = false := by
  unfold ausuebungInnerhalbHoechstdauer
  simp only [decide_eq_false_iff_not]
  omega

/-- Ausgewiesen (folgt aus der Definition): Scheitern nach einer Wiederholung ergibt `keineWeitere`; die Folge für die
    Anerkennung ist damit nicht entschieden. -/
theorem nach_wiederholung_keine_weitere :
    sozialLehrgangNaechsterSchritt true 1 = some .keineWeitere := by
  decide

/-- Ausgewiesen (folgt aus der Definition): Mehr als eine Wiederholung ist unmöglich: kein Ergebnis. -/
theorem zweite_wiederholung_unmoeglich (s : Bool) (n : Nat) (h : 1 < n) :
    sozialLehrgangNaechsterSchritt s n = none := by
  unfold sozialLehrgangNaechsterSchritt
  simp [h]

/-- Beispiel: Bergwanderführer mit vier Wochen zulässig, mit fünf nicht; Schluchtenführer mit sechs Wochen zulässig. -/
example : ausuebungInnerhalbHoechstdauer .bergwanderfuehrer 4 = true ∧
    ausuebungInnerhalbHoechstdauer .bergwanderfuehrer 5 = false ∧
    ausuebungInnerhalbHoechstdauer .schluchtenfuehrer 6 = true := by
  decide

/-- Beispiel: Schluchtenführer mit sieben Wochen nicht zulässig; Sportkletterlehrer mit sechs zulässig, mit sieben nicht. -/
example : ausuebungInnerhalbHoechstdauer .schluchtenfuehrer 7 = false ∧
    ausuebungInnerhalbHoechstdauer .sportkletterlehrer 6 = true ∧
    ausuebungInnerhalbHoechstdauer .sportkletterlehrer 7 = false := by
  decide

/-- Beispiel: Scheitern nach dem ersten Lehrgang führt zur Wiederholung; ohne Scheitern ist keine Wiederholung nötig. -/
example : sozialLehrgangNaechsterSchritt (scheitern true false) 0 = some .wiederholen ∧
    sozialLehrgangNaechsterSchritt (scheitern false false) 0 = some .keineWiederholungNoetig ∧
    sozialLehrgangNaechsterSchritt (scheitern false true) 0 = some .wiederholen := by
  decide

/-- Beispiel: Eignungsprüfung nach zwei Wiederholungen: keine dritte. Nach einer Wiederholung noch eine. -/
example : eignungWiederholungZulaessig 0 = some true ∧
    eignungWiederholungZulaessig 1 = some true ∧
    eignungWiederholungZulaessig 2 = some false := by
  decide

end AustrianLawLean.TirBQAnpV
