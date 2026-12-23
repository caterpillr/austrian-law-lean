import AustrianLawLean.GemeindeAbg.AbfallAllaussagen

/-!
# Fragen: Abfallgebühren der Gemeinden

Beispielfragen an die Module `GemeindeAbg.Abfall` und `GemeindeAbg.AbfallAllaussagen`. Die Antworten gelten im Modell (Fassung am 7. Dezember 2026; Geltungsbeginn je Land im Kopf von `GemeindeAbg.Abfall`; Beträge in Cent, der Satz der Gemeinde ist Eingabe).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abfallgebuehren

open GemeindeAbg.Abfall GemeindeAbg.AbfallAllaussagen Grundlagen.Wertung

/-- **Frage:** Eine Tiroler Gemeinde gehört für die gesamte Müllentsorgung einem Gemeindeverband an; ihr Anteil am Verbandsaufwand ist 8.000 Euro, ihr Jahreserfordernis 10.000 Euro. Darf das Gebührenaufkommen 16.000 Euro betragen?
    **Antwort:** Offen. Nach dem Tiroler Abfallgebührengesetz (§ 2 Abs 4) darf im Gemeindeverband nur der Anteil am Verbandsaufwand hereinkommen, also nein. Diese Bestimmung gilt, und die Behörden wenden sie an, solange der Verfassungsgerichtshof sie nicht aufhebt. Der Verfassungsgerichtshof hat aber vergleichbare Schranken in der Steiermark und im Burgenland aufgehoben (G229/02, G76/02), weil die Gemeinden nach dem Finanzausgleichsgesetz (§ 17 Abs 3 Z 4 FAG 2024) Benützungsgebühren bis zum doppelten Jahreserfordernis einheben dürfen. Eine Entscheidung zu Tirol haben wir nicht gefunden. Ohne Gemeindeverband wären 16.000 Euro zulässig, wenn die Gründe für den Betrag über den Kosten mit der Einrichtung zusammenhängen; sind sie nicht bekannt, bleibt es offen. -/
theorem frage_tirol_verband :
    tirolPruefen 1000000 1600000 (.alleAufgaben 800000) = .offen ∧ tirolLandesgrenze 1000000 1600000 (.alleAufgaben 800000) = .nein ∧
    tirolPruefen 1000000 1600000 .keiner = .offen ∧ tirolPruefen 1000000 1600000 .keiner .ja = .ja ∧
    tirolPruefen 1000000 1600000 .keiner .nein = .nein := by
  decide

/-- **Frage:** Eine niederösterreichische Gemeinde hat 100.000 Euro Jahresaufwand und 80.000 Euro Erträgnisse aus der Erfassung und Behandlung von Abfällen und keine Förderungen. Darf die Abfallwirtschaftsgebühr 120.000 Euro einbringen?
    **Antwort:** Ja, was die Obergrenze des § 24 Abs 3 NÖ AWG 1992 betrifft: Gebühr und Erträgnisse zusammen (200.000 Euro) erreichen den doppelten Jahresaufwand, überschreiten ihn aber nicht. Einnahmen über den Kosten brauchen nach der Rechtsprechung sachliche Gründe, die mit der Einrichtung zusammenhängen (VfGH B260/01); das ist angenommen. Die eigene Grenze für den Bereitstellungsanteil (§ 24 Abs 2 Z 2) ist nicht geprüft. -/
theorem frage_noe_ertraege :
    noeGebuehrPruefen 10000000 8000000 12000000 = .bisZumDoppelten ∧ noeGebuehrPruefen 10000000 8000000 12000001 = .unzulaessig := by
  decide

/-- **Frage:** Darf ein burgenländischer Abfallverband seine Tarife so festlegen, dass der zu erwartende Jahresertrag höher ist als sein jährliches Erfordernis?
    **Antwort:** Nein (§ 64 Abs 3 und 7 Bgld. AWG 1993). Maßstab sind die Kosten bei sparsamer, wirtschaftlicher und zweckmäßiger Führung der Aufgaben. Die Kosten sind Eingabe; bei ihrer Ermittlung ist ein zehnjähriger Betrachtungszeitraum zulässig, den das Modell nicht rechnet. Für Gemeindeeinrichtungen gilt § 66, nicht modelliert. -/
theorem frage_burgenland_einfach :
    aufkommenPruefen .burgenland 1000000 1000000 = .zulaessig ∧ aufkommenPruefen .burgenland 1000000 1000001 = .unzulaessig := by
  decide

/-- **Frage:** Ein bebautes Grundstück in Kärnten ist das ganze Jahr ununterbrochen unbewohnt (ab 1. Jänner). Darf die Gemeinde bei Grundgebühr 60 Euro und Entsorgung 120 Euro für das Jahr mehr als 90 Euro verlangen?
    **Antwort:** Nein, im Modell (Lesart: je Monat ein Zwölftel). Nach dem dritten Monat ist spätestens nur noch die Bereitstellungsgebühr zu zahlen (§ 56 Abs 4 K-AWO, nur wenn die Entsorgungsgebühr nicht nach der Masse bemessen wird). Die Abfuhrordnung darf früher entlasten, 90 Euro sind also der höchstens zulässige Betrag. -/
theorem frage_kaernten_leerstand :
    ktnMitLeerstand ⟨6000, 12000⟩ 12 = 9000 := by
  decide

/-- **Frage:** Eine Salzburger Gemeinde hat ein Jahreserfordernis von 1.234,57 Euro. Dürfen die Bereitstellungsgebühren davon 864,20 Euro decken?
    **Antwort:** Nein. Höchstens 70 % (§ 19 Abs 4 Sbg. AWG 1998), in ganzen Cent 864,19 Euro. -/
theorem frage_salzburg_bereitstellung :
    sbgBereitstellung 86420 123457 = .unzulaessig ∧ sbgBereitstellung 86419 123457 = .zulaessig := by
  decide

/-- **Frage:** Zahlen in Wien zwei 120-Liter-Tonnen gleich viel wie ein 240-Liter-Behälter?
    **Antwort:** Ja, im Umleersystem bei gleicher Entleerung und gleichem Grundbetrag: 110 und 110 Liter sind 220 Liter (§ 36 Abs 1). Wien berechnet die Jahresabgabe nach § 36 des Landesgesetzes, obwohl die Höhe der Abgabe auf dem Finanzausgleichsgesetz beruht; das hat der Verfassungsgerichtshof für das Jahr 2012 nicht beanstandet (B462/2013; die heutige Regel zu 110 und 220 Litern ist jünger). -/
theorem frage_wien_zwei_tonnen :
    wienJahresabgabe 2 52 3000 120 = wienJahresabgabe 1 52 3000 240 ∧ wienJahresabgabe 1 52 3000 240 = 34320 := by
  decide

end AustrianLawLean.Fragen.Abfallgebuehren
