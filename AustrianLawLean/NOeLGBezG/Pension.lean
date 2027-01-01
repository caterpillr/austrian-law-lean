import AustrianLawLean.NOeLGBezG.Bezug

/-!
# NÖ Landes- und Gemeindebezügegesetz 1997: Pensionsversicherungsbeitrag nach Geburtsjahr (§ 10 Abs 1, 1a, 2), Anrechnungsbetrag (§ 11 Abs 3) und Geltung für Gemeindeorgane (§ 22 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000052, Gesamttext in Kraft am 1. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrNO_20000052_2027-01-01.html`).
Fassung (Dokumentnummern): § 10 `LNO40000717`, § 11 `LNO40000718`, § 22 `LNO40000729`; die Daten „seit 1. Jänner 2015“ sind
nur der Erfassungsstichtag des RIS-Index, nicht geprüft als Inkrafttreten.

Wörtlich (§ 10 Abs 1): „Das Landesorgan hat für jeden Kalendermonat seiner Funktion oder der Bezugsfortzahlung gemäß § 6 im voraus
einen monatlichen Pensionsversicherungsbeitrag in der Höhe von 11,75 % des Bezuges (einschließlich der Sonderzahlung) oder einer
allfälligen Bezugsfortzahlung an das Land zu leisten.“

Wörtlich (§ 10 Abs 1a): „Abweichend von Abs. 1 gelten für den Pensionsversicherungsbeitrag der Landesorgane der in der folgenden
Tabelle angeführten Geburtsjahrgänge die sich aus folgender Tabelle ergebenden Prozentsätze:“ (ab 1985: 10,35 %, 1984: 10,40 %,
…, 1955: 11,82 %).

Wörtlich (§ 11 Abs 3): „Der Anrechnungsbetrag beträgt 22,8 % der Beitragsgrundlage gemäß § 10 für jeden Monat des Anspruches auf
Bezug oder auf Bezugsfortzahlung.“

Wörtlich (§ 22 Abs 1): „Für die Pensionsversicherung des Bürgermeisters und der Organe gemäß § 14 Abs. 2 Z 1 gelten die
Bestimmungen der §§ 10 bis 12 sinngemäß.“

## Annahmen

* **Geburtsjahr:** Eingabe als Jahreszahl. Die Tabelle des § 10 Abs 1a ist nach Geburtsjahrgang gegliedert, nicht nach dem Datum.
* **Beitragsgrundlage:** Der Bezug einschließlich der Sonderzahlung (§ 10 Abs 1) bzw. die Beitragsgrundlage nach § 10 (§ 11 Abs 3)
  ist eine Eingabe in Cent, für den Monat gerechnet. Das Gesetz sagt, dass die Sonderzahlungen anteilsmäßig zu berücksichtigen sind
  (§ 11 Abs 3); der Aufrufer rechnet sie je Monat ein.
* **Rundung:** Das Gesetz regelt keine Rundung des Beitrags. Geht der Betrag nicht ohne Rest in Cent auf, ist das Ergebnis
  `rundungOffen`.
* **Satz für Geburtsjahre vor 1955 (Lesart):** Die Tabelle nennt keinen Satz für diese Jahrgänge. § 10 Abs 1 (11,75 v.H.) gilt dann
  nach dem Wortlaut „Abweichend von Abs. 1“. Das ist die Lesart des Modells, kein Wortlaut.
* **Pensionsversicherungsfreie Dienstverhältnisse (§ 10 Abs 2):** Eingabe als Wertung. Ist sie `ja`, gilt § 10 und § 11 nicht.

## Geltungsbeginn

Gerechnet wird der Wortlaut des Gesamttextes 2027. Ältere Fassungen, und ob die Tabelle des § 10 Abs 1a seit einer früheren
Novelle unverändert ist, sind nicht geprüft; Stichtage davor geben `none` (`beitragSatzStichtag`).

## Befunde

* Der Satz ist für Geburtsjahre ab 1985 einheitlich 10,35 v.H. (`beitragSatz_ab_1985`) und für 1955 bis 1985 je jüngerem
  Jahrgang nicht höher (`beitragSatz_nicht_steigend`).
* Der Übergang bei 1955 ist nicht stetig: Die Tabelle nennt 11,82 v.H. für 1955, der Abs 1 für frühere Jahrgänge 11,75 v.H. Der
  Satz steigt also von 1954 auf 1955 um 0,07 Prozentpunkte, obwohl der Satz mit dem Alter sonst steigt (`beitragSatz_sprung_1955`).
  Ob das so gewollt ist, sagt der Text nicht; der Befund gilt nur nach dem Wortlaut.
* Der Anrechnungsbetrag ist 22,8 v.H. der Beitragsgrundlage, ohne Rest nur bei passender Centzahl (`anrechnung_gerade`).

## Rechtsprechung

* Keine Rechtssätze zu § 10 Abs 1a und § 11 Abs 3 dieser Fassung gefunden. Die Treffer der Suche nach der Norm (LVwG
  Niederösterreich, 11. Mai 2021, LVwG-AV-1030/001-2020, Normen § 22 Abs 3 Z 2 lit a und § 16 Abs 1; Vwgh 20. Oktober 2014,
  2010/12/0176, ohne Normangabe) betreffen nicht diese Bestimmungen und sind nicht ausgewertet.

## Nicht modelliert

* § 10 Abs 1 Satz 2 (§§ 45 und 54 ASVG: Höchstbeitragsgrundlage und Beitragsgrundlage): Die Beitragsgrundlage ist eine Eingabe;
  eine Begrenzung auf die Höchstbeitragsgrundlage rechnet das Modul nicht. Bei Bezügen über der Grenze ist die Eingabe zu begrenzen.
* § 10 Abs 2 (pensionsversicherungsfreies Dienstverhältnis) ist als Wertung eingebaut,
  aber nicht die Frage, wann Pensionsversicherungsfreiheit vorliegt.
* § 11 Abs 1 (Anrechnungsbetrag an den Pensionsversicherungsträger, Zuständigkeit), Abs 2 (Pensionsversicherungsanstalt der
  Angestellten, wenn keine andere Pflichtversicherung besteht), Abs 4 (Nachberechnung 2008): Zuständigkeiten und Überweisung,
  kein Betrag.
* § 12 (Anrechnung der Monate als Beitragsmonate): kein Betrag.
* § 13 (freiwillige Pensionsvorsorge, 10 v.H. und Pensionskasse) und § 24a (Pensionssicherungsbeitrag bei Ruhe- und
  Versorgungsbezügen aus Leistungszusagen): eigene Sätze, nicht in diesem Modul.
-/

-- Modultabelle: § 10 Abs 1, 1a, 2 und § 11 Abs 3 NÖ LBG 1997 (auch für Gemeindeorgane nach § 22 Abs 1) | `beitragSatz_ab_1985`, `beitragSatz_nicht_steigend`, `anrechnung_gerade`

namespace AustrianLawLean.NOeLGBezG.Pension

open Grundlagen.Wertung AustrianLawLean.NOeLGBezG.Bezug

/-- Geburtsjahrgänge 1955 bis 1984 nach § 10 Abs 1a, in hundertstel Prozent (10,40 v.H. ist 1040). -/
def beitragTabelle : List (Nat × Nat) :=
  [(1984, 1040), (1983, 1045), (1982, 1049), (1981, 1054), (1980, 1059), (1979, 1064), (1978, 1069), (1977, 1074),
   (1976, 1079), (1975, 1084), (1974, 1089), (1973, 1094), (1972, 1098), (1971, 1103), (1970, 1108), (1969, 1113),
   (1968, 1118), (1967, 1123), (1966, 1128), (1965, 1133), (1964, 1138), (1963, 1142), (1962, 1147), (1961, 1152),
   (1960, 1157), (1959, 1162), (1958, 1167), (1957, 1172), (1956, 1177), (1955, 1182)]

/-- Satz des Pensionsversicherungsbeitrags in hundertstel Prozent für ein Geburtsjahr: ab 1985 1035 (10,35 v.H.), für die
    Jahrgänge der Tabelle der Tabellenwert, sonst der Satz des § 10 Abs 1 (11,75 v.H., hier 1175). -/
def beitragSatz (geburtsjahr : Nat) : Nat :=
  if 1985 ≤ geburtsjahr then 1035
  else (List.lookup geburtsjahr beitragTabelle).getD 1175

theorem beitragSatz_ab_1985 (y : Nat) (h : 1985 ≤ y) : beitragSatz y = 1035 := by
  unfold beitragSatz
  simp [h]
/-- Satz für einen Stichtag: die Fassung nach dem RIS-Index gilt seit 1. Jänner 2015. Stichtage davor geben `none`, weil die früheren
    Fassungen hier nicht modelliert sind. `stichtagJahr` ist das Jahr des Beitragsmonats (§ 10 Abs 1: Beitrag für jeden Kalendermonat). -/
def beitragSatzStichtag (stichtagJahr geburtsjahr : Nat) : Option Nat :=
  if stichtagJahr < 2015 then none else some (beitragSatz geburtsjahr)

example : beitragSatzStichtag 2014 1980 = none ∧ beitragSatzStichtag 2015 1980 = some 1059 := by
  decide


/-- Von 1955 bis 1985 ist der Satz je jüngerem Geburtsjahr nicht höher: der Nachfolger im Jahrgang hat nie einen größeren Satz. -/
theorem beitragSatz_nicht_steigend : ∀ k, k < 30 → beitragSatz (1956 + k) ≤ beitragSatz (1955 + k) := by
  decide

example : beitragSatz 1955 = 1182 ∧ beitragSatz 1956 = 1177 ∧ beitragSatz 1984 = 1040 ∧ beitragSatz 1985 = 1035 ∧
    beitragSatz 2000 = 1035 ∧ beitragSatz 1954 = 1175 := by
  decide

/-- Der Übergang von 1954 auf 1955 (11,75 auf 11,82 v.H.) ist der Wortlaut der Tabelle und des Abs 1. -/
theorem beitragSatz_sprung_1955 : beitragSatz 1954 < beitragSatz 1955 := by
  decide

/-- Pensionsversicherungsbeitrag für einen Monat in Cent: der Satz des Geburtsjahrgangs auf die Beitragsgrundlage
    (Bezug einschließlich der Sonderzahlung, § 10 Abs 1; schon nach §§ 45 und 54 ASVG begrenzt, siehe Kopf). Geht er nicht ohne Rest in Cent auf: `rundungOffen`. -/
def pensionsBeitrag (beitragsgrundlageCent geburtsjahr : Nat) : Geld :=
  anteil beitragsgrundlageCent (beitragSatz geburtsjahr)

example : pensionsBeitrag 100000 1980 = .cent 10590 ∧ pensionsBeitrag 100000 1985 = .cent 10350 ∧
    pensionsBeitrag 100001 1985 = .rundungOffen := by
  decide

/-- § 10 Abs 2: Die Beiträge nach § 10 Abs 1 und 1a (und die §§ 11 und 12) gelten nicht für Landesorgane in einem
    pensionsversicherungsfreien Dienstverhältnis. `pensionsversicherungsfrei` ist eine Wertung (Eingabe); `ja` heißt
    „gilt nicht“, `nein` „gilt“. -/
def beitragGilt (pensionsversicherungsfrei : Wertung) : Wertung :=
  Wertung.nicht pensionsversicherungsfrei

example : beitragGilt .ja = .nein ∧ beitragGilt .nein = .ja ∧ beitragGilt .offen = .offen := by
  decide

/-- § 11 Abs 3: Anrechnungsbetrag in Cent, 22,8 v.H. der Beitragsgrundlage für den Monat (2.280 hundertstel Prozent). -/
def anrechnungsbetrag (beitragsgrundlageCent : Nat) : Geld :=
  anteil beitragsgrundlageCent 2280

/-- Ist die Beitragsgrundlage durch 250 teilbar, geht 22,8 v.H. in Cent ohne Rest auf (2.280 = 2³·3·5·19 braucht 2 und 125). -/
theorem anrechnung_gerade (b : Nat) (h : b % 250 = 0) : anrechnungsbetrag b = .cent (b * 2280 / 10000) := by
  unfold anrechnungsbetrag anteil
  have h1 : (b * 2280) % 10000 = 0 := by omega
  simp [h1]

example : anrechnungsbetrag 125000 = .cent 28500 ∧ anrechnungsbetrag 100000 = .cent 22800 ∧
    anrechnungsbetrag 100001 = .rundungOffen := by
  decide

end AustrianLawLean.NOeLGBezG.Pension
