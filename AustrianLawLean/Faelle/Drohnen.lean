import AustrianLawLean.LFG.Registrierung
import AustrianLawLean.LFG.Luftverkehrsregeln
import AustrianLawLean.LFG.Versicherung
import AustrianLawLean.LFG.Strafen
import AustrianLawLean.VStG.Verjaehrung

/-!
# Fall: Drohne in der Kontrollzone eines Flughafens

**Der Fall ist erfunden.** Alle Zahlen, Daten und Personen sind für den Fall angenommen, es sind keine Daten einer Person oder eines Unternehmens. Der Fall ist **kein Praxisfall**: Zum Luftfahrtgesetz und zu den
Drohnenvorschriften wurden keine Entscheidungen mit durchgerechneten Beträgen gefunden (nur Rechtssätze ohne Zahlen, die Entscheidungen des Bundesverwaltungsgerichts zu § 169 LFG haben keinen Rechtssatz).

## Sachverhalt

Lena hält privat eine Drohne mit 1 800 Gramm höchstzulässiger Startmasse (Kamera an Bord). Sie hat sich am 15. März 2025 als Betreiberin registrieren lassen (sie war damals 31 Jahre alt, die Polizzennummer
hat sie angegeben) und eine Haftpflichtversicherung über 750 000 Sonderziehungsrechte abgeschlossen. Am Samstag, dem 10. Oktober 2026, fliegt sie in 60 Metern Höhe innerhalb der Kontrollzone eines Flughafens; die
Zustimmung der Flugverkehrskontrollstelle hat sie nicht eingeholt. Die Drohne stürzt ab, verletzt einen Fußgänger und beschädigt ein geparktes Auto. Der Fußgänger hat die Absperrung eines Fotografen ignoriert
(Mitverschulden ein Viertel). Der Personenschaden beträgt 3 000 000 Cent (30 000 Euro), der Sachschaden 840 000 Cent (8 400 Euro). Ein Euro-Kurs für das Sonderziehungsrecht steht nicht im Gesetz: Der Fall nimmt
125 000 Cent je 1 000 Sonderziehungsrechte an. Der Fußgänger erfährt am Dienstag, dem 13. Oktober 2026, von Schaden und Halterin. Die Behörde fordert Lena am 2. November 2026 zur Rechtfertigung auf und erlässt am
15. Februar 2027 das Straferkenntnis (Geldstrafe angenommen 1 500 Euro, keine erschwerenden Umstände). Lenas Aufnahmen zeigen den Fußgänger erkennbar.

## Was der Fall zeigt

* **Zustimmung (`lena_zustimmung`):** Bei 1 800 Gramm greift die Ausnahme für Drohnen unter 250 Gramm nicht; im Flug in der Kontrollzone braucht Lena die Zustimmung der Flugverkehrskontrollstelle (§ 18 Abs 6 Luftverkehrsregeln 2014).
  Hat sie sie nicht, fehlt eine Erlaubnis. Wäre sie in einem schon vor der Kontrollzone bestehenden, ausgewiesenen und genehmigten Modellflugplatz geflogen (Z 2), wäre die Zustimmung entbehrlich gewesen.
* **Registrierung und Versicherung (`lena_registrierung`):** Die Registrierung vom 15. März 2025 gilt bis 15. März 2028 (§ 24j Abs 5), der Flug liegt in der Frist. Der Betrieb ist versicherungspflichtig, die Mindestsumme ist der
  Höchstbetrag von 750 000 SZR (§ 164 Abs 1 mit § 151 Abs 1): Die Drohne ist ein Luftfahrzeug, weil § 22 Abs 1 Z 2 LFG unbemannte Luftfahrzeuge aus dem „Luftfahrtgerät“ ausnimmt; es gilt die Staffel nach der
  Abflugmasse (unter 500 kg: 750 000 SZR), nicht die 500 000 SZR des Abs 2 für leichtes Luftfahrtgerät (zB Fesselballone). Lenas Versicherung über 750 000 SZR reicht gerade; eine Versicherung über nur 500 000 SZR wäre zu niedrig.
* **Haftung (`lena_haftung`):** Der Höchstbetrag von 750 000 SZR sind bei 125 000 Cent je 1 000 SZR 93 750 000 Cent. Ersatz für den Fußgänger 2 250 000 Cent (drei Viertel von 3 000 000 Cent, § 161 LFG), für das Auto 840 000 Cent,
  alles unter dem Höchstbetrag. Der Versicherer haftet für die Summe, ein Rest bei Lena bleibt nicht.
* **Höchstbetrag trifft (`lena_haftung_hoechstbetrag`):** Hätte der Fußgänger einen Ersatzanspruch von 100 000 000 Cent (nach Abzug seines Mitverschuldens; § 161 sagt nicht, ob das Mitverschulden vor oder nach dem Höchstbetrag abgezogen wird, das Modell zieht es vorher ab: das wäre ein Schaden von rund 133,3 Millionen Cent), würde der Höchstbetrag die Summe der Ersätze auf 93 750 000 Cent begrenzen; die Personenschäden nützen den vom
  Sachschaden frei gelassenen Teil des Drittels (92 910 000 Cent), die Sachschäden 840 000 Cent (§ 151 Abs 3).
* **Anzeige (`lena_anzeige`):** Kenntnis am 13. Oktober 2026 (Dienstag), Frist drei Monate bis Mittwoch, 13. Jänner 2027 (§ 155). Anzeige am 13. Jänner ist rechtzeitig, am 14. Jänner wäre der Anspruch nach dem LFG verloren,
  es sei denn, die Anzeige unterblieb aus einem Grund, den der Fußgänger nicht zu vertreten hat.
* **Strafe (`lena_strafe`):** Geldstrafe bis 22 000 Euro, ohne Mindeststrafe, ohne Freiheitsstrafe (keine erschwerenden Umstände); 1 500 Euro liegen im Rahmen, 25 000 nicht (§ 169 Abs 1). Die Drohne gehört Lena und ist Gegenstand
  der Übertretung: Sie kann für verfallen erklärt werden (§ 17 VStG).
* **Verjährung (`lena_verjaehrung`):** Die Aufforderung zur Rechtfertigung am 2. November 2026 ist rechtzeitig (Tat am 10. Oktober 2026, ein Jahr), das Straferkenntnis am 15. Februar 2027 liegt innerhalb von drei Jahren (§ 31 VStG).
* **Aufnahmen (`lena_aufnahme`):** Der Betrieb ist ohne Zustimmung nicht zulässig; selbst mit Zustimmung wären Aufnahmen des Fußgängers ohne seine Zustimmung und ohne überwiegendes Interesse eine Verletzung seiner
  Persönlichkeitsrechte (§ 24l LFG mit § 1 DSG). Beides ist getrennt zu prüfen.
* **Fassung (`lena_fassung`):** Am Flugtag gilt § 24j Abs 8 LFG in der Fassung bis 30. März 2027; der neue zweite Satz über die Sicherheitsbehörden ist erst ab 31. März 2027 in Kraft und betrifft den Fall nicht.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026. Der Wortlaut steht in den importierten Modulen `LFG.Registrierung`, `LFG.Luftverkehrsregeln`, `LFG.Versicherung`, `LFG.Strafen`, `LFG.Haftung` und `LFG.Betrieb`
(LFG §§ 24f, 24j, 24l, 148 bis 155, 161, 164, 166, 169; Luftverkehrsregeln 2014 § 18) und `VStG.Verjaehrung` (§ 31 VStG). Die zugehörigen Verordnungen der Union (Durchführungsverordnung (EU) 2019/947, Delegierte Verordnung
(EU) 2019/945) sind nicht modelliert.

## Nicht modelliert

* Die Betreibernummer und die Kategorie nach dem Unionsrecht, die Höhe der Strafe nach § 19 VStG (1 500 Euro angenommen), die Ersatzfreiheitsstrafe, die Verfahrenskosten, Ansprüche nach dem ABGB neben dem LFG, die Höhe des Schmerzengelds.
* Die Umrechnung der Sonderziehungsrechte (der Fall nimmt einen Kurs an), die Verteilung bei mehreren Geschädigten (§ 152 Abs 2), die Zuständigkeit der Behörde.
* Kein Praxisfall angelegt: Sachverhalt und Zahlen dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Drohnen

open AustrianLawLean.AVG.Fristen (tagNr kalender2026)

/-- Lenas Drohne: unbemanntes Luftfahrzeug (kein Luftfahrtgerät, § 22 Abs 1 Z 2 LFG), 1 800 Gramm höchstzulässige Abflugmasse und Gewicht. -/
def lenasDrohne : LFG.Haftung.Geraet := ⟨.luftfahrzeug, 1800, 1800⟩

/-- Der angenommene Kurs: 125 000 Cent je 1 000 SZR (erfunden). -/
def kurs : LFG.Haftung.Kurs := ⟨125000⟩

/-- Der Flug: sonstiges unbemanntes Luftfahrzeug, 60 m, 1 800 g, in der Kontrollzone. -/
def lenasFlug : LFG.Luftverkehrsregeln.Flug :=
  { gegenstand := .sonstigesUAS, hoeheM := 60, startmasseG := 1800, inKontrollzone := true }

/-- **Frage:** Braucht Lena für den Flug in der Kontrollzone eine Zustimmung, und fehlt sie ihr? **Antwort:** Ja, bei 1 800 Gramm gilt die Ausnahme für Drohnen unter 250 Gramm nicht; ohne Zustimmung der
    Flugverkehrskontrollstelle fehlt die Erlaubnis nach § 18 Abs 6 der Luftverkehrsregeln 2014. Mit der Zustimmung wäre § 18 erfüllt; in einem bestehenden, ausgewiesenen und nach Art 16 genehmigten Modellflugplatz wäre keine Zustimmung nötig (Z 2). -/
theorem lena_zustimmung :
    LFG.Luftverkehrsregeln.pruefe lenasFlug [] =
      .erlaubnisFehlt [.zustimmungFlugverkehrskontrollstelle] ∧
    LFG.Luftverkehrsregeln.pruefe lenasFlug [.zustimmungFlugverkehrskontrollstelle] = .paragraph18Erfuellt ∧
    LFG.Luftverkehrsregeln.pruefe { lenasFlug with modellflugplatzAusnahme := true } [] = .paragraph18Erfuellt := by
  decide

/-- **Frage:** War Lena am Flugtag noch registriert, ist sie versicherungspflichtig und reicht ihre Versicherung? **Antwort:** Ja, die Registrierung vom 15. März 2025 gilt bis 15. März 2028 (der Flug liegt davor), der Betrieb
    ist versicherungspflichtig (Registrierung nötig) und die Mindestsumme, 750 000 SZR, deckt den Höchstbetrag für ein Luftfahrzeug unter 500 kg (Staffel des § 151 Abs 1; eine Drohne ist kein Luftfahrtgerät); Lenas Versicherung lautet auf genau diese Summe. -/
theorem lena_registrierung :
    LFG.Registrierung.registrierungEnde ⟨2025, 3, 15⟩ = ⟨2028, 3, 15⟩ ∧
    LFG.Registrierung.registrierungGueltig ⟨2025, 3, 15⟩ ⟨2026, 10, 10⟩ = true ∧
    LFG.Registrierung.voraussetzung 31 true = .erfuellt ∧
    LFG.Versicherung.versicherungspflicht (.unionsrechtlich .speziell true) = true ∧
    LFG.Versicherung.mindestsumme .sonstiger lenasDrohne = .mindestens 750000 ∧
    LFG.Haftung.hoechstbetragSZR lenasDrohne = 750000 := by
  decide

/-- **Frage:** Wie viel ersetzt Lena (oder ihre Versicherung) dem Fußgänger und dem Autohalter, und bleibt etwas bei ihr hängen? **Antwort:** Der Höchstbetrag sind 93 750 000 Cent. Der Fußgänger bekommt wegen des
    Mitverschuldens von einem Viertel 2 250 000 Cent, der Autohalter 840 000 Cent, zusammen 3 090 000 Cent, weit unter dem Höchstbetrag. Der Versicherer zahlt alles, bei Lena bleibt nichts. -/
theorem lena_haftung :
    LFG.Haftung.inCent kurs (LFG.Haftung.hoechstbetragSZR lenasDrohne) = 93750000 ∧
    LFG.Haftung.ersatzMitMitverschulden 3000000 (some (1, 4)) = 2250000 ∧
    LFG.Haftung.verteilung 93750000 2250000 840000 = (2250000, 840000) ∧
    LFG.Versicherung.versichererHaftet (2250000 + 840000)
      (LFG.Haftung.inCent kurs 750000) = 3090000 ∧
    LFG.Versicherung.restHalter (2250000 + 840000) (LFG.Haftung.inCent kurs 750000) = 0 := by
  decide

/-- **Frage:** Wäre der Höchstbetrag erreicht, wenn der Ersatzanspruch des Fußgängers nach Abzug des Mitverschuldens 100 000 000 Cent betrüge (Schaden rund 133,3 Millionen Cent)? **Antwort:** Ja, die Summe der Ersätze beträgt nur den Höchstbetrag von 93 750 000 Cent; für die Personenschäden
    bleiben 92 910 000 Cent (das Drittel für Sachschäden ist nur zu 840 000 Cent ausgeschöpft), für die Sachschäden 840 000 Cent (§ 151 Abs 3 LFG). -/
theorem lena_haftung_hoechstbetrag :
    LFG.Haftung.verteilung 93750000 100000000 840000 = (92910000, 840000) ∧
    (LFG.Haftung.verteilung 93750000 100000000 840000).1 + (LFG.Haftung.verteilung 93750000 100000000 840000).2 = 93750000 := by
  decide

/-- **Frage:** Bis wann muss der Fußgänger den Unfall Lena anzeigen? **Antwort:** Bis Mittwoch, 13. Jänner 2027 (drei Monate ab Kenntnis am 13. Oktober 2026, § 155 LFG). Eine Anzeige am 14. Jänner wäre zu spät und der
    Anspruch nach dem LFG verloren, es sei denn, der Fußgänger hat die Verspätung nicht zu vertreten. -/
theorem lena_anzeige :
    LFG.Haftung.anzeigeEnde ⟨2026, 10, 13⟩ = ⟨2027, 1, 13⟩ ∧
    LFG.Haftung.anzeigeFolge ⟨2026, 10, 13⟩ (some ⟨2027, 1, 13⟩) false false = .bleibtBestehen ∧
    LFG.Haftung.anzeigeFolge ⟨2026, 10, 13⟩ (some ⟨2027, 1, 14⟩) false false = .verloren ∧
    LFG.Haftung.anzeigeFolge ⟨2026, 10, 13⟩ (some ⟨2027, 1, 14⟩) true false = .bleibtBestehen := by
  decide

/-- **Frage:** Kann die Behörde Lena mit 1 500 Euro bestrafen und die Drohne für verfallen erklären? **Antwort:** Ja, die Geldstrafe liegt im Rahmen von höchstens 22 000 Euro ohne Mindeststrafe; eine Freiheitsstrafe ist ohne
    erschwerende Umstände nicht zulässig. Die Drohne gehört Lena und ist Gegenstand der Übertretung, sie kann für verfallen erklärt werden (§ 169 Abs 1 LFG mit § 17 Abs 1 VStG). 25 000 Euro wären zu viel. -/
theorem lena_strafe :
    LFG.Strafen.folge false false .allgemein false = .rahmen (LFG.Strafen.strafrahmen .allgemein false) ∧
    LFG.Strafen.imRahmen (LFG.Strafen.strafrahmen .allgemein false) 150000 none = true ∧
    LFG.Strafen.imRahmen (LFG.Strafen.strafrahmen .allgemein false) 2500000 none = false ∧
    LFG.Strafen.verfall true true false = .verfallKannErklaertWerden := by
  decide

/-- **Frage:** Ist die Bestrafung noch zulässig, wenn die Aufforderung zur Rechtfertigung am 2. November 2026 ergeht und das Straferkenntnis am 15. Februar 2027 erlassen wird? **Antwort:** Ja, die Verfolgungshandlung liegt
    binnen eines Jahres nach der Tat (10. Oktober 2026) und das Straferkenntnis binnen drei Jahren. Erste Verfolgungshandlung erst am 12. Oktober 2027 wäre zu spät (§ 31 Abs 1 und 2 VStG). -/
theorem lena_verjaehrung :
    VStG.Verjaehrung.pruefe (some kalender2026) { abgeschlossen := ⟨2026, 10, 10⟩ } 0 [tagNr 2026 11 2] (tagNr 2027 2 15)
      = .nichtVerjaehrt ∧
    VStG.Verjaehrung.pruefe (some kalender2026) { abgeschlossen := ⟨2026, 10, 10⟩ } 0 [tagNr 2027 10 12] (tagNr 2027 11 1)
      = .verfolgungsverjaehrt := by
  decide

/-- **Frage:** Dürfen Lenas Aufnahmen des Fußgängers verwendet werden? **Antwort:** Nein. Der Betrieb war ohne Zustimmung nicht zulässig; wäre die Zustimmung da gewesen, verletzen die Aufnahmen die Persönlichkeitsrechte des
    Fußgängers, weil er nicht zugestimmt hat und kein überwiegendes Interesse Lenas besteht (§ 24l LFG, § 1 DSG als Maßstab des Modells). Blieben die Wertungen des § 1 DSG offen, wäre das Ergebnis bei zulässigem Betrieb `datenschutzOffen` (nie `zulaessig`).
    **Wertungsannahmen:** `schutzwuerdigesInteresse := Wertung.ja`, `allgemeinVerfuegbar := Wertung.nein`, `nichtRueckfuehrbar := Wertung.nein`, `lebenswichtigesInteresse := Wertung.nein`, `zustimmung := Wertung.nein`, `ueberwiegendesInteresseEinesAnderen := Wertung.nein`, `gelindestesMittel := Wertung.nein` (und Satz-2-Felder `Wertung.nein`). -/
theorem lena_aufnahme :
    let datum : DSG.Grundrecht.Datum :=
      { schutzwuerdigesInteresse := .ja, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }
    let eingriff : DSG.Grundrecht.Eingriff :=
      { eingreifer := .privat, lebenswichtigesInteresse := .nein, zustimmung := .nein,
        ueberwiegendesInteresseEinesAnderen := .nein, gesetzNachArt8Emrk := .nein,
        besondersSchutzwuerdigeDaten := .nein, wichtigesOeffentlichesInteresseMitGarantien := .nein,
        gelindestesMittel := .nein }
    let eingriffOffen : DSG.Grundrecht.Eingriff := { eingreifer := .privat }
    DSG.Grundrecht.beurteile datum eingriff = .unzulaessig ∧
    DSG.Grundrecht.beurteile datum eingriffOffen = .offen ∧
    LFG.Betrieb.aufnahme (LFG.Luftverkehrsregeln.pruefe lenasFlug [] == .paragraph18Erfuellt)
      datum eingriff = .betriebUnzulaessig ∧
    LFG.Betrieb.aufnahme (LFG.Luftverkehrsregeln.pruefe lenasFlug [.zustimmungFlugverkehrskontrollstelle]
      == .paragraph18Erfuellt) datum eingriff = .persoenlichkeitsrechteVerletzt ∧
    LFG.Betrieb.aufnahme (LFG.Luftverkehrsregeln.pruefe lenasFlug [.zustimmungFlugverkehrskontrollstelle]
      == .paragraph18Erfuellt) datum eingriffOffen = .datenschutzOffen := by
  decide

/-- **Frage:** Welche Fassung des § 24j Abs 8 LFG gilt am Flugtag? **Antwort:** Die geltende Fassung bis 30. März 2027; die kundgemachte Fassung mit dem zweiten Satz über die Sicherheitsbehörden gilt erst ab dem 31. März 2027. -/
theorem lena_fassung :
    LFG.Registrierung.fassungAm ⟨2026, 10, 10⟩ = .bis30Maerz2027 ∧
    LFG.Registrierung.fassungAm ⟨2027, 3, 31⟩ = .ab31Maerz2027 := by
  decide

end AustrianLawLean.Faelle.Drohnen
