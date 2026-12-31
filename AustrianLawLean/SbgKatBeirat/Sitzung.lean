import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

set_option maxRecDepth 4000

/-!
# Salzburger Geschäftsordnung des Landes-Katastrophenhilfebeirats: Einberufung, Ladung, Beschlussfähigkeit, Beschluss (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 20001415). Inkrafttreten nach § 10 am 28. Dezember 2022.
Die Verordnung LGBl. Nr. 127/2022 ersetzt die frühere von 1983 (LGBl. Nr. 62), die hier nicht gelesen ist.
Die Verordnung LGBl. Nr. 149/2026 (vom 21. 12. 2026, kundgemacht am 23. 12. 2026) ändert § 3 Abs 9 und 10, § 4, § 6, § 8 und § 9; sie gilt ab dem 1. 1. 2027 (§ 10 Abs 2 der Änderung). Die hier modellierten Absätze 1, 2, 4 und 6 des § 3 sind davon nicht berührt.

Zitate (wörtlich, gekürzt mit […]):
* **§ 3 Abs 1** (`LSB40026880`): „Der Landes-Katastrophenhilfebeirat ist mindestens alle zwei Jahre zur ordentlichen Sitzung vom Vorsitzenden bzw der
  Vorsitzenden einzuberufen. Eine Einberufung hat auch dann zu erfolgen, wenn dies drei stimmberechtigte Mitglieder unter gleichzeitiger Angabe des
  Grundes verlangen.“
* **§ 3 Abs 2** (`LSB40026880`): „… sind mindestens zwei Wochen vor der ordentlichen Sitzung unter Bekanntgabe der Tagesordnung schriftlich zu laden.“
* **§ 3 Abs 4** (`LSB40026880`): „Der Landes-Katastrophenhilfebeirat ist beschlussfähig, wenn die Einladung zur ordentlichen Sitzung der Mitglieder
  ordnungsgemäß erfolgt und bei Beschlussfassung mindestens die Hälfte der stimmberechtigten Mitglieder anwesend ist bzw gemäß Abs 9 teilnimmt. Der
  Landes-Katastrophenhilfebeirat ist ebenfalls beschlussfähig, wenn die Mehrheit der anwesenden bzw gemäß Abs 9 teilnehmenden stimmberechtigten
  Mitglieder 30 Minuten nach dem in der Einladung genannten Termin auf Antrag des Vorsitzenden bzw der Vorsitzenden die Durchführung der Sitzung
  befürworten.“
* **§ 3 Abs 6** (`LSB40026880`): „Zu einem Beschluss des Landes-Katastrophenhilfebeirats ist die Mehrheit der Stimmen der anwesenden einschließlich der
  gemäß Abs 9 teilnehmenden stimmberechtigten Mitglieder erforderlich. Bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden bzw der
  Vorsitzenden, der bzw die auch als letzter bzw letzte abstimmt. Bei Feststellung des Stimmenverhältnisses sind Stimmenthaltungen nicht zu
  berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Geschäftsordnung gilt in dieser Fassung seit dem 28. Dezember 2022 (`fassungInkraft`). Ladungen davor sagt die Ladungsfunktion `offen`.
Die Ladungsfrist ist eine Frist der Geschäftsordnung, keine Verfahrensfrist vor einer Behörde oder einem Gericht; deshalb erfasst die Hemmung des
Frühjahrs 2020 (COVID-19-VwBG §§ 1, 2) sie nicht (Lesart).

## Rechtsprechung

Am 31. Dezember 2026 im RIS nach ‚Landes-Katastrophenhilfebeirat‘ bei OGH, VwGH, VfGH, BVwG und LVwG gesucht: kein Treffer.

## Befunde

* **Ladung: rückwärts gerechnet (`ladungRechtzeitig`)**: spätestens am 14. Tag vor der Sitzung. Ist dieser Tag kein Werktag, ist eine Ladung bis
  zum vorangehenden Werktag rechtzeitig, dazwischen `offen` (Lesart). Ob Absendung oder Zugang zählt, sagt die Geschäftsordnung nicht.
* **14 stimmberechtigte Sitze**: § 2 Abs 1 Z 1 bis 12 ergeben bei voller Besetzung 14 (Z 5 nennt drei Rettungsdienste). Dann sind sieben
  Anwesende die Hälfte. Bei unbesetzten Sitzen (§ 2 Abs 5) ist die Zahl eine Eingabe.
* **Stimmengleichheit löst der Vorsitz (`mehrheitErreicht`)**: Stimmenthaltungen zählen nicht. Ohne Ja- oder Nein-Stimme `offen`. Die Mehrheit ist nur
  „erforderlich“: Ob der Beschluss gültig ist, hängt auch von Ladung, Tagesordnung und Beschlussfähigkeit ab.

## Nicht modelliert

* § 3 Abs 3 (Beschlüsse nur über Tagesordnungspunkte) und § 4 (außerordentliche Sitzungen): eigene Regeln (Ladung mit „angemessener Vorlaufzeit“, Beschlussfähigkeit nach 15 statt 30 Minuten), noch nicht modelliert.
* § 3 Abs 8 (Ausschluss von Mitgliedern nach § 7 AVG): Tatsachen des Einzelfalls.
* § 3 Abs 9 (virtuelle und hybride Sitzungen; ab 1. 1. 2027 neu gefasst, *LGBl. Nr. 149/2026*): Die Geschäftsführung entscheidet über die Form; eine virtuelle
  Teilnahme ist nur zulässig, wenn das Mitglied und das Ersatzmitglied an der Teilnahme in Präsenz verhindert sind. Abs 4 verweist auf Abs 9 („anwesend ist bzw gemäß Abs 9 teilnimmt“); ob eine virtuelle Teilnahme als anwesend zählt, ist eine Eingabe des Aufrufers und nicht aus der Neufassung abgeleitet.
* § 2 Abs 5 (Bestellung für fünf Jahre, Nachbestellung): ein Datum, das hier nicht berechnet wird.
* § 3 Abs 1 zweiter Satz (Einberufung auf Verlangen): nur die Zahl „drei“ und die Angabe des Grundes als Eingabe.
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 20001415/p3/abs1/satz3: Sitzungen sind nicht öffentlich
@nicht-modelliert 20001415/p3/abs3: Beschlüsse nur über Tagesordnungspunkte; ob ein Punkt inhaltlich bestimmt ist, ist eine Wertung
@nicht-modelliert 20001415/p3/abs4/satz3: Behandlung der Tagesordnung nach der Wartezeit, keine Zahl und keine Frist
@nicht-modelliert 20001415/p3/abs5: Feststellung der Beschlussfähigkeit durch den Vorsitz
@nicht-modelliert 20001415/p3/abs7: schriftliche Beschlussfassung nur auf Anordnung des Vorsitzes
@nicht-modelliert 20001415/p3/abs8: Befangenheit nach § 7 AVG, Tatsachen des Einzelfalls
@nicht-modelliert 20001415/p3/abs9: virtuelle und hybride Sitzungen; Organisation, ab 2027 neu gefasst (LGBl. Nr. 149/2026)
-/

-- Modultabelle: Sbg. GO Landes-Katastrophenhilfebeirat § 3 (Einberufung, Ladung, Beschlussfähigkeit, Beschluss der ordentlichen Sitzung) | `ladungRechtzeitig`, `mehrheitErreicht`

namespace AustrianLawLean.SbgKatBeirat.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung seit dem 28. 12. 2022 (Inkrafttretensbestimmung § 10). -/
def fassungInkraft : Datum := ⟨2022, 12, 28⟩

/-- § 3 Abs 2: die Ladung muss „mindestens zwei Wochen vor“ der ordentlichen Sitzung erfolgen. Bis zum letzten Werktag vor dem 14. Tag `ja`,
nach dem 14. Tag `nein`, dazwischen `offen` (Lesart). Ladungen vor dem 28. 12. 2022: `offen`.

@key 20001415/p3/abs2 -/
def ladungRechtzeitig (ladung sitzung : Datum) : Wertung :=
  if Datum.lt ladung fassungInkraft ∨ Datum.lt sitzung ⟨2000, 1, 1⟩ then .offen
  else
    -- rueckwaerts: der späteste Ladetag wird vom Sitzungstag um 14 Tage zurückgerechnet.
    (Fristfunktion.rueckwaerts.ende argKalender (Datum.toTag sitzung - 14)).rechtzeitig ladung.toTag

/-- § 3 Abs 4 erster Satz: Quorum „mindestens die Hälfte der stimmberechtigten Mitglieder“ bei ordnungsgemäßer Ladung. `nein` heißt hier nur:
dieser Satz genügt nicht; der zweite Satz bleibt. Mehr Anwesende als Stimmberechtigte sind unmöglich: `offen`.

@key 20001415/p3/abs4/satz1 -/
def beschlussfaehigRegulaer (geladen : Wertung) (stimmberechtigt anwesend : Nat) : Wertung :=
  if stimmberechtigt < anwesend then .offen
  else if stimmberechtigt ≤ 2 * anwesend then geladen else .nein

/-- § 3 Abs 4 zweiter Satz: nach 30 Minuten und auf Antrag des Vorsitzes befürwortet die Mehrheit der Anwesenden die Durchführung. Die beiden
Umstände sind Eingaben (`nachDreissigMinuten`, `antragVorsitz`). Dass auch hier ordnungsgemäß geladen sein muss, ist eine Lesart. `nein` heißt: dieser Satz genügt nicht.
Mehr Befürworter als Anwesende sind unmöglich: `offen`.

@key 20001415/p3/abs4/satz2 -/
def beschlussfaehigNachWartezeit (geladen : Wertung) (nachDreissigMinuten antragVorsitz : Bool)
    (anwesend befuerwortend : Nat) : Wertung :=
  if anwesend < befuerwortend then .offen
  else if nachDreissigMinuten && antragVorsitz && anwesend < 2 * befuerwortend then geladen else .nein

/-- § 3 Abs 6: Ist die erforderliche Mehrheit der Stimmen erreicht (Ja und Nein, ohne Enthaltungen)? Bei Stimmengleichheit entscheidet die Stimme des
Vorsitzes. Ohne Stimmen `offen`. `ja` heißt nur: an der Mehrheit scheitert der Beschluss nicht.

@key 20001415/p3/abs6 -/
def mehrheitErreicht (ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if ja + nein = 0 then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzJa then .ja
  else .nein

/-- § 3 Abs 1: „mindestens alle zwei Jahre“ ist ein Höchstabstand: Liegt die nächste ordentliche Sitzung spätestens zwei Jahre nach der letzten?
Ob ein Ende an einem freien Tag weiterrückt, ist offen (Lesart). Vor der gelesenen Fassung `offen`, ebenso bei einer „nächsten“ Sitzung vor der letzten.
`ja` heißt nur: der Höchstabstand ist eingehalten.

@key 20001415/p3/abs1/satz1 -/
def abstandEingehalten (letzte naechste : Datum) : Wertung :=
  if Datum.lt letzte fassungInkraft ∨ Datum.lt naechste letzte then .offen
  else rechtzeitigMitOderOhneVerschiebung (letzte.plusJahre 2) naechste

/-- § 3 Abs 1 zweiter Satz: drei stimmberechtigte Mitglieder verlangen die Einberufung unter Angabe des Grundes (`mitGrund`, Eingabe).

@key 20001415/p3/abs1/satz2 -/
def einberufungVerlangt (verlangende : Nat) (mitGrund : Bool) : Bool := decide (3 ≤ verlangende) && mitGrund

-- Ausgewiesen: Ladung 1. 6. 2027 für Sitzung 15. 6. 2027 (14. Tag davor: 1. 6., ein Dienstag): rechtzeitig.
example : ladungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja := by decide +kernel

example : ladungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 14⟩ = .nein := by decide +kernel

-- Sitzung am Sonntag 6. 6. 2027: der 14. Tag davor ist der Sonntag 23. 5.; eine frühere Ladung an einem Werktag ist rechtzeitig.
example : ladungRechtzeitig ⟨2027, 5, 20⟩ ⟨2027, 6, 6⟩ = .ja := by decide +kernel

example : ladungRechtzeitig ⟨2027, 5, 23⟩ ⟨2027, 6, 6⟩ = .offen := by decide +kernel

-- 1. 6. 2026 ist ein Montag und sicher ein Werktag: rechtzeitig.
example : ladungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja := by decide +kernel

-- Quorum: 14 Stimmberechtigte, sechs Anwesende reichen nicht; sieben reichen, und dann zählt die Ladung.
example : beschlussfaehigRegulaer .ja 14 6 = .nein := by decide

example : beschlussfaehigRegulaer .ja 14 7 = .ja := by decide

example : beschlussfaehigRegulaer .offen 16 8 = .offen := by decide

-- Nach 30 Minuten: fünf von neun Anwesenden befürworten, vier nicht; ohne Antrag gilt der Satz nicht.
example : beschlussfaehigNachWartezeit .ja true true 9 5 = .ja := by decide

example : beschlussfaehigNachWartezeit .ja true true 8 4 = .nein := by decide

example : beschlussfaehigNachWartezeit .ja true false 9 5 = .nein := by decide

-- Stimmengleichheit: die Stimme des Vorsitzes entscheidet; ohne Stimmen kein Beschluss.
example : mehrheitErreicht 3 3 true = .ja := by decide

example : mehrheitErreicht 3 3 false = .nein := by decide

example : mehrheitErreicht 2 1 false = .ja := by decide

example : mehrheitErreicht 0 0 true = .offen := by decide

example : abstandEingehalten ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ = .ja := by decide +kernel

example : abstandEingehalten ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ = .nein := by decide +kernel

-- Unmögliche Zahlen und eine Sitzung vor der letzten: offen.
example : beschlussfaehigRegulaer .ja 14 15 = .offen ∧ beschlussfaehigRegulaer .ja 14 14 = .ja ∧
    beschlussfaehigNachWartezeit .ja true true 5 6 = .offen ∧ beschlussfaehigNachWartezeit .ja true true 5 5 = .ja := by decide

example : abstandEingehalten ⟨2025, 3, 3⟩ ⟨2025, 3, 2⟩ = .offen := by decide +kernel

example : einberufungVerlangt 2 true = false := by decide

example : einberufungVerlangt 3 true = true := by decide

/-- Mehrheit und Höchstabstand an den Grenzen. -/
example : mehrheitErreicht 3 0 false = .ja ∧ mehrheitErreicht 0 3 true = .nein ∧ mehrheitErreicht 1 2 true = .nein ∧
    abstandEingehalten fassungInkraft fassungInkraft = .ja := by decide +kernel

end AustrianLawLean.SbgKatBeirat.Sitzung
