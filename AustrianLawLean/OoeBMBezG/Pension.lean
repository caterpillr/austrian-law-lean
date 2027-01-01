import AustrianLawLean.OoeBMBezG.Bezug

/-!
# Oö. Bürgermeisterbezügegesetz 1992: Ruhebezug und Pensionsalter (§ 15 Abs 4 und 5), Hinterbliebene (§ 17 Abs 3), Beiträge (§ 6 Abs 1, § 29 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000344, Gesamttext in Kraft am 1. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrOO_10000344_2027-01-01.html`).
Fassung (Dokumentnummern, RIS-Index): § 15 `LOO40004966` (seit 1. Jänner 2004), § 17 `LOO40016175` (seit 1. Jänner 2015),
§ 6 `LOO12008723` und § 29 `LOO12008746` (seit 1. Juli 1998). Die Tabelle des § 15 Abs 4 ist in der Fassung LGBl. Nr. 102/2003 gefasst.

Wörtlich (§ 15 Abs 4): „An die Stelle des im Abs. 1 angeführten 65. Lebensjahres tritt für Personen, die ihren 720. Lebensmonat in den
in folgender Tabelle angegebenen Zeiträumen vollenden, der jeweils in der rechten Tabellenspalte angeführte Lebensmonat“ (dann die
Zeiträume, etwa „bis September 2004 722“ und „im Jänner oder Februar oder März 2005 726“, bis „im Oktober oder November oder
Dezember 2012 780“).

Wörtlich (§ 15 Abs 5): „Bei Inanspruchnahme eines Ruhebezugs nach Abs. 4 vor dem vollendeten 65. Lebensjahr ist der Ruhebezug für
jeden Monat, der zwischen dem Zeitpunkt der Inanspruchnahme und dem auf die Vollendung des 65. Lebensjahres folgenden Monatsersten
liegt, um 0,35%, höchstens jedoch insgesamt um 10% zu kürzen.“

Wörtlich (§ 17 Abs 3): „Der Witwenversorgungsbezug beträgt 60%, der Waisenversorgungsbezug für eine Halbwaise 12% und der
Waisenversorgungsbezug für eine Vollwaise 30% der laufenden Entschädigung des Bürgermeisters.“

Wörtlich (§ 6 Abs 1): „Der Bürgermeister hat von dem ihm gebührenden Amtsbezug und von den Sonderzahlungen einen Beitrag in der Höhe
von 10% zu leisten.“

## Annahmen

* **Geburtsmonat (§ 15 Abs 4):** Eingabe als Jahr und Monat (1 bis 12) der Vollendung des 720. Lebensmonats, also des 60.
  Geburtstags. Die Tabelle nennt Zeiträume in ganzen Monaten. Welcher Monat das bei Geburt an einem Monatsersten ist, hängt
  an der Berechnung des Fristendes (nach § 903 ABGB der Vortag, also der Vormonat); das Modul entscheidet das nicht, der
  Aufrufer gibt den Monat an.
* **Ruhebezug und laufende Entschädigung (Lesart):** § 15 Abs 5 spricht vom Ruhebezug nach Abs 4, § 15 Abs 1 von der
  laufenden Entschädigung im Anfall mit 65. Das Modul nimmt beides als dieselbe Leistung. Der Wortlaut nennt keine
  Ausnahme; eine andere Lesart würde den Befund ändern.
* **Zählung (§ 15 Abs 5):** Die Eingabe ist die Zahl der Monate zwischen der Inanspruchnahme und dem auf die Vollendung des
  65. Lebensjahres folgenden Monatsersten, auch wenn das Pensionsalter nach Abs 4 darunter liegt: Die Tabelle ersetzt
  nach ihrem Wortlaut das 65. Lebensjahr des Abs 1, nicht das des Abs 5. Ob der Monat der Inanspruchnahme mitzählt, sagt
  „zwischen“ nicht; der Aufrufer zählt.
* **Beträge:** Bezug und Beitragsgrundlagen sind Eingaben in Cent (siehe `OoeBMBezG/Bezug`).
* **Rundung:** Das Gesetz regelt keine Rundung. Geht ein Betrag nicht ohne Rest in Cent auf, ist das Ergebnis `rundungOffen`.

## Geltungsbeginn

Die Tabelle des § 15 Abs 4 endet mit dem Zeitraum „Oktober oder November oder Dezember 2012“. Für Personen, die ihren 720.
Lebensmonat später vollenden, nennt der Text keinen anderen Lebensmonat; es gilt dann das 65. Lebensjahr nach § 15 Abs 1
(Lebensmonat 780, `lebensmonat`). Das ist der Wortlaut, nicht eine Lücke der Tabelle.

## Befunde

* Das Pensionsalter ist für Personen, die ihren 720. Lebensmonat zwischen September 2004 und Dezember 2012 vollenden, kein
  festes Alter: Es steigt von 722 auf 780 Lebensmonate (`lebensmonat_beispiele`), also von 60 Jahren und 2 Monaten auf 65 Jahre.
  Die Stufen sind in Zeiträumen von drei Monaten gefasst; innerhalb eines Zeitraums gibt es keinen Unterschied.
* Die Kürzung des § 15 Abs 5 (nur für den vorzeitigen Ruhebezug nach Abs 4, also bei Vollendung des 720. Lebensmonats bis
  Dezember 2012; nicht die Kürzung bei Unfähigkeit nach Abs 3) ist ab 29 Monaten (gezählt bis zum Monatsersten nach dem 65. Geburtstag)
  gedeckelt (`kuerzung_deckel`):
  0,35 v.H. je Monat, bis 10 v.H.; 28 Monate ergeben noch 9,80 v.H.
* Die Kürzung nach Abs 5 beträgt nie mehr als 10 v.H. (`kuerzung_hoechstens_10`).

## Rechtsprechung

* Für das Oö. Bürgermeisterbezügegesetz 1992 gibt es im Bestand keinen Rechtssatz (Suche nach dem Titel in Vwgh, Lvwg und Vfgh:
  keiner). Die Rechnungen folgen dem Wortlaut.

## Nicht modelliert

* § 15 Abs 1 (Anfall der laufenden Entschädigung mit dem Ausscheiden, Antrag innerhalb von sechs Monaten, Ruhen bei
  Wiedergenesung; Abs 2, 3): Fristen und Voraussetzungen, Eingaben des Aufrufers.
* § 15 Abs 3 (Ausscheiden wegen Unfähigkeit, eigene Kürzung um 0,35 v.H. je Monat, höchstens 72 Dreihundertzwanzigstel): nicht gerechnet.
* § 16 (Neuwahl), § 18 (Ermessen: außerordentliche Entschädigung), § 17 Abs 1, 2, 4 bis 5 (Antrag, Anfall, Partnerschaft).
* § 19 (sinngemäße Anwendung von Bestimmungen des Pensionsgesetzes 1965 auf die laufenden Entschädigungen).
* § 20 bis § 33 (Gemeindeverband für die Entschädigungen ausgeschiedener Bürgermeister): Organe und Verfahren. § 6 Abs 2 (Abführung)
  und § 29 Abs 2 nur der Betrag.
* Art. 2 Übergangsrecht (LGBl. Nr. 89/1992, Abs 3): Übergangsrecht für Fälle vor 1984 und 1989; nicht modelliert.
-/

-- Modultabelle: § 15 Abs 4 und 5, § 17 Abs 3, § 6 Abs 1, § 29 Abs 1 OÖ BürgermeisterbezügeG 1992 | `lebensmonat_beispiele`, `kuerzung_deckel`, `kuerzung_hoechstens_10`

namespace AustrianLawLean.OoeBMBezG.Pension

open AustrianLawLean.OoeBMBezG.Bezug

/-- Tabelle des § 15 Abs 4: (Jahr, Monat, Lebensmonat). Jeder Eintrag gilt für den Zeitraum bis einschließlich dieses Monats, der
    Vollendung des 720. Lebensmonats; die Einträge folgen aufeinander. -/
def lebensmonatTabelle : List (Nat × Nat × Nat) :=
  [(2004, 9, 722), (2004, 12, 724), (2005, 3, 726), (2005, 6, 728), (2005, 9, 730), (2005, 12, 732),
   (2006, 3, 734), (2006, 6, 736), (2006, 9, 738), (2006, 12, 740), (2007, 3, 742), (2007, 6, 744),
   (2007, 9, 746), (2007, 12, 748), (2008, 3, 750), (2008, 6, 752), (2008, 9, 754), (2008, 12, 756),
   (2009, 3, 758), (2009, 6, 760), (2009, 9, 762), (2009, 12, 764), (2010, 3, 766), (2010, 6, 768),
   (2010, 9, 770), (2010, 12, 772), (2011, 3, 773), (2011, 6, 774), (2011, 9, 775), (2011, 12, 776),
   (2012, 3, 777), (2012, 6, 778), (2012, 9, 779), (2012, 12, 780)]

/-- Lebensmonat des Pensionsalters nach § 15 Abs 4 für die Vollendung des 720. Lebensmonats im Monat `monat` des Jahres `jahr`
    (`monat` von 1 bis 12). Liegt der Monat in keinem Zeitraum der Tabelle (nach Dezember 2012), gilt das 65. Lebensjahr
    nach § 15 Abs 1: 780. -/
def lebensmonat (jahr monat : Nat) : Nat :=
  match lebensmonatTabelle.find? (fun e => decide (jahr * 12 + monat ≤ e.1 * 12 + e.2.1)) with
  | some e => e.2.2
  | none => 780

/-- Pensionsalter für einen Stichtag: die Tabelle gilt seit 1. Jänner 2004 (LOO40004966). Davor gibt es kein Ergebnis (`none`),
    weil die früheren Fassungen hier nicht modelliert sind. `stichtagJahr` ist das Jahr des Anfalls. -/
def lebensmonatStichtag (stichtagJahr jahr monat : Nat) : Option Nat :=
  if stichtagJahr < 2004 then none else some (lebensmonat jahr monat)

example : lebensmonatStichtag 2003 2004 9 = none ∧ lebensmonatStichtag 2004 2004 9 = some 722 := by
  decide

/-- Beispiele an den Zeitraumgrenzen: bis einschließlich September 2004 gilt 722, im Oktober 2004 schon 724; im November 2005
    732; im Dezember 2012 780, und im Jänner 2013 (kein Eintrag mehr) 780 nach § 15 Abs 1. -/
theorem lebensmonat_beispiele : lebensmonat 2004 9 = 722 ∧ lebensmonat 2004 10 = 724 ∧ lebensmonat 2005 11 = 732 ∧
    lebensmonat 2010 12 = 772 ∧ lebensmonat 2011 1 = 773 ∧ lebensmonat 2012 12 = 780 ∧ lebensmonat 2013 1 = 780 := by
  decide

/-- Kürzung nach § 15 Abs 5 in hundertstel Prozent: 0,35 v.H. für jeden Monat (35), höchstens 10 v.H. (1000). `monate` ist die
    Zahl der Monate bis zum Monatsersten nach dem 65. Geburtstag (Eingabe, siehe Kopf). Gilt nur für den Ruhebezug nach
    Abs 4, nicht für die Kürzung bei Unfähigkeit (Abs 3). -/
def kuerzungHundertstel (monate : Nat) : Nat :=
  min 1000 (35 * monate)

theorem kuerzung_hoechstens_10 (k : Nat) : kuerzungHundertstel k ≤ 1000 := by
  unfold kuerzungHundertstel
  omega

/-- Ab 29 Monaten vor dem Pensionsalter ist die Kürzung gedeckelt: 29 · 0,35 = 10,15 über 10 v.H. -/
theorem kuerzung_deckel (k : Nat) (h : 29 ≤ k) : kuerzungHundertstel k = 1000 := by
  unfold kuerzungHundertstel
  omega

example : kuerzungHundertstel 28 = 980 ∧ kuerzungHundertstel 29 = 1000 ∧ kuerzungHundertstel 0 = 0 := by
  decide

/-- Ruhebezug in Cent nach der Kürzung des § 15 Abs 5: der Bezug mal (10000 − Kürzung) hundertstel Prozent. -/
def gekuerztCent (bezugCent monate : Nat) : Geld :=
  anteil bezugCent (10000 - kuerzungHundertstel monate)

example : gekuerztCent 1000000 0 = .cent 1000000 ∧ gekuerztCent 1000000 28 = .cent 902000 ∧
    gekuerztCent 1000000 29 = .cent 900000 ∧ gekuerztCent 1000001 28 = .rundungOffen := by
  decide

/-- Anteil an der laufenden Entschädigung eines Bürgermeisters, der im Jahr `ausscheidenJahr` aus der Funktion ausgeschieden
    ist. Vor 1989 `none`: Dort richtet sich die laufende Entschädigung nach früherem Recht (Art 2 Abs 3, § 34 Abs 2). -/
def versorgungCent (ausscheidenJahr laufendeCent hundertstel : Nat) : Option Geld :=
  if ausscheidenJahr < 1989 then none else some (anteil laufendeCent hundertstel)

/-- § 17 Abs 3: Witwenversorgungsbezug, 60 v.H. der laufenden Entschädigung. -/
def witwenBezugCent (ausscheidenJahr laufendeCent : Nat) : Option Geld :=
  versorgungCent ausscheidenJahr laufendeCent 6000

/-- § 17 Abs 3: Halbwaise, 12 v.H. -/
def halbwaisenBezugCent (ausscheidenJahr laufendeCent : Nat) : Option Geld :=
  versorgungCent ausscheidenJahr laufendeCent 1200

/-- § 17 Abs 3: Vollwaise, 30 v.H. -/
def vollwaisenBezugCent (ausscheidenJahr laufendeCent : Nat) : Option Geld :=
  versorgungCent ausscheidenJahr laufendeCent 3000

example : witwenBezugCent 2027 100000 = some (.cent 60000) ∧ halbwaisenBezugCent 2027 100000 = some (.cent 12000) ∧
    vollwaisenBezugCent 2027 100000 = some (.cent 30000) ∧ witwenBezugCent 2027 100001 = some .rundungOffen ∧
    witwenBezugCent 1988 100000 = none ∧ witwenBezugCent 1989 100000 = some (.cent 60000) := by
  decide

/-- § 6 Abs 1: Beitrag des Bürgermeisters von 10 v.H. des Amtsbezuges und der Sonderzahlungen (`summeCent`). -/
def beitragBuergermeisterCent (summeCent : Nat) : Geld :=
  anteil summeCent 1000

/-- § 29 Abs 1: Beitrag der verbandsangehörigen Gemeinde von 25 v.H. des Amtsbezuges und der Sonderzahlungen. Ein Ruhen des
    Amtsbezuges bleibt außer Betracht (§ 29 Abs 1 Satz 2): `summeCent` ist der gebührende Betrag ohne Rücksicht darauf, er kann
    also von der Grundlage des § 6 Abs 1 abweichen. -/
def beitragGemeindeCent (summeCent : Nat) : Geld :=
  anteil summeCent 2500

example : beitragBuergermeisterCent 100000 = .cent 10000 ∧ beitragGemeindeCent 100000 = .cent 25000 ∧
    beitragGemeindeCent 100001 = .rundungOffen := by
  decide

end AustrianLawLean.OoeBMBezG.Pension
