import AustrianLawLean.AWG.Abfallbegriff
import AustrianLawLean.AWG.Pfand
import AustrianLawLean.AWG.Strafen
import AustrianLawLean.UVPG.Abfallanlagen
import AustrianLawLean.IGL2027.Grenzwerte

/-!
# Fragen: Abfall und Umweltverfahren

Beispielfragen an die Module von AP 140 (Abfallwirtschaftsgesetz 2002, UVP-G 2000, Immissionsschutzgesetz – Luft 2027). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abfall

/-! ## Pfand und Abfallbegriff -/

open AustrianLawLean.AVG.Fristen (tagNr) in
open AWG.Pfand in
/-- **Frage:** Ich kaufe am 11. Jänner 2027 im Supermarkt eine Einwegflasche Cola aus Kunststoff (1,5 Liter) und eine Einwegflasche Mineralwasser aus Glas (1 Liter). Muss ich für beide Flaschen Pfand zahlen?
    **Antwort:** Nein, nur für die Kunststoffflasche, und zwar 25 Cent; die Glasflasche ist nach § 4 der Pfandverordnung nicht erfasst, bepfandet werden nur Einweg-Getränkeverpackungen aus Kunststoff und Metall
    mit einem Füllvolumen von 0,1 bis 3 Litern (§ 14c AWG). Für beide Flaschen zusammen zahlst du also 25 Cent. -/
theorem frage_pfand_glas_und_kunststoff :
    pfandstatus ⟨true, .kunststoff, 1500, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .pfand 25 ∧
    pfandstatus ⟨true, .glas, 1000, false⟩ (tagNr 2027 1 11) (tagNr 2027 1 11) false = .keinPfand .packstoffNichtErfasst := by
  decide

open AWG.Abfallbegriff in
/-- **Frage:** Ein Sägewerk gibt seine Sägespäne regelmäßig an ein Pelletswerk ab. Der Besitzer des Sägewerks würde sie sonst loswerden wollen. Sind die Sägespäne Abfall?
    **Antwort:** Nein, wenn die Voraussetzungen des Nebenprodukts (§ 2 Abs 3a AWG) vorliegen: Ergebnis eines Herstellungsverfahrens, dessen Hauptziel nicht dieser Stoff ist, sichere Weiterverwendung, direkte Verwendung ohne weitere Verarbeitung
    integraler Bestandteil des Herstellungsprozesses und zulässige weitere Verwendung. Dann gelten sie nicht als Abfall, auch wenn der Besitzer sich ihrer entledigen wollte; fehlt eine der Voraussetzungen, sind sie Abfall (Entledigungsabsicht, § 2 Abs 1 Z 1). Das Modell prüft das Nebenprodukt vor
    dem Abfallbegriff (VwGH Ra 2024/13/0096, Rechtssatz L01). -/
theorem frage_saegespaene_nebenprodukt :
    einstufung altesSofa sagespaene recyclatLager = .nebenprodukt ∧
    einstufung altesSofa keinNebenprodukt recyclatLager = .abfall := by
  decide

/-! ## Strafe -/

open AWG.Strafen in
/-- **Frage:** Ich habe in der Stadt eine Zigarettenschachtel und einen Kaffeebecher auf die Straße geworfen. Die Behörde setzt eine Geldstrafe von 250 Euro fest. Ist das zulässig?
    **Antwort:** Nein, für das achtlose Wegwerfen oder Zurücklassen nicht gefährlicher Abfälle aus dem Haushalt im öffentlichen Raum (Littering) beträgt die Geldstrafe höchstens 180 Euro (§ 79 Abs 5a AWG); 180 Euro wären zulässig, 250 Euro nicht. Eine Mindeststrafe
    gibt es dort nicht. -/
theorem frage_littering_250_euro :
    zulaessig .littering false 18000 = true ∧ zulaessig .littering false 25000 = false ∧
    mindeststrafe (Tatbestand.littering).gruppe false = 0 := by
  decide

/-! ## UVP und Immissionsschutz -/

open UVPG.Abfallanlagen in
/-- **Frage:** Wir planen eine Massenabfalldeponie mit 400 000 m³ Gesamtvolumen in einem schutzwürdigen Gebiet der Kategorie A. Ist dafür eine Umweltverträglichkeitsprüfung nötig?
    **Antwort:** Nein, nicht ohne Weiteres: Der Schwellenwert für die UVP beträgt 500 000 m³ (Anhang 1 Z 2 lit a UVP-G); in einem Gebiet der Kategorie A löst aber schon ein Volumen ab 250 000 m³ eine Einzelfallprüfung aus (lit f). Die Behörde
    entscheidet dort, ob der Schutzzweck des Gebiets wesentlich beeinträchtigt wird; bejaht sie das, ist eine UVP im vereinfachten Verfahren durchzuführen (§ 3 Abs 4 UVP-G). Bei 500 000 m³ wäre es eine UVP. -/
theorem frage_deponie_schutzgebiet :
    pflicht (.massenabfallDeponie 400000) .kategorieA = .einzelfallpruefung ∧
    pflicht (.massenabfallDeponie 400000) .keines = .keinTatbestand ∧
    pflicht (.massenabfallDeponie 500000) .kategorieA = .uvp := by
  decide

open IGL2027.Grenzwerte in
/-- **Frage:** Eine Messstelle in Österreich zeigt an einem Tag im Jahr 2027 einen PM-10-Tagesmittelwert von 50,4 µg/m³. Ist der Immissionsgrenzwert von 50 µg/m³ überschritten?
    **Antwort:** Nein. Nach dem seit 29. Dezember 2026 geltenden IG-L 2027 (Anlage 7 lit a) ist ein um eine Stelle genauer angegebener Messwert erst überschritten, wenn diese Stelle mindestens 5 ist.
    50,5 µg/m³ überschreiten den Grenzwert, 50,4 nicht. Für das Kalenderjahr sind 25 Überschreitungstage zulässig, erst der 26. Tag verletzt den Grenzwert. -/
theorem frage_pm10_50_komma_4 :
    (tabelle11 .pm10Tmw).map (fun w => messwertUeber w 504 .eineStelleMehr) = some false ∧
    (tabelle11 .pm10Tmw).map (fun w => messwertUeber w 505 .eineStelleMehr) = some true ∧
    jahrUeberschritten 2027 .pm10Tmw 25 25 false = some .nein ∧ jahrUeberschritten 2027 .pm10Tmw 26 26 false = some .ja := by
  decide

end AustrianLawLean.Fragen.Abfall
