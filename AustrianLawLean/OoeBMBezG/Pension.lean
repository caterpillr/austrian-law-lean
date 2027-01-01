import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.OoeBMBezG.Bezug

/-!
# Oö. Bürgermeisterbezügegesetz 1992: Ruhebezug und Pensionsalter (§ 15 Abs 4 und 5), Hinterbliebene (§ 17 Abs 3), Beiträge (§ 6 Abs 1, § 29 Abs 1)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000344, Gesamttext in Kraft am 1. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrOO_10000344_2027-01-01.html`).
Fassung (Dokumentnummern, RIS-Index): § 15 `LOO40004966` (seit 1. Jänner 2004), § 17 `LOO40016175` (seit 1. Jänner 2015),
§ 6 `LOO12008723` und § 29 `LOO12008746` (seit 1. Juli 1998), § 19 `LOO12008736`. Die Tabelle des § 15 Abs 4 ist in der Fassung LGBl. Nr. 102/2003 gefasst.

Wörtlich (§ 15 Abs 4): „An die Stelle des im Abs. 1 angeführten 65. Lebensjahres tritt für Personen, die ihren 720. Lebensmonat in den
in folgender Tabelle angegebenen Zeiträumen vollenden, der jeweils in der rechten Tabellenspalte angeführte Lebensmonat“ (dann die
Zeiträume, beginnend mit „September 2004 722“, dann „Oktober oder November oder Dezember 2004 724“, bis „Oktober oder November oder
Dezember 2012 780“).

Wörtlich (§ 15 Abs 5): „Bei Inanspruchnahme eines Ruhebezugs nach Abs. 4 vor dem vollendeten 65. Lebensjahr ist der Ruhebezug für
jeden Monat, der zwischen dem Zeitpunkt der Inanspruchnahme und dem auf die Vollendung des 65. Lebensjahres folgenden Monatsersten
liegt, um 0,35%, höchstens jedoch insgesamt um 10% zu kürzen.“

Wörtlich (§ 17 Abs 3): „Der Witwenversorgungsbezug beträgt 60%, der Waisenversorgungsbezug für eine Halbwaise 12% und der
Waisenversorgungsbezug für eine Vollwaise 30% der laufenden Entschädigung des Bürgermeisters.“

Wörtlich (§ 15 Abs 2): „Wird der Antrag später als sechs Monate nach dem sich aus Abs. 1 ergebenden Anfallstag gestellt, so gebührt die
laufende Entschädigung von dem der Einbringung des Antrages folgenden Monatsersten an.“

Wörtlich (§ 17 Abs 4): „Der Versorgungsbezug eines Hinterbliebenen gebührt von dem dem Ableben des Bürgermeisters folgenden Monatsersten
an. Wird der Antrag nicht binnen sechs Monaten nach diesem Tag gestellt, so gebührt der Versorgungsbezug von dem der Einbringung des
Antrages folgenden Monatsersten an.“

Wörtlich (§ 19, `LOO12008736`): „Auf die in diesem Artikel geregelten Versorgungen sind § 11, § 13, § 21, § 23, bei einem Bürgermeister § 28
und § 32 bis § 40 des Pensionsgesetzes 1965 in der Fassung des Landesbeamten-Pensionsgesetzes sinngemäß anzuwenden.“

**Verweis auf § 40 (Verjährung).** § 40 Oö. Landesbeamten-Pensionsgesetz und § 40 Pensionsgesetz 1965
lauten in den hier gelesenen Fassungen gleich: Ansprüche auf rückständige Leistungen und die Rückforderung zu Unrecht
geleisteter Zahlungen verjähren drei Jahre nach ihrer Entstehung (Wiedergabe, kein Wortzitat). Damit ist die Zahl sicher, in welcher Fassung auch immer der
Verweis steht. Abs 3: Die Regeln des bürgerlichen Rechtes über Hemmung und Unterbrechung sind anzuwenden (Eingabe).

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
* **Antragsfristen (§ 15 Abs 2, § 17 Abs 4):** Der Anfallstag ist ein Monatserster und Eingabe. „Nach diesem Tag“ in § 17 Abs 4 ist
  der dem Ableben folgende Monatserste (Lesart). Sechs Monate: der Tag mit derselben Zahl; rückt ein freier Tag nach § 33 Abs 2 AVG
  oder Art 5 EuFrÜb verschieden, ist das Ergebnis offen. Ein Antrag vor dem Ableben ist keine gültige Eingabe.
* **Verjährung (§ 19 mit § 40):** Drei Jahre ab der Entstehung der einzelnen Leistung; ein freies Fristende wird nicht still
  verschoben (zwischen beiden Enden offen).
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

* § 15 Abs 1 (Anfall der laufenden Entschädigung mit dem Ausscheiden, Ruhen bei Wiedergenesung): Der Anfallstag ist Eingabe.
* § 15 Abs 3 (Ausscheiden wegen Unfähigkeit, eigene Kürzung um 0,35 v.H. je Monat, höchstens 72 Dreihundertzwanzigstel): nicht gerechnet.
* § 16 (Neuwahl), § 18 (Ermessen: außerordentliche Entschädigung), § 17 Abs 1, 2 und 5 (Anspruch, sinngemäße Bestimmungen,
  Partnerschaft).
* § 19: außer der Verjährung (§ 40 PG 1965) die übrigen sinngemäß angewandten Bestimmungen (§§ 11, 13, 21, 23, 28, 32 bis 39).
* § 20 bis § 33 (Gemeindeverband für die Entschädigungen ausgeschiedener Bürgermeister): Organe und Verfahren. § 6 Abs 2 (Abführung)
  und § 29 Abs 2 nur der Betrag.
* Verjährung im Frühjahr 2020: ob eine Unterbrechung oder Hemmung aus Anlass von COVID-19 greift, ist nicht geprüft; dann ist die
  Hemmung als offen anzugeben.
* Art. 2 Übergangsrecht (LGBl. Nr. 89/1992, Abs 3): Übergangsrecht für Fälle vor 1984 und 1989; nicht modelliert.
-/

-- Modultabelle: § 15 Abs 2, 4 und 5, § 17 Abs 3 und 4, § 19, § 6 Abs 1, § 29 Abs 1 OÖ BürgermeisterbezügeG 1992 | `lebensmonat_beispiele`, `kuerzung_deckel`, `kuerzung_hoechstens_10`, `ooeBmbezg_antrag_sechs_monate`, `ooeBmbezg_verjaehrung_drei_jahre`

/-! ## Stellen ohne eigene Rechnung

@nicht-modelliert 10000344/p6/abs2: Einbehalt und Abführung durch die Gemeinde; kein eigener Betrag
@nicht-modelliert 10000344/p15/abs1: der Anfallstag ist anzugeben; das Ruhen bei wiedererlangter Fähigkeit wird nicht geprüft
@nicht-modelliert 10000344/p15/abs3: die Kürzung beim Ausscheiden wegen Unfähigkeit wird nicht berechnet; der Bezug kann kleiner sein
@nicht-modelliert 10000344/p17/abs1: ob Hinterbliebene überhaupt einen Anspruch haben, wird nicht geprüft
@nicht-modelliert 10000344/p17/abs2: die sinngemäß geltenden Bestimmungen für Hinterbliebene werden nicht geprüft; der Anspruch kann wegfallen
@nicht-modelliert 10000344/p17/abs5: eingetragene Partner stehen der Witwe gleich; dieselbe Rechnung
@nicht-modelliert 10000344/p29/abs2: Abführung an den Gemeindeverband; kein eigener Betrag
-/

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
    (`monat` von 1 bis 12). Die Tabelle beginnt mit „September 2004“; für frühere Monate nennt sie nichts (`none`). Nach
    Dezember 2012 gilt das 65. Lebensjahr nach § 15 Abs 1: 780. Ein Monat außerhalb 1 bis 12 ist keine gültige Eingabe.
    @key 10000344/p15/abs4 -/
def lebensmonat (jahr monat : Nat) : Option Nat :=
  if monat < 1 || 12 < monat || jahr * 12 + monat < 2004 * 12 + 9 then none
  else match lebensmonatTabelle.find? (fun e => decide (jahr * 12 + monat ≤ e.1 * 12 + e.2.1)) with
  | some e => some e.2.2
  | none => some 780

/-- Pensionsalter für einen Stichtag: die Tabelle gilt seit 1. Jänner 2004 (LOO40004966). Davor gibt es kein Ergebnis (`none`),
    weil die früheren Fassungen hier nicht modelliert sind. `stichtagJahr` ist das Jahr des Anfalls. -/
def lebensmonatStichtag (stichtagJahr jahr monat : Nat) : Option Nat :=
  if stichtagJahr < 2004 then none else lebensmonat jahr monat

example : lebensmonatStichtag 2003 2004 9 = none ∧ lebensmonatStichtag 2004 2004 9 = some 722 := by
  decide

/-- Beispiele an den Zeitraumgrenzen: im September 2004 gilt 722, im August 2004 nennt die Tabelle nichts, im Oktober 2004 schon
    724; im November 2005 732; im Dezember 2012 780, und im Jänner 2013 (kein Eintrag mehr) 780 nach § 15 Abs 1. -/
theorem lebensmonat_beispiele : lebensmonat 2004 8 = none ∧ lebensmonat 2004 9 = some 722 ∧ lebensmonat 2004 10 = some 724 ∧
    lebensmonat 2005 11 = some 732 ∧ lebensmonat 2010 12 = some 772 ∧ lebensmonat 2011 1 = some 773 ∧ lebensmonat 2012 12 = some 780 ∧
    lebensmonat 2013 1 = some 780 ∧ lebensmonat 2005 13 = none := by
  decide

/-- Kürzung nach § 15 Abs 5 in hundertstel Prozent: 0,35 v.H. für jeden Monat (35), höchstens 10 v.H. (1000). `monate` ist die
    Zahl der Monate bis zum Monatsersten nach dem 65. Geburtstag (Eingabe, siehe Kopf). Gilt nur für den Ruhebezug nach
    Abs 4, nicht für die Kürzung bei Unfähigkeit (Abs 3).
    @key 10000344/p15/abs5 -/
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

/-- § 17 Abs 3: Witwenversorgungsbezug, 60 v.H. der laufenden Entschädigung.
    @key 10000344/p17/abs3 -/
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

/-- Ab wann gebührt eine Leistung, wenn der Antrag später als sechs Monate nach `beginn` kommt: der dem Antrag folgende
    Monatserste; sonst `beginn`. `none`: offen, weil ein freies Fristende nicht sicher rückt, oder vor 2004 (`beginn`). -/
def ooeBmbezg_gebuehrtAb (beginn antrag : AustrianLawLean.Grundlagen.Datum) : Option AustrianLawLean.Grundlagen.Datum :=
  if AustrianLawLean.Grundlagen.Datum.lt beginn ⟨2004, 1, 1⟩ then none
  else match AustrianLawLean.Grundlagen.Fristende.rechtzeitigAvgOderArt5 (AustrianLawLean.Grundlagen.Datum.plusMonate beginn 6) antrag with
    | .ja => some beginn
    | .nein => some (AustrianLawLean.Grundlagen.Datum.plusMonate ⟨antrag.jahr, antrag.monat, 1⟩ 1)
    | .offen => none

/-- § 15 Abs 2: Beginn der laufenden Entschädigung bei Anfallstag `anfall` (§ 15 Abs 1, ein Monatserster) und Antrag `antrag`.
    Ein Antrag vor dem Anfallstag ist nicht spät.
    @key 10000344/p15/abs2 -/
def ooeBmbezg_entschaedigungAb (anfall antrag : AustrianLawLean.Grundlagen.Datum) : Option AustrianLawLean.Grundlagen.Datum :=
  ooeBmbezg_gebuehrtAb anfall antrag

/-- § 17 Abs 4: Beginn des Versorgungsbezugs bei Tod am `tod` und Antrag am `antrag`: der dem Ableben folgende Monatserste,
    bei einem Antrag später als sechs Monate danach der dem Antrag folgende Monatserste. Antrag vor dem Ableben: `none`.
    @key 10000344/p17/abs4 -/
def ooeBmbezg_versorgungAb (tod antrag : AustrianLawLean.Grundlagen.Datum) : Option AustrianLawLean.Grundlagen.Datum :=
  if AustrianLawLean.Grundlagen.Datum.lt antrag tod then none
  else ooeBmbezg_gebuehrtAb (AustrianLawLean.Grundlagen.Datum.plusMonate ⟨tod.jahr, tod.monat, 1⟩ 1) antrag

/-- Antrag am 1. Juli 2027 (sechs Monate nach dem Anfallstag 1. Jänner) wahrt den Beginn, am 2. Juli beginnt die Leistung erst
    am 1. August. Bei Tod am 15. Februar 2027 läuft die Frist ab dem 1. März. -/
theorem ooeBmbezg_antrag_sechs_monate :
    ooeBmbezg_entschaedigungAb ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = some ⟨2027, 1, 1⟩ ∧
    ooeBmbezg_entschaedigungAb ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = some ⟨2027, 8, 1⟩ ∧
    ooeBmbezg_versorgungAb ⟨2027, 2, 15⟩ ⟨2027, 9, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    ooeBmbezg_versorgungAb ⟨2027, 2, 15⟩ ⟨2027, 9, 2⟩ = some ⟨2027, 10, 1⟩ ∧
    ooeBmbezg_versorgungAb ⟨2027, 2, 15⟩ ⟨2027, 2, 14⟩ = none := by decide +kernel

/-- § 19 mit § 40 PG 1965: Ist die rückständige Leistung, die am `entstanden` entstanden ist, am `stichtag` verjährt (ohne
    Hemmung und Unterbrechung, sonst siehe `gehemmtOderUnterbrochen`)? `ja`: verjährt. Fällt das Ende auf einen freien Tag, ist
    der Zwischenraum offen. Solange eine Hemmung oder Unterbrechung nicht ausgeschlossen ist, gibt es kein `ja`.
    @key 10000344/p19 -/
def ooeBmbezg_verjaehrt (entstanden stichtag : AustrianLawLean.Grundlagen.Datum)
    (gehemmtOderUnterbrochen : AustrianLawLean.Grundlagen.Wertung.Wertung) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if entstanden.jahr < 2000 || AustrianLawLean.Grundlagen.Datum.lt stichtag entstanden then .offen
  else
    let ende := AustrianLawLean.Grundlagen.Datum.plusJahre entstanden 3
    let r := AustrianLawLean.Grundlagen.Fristende.Regel.ende AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
      (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ende.toTag
    match (AustrianLawLean.Grundlagen.Fristende.Ende.aus ende.toTag r.spaet).rechtzeitig stichtag.toTag with
    | .ja => .nein
    | .nein => if gehemmtOderUnterbrochen = .nein then .ja else .offen
    | .offen => .offen

/-- Leistung vom 2. März 2027: das rechnerische Ende ist Samstag, der 2. März 2030. Dann ist nicht verjährt, am 4. März (Montag)
    offen, am 5. März ohne Hemmung verjährt, mit möglicher Hemmung offen. -/
theorem ooeBmbezg_verjaehrung_drei_jahre :
    ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2030, 3, 2⟩ .nein = .nein ∧ ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2030, 3, 4⟩ .nein = .offen ∧
    ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2030, 3, 5⟩ .nein = .ja ∧ ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2030, 3, 5⟩ .offen = .offen := by
  decide +kernel

/-- § 6 Abs 1: Beitrag des Bürgermeisters von 10 v.H. des Amtsbezuges und der Sonderzahlungen (`summeCent`).
    @key 10000344/p6/abs1 -/
def beitragBuergermeisterCent (summeCent : Nat) : Geld :=
  anteil summeCent 1000

/-- § 29 Abs 1: Beitrag der verbandsangehörigen Gemeinde von 25 v.H. des Amtsbezuges und der Sonderzahlungen. Ein Ruhen des
    Amtsbezuges bleibt außer Betracht (§ 29 Abs 1 Satz 2): `summeCent` ist der gebührende Betrag ohne Rücksicht darauf, er kann
    also von der Grundlage des § 6 Abs 1 abweichen.
    @key 10000344/p29/abs1 -/
def beitragGemeindeCent (summeCent : Nat) : Geld :=
  anteil summeCent 2500

example : beitragBuergermeisterCent 100000 = .cent 10000 ∧ beitragGemeindeCent 100000 = .cent 25000 ∧
    beitragGemeindeCent 100001 = .rundungOffen := by
  decide

/-! ## Grenzfälle -/

example : lebensmonat 2005 0 = none ∧
    ooeBmbezg_gebuehrtAb ⟨2004, 1, 1⟩ ⟨2004, 1, 1⟩ = some ⟨2004, 1, 1⟩ ∧
    ooeBmbezg_gebuehrtAb ⟨2003, 12, 31⟩ ⟨2004, 1, 1⟩ = none ∧
    ooeBmbezg_versorgungAb ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ = some ⟨2027, 3, 1⟩ := by decide +kernel

example : ooeBmbezg_verjaehrt ⟨2000, 1, 3⟩ ⟨2000, 6, 1⟩ .nein = .nein ∧
    ooeBmbezg_verjaehrt ⟨1999, 1, 4⟩ ⟨1999, 6, 1⟩ .nein = .offen ∧
    ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2027, 2, 1⟩ .nein = .offen ∧
    ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ .nein = .nein ∧
    ooeBmbezg_verjaehrt ⟨2027, 3, 2⟩ ⟨2030, 3, 4⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.OoeBMBezG.Pension
