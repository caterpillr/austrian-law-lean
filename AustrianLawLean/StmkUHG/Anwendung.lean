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
den Gerichtsvorbehalt (Abs 4); ab 1. Januar 2014 steht er nicht mehr im Gesetz. Der Strafrahmen selbst (3 500, 15 000,
35 000 Euro) ist in beiden Fassungen gleich. Nach § 1 Abs 2 VStG richtet sich die Strafe nach dem Recht zur Zeit der Tat,
außer das Recht zur Zeit der Entscheidung ist in seiner Gesamtauswirkung günstiger. Hier ändert das nichts: Der einzige
Unterschied ist der Gerichtsvorbehalt, und der begünstigt den Täter nur, solange er gilt.

## Rechtsprechung

Keine Entscheidung zu § 15 oder § 17 Stmk. UHG gefunden (siehe Umwelthaftung/Anwendung.lean). Der VwGH
1Ra 2018/07/0453 (28. Mai 2020, ECLI:AT:VWGH:2020:RA2018070453.L00) betrifft die Anordnungen nach §§ 5 bis 7.

## Befunde

* Die Tatfrage (gerichtlich strafbar) und die Rechtsfrage (gilt der Vorbehalt?) sind getrennt. Für Taten bis 2013 gilt der
  Vorbehalt nach § 15 Abs 4 (Fassung 2012). Ab 2014 steht er nicht mehr im Gesetz; ob der allgemeine Vorbehalt des § 22
  Abs 1 VStG gilt, ist eine offene Lesart (Entfall als „anderes Bestimmen“?), deshalb `lesart` als Eingabe.
  Eine gerichtlich strafbare Auskunftsverletzung nach 2014 ist bei `lesart = offen` daher `offen`.
* Die Duldungspflicht (§ 5 Abs 5, § 6 Abs 4, § 7 Abs 4 Bgld.-Muster) hat im Stmk. UHG keine Strafdrohung in § 15: `nichtGeregelt`.
* Die Grenze des Inkrafttretens liegt beim 11. Februar 2010: Eine Emission am 10. Februar 2010 ist ausgeschlossen,
  am 11. Februar 2010 nicht durch Z 1 (Grenzbeispiel unten).

## Nicht modelliert

* Anlage 1 Z 15 (Tätigkeiten, die erst ab 24. Juni 2011 gelten): die Grenze für diese Tätigkeit ist im Modul nicht
  eingebaut; ein Schaden aus dieser Tätigkeit vor dem 24. Juni 2011 ist nicht gesondert geprüft.
* § 2 bis § 12, § 14, § 17a, Anlage 1 bis 4: siehe Dateikopf des gemeinsamen Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkUHG.Anwendung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Umwelthaftung

/-- § 18 Stmk. UHG: Tag des Inkrafttretens (11. Februar 2010, Text). -/
def inkrafttreten : Datum := ⟨2010, 2, 11⟩

/-- § 17 Stmk. UHG: ist das Gesetz für diesen Zeitfall anzuwenden? -/
def anwendung (f : Zeitfall) : Anwendung := Umwelthaftung.anwendung inkrafttreten f

/-- Gilt der Vorbehalt des § 15 Abs 4 (bis 2013, Fassung 2012) bzw. im Ergebnis der § 22 Abs 1 VStG? Für Taten vor
    dem 1. Jänner 2014 gilt der Vorbehalt (`ja`); danach hängt es an der Lesart `lesart`. Tat-Zeit ist der Tag der
    Pflichtverletzung (Lesart). -/
def vorbehaltGilt (tat : Datum) (lesart : Wertung) : Wertung :=
  if Datum.lt tat ⟨2014, 1, 1⟩ then .ja else lesart

/-- § 15 Abs 1 bis 3 Stmk. UHG. `gerichtlich` ist die Tatfrage, `lesart` die Rechtsfrage nach 2014. Eine Duldung hat
    im Stmk. UHG keine Strafdrohung: `nichtGeregelt`, nicht „nein“. -/
def strafe (f : Zeitfall) (p : Pflicht) (tat : Datum) (gerichtlich lesart : Wertung) : Strafe :=
  if p = .duldung then
    match (anwendung f).wertung with
    | .nein => .keineNachDiesemGesetz
    | _ => .nichtGeregelt
  else
    strafeMitGericht (anwendung f) p (AustrianLawLean.Grundlagen.Wertung.Wertung.und gerichtlich (vorbehaltGilt tat lesart))

/-! ## Beispiele -/

private def pruef : Datum := ⟨2026, 12, 29⟩

/-- Grenze am Inkrafttreten: 10. Februar 2010 ausgeschlossen, 11. Februar 2010 nicht durch Z 1. -/
example : anwendung ⟨⟨2010, 2, 10⟩, none, .offen, pruef⟩ = .nichtVorInkraft := by decide
example : anwendung ⟨⟨2010, 2, 11⟩, none, .offen, pruef⟩ = .offen := by decide

/-- Eine Tätigkeit, die im Dezember 2009 unzweifelhaft endete, und eine Emission am 1. März 2010: Z 2 schließt aus. -/
example : anwendung ⟨⟨2010, 3, 1⟩, some ⟨2009, 12, 31⟩, .ja, pruef⟩ = .nichtTaetigkeitVorInkraftBeendet := by decide

/-- Tat 2015, Vorbehalt nach 2014 offen (Lesart): gerichtlich strafbar, daher offen. -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft ⟨2015, 6, 2⟩ .ja .offen = .offen := by decide

/-- Tat 2015, nicht gerichtlich strafbar: Auskunftsverletzung bis 15 000 Euro. -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft ⟨2015, 6, 2⟩ .nein .offen = .bisZu 15000 := by decide

/-- Tat 2015, gerichtlich strafbar, Vorbehalt nach 2014 verneint: bis 15 000 Euro. -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft ⟨2015, 6, 2⟩ .ja .nein = .bisZu 15000 := by decide

/-- Tat 2012: der Vorbehalt des § 15 Abs 4 (Fassung 2012) gilt, gerichtlich strafbar: keine Strafe nach diesem Gesetz. -/
example : strafe ⟨⟨2010, 6, 1⟩, some ⟨2010, 5, 1⟩, .nein, pruef⟩ .auskunft ⟨2012, 6, 1⟩ .ja .nein = .keineGerichtsvorbehalt := by decide

/-- Grenze 1. Jänner 2014: Tat am 31. Dezember 2013 mit Vorbehalt, am 1. Jänner 2014 nicht mehr (Lesart `nein`). -/
example : strafe ⟨⟨2010, 6, 1⟩, some ⟨2010, 5, 1⟩, .nein, pruef⟩ .auskunft ⟨2013, 12, 31⟩ .ja .nein = .keineGerichtsvorbehalt := by decide
example : strafe ⟨⟨2010, 6, 1⟩, some ⟨2010, 5, 1⟩, .nein, pruef⟩ .auskunft ⟨2014, 1, 1⟩ .ja .nein = .bisZu 15000 := by decide

/-- Duldung: im Stmk. UHG keine Strafdrohung, also „nicht geregelt“ (nicht „nein“). -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .duldung ⟨2015, 6, 2⟩ .nein .nein = .nichtGeregelt := by decide

/-- Grenze 30 Jahre, Stmk: Emission am 11. Februar 2010; am 11. Februar 2040 noch nicht, am 12. Februar 2040 ausgeschlossen. -/
example : anwendung ⟨⟨2010, 2, 11⟩, none, .offen, ⟨2040, 2, 11⟩⟩ = .offen := by decide
example : anwendung ⟨⟨2010, 2, 11⟩, none, .offen, ⟨2040, 2, 12⟩⟩ = .nichtNach30Jahren := by decide

/-- Bei Nichtanwendung gibt es keine Strafe nach diesem Gesetz. -/
example : strafe ⟨⟨2010, 2, 10⟩, none, .offen, pruef⟩ .vermeidung ⟨2015, 6, 2⟩ .offen .offen = .keineNachDiesemGesetz := by decide

end AustrianLawLean.StmkUHG.Anwendung
