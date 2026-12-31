import AustrianLawLean.OoeAbgG.Strafen
import AustrianLawLean.TirAbgG.Strafen
import AustrianLawLean.NOeWVTriesting.Gebuehren
import AustrianLawLean.NOeWVTriesting.Strafen

/-!
# Fragen: Strafen und Gebühren bei Landesabgaben (Oberösterreich, Tirol, Triestingtal-Wasserverband)

Beispielfragen an die Module `OoeAbgG.Strafen`, `TirAbgG.Strafen`, `NOeWVTriesting.Gebuehren` und `NOeWVTriesting.Strafen`.
Die Antworten gelten im Modell, in der Fassung vom 29. Dezember 2026; Beträge in Cent, die Eingaben sind Tatsachen des Einzelfalls.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesabgaben

open AustrianLawLean.OoeAbgG.Strafen (sonstigeAbgabe)
open AustrianLawLean.TirAbgG.Strafen (verkuerzungBewirkt)
open AustrianLawLean.NOeWVTriesting.Gebuehren AustrianLawLean.NOeWVTriesting.Strafen

/-- **Frage:** Sie haben in Oberösterreich vorsätzlich 20.000 Euro Landesabgabe verkürzt. Darf die Geldstrafe 40.000 Euro betragen?
    **Antwort:** Ja, das ist das Zweifache des verkürzten Betrags (§ 10 Oö. Abgabengesetz). Die Obergrenze von 50.000 Euro gilt zusätzlich: Bei einer Verkürzung von 60.000 Euro bleibt es bei 50.000 Euro Höchstmaß. -/
theorem frage_ooe_hinterziehung_hoechstmass :
    AustrianLawLean.OoeAbgG.Strafen.hoechstbetrag .hinterziehung 2000000 = 4000000 ∧
      AustrianLawLean.OoeAbgG.Strafen.hoechstbetrag .hinterziehung 6000000 = 5000000 := by
  decide

/-- **Frage:** Sie müssen in Oberösterreich eine selbst zu berechnende Gemeindeabgabe zahlen. Sie zahlen absichtlich erst am sechsten Tag nach Fälligkeit, ohne vorher die Höhe bekanntgegeben zu haben. Sind Sie strafbar?
    **Antwort:** Ja, wenn der fünfte Tag ein Werktag war. Fällt der fünfte Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist die Antwort offen, bis der nächste Werktag vorbei ist (§ 12 Abs 1 Oö. Abgabengesetz). Ohne Vorsatz gibt es keine Strafe nach dieser Vorschrift. -/
theorem frage_ooe_zahlungstermin :
    AustrianLawLean.OoeAbgG.Strafen.sonstigeAbgabe false true false .ja 6 false 0 = .ja ∧
      AustrianLawLean.OoeAbgG.Strafen.sonstigeAbgabe false true false .ja 6 true 2 = .offen ∧
      AustrianLawLean.OoeAbgG.Strafen.sonstigeAbgabe false true false .nein 6 false 0 = .nein := by
  decide

/-- **Frage:** In Tirol haben Sie vorsätzlich 30.000 Euro Abgaben verkürzt. Darf die Geldstrafe 60.000 Euro betragen?
    **Antwort:** Nein. Das Höchstmaß ist 50.000 Euro (§ 7 Abs 1 Tiroler Abgabengesetz). -/
theorem frage_tirol_hinterziehung_nein :
    AustrianLawLean.TirAbgG.Strafen.hoechstbetrag .hinterziehung 3000000 = 5000000 ∧
      AustrianLawLean.TirAbgG.Strafen.hoechstbetrag .hinterziehung 3000000 ≠ 6000000 := by
  decide

/-- **Frage:** Eine Tiroler Gemeinde hat Ihnen eine Gemeindeabgabe nachgesehen. Gilt das als Verkürzung?
    **Antwort:** Ja, ein Verzicht oder eine Nachsicht ist eine Verkürzung (§ 7 Abs 2 lit c Tiroler Abgabengesetz). Ein Zahlungsaufschub, den die Vorschriften erlauben, ist dagegen keine Verkürzung (§ 7 Abs 2 lit b, „den Abgabenvorschriften zuwider“). Strafbar ist eine Verkürzung erst, wenn auch eine Pflicht verletzt wurde und Vorsatz oder Fahrlässigkeit vorliegt (§§ 7 und 8). -/
theorem frage_tirol_nachsicht :
    verkuerzungBewirkt false true true false true = true ∧ verkuerzungBewirkt false true false false false = false := by
  decide

/-- **Frage:** Niederösterreich: Ein Wasserverband im Triestingtal verlangt für einen Wasserzähler mit 25 m³/h Durchfluss 1,80 Euro je m³/h. Ist das zulässig, und was ist die Gebühr im Jahr?
    **Antwort:** Der Mindestbetrag ist eingehalten: 1,80 Euro je m³/h ist der gesetzliche Mindestbetrag (§ 24 Abs 2 des Gesetzes über den Verband). Bei einem Zähler mit 25 m³/h sind das 45 Euro im Jahr. Ob der Betrag insgesamt zulässig ist, entscheidet auch die Grenze, dass der Jahresertrag der Bereitstellungsgebühren höchstens 25 % des Jahresaufwands ausmacht; die prüft das Modell nicht. -/
theorem frage_triesting_bereitstellung :
    bereitstellungsgebuehr true 250 180 = some 4500 ∧ mindestbetragEingehalten 180 = true := by
  decide

/-- **Frage:** Eine Wohnhausanlage mit vier Wohnungen soll in Niederösterreich im Triestingtal angeschlossen werden. Die Tarifpost für den kleinsten Anschluss beträgt 3.000 Euro. Wie hoch ist die Anschlussgebühr?
    **Antwort:** Die Anschlussgebühr beträgt 6.000 Euro: die erste Wohnung 3.000 Euro, jede weitere ein Drittel davon, also 1.000 Euro (§ 21 Abs 5). -/
theorem frage_triesting_wohnhausanlage :
    wohnhausanlage 300000 4 = some 600000 := by
  decide

/-- **Frage:** Sie haben in Niederösterreich im Triestingtal eine Änderung der Wohneinheiten erst nach 15 Tagen gemeldet. Ist die Frist versäumt?
    **Antwort:** Ja, wenn der 14. Tag ein Werktag war und die Frist nicht verlängert wurde; fiel er auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist es bis zum nächsten Werktag offen (§ 29 Abs 1 und 3). Strafbar ist das, wenn Sie als Liegenschaftseigentümer ein Verschulden trifft und die Tat nicht gerichtlich strafbar ist (§ 33 lit c des Gesetzes über den Verband). -/
theorem frage_triesting_anzeige :
    AustrianLawLean.NOeWVTriesting.Strafen.anzeigeVerpasst 15 false 0 false = .ja ∧
      AustrianLawLean.NOeWVTriesting.Strafen.anzeigeVerpasst 15 true 1 false = .offen := by
  decide

end AustrianLawLean.Fragen.Landesabgaben
