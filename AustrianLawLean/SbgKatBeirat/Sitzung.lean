import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.SicherWerktag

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

Keine Entscheidung zur Geschäftsordnung im Modell; die Abfrage ist ausstehend (Prüfblatt Abschnitt 3).

## Befunde

* **Die Ladungsfrist ist vom Sitzungstag rückwärts gerechnet (`ladungRechtzeitig`)**: Die Ladung muss spätestens am Tag 14 vor der Sitzung erfolgen.
  Fällt dieser Tag auf einen Samstag, Sonntag oder Feiertag, ist die Verschiebung nicht geregelt: Dann antwortet das Modell `offen`, sofern die Ladung
  vor diesem Tag liegt (Lesart). Ob mit der Absendung oder dem Zugang gerechnet wird, sagt die Geschäftsordnung nicht; die Eingabe ist der Tag der Ladung.
* **Das Quorum des ersten Satzes genügt nicht allein (`beschlussfaehigRegulaer`)**: Bei 15 stimmberechtigten Mitgliedern genügen acht Anwesende;
  sieben genügen nicht für den ersten Satz. Ob der zweite Satz (Befürwortung nach 30 Minuten) greift, hängt vom Ergebnis des zweiten Satzes ab.
* **Der zweite Satz braucht die Zeit und den Antrag (`beschlussfaehigNachWartezeit`)**: Die 30 Minuten und den Antrag des Vorsitzes nimmt das Modell als
  Eingabe. Gezählt werden nur die Anwesenden und die Befürwortenden.
* **Stimmengleichheit löst der Vorsitz (`beschluss`)**: Stimmenthaltungen zählen nicht. Ohne eine einzige Ja- oder Nein-Stimme entsteht kein Beschluss:
  `offen`. Die Lesart „Mehrheit der Stimmen der anwesenden“ als Mehrheit der abgegebenen Ja- und Nein-Stimmen folgt aus dem Satz über die Stimmenthaltungen.

## Nicht modelliert

* § 3 Abs 3 (Beschlüsse nur über Tagesordnungspunkte) und § 4 (außerordentliche Sitzungen): dort „angemessener Vorlaufzeit“ ohne feste Zahl.
* § 3 Abs 8 (Ausschluss von Mitgliedern nach § 7 AVG): Tatsachen des Einzelfalls.
* § 3 Abs 9 (virtuelle Sitzungen; seit 1. 1. 2027 neu gefasst, LGBl. Nr. 149/2026): Entscheidung des Vorsitzes über die Form. Abs 4 verweist auf Abs 9 („anwesend bzw gemäß Abs 9 teilnimmt“); ob eine virtuelle Teilnahme als anwesend zählt, ist eine Eingabe des Aufrufers und nicht aus der Neufassung abgeleitet.
* § 2 Abs 5 (Bestellung für fünf Jahre, Nachbestellung): ein Datum, das hier nicht berechnet wird.
* § 3 Abs 1 zweiter Satz (Einberufung auf Verlangen): nur die Zahl „drei“ und die Angabe des Grundes als Eingabe.
-/

namespace AustrianLawLean.SbgKatBeirat.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung seit dem 28. 12. 2022 (Inkrafttretensbestimmung § 10). -/
def fassungInkraft : Datum := ⟨2022, 12, 28⟩

/-- § 3 Abs 2: die Ladung muss „mindestens zwei Wochen vor“ der Sitzung erfolgen. Der späteste Ladetag ist der 14. Tag vor der Sitzung; liegt er auf
einem Nichtwerktag, antwortet das Modell `offen` (Verschiebung nicht geregelt, Lesart). Ladungen vor dem 28. 12. 2022: `offen`. -/
def ladungRechtzeitig (ladung sitzung : Datum) : Wertung :=
  -- rueckwaerts: der späteste Ladetag wird vom Sitzungstag um 14 Tage zurückgerechnet.
  let spaetesterTag := Datum.ofTag (Datum.toTag sitzung - 14)
  if Datum.lt ladung fassungInkraft ∨ Datum.lt sitzung ⟨2000, 1, 1⟩ then .offen
  else if Datum.le ladung spaetesterTag = false then .nein
  else if SicherWerktag.sicherWerktag spaetesterTag = true then .ja
  else .offen

/-- § 3 Abs 4 erster Satz: Quorum „mindestens die Hälfte der stimmberechtigten Mitglieder“ bei ordnungsgemäßer Ladung. `nein` heißt hier nur:
dieser Satz genügt nicht; der zweite Satz bleibt. -/
def beschlussfaehigRegulaer (geladen : Wertung) (stimmberechtigt anwesend : Nat) : Wertung :=
  if stimmberechtigt ≤ 2 * anwesend then geladen else .nein

/-- § 3 Abs 4 zweiter Satz: nach 30 Minuten und auf Antrag des Vorsitzes befürwortet die Mehrheit der Anwesenden die Durchführung. Die beiden
Umstände sind Eingaben (`nachDreissigMinuten`, `antragVorsitz`). `nein` heißt: dieser Satz genügt nicht. -/
def beschlussfaehigNachWartezeit (geladen : Wertung) (nachDreissigMinuten antragVorsitz : Bool)
    (anwesend befuerwortend : Nat) : Wertung :=
  if nachDreissigMinuten && antragVorsitz && anwesend < 2 * befuerwortend then geladen else .nein

/-- § 3 Abs 6: Beschluss nach Stimmen (Ja und Nein, ohne Enthaltungen); bei Stimmengleichheit entscheidet die Stimme des Vorsitzes. Ohne Stimmen `offen`. -/
def beschluss (ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if ja + nein = 0 then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzJa then .ja
  else .nein

/-- § 3 Abs 1: die ordentliche Sitzung ist „mindestens alle zwei Jahre“ einzuberufen; fällig ist sie ab dem Tag zwei Jahre nach der letzten. -/
def ordentlicheSitzungFaellig (letzte heute : Datum) : Bool := Datum.le (letzte.plusJahre 2) heute

/-- § 3 Abs 1 zweiter Satz: drei stimmberechtigte Mitglieder verlangen die Einberufung unter Angabe des Grundes (`mitGrund`, Eingabe). -/
def einberufungVerlangt (verlangende : Nat) (mitGrund : Bool) : Bool := decide (3 ≤ verlangende) && mitGrund

-- Ausgewiesen: Ladung 1. 6. 2027 für Sitzung 15. 6. 2027 (14. Tag davor: 1. 6., ein Dienstag): rechtzeitig.
example : ladungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 15⟩ = .ja := by decide +kernel

example : ladungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 14⟩ = .nein := by decide +kernel

-- Sitzung am Sonntag 6. 6. 2027: der späteste Ladetag ist der Sonntag 23. 5. 2027; davor liegende Ladung ist `offen`.
example : ladungRechtzeitig ⟨2027, 5, 20⟩ ⟨2027, 6, 6⟩ = .offen := by decide +kernel

-- 1. 6. 2026 ist ein Montag und sicher ein Werktag: rechtzeitig.
example : ladungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja := by decide +kernel

-- Quorum: 15 Stimmberechtigte, sieben anwesend reicht nicht; acht reichen, und dann zählt die Ladung.
example : beschlussfaehigRegulaer .ja 15 7 = .nein := by decide

example : beschlussfaehigRegulaer .ja 15 8 = .ja := by decide

example : beschlussfaehigRegulaer .offen 16 8 = .offen := by decide

-- Nach 30 Minuten: fünf von neun Anwesenden befürworten, vier nicht; ohne Antrag gilt der Satz nicht.
example : beschlussfaehigNachWartezeit .ja true true 9 5 = .ja := by decide

example : beschlussfaehigNachWartezeit .ja true true 8 4 = .nein := by decide

example : beschlussfaehigNachWartezeit .ja true false 9 5 = .nein := by decide

-- Stimmengleichheit: die Stimme des Vorsitzes entscheidet; ohne Stimmen kein Beschluss.
example : beschluss 3 3 true = .ja := by decide

example : beschluss 3 3 false = .nein := by decide

example : beschluss 2 1 false = .ja := by decide

example : beschluss 0 0 true = .offen := by decide

example : ordentlicheSitzungFaellig ⟨2025, 3, 1⟩ ⟨2027, 2, 28⟩ = false := by decide

example : ordentlicheSitzungFaellig ⟨2025, 3, 1⟩ ⟨2027, 3, 1⟩ = true := by decide

example : einberufungVerlangt 2 true = false := by decide

example : einberufungVerlangt 3 true = true := by decide

end AustrianLawLean.SbgKatBeirat.Sitzung
