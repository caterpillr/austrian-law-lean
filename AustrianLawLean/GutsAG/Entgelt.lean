import AustrianLawLean.Grundlagen.Datum

/-!
# Gutsangestelltengesetz: Entgelt bei Dienstverhinderung (§ 8 Abs 1, 2, 2a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gutsangestelltengesetz (Gesetzesnummer `10008073`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummer: § 8 `NOR40216912` (seit 1. 9. 2019; die Abs 1 bis 2a stammen aus der Fassung BGBl. I Nr. 153/2017, in Kraft
1. 7. 2018, § 42 Abs 13; die Fassung 1. 7. 2018 bis 31. 8. 2019 ist nicht gelesen). Die Vorfassung bis 30. 6. 2018 ist nicht gelesen.

Zitate (Wortlaut der Fassung):
* **§ 8 Abs 1 (Satz 2):** „Der Anspruch auf das Entgelt beträgt, wenn das Dienstverhältnis ein Jahr gedauert hat, jedenfalls acht
  Wochen; es erhöht sich auf die Dauer von zehn Wochen, wenn es fünfzehn Jahre, und auf zwölf Wochen, wenn es fünfundzwanzig Jahre
  ununterbrochen gedauert hat.“
* **§ 8 Abs 2a (Satz 1 und 2):** „so behält er seinen Anspruch auf das Entgelt ohne Rücksicht auf andere Zeiten einer Dienstverhinderung
  bis zur Dauer von acht Wochen. Der Anspruch auf das Entgelt erhöht sich auf die Dauer von zehn Wochen, wenn das Dienstverhältnis 15
  Jahre ununterbrochen gedauert hat.“

Die Dauer des Dienstverhältnisses ist eine Eingabe in vollen Monaten (zwölf Monate sind ein Jahr, 180 Monate fünfzehn Jahre, 300
Monate fünfundzwanzig Jahre): Die Schwellen gelten für ununterbrochene Dauer, und Monate sind die kleinste Einheit des Textes.
Eine Woche sind sieben Kalendertage (Lesart). Ein Anspruch besteht nur ohne Vorsatz und grobe Fahrlässigkeit an der Verhinderung
(§ 8 Abs 1 und 2a); das ist eine Tatsache, die der Aufrufer prüft, und sie steht in keiner Funktion.

## Rechtsprechung

Abfrage im RIS (29. 12. 2026): OGH-Wortsuche „Gutsangestelltengesetz“ 19 Treffer (zwei Rechtssätze aus 1955 und 1961, Entscheidungen 1947 bis 2020); Normsuche OGH: § 8 ein Treffer (2 Ob 805/50), § 17 ein Treffer (4 Ob 35/50), § 18, § 20, § 22 und § 41 je 0. Diese Norm-Treffer und die Rechtssätze sind nicht gelesen. In den gespeicherten Volltexten der Wortsuche wurde nur nach Stellen zu den modellierten Paragraphen gesucht (einschlägig 8 ObA 31/08d zur Übertrittsvereinbarung und 9 ObA 68/07a zu § 22). Die Lesarten sind eigene Lesarten.

## Geltungsbeginn

Die Abs 1 bis 2a gelten für Dienstverhinderungen, die in nach dem 30. 6. 2018 begonnenen Arbeitsjahren eintreten (§ 42 Abs 13). Die
Funktionen `vollWochen` und `unfallWochen` geben für ein Arbeitsjahr davor `none`. Nach § 42 Abs 13 Satz 2 gilt das neue Recht auch für
Verhinderungen, die am 1. 7. 2018 laufen, ab Beginn ihres Arbeitsjahres; dieser Fall ist nicht gerechnet (`none`). Die Zeile „Durch je
weitere vier Wochen …“ (halber Bezug) ist nicht gerechnet (siehe unten).

## Nicht modelliert

* § 8 Abs 1 Satz 3 (halbes Entgelt „durch je weitere vier Wochen“): Der Wortlaut lässt offen, ob es eine Stufe von vier Wochen oder
  mehrere sind, wenn der volle Anspruch erschöpft ist. Deshalb keine Rechnung.
* § 8 Abs 3 (Naturalbezüge bleiben ungeschmälert): Bewertung der Wohnung und Verköstigung ist nicht eingegeben.
* § 8 Abs 4 und 4a (andere wichtige Gründe, Katastrophenhilfe): Der Grund „verhältnismäßig kurzen Zeit“ ist eine Wertung.
* § 8 Abs 5 (öffentlich-rechtliche Versicherungsleistungen werden nicht angerechnet): keine Zahl.
* § 8 Abs 6 (Anzeige und Bestätigung; bei Säumnis verliert man das Entgelt für die Dauer der Säumnis): Verfahren.
* § 8 Abs 7 (Kollektivvertrag oder Betriebsvereinbarung: Kalenderjahr statt Arbeitsjahr): ein Kollektivvertrag ist nicht eingegeben.
* § 9 (Kündigung während der Verhinderung; Anspruch bleibt bestehen) und § 22a (Abfertigung bei Verhinderung): § 9 ist nicht modelliert, § 22a nur als Vorbehalt in
  `GutsAG/Abfertigung.lean`.
* § 8 Abs 2a Satz 3 und 4 (Folgeverhinderung, mehrere Dienstgeber): nicht modelliert.

## Befunde

* **Die Staffel steigt bei 12, 180 und 300 Monaten, nicht bei ganzen Jahren (`vollWochenFormel`):** Ein Dienstverhältnis von 11 Monaten
  gibt sechs Wochen, von 12 Monaten acht. Ein Dienstverhältnis von 179 Monaten (14 Jahre und 11 Monate) gibt acht Wochen, nicht zehn.
* **Ein Arbeitsunfall läuft neben den anderen Zeiten (`unfallWochen`):** Acht Wochen, zehn nach fünfzehn Jahren. Der Anspruch nach Abs 2a
  gilt „ohne Rücksicht auf andere Zeiten einer Dienstverhinderung“, also nicht vom Krankheitsanspruch abgezogen.
* **Der Rest im selben Arbeitsjahr ist die Dauer abzüglich der verbrauchten Tage (`restVollTage`, Abs 2):** Die Rechnung kappt bei null,
  weil der Anspruch nur „insoweit“ besteht, als er noch nicht erschöpft ist.
-/

-- Modultabelle: § 8 Abs 1, 2, 2a GutsAG | `vollWochenFormel`, `unfallWochenFormel`, `vollWochen`, `restVollTage`

namespace AustrianLawLean.GutsAG.Entgelt

open AustrianLawLean.Grundlagen (Datum)

/-- Volle Wochen Entgelt bei Krankheit oder Unglücksfall nach der Dauer des Dienstverhältnisses in Monaten (§ 8 Abs 1 Satz 1 und 2):
sechs Wochen unter einem Jahr, acht ab zwölf Monaten, zehn ab 180 Monaten, zwölf ab 300 Monaten. -/
def vollWochenFormel (dauerMonate : Nat) : Nat :=
  if 300 ≤ dauerMonate then 12
  else if 180 ≤ dauerMonate then 10
  else if 12 ≤ dauerMonate then 8
  else 6

/-- Volle Wochen bei Arbeitsunfall oder Berufskrankheit (§ 8 Abs 2a): acht Wochen, zehn ab 180 Monaten. -/
def unfallWochenFormel (dauerMonate : Nat) : Nat :=
  if 180 ≤ dauerMonate then 10 else 8

/-- Wie `vollWochenFormel`, aber nur für Arbeitsjahre, die nach dem 30. 6. 2018 begonnen haben (§ 42 Abs 13). `none` sonst. -/
def vollWochen (stichtag : Datum) (dauerMonate : Nat) : Option Nat :=
  if Datum.lt ⟨2018, 6, 30⟩ stichtag = true then some (vollWochenFormel dauerMonate) else none

/-- Wie `unfallWochenFormel`, mit derselben Stichtagsregel wie `vollWochen`. -/
def unfallWochen (stichtag : Datum) (dauerMonate : Nat) : Option Nat :=
  if Datum.lt ⟨2018, 6, 30⟩ stichtag = true then some (unfallWochenFormel dauerMonate) else none

/-- Der Rest des vollen Anspruchs im selben Arbeitsjahr in Tagen (§ 8 Abs 2): sieben Tage je Woche (Lesart) abzüglich der
schon verbrauchten Tage; die Subtraktion kappt bei null. -/
def restVollTage (stichtag : Datum) (dauerMonate verbrauchtTage : Nat) : Option Nat :=
  (vollWochen stichtag dauerMonate).map (fun w => 7 * w - verbrauchtTage)

/-! ## Beispiele an den Grenzen -/

example : vollWochenFormel 11 = 6 := by decide
example : vollWochenFormel 12 = 8 := by decide
example : vollWochenFormel 179 = 8 := by decide
example : vollWochenFormel 180 = 10 := by decide
example : vollWochenFormel 299 = 10 := by decide
example : vollWochenFormel 300 = 12 := by decide

example : unfallWochenFormel 179 = 8 := by decide
example : unfallWochenFormel 180 = 10 := by decide

/-- Stichtag: ein Arbeitsjahr, das am 30. 6. 2018 begonnen hat, ist nicht erfasst. -/
example : vollWochen ⟨2018, 6, 30⟩ 12 = none := by decide
example : vollWochen ⟨2018, 7, 1⟩ 12 = some 8 := by decide

/-- Acht Wochen sind 56 Tage; nach 30 verbrauchten Tagen bleiben 26. -/
example : restVollTage ⟨2020, 1, 1⟩ 12 30 = some 26 := by decide
example : restVollTage ⟨2020, 1, 1⟩ 12 60 = some 0 := by decide

/-- Mehr Monate Dienstzeit bringen nie weniger volle Wochen (monoton in der Dauer). -/
theorem vollWochenFormel_monoton (m n : Nat) (h : m ≤ n) : vollWochenFormel m ≤ vollWochenFormel n := by
  unfold vollWochenFormel
  repeat' split
  all_goals omega

end AustrianLawLean.GutsAG.Entgelt
