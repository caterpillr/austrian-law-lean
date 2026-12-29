import AustrianLawLean.Umwelthaftung.Anwendung

/-!
# Stmk. UHG: zeitlicher Anwendungsbereich und Strafbestimmungen (§ 15, § 17)

Steiermärkisches Umwelthaftungsgesetz (Stmk. UHG), Gesetzesnummer 20000137, RIS, Landesrecht Steiermark,
Fassung vom 29. Dezember 2026. Stammfassung LGBl. Nr. 10/2010. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich aus der geltenden Fassung):
* § 18 (`LST40002155`, seit 11. Februar 2010): „Dieses Gesetz tritt mit Ausnahme der Anlage 1 Z 15 mit dem der
  Kundmachung folgenden Tag, das ist der 11. Februar 2010, in Kraft.“
* § 17 (`LST40002154`, seit 11. Februar 2010): „Dieses Gesetz ist nicht anzuwenden:“ mit den Ausschlüssen 1 bis 3
  (Wortlaut wie im gemeinsamen Modul).
* § 15 Abs 4 in der Fassung 2012 (`LST40002152`, bis 31. Dezember 2013): „Eine Übertretung nach Abs. 1 bis 3 ist nicht
  zu bestrafen, wenn sie den Tatbestand einer gerichtlich strafbaren Handlung erfüllt.“ Die geltende Fassung hat
  keinen Abs 4 mehr.
* § 19 Abs 1 (`LST40025285`, seit 1. Jänner 2014): „der Entfall der §§ 13 und 15 Abs. 4 durch die Novelle LGBl. Nr. 87/2013 treten mit 1. Jänner 2014 in Kraft“.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Inkrafttreten: 11. Februar 2010 (§ 18, Text). Anlage 1 Z 15 gilt erst ab 24. Juni 2011; die Tätigkeiten dieser
Ziffer sind im Modul nicht abgebildet (siehe Nicht modelliert). Die Strafbestimmung § 15 hatte bis 31. Dezember 2013
den Gerichtsvorbehalt (Abs 4); ab 1. Jänner 2014 steht er nicht mehr im Gesetz. Seither gilt der Vorbehalt des § 22 Abs 1 VStG
(`NOR40147707`): „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar,
wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ Das Stmk. UHG bestimmt nichts
anderes; der bloße Entfall eines gleichlaufenden Absatzes ist keine solche Bestimmung (Lesart nach dem Wortlaut; die Materialien zur Novelle
LGBl. Nr. 87/2013 sind nicht gelesen). Für das Ergebnis ist der Tag der Tat damit ohne Bedeutung; der Strafrahmen (3 500, 15 000,
35 000 Euro) ist in beiden Fassungen gleich.

## Rechtsprechung

Keine Entscheidung zu § 15 oder § 17 Stmk. UHG gefunden (siehe Umwelthaftung/Anwendung.lean). Der VwGH
Ra 2018/07/0453 (28. Mai 2020, ECLI:AT:VWGH:2020:RA2018070453.L00) betrifft die Anordnungen nach §§ 5 bis 7.

## Befunde

* Der Gerichtsvorbehalt gilt durchgehend: bis 2013 nach § 15 Abs 4 (Fassung 2012), seit 2014 nach § 22 Abs 1 VStG. Nach dieser Lesart des Wortlauts hat der
  Entfall des § 15 Abs 4 am Ergebnis nichts geändert.
* § 15 Stmk. UHG droht für die Verletzung von Duldungspflichten keine Strafe an (anders als § 14 Abs 1 Z 2 Bgld. UHG): `nichtGeregelt`.
* Die Grenze des Inkrafttretens liegt beim 11. Februar 2010: Eine Emission am 10. Februar 2010 ist ausgeschlossen,
  am 11. Februar 2010 nicht durch Z 1 (Grenzbeispiel unten).

## Nicht modelliert

* Anlage 1 Z 15 (Tätigkeiten, die erst ab 24. Juni 2011 gelten): die Grenze für diese Tätigkeit ist im Modul nicht
  eingebaut; ein Schaden aus dieser Tätigkeit vor dem 24. Juni 2011 ist nicht gesondert geprüft.
* § 2 bis § 12, § 14, § 17a, Anlage 1 bis 4: siehe Dateikopf des gemeinsamen Moduls.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 15, 17 bis 19 Stmk. Umwelthaftungsgesetz (zeitlicher Anwendungsbereich, Strafrahmen, Gerichtsvorbehalt) | `StmkUHG.Anwendung.stmk_vor_inkrafttreten_keine_strafe`

namespace AustrianLawLean.StmkUHG.Anwendung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Umwelthaftung

/-- § 18 Stmk. UHG: Tag des Inkrafttretens (11. Februar 2010, Text). -/
def inkrafttreten : Datum := ⟨2010, 2, 11⟩

/-- § 17 Stmk. UHG: die zeitlichen Ausschlüsse für diesen Zeitfall (nicht, ob das Gesetz sonst anwendbar ist). -/
def anwendung (f : Zeitfall) : Anwendung := Umwelthaftung.anwendung inkrafttreten f

/-- § 15 Abs 1 bis 3 Stmk. UHG mit dem Gerichtsvorbehalt: bis 31. Dezember 2013 nach § 15 Abs 4, seither nach § 22 Abs 1 VStG (das Gesetz
    bestimmt nichts anderes). `gerichtlich` ist die Tatfrage, ob die Tat den Tatbestand einer gerichtlich strafbaren Handlung bildet. Eine
    Duldung hat im Stmk. UHG keine Strafdrohung: `nichtGeregelt`, nicht „nein“. -/
def strafe (f : Zeitfall) (p : Pflicht) (gerichtlich : Wertung) : Strafe :=
  if p = .duldung then
    match (anwendung f).zeitlich with
    | .nein => .keineNachDiesemGesetz
    | _ => .nichtGeregelt
  else
    strafeMitGericht (anwendung f) p gerichtlich

/-- § 17 Z 1 Stmk. UHG: Für eine Emission vor dem Inkrafttreten gibt es nach diesem Gesetz keine Strafe, was auch immer sonst
    vorliegt. -/
theorem stmk_vor_inkrafttreten_keine_strafe (f : Zeitfall) (p : Pflicht) (g : Wertung)
    (h : Datum.lt f.emission inkrafttreten = true) : strafe f p g = .keineNachDiesemGesetz := by
  have ha : (anwendung f).zeitlich = .nein := by
    simp [anwendung, Umwelthaftung.anwendung, h, Umwelthaftung.Anwendung.zeitlich]
  cases p <;> simp [strafe, ha, strafeMitGericht]

/-! ## Beispiele -/

private def pruef : Datum := ⟨2026, 12, 29⟩

/-- Grenze am Inkrafttreten: 10. Februar 2010 ausgeschlossen, 11. Februar 2010 nicht durch Z 1. -/
example : anwendung ⟨⟨2010, 2, 10⟩, none, .offen, pruef⟩ = .nichtVorInkraft := by decide
example : anwendung ⟨⟨2010, 2, 11⟩, none, .offen, pruef⟩ = .offen := by decide

/-- Eine Tätigkeit, die im Dezember 2009 unzweifelhaft endete, und eine Emission am 1. März 2010: Z 2 schließt aus. -/
example : anwendung ⟨⟨2010, 3, 1⟩, some ⟨2009, 12, 31⟩, .ja, pruef⟩ = .nichtTaetigkeitVorInkraftBeendet := by decide

/-- Gerichtlich strafbar: keine Verwaltungsstrafe (§ 22 Abs 1 VStG). -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft .ja = .keineGerichtsvorbehalt := by decide

/-- Nicht gerichtlich strafbar: Auskunftsverletzung bis 15 000 Euro. -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft .nein = .rahmenBisZu 15000 := by decide

/-- Nicht festgestellt, ob gerichtlich strafbar: offen. -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft .offen = .offen := by decide

/-- Duldung: im Stmk. UHG keine Strafdrohung, also „nicht geregelt“ (nicht „nein“). -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .duldung .nein = .nichtGeregelt := by decide

/-- Grenze 30 Jahre, Stmk: Emission am 11. Februar 2010; am 11. Februar 2040 noch nicht, am 12. Februar 2040 ausgeschlossen. -/
example : anwendung ⟨⟨2010, 2, 11⟩, none, .offen, ⟨2040, 2, 11⟩⟩ = .offen := by decide
example : anwendung ⟨⟨2010, 2, 11⟩, none, .offen, ⟨2040, 2, 12⟩⟩ = .nichtNach30Jahren := by decide

/-- Bei Nichtanwendung gibt es keine Strafe nach diesem Gesetz. -/
example : strafe ⟨⟨2010, 2, 10⟩, none, .offen, pruef⟩ .vermeidung .offen = .keineNachDiesemGesetz := by decide

example : strafe ⟨⟨2005, 6, 1⟩, none, .offen, pruef⟩ .duldung .ja = .keineNachDiesemGesetz :=
  stmk_vor_inkrafttreten_keine_strafe _ _ _ (by decide)

end AustrianLawLean.StmkUHG.Anwendung
