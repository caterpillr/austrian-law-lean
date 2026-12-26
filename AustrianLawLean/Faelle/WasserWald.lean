import AustrianLawLean.WRG.Benutzung
import AustrianLawLean.WRG.Bewilligung
import AustrianLawLean.WRG.Strafen
import AustrianLawLean.ForstG.Wiederbewaldung
import AustrianLawLean.ForstG.Rodung
import AustrianLawLean.ForstG.Betreten
import AustrianLawLean.ForstG.Strafen
import AustrianLawLean.Naturschutz.Tabelle

/-!
# Fall: Die Pumpe am Dorfbach, der Hangwald und die Pilze

Der Fall ist frei erfunden (fiktiv); Personen, Orte und Zahlen sind angenommen.

## Sachverhalt

Lena bewirtschaftet in Oberösterreich einen Hof am Dorfbach (ein öffentliches Gewässer) und hat für die Wiesen eine wasserrechtliche Bewilligung zur Entnahme von
Wasser für die Bewässerung mit einer Pumpanlage. Die Bewilligung ist auf 25 Jahre befristet und läuft am 30. Juni 2027 ab. Ihr Nachbar Paul hat im Sommer 2026
ohne Bewilligung mit einer Motorpumpe Wasser aus demselben Bach auf sein Feld geleitet.

Lena hat 2026 im Hochwald am Hang einen Kahlhieb gemacht: 70 Meter breit und 250 Meter lang (17 500 m²). Sie will außerdem 2 000 m² Wald für eine Weide roden. Sie
fragt, was gilt, wenn der Kahlhieb 300 Meter lang gewesen wäre, bis wann sie die Fläche wiederbewalden muss und wie lange die Frist verlängert werden kann.

Im Wald eines fremden Eigentümers sammelt Paul an einem Tag drei Kilogramm Pilze für sich, und die Wanderin Mira will auf einer freien Waldfläche zelten.

Lena will auf ihrer Wiese 150 Meter von der Donau (Oberösterreich, Grünland, außerhalb einer geschlossenen Ortschaft und ohne Bebauungsplan) einen Lagerplatz von 12 m² befestigen (versiegeln).

Muss Lena rechtzeitig die Wiederverleihung beantragen? Was droht Paul? Was kostet die Rodung? Darf Mira zelten? Muss Lena für den Lagerplatz zur Behörde?

## Was der Fall zeigt

* **Bewilligung und Frist (`lena_bewilligung`):** 25 Jahre sind für die Bewässerung die Höchstdauer, 26 wären zu lang (§ 21 Abs 1 WRG). Ein Antrag auf Wiederverleihung ist
  rechtzeitig, wenn er mindestens sechs Monate vor Ablauf gestellt wird: Der Antrag vom 9. Dezember 2026 ist es für den Ablauf am 30. Juni 2027, einer vom 5. Jänner 2027 wäre
  verspätet (im Modell). Mit rechtzeitigem Antrag, ohne entgegenstehende öffentliche Interessen und nach dem Stand der Technik besteht Anspruch auf Wiederverleihung.
* **Pauls Pumpe (`paul_pumpe`):** Mit einer Pumpanlage ist die Benutzung kein Gemeingebrauch, sondern bewilligungspflichtig (§ 8 Abs 1, § 9 Abs 1 WRG). Ohne Bewilligung
  drohen nach § 137 Abs 2 bis 14 530 Euro und bis zu vier Wochen Ersatzfreiheitsstrafe; bei erheblicher Schädigung des Wasserhaushalts nach Abs 3 bis 36 340 Euro und sechs Wochen.
* **Der Kahlhieb (`lena_kahlhieb`):** Bei einer Breite über 50 Metern ist ein Großkahlhieb erst über 2 ha (20 000 m²) gegeben: 17 500 m² sind keiner, 21 000 m²
  (300 Meter lang) wären einer, im Hochwald verboten, es sei denn mit Ausnahmebewilligung (§ 82 Abs 2 und 3 ForstG). Dass der Kahlhieb kein Großkahlhieb ist, heißt nicht, dass er erlaubt ist: Kahlhiebe am Hang können nach § 82 Abs 1 lit a verboten sein (Abschwemmung, Produktionskraft; nicht modelliert).
* **Wiederbewaldung (`lena_wiederbewaldung`):** Fristende ist das Ende des fünften dem Entstehen folgenden Kalenderjahrs (2031, im Modell angenommen); 2032 ist zu spät. Verlängerung
  wegen Notlage um höchstens zwei Jahre, bei großflächigem Schaden um höchstens fünf (§ 13 Abs 5 und 6).
* **Die Rodung (`lena_rodung`):** Besteht kein besonderes öffentliches Interesse an der Erhaltung des Waldes, ist die Bewilligung nach § 17 Abs 2 möglich; bei einer unbefristeten Rodung ist
  als Ersatzleistung Ersatzaufforstung vorzuschreiben, ist das nicht möglich und zumutbar, ein Geldbetrag in der Höhe der Neuaufforstungskosten (hier angenommen 6 000 Euro). Ohne Bewilligung droht
  bis zu 7 270 Euro (§ 174 Abs 1 lit a Z 6).
* **Pilze und Zelten (`wald_besucher`):** Drei Kilogramm Pilze pro Tag sind für Unbefugte über der Grenze von zwei Kilogramm (bis zu 150 Euro, § 174 Abs 3 lit b Z 2); Zelten braucht die Zustimmung
  des Waldeigentümers (§ 33 Abs 3), das Betreten nicht.
* **Naturschutz (`lena_lagerplatz`):** 150 Meter von der Donau liegen im Fließgewässeruferschutzbereich (200 Meter), 250 Meter nicht; die Versiegelung von mehr als 5 m² ist dort im Grünland
  bewilligungspflichtig, wenn nicht die Ausnahme der Ortslage greift (§ 10 Abs 2 Oö. NSchG 2001; hier angenommen: außerhalb einer geschlossenen Ortschaft und ohne Bebauungsplan). Ohne Bewilligung droht 1 000 bis 35 000 Euro statt 600 bis 10 000 Euro (§ 56 Abs 3 Z 1, Abs 2 Z 1).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Wasserrechtsgesetz 1959 § 8 (`NOR12141085`), § 9 (`NOR12141150`), § 21 (`NOR40208951`), § 137 (`NOR40191823`);
Forstgesetz 1975 § 13 (`NOR40029310`), § 17 (`NOR40029313`), § 18 (`NOR40089488`), § 33 (`NOR12132163`), § 82 (`NOR12132213`), § 174 (`NOR40256566`); Oö. NSchG 2001 § 10 (`LOO40027015`), § 56 (`LOO40027026`).

## Nicht modelliert

* Die Verjährung der Strafbarkeit von Paul (Frist und Verfolgungshandlungen; `WRG.Strafen.verfolgungsverjaehrt` rechnet sie), die Strafbemessung im Rahmen, die Verbindung mit der Jagd (Wildschäden im jungen Bestand), der Fischerei (Fischereirecht am Bach) und der Bauordnung (Lagerplatz).
* Ob Lenas Bewilligung eine Bewilligung des Landeshauptmanns oder der Bezirksverwaltungsbehörde ist, die Zuständigkeit der Behörden und das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Pumpe am Bach, Bewilligung und Wiederverleihung, Kahlhieb, Wiederbewaldung, Rodung, Pilze, Zelten, Lagerplatz an der Donau | `lena_bewilligung`, `paul_pumpe`, `lena_kahlhieb`, `lena_wiederbewaldung`, `lena_rodung`, `wald_besucher`, `lena_lagerplatz`

namespace AustrianLawLean.Faelle.WasserWald

open AustrianLawLean.Grundlagen

/-- Teil 1 (Lenas Bewilligung): 25 Jahre sind für die Bewässerung zulässig, 26 nicht; der Antrag auf Wiederverleihung vom 9. Dezember 2026 ist für den Ablauf am 30. Juni 2027 rechtzeitig und
    hemmt den Ablauf; ein Antrag vom 5. Jänner 2027 wäre verspätet. Mit rechtzeitigem Antrag besteht Anspruch, sonst nicht. -/
theorem lena_bewilligung :
    AustrianLawLean.WRG.Bewilligung.befristungZulaessig .bewaesserung 25 = true ∧
    AustrianLawLean.WRG.Bewilligung.befristungZulaessig .bewaesserung 26 = false ∧
    AustrianLawLean.WRG.Bewilligung.antragszeitpunkt ⟨2026, 12, 9⟩ ⟨2027, 6, 30⟩ = .rechtzeitig ∧
    AustrianLawLean.WRG.Bewilligung.antragszeitpunkt ⟨2027, 1, 5⟩ ⟨2027, 6, 30⟩ = .verspaetet ∧
    AustrianLawLean.WRG.Bewilligung.ablaufGehemmt ⟨2026, 12, 9⟩ ⟨2027, 6, 30⟩ = true ∧
    AustrianLawLean.WRG.Bewilligung.wiederverleihung ⟨2026, 12, 9⟩ ⟨2027, 6, 30⟩ false true = .anspruch ∧
    AustrianLawLean.WRG.Bewilligung.wiederverleihung ⟨2027, 1, 5⟩ ⟨2027, 6, 30⟩ false true = .keinAnspruchNachAbs3 := by
  decide

/-- Teil 2 (Pauls Pumpe): Die Motorpumpe ist eine besondere Vorrichtung, die Benutzung deshalb bewilligungspflichtig. Der Strafrahmen ohne Bewilligung: bis 14 530 Euro (1 453 000 Cent) und vier Wochen
    Ersatzfreiheitsstrafe; bei erheblicher Schädigung des Wasserhaushalts bis 36 340 Euro und sechs Wochen. -/
theorem paul_pumpe :
    AustrianLawLean.WRG.Benutzung.beurteile .oeffentlich
      { gewoehnlich := true, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false false = .bewilligungspflichtig ∧
    AustrianLawLean.WRG.Strafen.strafrahmen .ohneBewilligungTagwasser false = ⟨1453000, some 4⟩ ∧
    AustrianLawLean.WRG.Strafen.strafrahmen .ohneBewilligungTagwasser true = ⟨3634000, some 6⟩ := by
  decide

/-- Teil 3 (Lenas Kahlhieb): 70 m breit und 250 m lang (17 500 m²) im Hochwald ist kein Großkahlhieb; 300 m lang (21 000 m²) wäre einer: verboten, mit Ausnahmebewilligung zulässig. -/
theorem lena_kahlhieb :
    AustrianLawLean.ForstG.Wiederbewaldung.kahlhieb true 70 250 17500 false = .keinGrosskahlhieb ∧
    AustrianLawLean.ForstG.Wiederbewaldung.kahlhieb true 70 300 21000 false = .verboten ∧
    AustrianLawLean.ForstG.Wiederbewaldung.kahlhieb true 70 300 21000 true = .mitAusnahmebewilligung := by
  decide

/-- Teil 4 (Wiederbewaldung): Entstehen 2026, Fristende 2031; 2032 ist ohne Verlängerung zu spät; mit zwei Jahren Notlage-Verlängerung zulässig, drei Jahre nur bei großflächigem Schaden. -/
theorem lena_wiederbewaldung :
    AustrianLawLean.ForstG.Wiederbewaldung.fristEndeJahr 2026 0 = 2031 ∧
    AustrianLawLean.ForstG.Wiederbewaldung.rechtzeitig 2026 0 2032 = false ∧
    AustrianLawLean.ForstG.Wiederbewaldung.rechtzeitig 2026 2 2032 = true ∧
    AustrianLawLean.ForstG.Wiederbewaldung.verlaengerungZulaessig .notlage 2 = true ∧
    AustrianLawLean.ForstG.Wiederbewaldung.verlaengerungZulaessig .notlage 3 = false ∧
    AustrianLawLean.ForstG.Wiederbewaldung.verlaengerungZulaessig .grossflaechigerSchaden 3 = true := by
  decide

/-- Teil 5 (die Rodung): Ohne besonderes öffentliches Interesse an der Erhaltung ist die Bewilligung nach Abs 2 möglich; unbefristet und ohne mögliche Ersatzaufforstung ein Geldbetrag von
    6 000 Euro (600 000 Cent, angenommen). Ohne Bewilligung bis 7 270 Euro (727 000 Cent). -/
theorem lena_rodung :
    AustrianLawLean.ForstG.Rodung.entscheidung false false false false = .bewilligungsfaehigNachAbs2 ∧
    AustrianLawLean.ForstG.Rodung.ersatzleistung false false 600000 = .geldbetrag 600000 ∧
    (AustrianLawLean.ForstG.Strafen.abs1Rahmen .rodungOhneBewilligung).geldCent = 727000 := by
  decide

/-- Teil 6 (Pauls Pilze und Miras Zelt): Drei Kilogramm Pilze (3 000 Gramm) pro Tag sind für einen Unbefugten strafbar, höchstens 150 Euro (15 000 Cent); zwei Kilogramm nicht; Zelten ist
    nur mit Zustimmung des Waldeigentümers zulässig. -/
theorem wald_besucher :
    AustrianLawLean.ForstG.Strafen.aneignungPilzeStrafbar true 3000 false = true ∧
    AustrianLawLean.ForstG.Strafen.aneignungPilzeStrafbar true 2000 false = false ∧
    (AustrianLawLean.ForstG.Strafen.abs3Rahmen .fruechteOderPilzeAngeeignet).geldCent = 15000 ∧
    AustrianLawLean.ForstG.Betreten.beurteile .zelten ⟨false, false, none, false⟩ false = .nurMitZustimmung := by
  decide

/-- Teil 7 (der Lagerplatz in Oberösterreich): 150 m von der Donau liegen im Schutzbereich (bis 200 m), 250 m nicht. Die Versiegelung von 12 m² im Grünland im Schutzbereich ist bewilligungspflichtig
    (mehr als 5 m²), außerhalb einer geschlossenen Ortschaft ohne Bebauungsplan (angenommen); ohne Bewilligung 1 000 bis 35 000 Euro, abseits der Ufer 600 bis 10 000 Euro. -/
theorem lena_lagerplatz :
    AustrianLawLean.Naturschutz.Tabelle.ooeImSchutzbereich .donauInnSalzach false 150 = true ∧
    AustrianLawLean.Naturschutz.Tabelle.ooeImSchutzbereich .donauInnSalzach false 250 = false ∧
    AustrianLawLean.Naturschutz.Tabelle.ooeVersiegelungBewilligungspflichtig true true false 12 = true ∧
    AustrianLawLean.Naturschutz.Tabelle.ooeStrafrahmenOhneBewilligung .fliessgewaesserufer = ⟨100000, 3500000⟩ ∧
    AustrianLawLean.Naturschutz.Tabelle.ooeStrafrahmenOhneBewilligung .sonst = ⟨60000, 1000000⟩ := by
  decide

end AustrianLawLean.Faelle.WasserWald
