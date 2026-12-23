import AustrianLawLean.WrVG.Anmeldung
import AustrianLawLean.WrVG.Verfahren
import AustrianLawLean.WrVG.Zuverlaessigkeit
import AustrianLawLean.WrVG.Betrieb

/-!
# Fall: Das Grätzelfest des Vereins (fiktiver Fall)

## Sachverhalt

Ein Wiener Verein (‚Grätzelverein‘, ein fiktiver Verein) plant ein öffentliches Straßenfest im Freien auf einem Platz, für den die
Eignung als Veranstaltungsstätte nie festgestellt wurde. Beginn Samstag, 19. Juni 2027, Live-Band, geplant sind höchstens 280 Personen
gleichzeitig, die Lärmgrenzwerte des § 23 Abs 3 sollen eingehalten werden. Als veranstaltungsrechtliche Geschäftsführung kommt Person A
(eigenberechtigt, Wohnsitz in Wien, vor zwei Jahren wegen einer vorsätzlichen Körperverletzung zu vier Monaten Freiheitsstrafe verurteilt,
nicht getilgt) oder Person B (eigenberechtigt, Wohnsitz in Wien, nicht vorbestraft) in Frage. Das Fest soll um 22:15 Uhr enden.

Muss das Fest angemeldet oder angezeigt werden, bis wann, wer kann Geschäftsführer werden, ist das Ende um 22:15 Uhr zulässig und was droht,
wenn der Verein ein anmeldepflichtiges Fest ohne Anmeldung durchführt?

## Was der Fall zeigt

* **Anzeige statt Anmeldung (`faell_einstufung`):** 280 Personen liegen unter den 300 des § 4 Abs 1 Z 1, die Musik überschreitet die
  Grenzwerte nicht; es ist also nicht anmeldepflichtig, aber nach § 5 Z 1 anzuzeigen. Mit 300 Personen oder geplanter Pyrotechnik wäre es
  anmeldepflichtig (`variante_anmeldepflichtig`).
* **Eine Woche Vorlauf (`faell_anzeige_frist`):** Zurückgerechnet ist der letzte Tag der Frist des § 23 Abs 8 der 12. Juni 2027, ein Samstag.
  Die Anzeige am Freitag, 11. Juni, wahrt die Frist, eine am 12. Juni nach der Lesart des § 33 Abs 2 AVG nicht sicher (offen), eine am
  13. Juni nicht.
* **Der Verein braucht einen Geschäftsführer (`faell_geschaeftsfuehrer`):** Er ist keine natürliche Person (§ 7 Abs 1). Person A scheidet
  aus: Eine vorsätzliche Verurteilung zu mehr als drei Monaten Freiheitsstrafe, nicht getilgt, nimmt die Zuverlässigkeit (§ 6 Abs 3 Z 1); 
  § 9 Abs 1 spricht vom Ausschluss von der Durchführung; ob es für die
  Geschäftsführung eine Nachsicht gibt, ist hier nicht beantwortet. Bei Person B liegt kein Ausschlussgrund nach
  § 6 Abs 3 Z 1 und 2 vor, und die Voraussetzungen des § 6 Abs 2 sind erfüllt.
* **22:15 Uhr ist zu spät (`faell_sperrzeit`):** Im Freien müssen Veranstaltungen um 22 Uhr beendet sein (§ 24 Abs 1); die Übertretung der Sperrzeit ist
  mit bis zu 8 000 Euro bedroht (§ 43 Abs 2 Z 14); wen die Strafe trifft, sagt § 43 Abs 11 (bei bestellter Geschäftsführung diese).
* **Anmeldung im vollen Verfahren (`variante_anmeldepflichtig`):** Bei Anmeldepflicht entscheidet die Behörde binnen eines Monats nach Einlangen der
  vollständigen Anmeldung (§ 16 Abs 5); ohne Anmeldung drohen bis zu 8 000 Euro (§ 43 Abs 2 Z 6).

## Verwendete Normen

RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Wiener
Veranstaltungsgesetz 2020 §§ 1 bis 5 (`LWI40014294`, `LWI40014295`, `LWI40014296`, `LWI40017592`, `LWI40017593`), § 6 (`LWI40017594`), § 7
(`LWI40017595`), § 9 (`LWI40014302`), § 16 (`LWI40017615`), § 23 (`LWI40017603`), § 24 (`LWI40017604`), § 43 (`LWI40017621`).

## Nicht modelliert

* Ob das Straßenfest eine Genehmigung für die Straßenbenützung braucht (Straßenverkehrsrecht, Gebrauchsabgabe), ob eine Ausnahme nach § 2
  Abs 1 und 2 zutrifft und wie die Behörde im Einzelfall Auflagen setzt; Verschulden und Strafbemessung; Übergangsrecht (§ 47; die
  Eignung der Stätte wurde hier nie festgestellt, auch nicht nach altem Recht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Das Grätzelfest des Vereins (Wr. VG §§ 1 bis 7, 16, 23, 24, 43) | `faell_einstufung`, `faell_geschaeftsfuehrer`, `variante_anmeldepflichtig`

namespace AustrianLawLean.Faelle.Veranstaltung

open Grundlagen WrVG

/-- Das Fest: öffentlich, im Freien, Live-Musik, 280 Personen gleichzeitig, Eignung der Stätte nicht festgestellt, Lärmgrenzwerte
    werden eingehalten; keine Ausnahme nach § 2, kein besonderes Gefahrenpotenzial (angenommen, Wertungen). -/
def fest : Anmeldung.Veranstaltung :=
  { Anmeldung.Veranstaltung.muster with am := ⟨2027, 6, 19⟩, musikImFreienOderZelt := true, gleichzeitigGesamt := 280 }

/-- Teil 1: Das Fest ist nicht anmeldepflichtig, aber anzeigepflichtig (§ 5 Z 1). -/
theorem faell_einstufung :
    fest.oeffentlich = true ∧ fest.anmeldepflichtW = .nein ∧ fest.anzeigepflichtW = .ja := by
  decide

/-- Teil 2: Anzeige am 11. Juni 2027 wahrt eine Woche vor dem Beginn am 19. Juni, am Samstag, 12. Juni, ist offen, am 13. Juni nicht mehr. -/
theorem faell_anzeige_frist :
    Verfahren.rechtzeitigVorher Verfahren.vorlaufWoche ⟨2027, 6, 11⟩ ⟨2027, 6, 19⟩ = .ja ∧
    Verfahren.rechtzeitigVorher Verfahren.vorlaufWoche ⟨2027, 6, 12⟩ ⟨2027, 6, 19⟩ = .offen ∧
    Verfahren.rechtzeitigVorher Verfahren.vorlaufWoche ⟨2027, 6, 13⟩ ⟨2027, 6, 19⟩ = .nein := by
  decide

/-- Person A: eigenberechtigt, Wohnsitz in Wien, ohne Insolvenz; Verurteilung vor zwei Jahren: vorsätzlich, vier Monate Freiheitsstrafe,
    rechtskräftig, nicht getilgt. -/
def verurteilungA : Zuverlaessigkeit.Verurteilung := ⟨true, some ⟨4, 0⟩, none, true, true⟩

/-- Teil 3: Der Verein braucht einen Geschäftsführer; bei Person A liegt ein Ausschlussgrund vor, bei Person B nicht, und B erfüllt § 6
    Abs 2. -/
theorem faell_geschaeftsfuehrer :
    Zuverlaessigkeit.geschaeftsfuehrerNoetig ⟨2027, 5, 1⟩ false true true 1 = some true ∧
    Zuverlaessigkeit.ausschlussgrundGeschaeftsfuehrerW ⟨2027, 5, 1⟩ [verurteilungA] [] = .ja ∧
    Zuverlaessigkeit.ausschlussgrundGeschaeftsfuehrerW ⟨2027, 5, 1⟩ [] [] = .nein ∧
    Zuverlaessigkeit.persoenlichGeeignet ⟨2027, 5, 1⟩ ⟨true, true, false⟩ = some true := by
  decide

/-- Teil 4: Ein Ende um 22:15 Uhr hält die Sperrzeit im Freien (22 Uhr) nicht ein; 22:00 Uhr schon. Der Strafrahmen dafür reicht bis
    8 000 Euro; ist eine Geschäftsführung bestellt, trifft die Strafe nach § 43 Abs 11 sie (den Verein daneben nur bei Vorwissen oder
    mangelnder Sorgfalt). -/
theorem faell_sperrzeit :
    (Betrieb.sperrzeit ⟨2027, 6, 19⟩ .freies Betrieb.ohneSonderfall .samstag' .feiertagOderSonntag).bind
      (·.eingehalten (Uhrzeit.um 22 15)) = some false ∧
    (Betrieb.sperrzeit ⟨2027, 6, 19⟩ .freies Betrieb.ohneSonderfall .samstag' .feiertagOderSonntag).bind
      (·.eingehalten (Uhrzeit.um 22 0)) = some true ∧
    (Betrieb.hoechststrafe ⟨2027, 6, 19⟩ .sperrzeitMissachtet).map (·.geldstrafeEuro) = some 8000 := by
  decide

set_option maxRecDepth 100000 in
/-- Variante: 300 Personen oder geplante Pyrotechnik machen das Fest anmeldepflichtig; bei 300 Personen ist es nicht mehr anzeigepflichtig. Langt die
    vollständige Anmeldung am 1. Mai 2027 ein, entscheidet die Behörde bis 1. Juni 2027; ohne Anmeldung droht ein Strafrahmen bis 8 000
    Euro, bei bloß fehlender Anmeldung im vereinfachten Verfahren bis 4 000 Euro. -/
theorem variante_anmeldepflichtig :
    { fest with gleichzeitigGesamt := 300 }.anmeldepflichtW = .ja ∧ { fest with gleichzeitigGesamt := 300 }.anzeigepflichtW = .nein ∧
    { fest with feuerPyroLaserWaffen := true }.anmeldepflichtW = .ja ∧
    Verfahren.entscheidungsEnde .voll ⟨300, 300, 0⟩ ⟨2027, 5, 1⟩ = some (.am (Datum.toTag ⟨2027, 6, 1⟩)) ∧
    Betrieb.hoechststrafe ⟨2027, 6, 19⟩ .ohneAnmeldungVoll = some ⟨8000, 672⟩ ∧
    Betrieb.hoechststrafe ⟨2027, 6, 19⟩ .ohneAnmeldungVereinfacht = some ⟨4000, 336⟩ := by
  decide

end AustrianLawLean.Faelle.Veranstaltung
