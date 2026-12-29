import AustrianLawLean.Umwelthaftung.Anwendung

/-!
# Bgld. UHG: zeitlicher Anwendungsbereich und Strafbestimmungen (§ 14, § 16 Abs 2)

Burgenländisches Umwelthaftungsgesetz (Bgld. UHG), Gesetzesnummer 20000761, RIS, Landesrecht Burgenland,
Fassung vom 29. Dezember 2026. Stammfassung LGBl. Nr. 5/2010 (‚Gesetz vom 29. Oktober 2009‘). Quelle: RIS,
CC BY 4.0.

Zitate (wörtlich aus der geltenden Fassung):
* § 16 Abs 1 (`LBG40020783`, Fassung seit 10. April 2019): „Dieses Gesetz tritt mit dem auf die Kundmachung folgenden
  Tag in Kraft, soweit nicht die folgenden Absätze Abweichendes regeln.“
* § 16 Abs 2 Z 1 (gleicher Wortlaut wie im gemeinsamen Modul): „die vor dem Inkrafttreten dieses Gesetzes
  stattgefunden haben“; Z 2: „sofern sie auf eine Tätigkeit zurückzuführen sind, die unzweifelhaft vor dem
  Inkrafttreten dieses Gesetzes beendet war“; Z 3: „mehr als 30 Jahre vergangen sind“.
* § 14 Abs 4 (`LBG40015792`, Fassung seit 1. Jänner 2014): „Eine Übertretung nach Abs. 1 bis 3 ist nicht zu bestrafen,
  wenn sie den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung erfüllt.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Inkrafttreten: 12. Jänner 2010 (Annahme: das RIS gibt für die Stammfassung ‚seit 2010-01-12‘ an; das
Kundmachungsdatum steht im Auszug nicht, § 16 Abs 1 verlangt den Tag nach der Kundmachung). Die Fassung 2010 bis
2013 (`LBG40009891`, `LBG40009889`) und die Fassung ab 2014 (`LBG40015793`, `LBG40015792`) stimmen in § 16 Abs 2 und in
den Strafrahmen überein; der Gerichtsvorbehalt des § 14 Abs 4 ist nach der Lesart in der Sache gleich (2014 nur genauer gefasst:
„in die Zuständigkeit der ordentlichen Gerichte fallenden“). Das Modell gilt deshalb für alle Fassungen, die das
RIS für Schäden nach 2010 führt. Für Schäden aus Emissionen vor dem Inkrafttreten gilt das Gesetz nicht
(`anwendung`).

## Rechtsprechung

Die Abfrage nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz zu diesem Gesetz (Stand der Suche in
`Umwelthaftung/Anwendung.lean`, Abschnitt Rechtsprechung).

## Befunde

* Die Klausel des § 14 Abs 4 (`strafe`) nimmt die Strafe nur weg, wenn die gerichtliche Strafbarkeit feststeht;
  ist sie offen, bleibt die Verwaltungsstrafe offen (Beispiele unten).
* Der Tag des Inkrafttretens (`inkrafttreten`) setzt für Schäden die Grenze: Emissionen am 11. Jänner 2010 sind
  ausgeschlossen, am 12. Jänner 2010 nicht durch Z 1 (Grenzbeispiel unten).

## Nicht modelliert

* § 16 Abs 1, zweiter Satz, und Abs 3 (Fassungen 2013 und 2014): Inkrafttreten einzelner Änderungen, nicht gemessen.
* § 14 Abs 1 bis 3 (Strafhöhen) über `Umwelthaftung.hoechstbetrag` gemeinsam mit dem Stmk. UHG; die Beträge der
  Fassung 2012 stimmen mit denen ab 2014 überein (RIS-Seiten).
* § 2 bis § 12, Anhang 1 bis 4: siehe Dateikopf des gemeinsamen Moduls.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 14 und 16 Bgld. Umwelthaftungsgesetz (zeitlicher Anwendungsbereich, Strafrahmen, Gerichtsvorbehalt) | `BgldUHG.Anwendung.bgld_vor_inkrafttreten_keine_strafe`

namespace AustrianLawLean.BgldUHG.Anwendung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Umwelthaftung

/-- § 16 Abs 1 Bgld. UHG: Tag des Inkrafttretens (RIS: 12. Jänner 2010, Annahme siehe Geltungsbeginn). -/
def inkrafttreten : Datum := ⟨2010, 1, 12⟩

/-- § 16 Abs 2 Bgld. UHG: die zeitlichen Ausschlüsse für diesen Zeitfall (nicht, ob das Gesetz sonst anwendbar ist). -/
def anwendung (f : Zeitfall) : Anwendung := Umwelthaftung.anwendung inkrafttreten f

/-- § 14 Abs 1 bis 4 Bgld. UHG: Strafe für die Pflicht, mit dem Gerichtsvorbehalt des Abs 4 (`gericht`). -/
def strafe (f : Zeitfall) (p : Pflicht) (gericht : Wertung) : Strafe :=
  strafeMitGericht (anwendung f) p gericht

/-- § 16 Abs 2 Z 1 Bgld. UHG: Für eine Emission vor dem Inkrafttreten gibt es nach diesem Gesetz keine Strafe, was auch immer sonst
    vorliegt. -/
theorem bgld_vor_inkrafttreten_keine_strafe (f : Zeitfall) (p : Pflicht) (g : Wertung)
    (h : Datum.lt f.emission inkrafttreten = true) : strafe f p g = .keineNachDiesemGesetz := by
  simp [strafe, anwendung, Umwelthaftung.anwendung, h, strafeMitGericht, Umwelthaftung.Anwendung.zeitlich]

/-! ## Beispiele -/

private def pruef : Datum := ⟨2026, 12, 29⟩

/-- Grenze am Inkrafttreten: 11. Jänner 2010 ist ausgeschlossen, 12. Jänner 2010 nicht durch Z 1. -/
example : anwendung ⟨⟨2010, 1, 11⟩, none, .offen, pruef⟩ = .nichtVorInkraft := by decide
example : anwendung ⟨⟨2010, 1, 12⟩, none, .offen, pruef⟩ = .offen := by decide

/-- Eine Anlage, die Ende 2009 stillgelegt und nicht unzweifelhaft beendet war, bleibt im Anwendungsbereich. -/
example : anwendung ⟨⟨2015, 6, 1⟩, some ⟨2009, 12, 31⟩, .nein, pruef⟩ = .zeitlichNichtAusgeschlossen := by decide

/-- Eine Anlage, die Ende 2009 unzweifelhaft beendet war, und eine Emission 2015: Z 2 schließt aus. -/
example : anwendung ⟨⟨2015, 6, 1⟩, some ⟨2009, 12, 31⟩, .ja, pruef⟩ = .nichtTaetigkeitVorInkraftBeendet := by decide

/-- Gerichtsvorbehalt: `ja` nimmt die Strafe nach dem Gesetz weg, `offen` lässt sie offen (Befund). -/
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft .ja = .keineGerichtsvorbehalt := by decide
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft .offen = .offen := by decide
example : strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, pruef⟩ .auskunft .nein = .rahmenBisZu 15000 := by decide

/-- Fällt die Emission vor das Inkrafttreten, gibt es keine Strafe nach diesem Gesetz, auch wenn der
    Gerichtsvorbehalt offen ist. -/
example : strafe ⟨⟨2009, 6, 1⟩, none, .offen, pruef⟩ .vermeidung .offen = .keineNachDiesemGesetz := by decide

example : strafe ⟨⟨2005, 6, 1⟩, none, .offen, pruef⟩ .sanierung .ja = .keineNachDiesemGesetz :=
  bgld_vor_inkrafttreten_keine_strafe _ _ _ (by decide)

end AustrianLawLean.BgldUHG.Anwendung
