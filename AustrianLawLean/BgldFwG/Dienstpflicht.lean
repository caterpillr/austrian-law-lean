/-!
# Burgenland, Feuerwehrgesetz 2019: Altersgrenzen der Feuerwehrjugend, des aktiven Dienstes und des Reservestandes

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Bgld. Feuerwehrgesetz 2019 (Bgld. FwG 2019, LGBl. Nr. 100/2019, Gesetzesnummer 20001250), Gesamtfassung
abgerufen am 22. Dezember 2026. § 41 Abs 3 bis 5 `LBG40021940` (gültig ab 1. Jänner 2020, Fassung der Gesamtfassung).

**§ 41 Abs 3 Z 3 Bgld. FwG 2019 (Wortlaut, Auszug):** Als aktive Feuerwehrmitglieder dürfen nur Personen aufgenommen oder von
der Feuerwehrjugend übernommen werden, die „das 16. Lebensjahr vollendet haben“.

**§ 41 Abs 4 (Wortlaut, Auszug):** „Jugendliche bis zur Vollendung des 16. Lebensjahres können zur Ausbildung und zur
Vorbereitung auf den aktiven Feuerwehrdienst in die Feuerwehrjugend aufgenommen werden, sofern sie dafür gesundheitlich
geeignet sind. Jugendliche treten spätestens mit 1. Jänner des der Vollendung des 16. Lebensjahres folgenden Jahres in den
Aktivstand über;“

**§ 41 Abs 5 (Wortlaut):** „Aktive Feuerwehrmitglieder treten mit Ablauf des der Vollendung des 70. Lebensjahres folgenden
Monats in den Reservestand über.“

Modelliert werden die drei Altersgrenzen. Gesundheitliche Eignung (Abs 3 Z 2, Abs 4, Abs 6), Wohnsitz (Z 4), Verurteilungen
(Z 5) und die Zustimmung der gesetzlichen Vertretung (Abs 2) sind Tatsachen, die das Modell nicht erhebt.

## Lesarten

* **Vollendung am Monatsersten (Lesart):** Das Modell nimmt die Vollendung des Lebensjahres im Geburtsmonat an. Ob bei einer Geburt am Monatsersten das Lebensjahr schon mit Ablauf des Vortags im Vormonat vollendet ist, lässt der Text offen; die Gegenlesart verschöbe das Ergebnis um einen Monat für diese Fälle. Die Beispiele nehmen deshalb Geburtstage in der Monatsmitte.
* **Vollendung am Monatsersten (Lesart):** Das Modell nimmt die Vollendung des Lebensjahres im Geburtsmonat an. Ob bei einer Geburt am Monatsersten das Lebensjahr schon mit Ablauf des Vortags im Vormonat vollendet ist, lässt der Text offen; die Gegenlesart verschöbe das Ergebnis um einen Monat für diese Fälle. Die Beispiele nehmen deshalb Geburtstage in der Monatsmitte.
* **Monatsgenau bei Abs 5 (Lesart):** „mit Ablauf des … folgenden Monats“ nennt den Monat der Vollendung des 70. Lebensjahres
  und den darauf folgenden Monat; mit dessen Ablauf tritt die Person in den Reservestand über. Das Modell nimmt an, dass die
  Person bis zum Ende des folgenden Monats aktiv bleibt und vom ersten Tag des übernächsten Monats an Reserve ist. Das Modell
  verlangt deshalb Geburtsmonat und Stichmonat.
* **Jahresgenau bei Abs 4 (Lesart):** „spätestens mit 1. Jänner des … folgenden Jahres“ bezieht sich auf das Kalenderjahr der
  Vollendung, nicht auf den Tag. Das Modell nimmt die Fristen nur nach Kalenderjahr.
* **Ganze Lebensjahre (Lesart):** Der Text stellt auf ‚vollendete‘ Lebensjahre ab; das Modell nimmt ganze Jahre an.

## Nicht modelliert

* § 41 Abs 2 (freiwilliger Beitritt, Zustimmung der gesetzlichen Vertretung bei Minderjährigen, Wirkung mit dem Monatsersten): nicht modelliert.
* § 41 Abs 3 Z 1, 2, 4, 5 (keine andere Mitgliedschaft, Tauglichkeit, Wohnsitz in Standortgemeinde oder Nachbargemeinde, keine
  rechtskräftige Verurteilung): Tatsachen, nicht modelliert.
* § 41 Abs 4 erster Satz, gesundheitliche Eignung der Jugend (und Abs 2, Zustimmung): nicht modelliert.
* § 41 Abs 6 bis 9 (Überstellung bei Verlust der Eignung, Austritt, Ausschluss): nicht modelliert.
* § 38 Abs 1 Z 2 (Funktion des Feuerwehrkommandos endet mit dem Monat nach der Vollendung des 65. Lebensjahres): nicht modelliert.

## Rechtsprechung

Keine Entscheidung des VwGH oder LVwG Bgld zu § 41 Abs 3 bis 5 in der RIS-Suche am 22. Dezember 2026 gefunden (Suchworte
‚Feuerwehr Dienstpflicht Lebensjahr‘, ‚Feuerwehr Mitgliedschaft Lebensjahr‘). Das Modell folgt dem Wortlaut.

## Befunde

* **Aktiver Dienst ab 16 (`bgl_grenze_16`):** Mit 15 Jahren ist das Alter für den aktiven Dienst nicht erreicht, mit 16 erreicht.
* **Feuerwehrjugend bis 15 (`bgl_jugend_oder_aktiv`):** Die Aufnahme in die Feuerwehrjugend ist vor Vollendung des 16. Lebensjahres möglich
  (Abs 4); mit 16 nicht mehr. Die beiden Altersbereiche schließen einander aus und lassen keine Lücke.
* **Übertritt zum 1. Jänner (`bgl_uebertritt`):** Wer das 16. Lebensjahr im Jahr 2026 vollendet, tritt am 1. Jänner 2027 spätestens in den Aktivstand über; am 31. Dezember 2026 noch nicht.
* **Reserve nach dem Monat (`bgl_reserve_mai_2026`):** Geburt im März 1956: die 70-Jahr-Vollendung ist im März 2026, der folgende Monat April 2026; in den Reservestand tritt die Person ab Mai 2026 über. Im April 2026 ist sie noch aktiv.
-/

-- Modultabelle: § 41 Abs 3 bis 5 Bgld. Feuerwehrgesetz 2019 (Altersgrenzen: aktiver Dienst ab 16, Feuerwehrjugend bis 15, Reserve nach dem 70. Lebensjahr) | `bgl_grenze_16`, `bgl_jugend_oder_aktiv`, `bgl_uebertritt`, `bgl_reserve_mai_2026`

namespace AustrianLawLean.BgldFwG.Dienstpflicht

/-- § 41 Abs 3 Z 3 Bgld. FwG 2019: Altersvoraussetzung für die Aufnahme als aktives Mitglied, das 16. Lebensjahr vollendet (ganze Jahre). -/
def bglAktivAlter (alter : Nat) : Bool := decide (16 ≤ alter)

/-- § 41 Abs 4 Bgld. FwG 2019: Aufnahme in die Feuerwehrjugend „bis zur Vollendung des 16. Lebensjahres“ (ganze Jahre). -/
def bglJugendAlter (alter : Nat) : Bool := decide (alter < 16)

/-- Grenze unten und oben: mit 15 Jahren nicht aktiv, mit 16 aktiv (§ 41 Abs 3 Z 3 Bgld. FwG 2019). -/
theorem bgl_grenze_16 : bglAktivAlter 15 = false ∧ bglAktivAlter 16 = true := by
  decide

/-- Die Aufnahme in die Feuerwehrjugend (§ 41 Abs 4: „bis zur Vollendung des 16. Lebensjahres“) und die Aufnahme als aktives Mitglied
(§ 41 Abs 3 Z 3: nach Vollendung des 16. Lebensjahres) schließen einander aus und decken alle Alter ab. Die Feuerwehrjugend endet
damit nicht mit der Aufnahmegrenze: der Übertritt ist erst zum 1. Jänner des Folgejahres fällig (`bglUebertrittFaellig`). -/
theorem bgl_jugend_oder_aktiv (a : Nat) : bglJugendAlter a = !bglAktivAlter a := by
  unfold bglJugendAlter bglAktivAlter
  by_cases h : 16 ≤ a <;> simp [h] <;> omega

/-- § 41 Abs 4 Bgld. FwG 2019 (Übertritt): Jugendliche treten spätestens am 1. Jänner des der Vollendung des 16. Lebensjahres
folgenden Jahres in den Aktivstand über. Das Modell fragt nach dem Kalenderjahr: Fällig ist es, wenn das Jahr `geburtsjahr + 17`
erreicht ist (Lesart nach Kalenderjahr, siehe Dateikopf). -/
def bglUebertrittFaellig (geburtsjahr jahr : Nat) : Bool := decide (geburtsjahr + 17 ≤ jahr)

/-- Übertritt zum 1. Jänner: Für eine Person mit Geburtsjahr 2010 ist der Übertritt am 1. Jänner 2027 fällig, im Jahr 2026 nicht. -/
theorem bgl_uebertritt : bglUebertrittFaellig 2010 2026 = false ∧ bglUebertrittFaellig 2010 2027 = true := by
  decide

/-- Monatsindex (Lesart für § 41 Abs 5): Jahr und Monat (1 bis 12) als fortlaufende Zahl. Aufeinanderfolgende Monate
unterscheiden sich um 1, auch über den Jahreswechsel hinweg. -/
def bglMonatsIndex (jahr monat : Nat) : Nat := 12 * jahr + monat

/-- § 41 Abs 5 Bgld. FwG 2019 (Lesart, monatsgenau): Die Person ist im Reservestand, wenn der Monat (`jahr`, `monat`) mindestens
zwei Monatsindizes nach dem Geburtsmonat im 70. Lebensjahr liegt, also nach dem Monat der Vollendung und dem folgenden Monat,
der mit seinem Ablauf endet. -/
def bglReserveStand (geburtsjahr geburtsmonat jahr monat : Nat) : Bool :=
  decide (bglMonatsIndex (geburtsjahr + 70) geburtsmonat + 2 ≤ bglMonatsIndex jahr monat)

/-- Reservestand nach dem Monat, Lesart: Bei Geburt im März 1956 ist die Person im April 2026 noch aktiv und im Mai 2026 Reserve. -/
theorem bgl_reserve_mai_2026 :
    bglReserveStand 1956 3 2026 4 = false ∧ bglReserveStand 1956 3 2026 5 = true := by
  decide

/-- Derselbe Vorgang über den Jahreswechsel: Bei Geburt im November 1956 ist der Dezember 2026 noch aktiv, der Jänner 2027 schon Reserve. -/
theorem bgl_reserve_jahreswechsel :
    bglReserveStand 1956 11 2026 12 = false ∧ bglReserveStand 1956 11 2027 1 = true := by
  decide

example : bglAktivAlter 30 = true := by decide
example : bglJugendAlter 12 = true := by decide

end AustrianLawLean.BgldFwG.Dienstpflicht
