import AustrianLawLean.AWG.Abfallbegriff
import AustrianLawLean.AWG.Pfand
import AustrianLawLean.AWG.Strafen
import AustrianLawLean.UVPG.Abfallanlagen
import AustrianLawLean.IGL.Grenzwerte

/-!
# Fragen: Abfall und Umweltverfahren

Beispielfragen an die Module von AP 140 (Abfallwirtschaftsgesetz 2002, UVP-G 2000, Immissionsschutzgesetz – Luft). Die Antworten gelten im Modell (siehe Dateikopf der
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

open IGL.Grenzwerte in
/-- **Frage:** Eine Messstelle zeigt an einem Tag einen PM-10-Tagesmittelwert von 50,4 µg/m³. Ist der Immissionsgrenzwert von 50 µg/m³ überschritten?
    **Antwort:** Nein, nach dem bis 28. Dezember 2026 geltenden Recht (Anlage 6 lit a IG-L) ist ein um eine Stelle genauer angegebener Messwert erst überschritten, wenn diese Stelle mindestens 5 ist; 50,5 µg/m³ überschreiten den Grenzwert, 50,4 nicht. Ob damit der Grenzwert für das Kalenderjahr überschritten ist,
    hängt außerdem von der Zahl der Tage ab: Ab 2010 sind 25 Überschreitungstage im Jahr zulässig, der Grenzwert ist erst beim 26. Tag überschritten. Seit 29. Dezember 2026 gilt das IG-L 2027; für Messungen ab diesem Tag müssen Sie dort nachsehen. -/
theorem frage_pm10_50_komma_4 :
    Grenzwert.pm10Tmw.ueberschritten 504 .eineStelleMehr = false ∧ Grenzwert.pm10Tmw.ueberschritten 505 .eineStelleMehr = true ∧
    pm10TmwUeberschritten 2027 25 = false ∧ pm10TmwUeberschritten 2027 26 = true := by
  decide

end AustrianLawLean.Fragen.Abfall
