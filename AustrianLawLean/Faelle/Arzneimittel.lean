import AustrianLawLean.AMG.Zulassung
import AustrianLawLean.AMG.Rezeptpflicht
import AustrianLawLean.AMG.Werbung
import AustrianLawLean.AMG.Strafen
import AustrianLawLean.AMG.Bevorratung
import AustrianLawLean.ApothekenG.Konzession
import AustrianLawLean.ApothekenG.Hausapotheke
import AustrianLawLean.ApothekenG.Betrieb

/-!
# Fall: Eine neue Apotheke in Beispieltal, ein Rezept und ein Werbeinserat

**Fiktiver Fall.** Alle Personen, Orte, Unternehmen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Die Fristen sind nach den Regeln der Module gerechnet (siehe die Dateiköpfe von `AMG.Rezeptpflicht`, `ApothekenG.Hausapotheke`,
`ApothekenG.Betrieb`; die Berechnung als Jahrestag bzw. Rückrechnung ist dort eine Lesart, weil die Gesetze keine Berechnungsregel nennen).

## Sachverhalt

**Teil A, Apotheke und Hausapotheke.** Die Gemeinde Beispieltal (fiktiv) hat einen Arzt für Allgemeinmedizin, Dr. Muster, mit Kassenvertrag, der eine ärztliche Hausapotheke führt. Die nächste öffentliche Apotheke liegt im Nachbarort, 7 800 Straßenmeter entfernt.
Frau Beispiel will in Beispieltal eine neue öffentliche Apotheke errichten. Fragen:

1. Der Stellenplan enthält für Allgemeinmedizin nur anderthalb Planstellen: Gibt es Bedarf?
2. Der Stellenplan enthält zwei volle Planstellen. Die Apotheke im Nachbarort hat bisher 4 800 ständige Einwohner im Umkreis von vier Straßenkilometern und 900 weitere zu versorgende Personen; nach der Neuerrichtung würden es 4 300 Einwohner und 800 weitere sein. Gibt es Bedarf? Und
   wie ist es, wenn dort nach der Neuerrichtung 5 600 ständige Einwohner bleiben, bei bisher 6 200?
3. Die Konzession wird am 10. Mai 2027 rechtskräftig, die Apotheke geht am 1. September 2027 in Betrieb (Wegstrecke zum Berufssitz von Dr. Muster 1 200 Straßenmeter). Muss die Hausapothekenbewilligung von Dr. Muster zurückgenommen werden, wann endet der Hausapothekenbetrieb, und darf Dr. Muster
   in der Zwischenzeit bei einem Hausbesuch in 3 000 Straßenmetern Entfernung von der Apotheke Arzneimittel verabreichen?
4. Dr. Muster hört auf; die Nachfolgerin Dr. Beispiel (Kassenvertrag) beantragt die Hausapothekenbewilligung für den Berufssitz des Vorgängers, der 5 200 Straßenmeter von der nächsten öffentlichen Apotheke entfernt ist. Hat sie Anspruch?

**Teil B, Rezept, Abgabe, Werbung, Strafe und Betrieb.**

5. Ein Rezept wird am 12. Jänner 2027 ausgestellt, ohne besonderen Vermerk. Es wird am 2. Februar 2027 erstmals eingelöst. Wann sind die erste Abgabe und die Wiederholungen noch zulässig, wann läuft das Rezept ab?
6. Eine Drogerie bietet ein rezeptpflichtiges Arzneimittel an. Ist das zulässig, und was droht?
7. Ein Hersteller schaltet in einer Publikumszeitschrift ein Inserat für ein zugelassenes, rezeptpflichtiges Arzneimittel. Ist das zulässig, und was droht im Wiederholungsfall?
8. Ein Händler importiert aus einem anderen EWR-Staat ein Arzneimittel, das in Österreich zugelassen ist, ohne Gesundheitsrisiko. Braucht er eine Genehmigung, und was droht ohne sie? Wie ist es bei einer zentral zugelassenen Arzneispezialität?
9. Ein Zulassungsinhaber wird 2026 zur Bevorratung verpflichtet: Fabrikabgabepreis 100 Euro, Lagermehrkosten 8 Euro, 3-Monats-Euribor 2,00 %. Wie hoch ist die Entschädigung, bis wann ist der Antrag zu stellen, und wie ist es bei einem Anspruch, der erst 2028 entsteht?
10. Frau Beispiel will ihre Apotheke ab 1. Juli 2027 stilllegen und zeigt das am 2. Mai 2027 an. Ist das rechtzeitig, und wie lange kann die Behörde den Betrieb einem Leiter übertragen? Ist ein Betriebsurlaub zulässig, und was droht bei Verstoß gegen die Öffnungszeiten?

## Was der Fall zeigt

* **Hausapotheke verhindert den Bedarf (Frage 1):** Mit weniger als zwei vollen Planstellen und einer Vertragsarzt-Hausapotheke besteht kein Bedarf, auch nicht mit besonderen örtlichen Verhältnissen (`bedarf_hausapotheke`).
* **Versorgte Personen (Frage 2):** Die Zahl der weiterhin zu versorgenden Personen sinkt und bleibt unter 5 500: kein Bedarf; bei 5 600 verbleibenden Einwohnern ist er gegeben (`bedarf_personen`).
* **Rücknahme der Hausapothekenbewilligung (Frage 3):** Bei Wegstrecke bis 4 000 m ist zurückzunehmen; der Hausapothekenbetrieb endet drei Jahre nach Rechtskraft, am 10. Mai 2030; auch eine spätere Inbetriebnahme verschiebt das Ende (`hausapotheke_ruecknahme`); der Hausbesuch
  in 3 000 m Entfernung ist als rechtmäßig bestehende Hausapotheke gedeckt (`hausbesuch`).
* **Nachfolgerin (Frage 4):** Mehr als vier Straßenkilometer vom Berufssitz des Vorgängers genügen (`nachfolgerin`).
* **Rezept (Frage 5):** Die erste Abgabe ist bis 12. Februar 2027 zulässig, das Rezept ist bis 12. Jänner 2028 gültig, nach sechs Abgaben (Erstabgabe und fünf Wiederholungen) ist es erschöpft (`rezept_abgaben`). Die Rezeptgebühr wird hier nicht gerechnet; Gebühr und Befreiungen
  stehen im Modul `ASVG.Rezeptgebuehr` (für 2026: 7,55 Euro).
* **Drogerie (Frage 6):** Rezeptpflichtige Arzneimittel dürfen nur Apotheken (und Hersteller, Depositeure, Großhändler) bereithalten; bei Verstoß Geldstrafe bis zu 3 600 Euro und Verfall (`drogerie`).
* **Werbung (Frage 7):** An Laien unzulässig, bis zu 25 000 Euro, im Wiederholungsfall bis zu 50 000 Euro (`werbung_inserat`).
* **Parallelimport (Frage 8):** Genehmigung bei nicht zentral zugelassenen, Meldung bei zentral zugelassenen; ohne Genehmigung bis zu 25 000 Euro und Verfall (`parallelimport_fall`).
* **Bevorratung (Frage 9):** Lagerteil höchstens 5 Euro, Zinsen 2,25 Euro: zusammen 7,25 Euro; Antrag bis 31. Dezember 2027; ein Anspruch, der 2028 entsteht, besteht nach §§ 94k, 94l nicht mehr (`bevorratung_fall`).
* **Stilllegung und Betrieb (Frage 10):** Der späteste Tag für die Anzeige wäre der 1. Mai 2027, am 2. Mai ist sie verspätet; Übertragung längstens bis 2. Juli 2027; Betriebsurlaub verletzt die Betriebspflicht; Öffnungszeiten-Verstoß bis zu 5 000 Euro (`stilllegung_fall`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut und die NOR-Nummern stehen in den Dateiköpfen der importierten Module: ApoG §§ 9, 10, 13, 28, 29, 30, 41 (`ApothekenG.Konzession`, `ApothekenG.Hausapotheke`, `ApothekenG.Betrieb`); AMG §§ 7, 10c, 50a, 51, 83, 84, 94k, 94l, 95
(`AMG.Zulassung`, `AMG.Werbung`, `AMG.Strafen`, `AMG.Bevorratung`); Rezeptpflichtgesetz §§ 1, 4, 6, 7 (`AMG.Rezeptpflicht`).

## Nicht modelliert

* Wertungen im Einzelfall: besondere örtliche Verhältnisse, besonderer Notfall, die prognostische Zuordnung der Kundenpotenziale (VwGH Ra 2024/10/0145), die Gutachten der Kammern, Verfahren und Parteien, die persönlichen Voraussetzungen der Konzession.
* Verschulden und Verantwortlichkeit bei den Verwaltungsübertretungen, die Wiederholungsfälle im Einzelnen, die Verordnung zur Bevorratung selbst und die Nachweise der Mehrkosten.
* Rechtsprechung zur Praxis: Ein gefestigter Rechtssatz mit Zahlen, der als Praxisfall taugt, wurde nicht gefunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: neue Apotheke in Beispieltal, Hausapotheke, Rezept, Werbeinserat, Parallelimport, Bevorratung, Stilllegung (ApoG §§ 10, 13, 29, 30, 41; AMG §§ 7, 10c, 51, 84, 94k; RezeptPG §§ 4, 6) | `bedarf_hausapotheke`, `bedarf_personen`, `hausapotheke_ruecknahme`, `rezept_abgaben`, `bevorratung_fall`, `stilllegung_fall`

namespace AustrianLawLean.Faelle.Arzneimittel

open AustrianLawLean.Grundlagen (Datum)

/-- Teil A, Frage 1: Anderthalb Planstellen (drei halbe) und eine Vertragsarzt-Hausapotheke in der Gemeinde, nächste Apotheke 7 800 m entfernt, besondere Verhältnisse gesetzt: kein Bedarf. -/
theorem bedarf_hausapotheke :
    ApothekenG.Konzession.pruefe { ApothekenG.Konzession.grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 3, entfernungMeter := some 7800, ausnahmeEntfernung := true, ausnahmeZahl := true } = .keinBedarfHausapotheke := by
  decide

/-- Frage 2: Zwei volle Planstellen: kein Grund nach Abs 2 Z 1. Die Nachbarapotheke: vorher 4 800 Einwohner und 900 weitere (5 700), nachher 4 300 und 800 (5 100): verringert sich, unter 5 500: kein Bedarf;
    bei 6 200 vorher und 5 600 nachher: Bedarf. -/
theorem bedarf_personen :
    ApothekenG.Konzession.zuVersorgende 4800 900 = 5700 ∧ ApothekenG.Konzession.zuVersorgende 4300 800 = 5100 ∧
    ApothekenG.Konzession.pruefe { ApothekenG.Konzession.grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 4, entfernungMeter := some 7800, umliegende := [⟨4800, 900, 4300, 800⟩] } = .keinBedarfPersonen ∧
    ApothekenG.Konzession.pruefe { ApothekenG.Konzession.grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 4, entfernungMeter := some 7800, umliegende := [⟨6200, 0, 5600, 0⟩] } = .sachlichErfuellt := by
  decide

/-- Frage 3: Rechtskraft der Konzession am 10. Mai 2027, Inbetriebnahme am 1. September 2027, Wegstrecke 1 200 m, keine Ein-Arzt-Gemeinde: zurückzunehmen, Einstellung am 10. Mai 2030 (drei Jahre nach Rechtskraft;
    die Inbetriebnahme liegt davor). Wäre die Apotheke erst am 1. Juli 2030 in Betrieb gegangen, wäre der 1. Juli 2030 der Tag. -/
theorem hausapotheke_ruecknahme :
    ApothekenG.Hausapotheke.ruecknahme 1200 false ⟨2027, 5, 10⟩ (some ⟨2027, 9, 1⟩) = .zurueckAm ⟨2030, 5, 10⟩ ∧
    ApothekenG.Hausapotheke.ruecknahme 1200 false ⟨2027, 5, 10⟩ (some ⟨2030, 7, 1⟩) = .zurueckAm ⟨2030, 7, 1⟩ := by
  decide

/-- Frage 3, Hausbesuch: Dr. Muster führt eine rechtmäßig bestehende Hausapotheke; die Einschränkung auf den Umkreis von vier Straßenkilometern gilt für sie nicht (§ 30 Abs 1 Satz 2); ohne diese Eigenschaft wäre
    die Verabreichung im Umkreis von 3 000 m nicht gedeckt. -/
theorem hausbesuch :
    ApothekenG.Hausapotheke.verabreichung false (some 3000) true false = .erlaubt ∧
    ApothekenG.Hausapotheke.verabreichung false (some 3000) false false = .umkreis := by
  decide

/-- Frage 4: Die Nachfolgerin mit Kassenvertrag, Berufssitz des Vorgängers 5 200 m entfernt: Anspruch nach Abs 1a; als gewöhnliche Antragstellerin (kein Nachfolgefall) wäre der Berufssitz zu nah (Abs 1 Z 3). -/
theorem nachfolgerin :
    ApothekenG.Hausapotheke.pruefe ⟨true, true, false, some 5200, true⟩ = .anspruch ∧
    ApothekenG.Hausapotheke.pruefe ⟨true, true, false, some 5200, false⟩ = .zuNah := by
  decide

/-- Frage 5: Rezept vom 12. Jänner 2027, erste Abgabe am 2. Februar 2027 zulässig; letzter Tag der Erstabgabe der 12. Februar; Gültigkeit bis 12. Jänner 2028; nach der fünften Wiederholung (bisher fünf Abgaben nach der ersten)
    am 2. November 2027 noch zulässig, am 2. Dezember 2027 mit sechs bisherigen Abgaben verboten. -/
theorem rezept_abgaben :
    AMG.Rezeptpflicht.ersteAbgabeBis ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ = ⟨2027, 2, 12⟩ ∧
    AMG.Rezeptpflicht.gueltigBis ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ = ⟨2028, 1, 12⟩ ∧
    AMG.Rezeptpflicht.pruefeAbgabe ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ ⟨2027, 2, 2⟩ 0 false = .zulaessig ∧
    AMG.Rezeptpflicht.pruefeAbgabe ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ ⟨2027, 11, 2⟩ 5 false = .zulaessig ∧
    AMG.Rezeptpflicht.pruefeAbgabe ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ ⟨2027, 12, 2⟩ 6 false = .verbotenWiederholungenErschoepft := by
  decide

/-- Frage 6: Eine Drogerie (jeder andere als Apotheke, Hersteller, Depositeur, Großhändler) darf rezeptpflichtige Arzneimittel nicht bereithalten; die Höchststrafe beträgt 3 600 Euro (360 000 Cent), das Arzneimittel unterliegt dem Verfall. -/
theorem drogerie :
    AMG.Rezeptpflicht.apothekenvorbehalt .andere false = .nurApotheken ∧
    AMG.Rezeptpflicht.hoechststrafeCent .bereithaltenAusserhalbApotheke = 360000 ∧
    AMG.Rezeptpflicht.verfall .bereithaltenAusserhalbApotheke = true := by
  decide

/-- Frage 7: Laienwerbung für ein zugelassenes, rezeptpflichtiges Arzneimittel: unzulässig; Strafrahmen bis 25 000 Euro, im Wiederholungsfall bis 50 000 Euro, ohne Verfall. -/
theorem werbung_inserat :
    AMG.Werbung.pruefeWerbung ⟨.zugelassen, true, false⟩ .laien false false = .unzulaessigRezeptpflichtigAnLaien ∧
    AMG.Strafen.strafbarkeit .werbungUnzulaessig false false = .verwaltungsstrafe 2500000 false ∧
    AMG.Strafen.strafbarkeit .werbungUnzulaessig false true = .verwaltungsstrafe 5000000 false := by
  decide

/-- Frage 8: Parallelimport aus dem EWR einer in Österreich zugelassenen Arzneispezialität ohne Gesundheitsrisiko: Genehmigung; bei zentraler Zulassung Meldung. Ohne Genehmigung bis 25 000 Euro (50 000 Euro im Wiederholungsfall) mit Verfall. -/
theorem parallelimport_fall :
    AMG.Zulassung.parallelimport ⟨true, true, true, false⟩ = .genehmigungNoetig ∧
    AMG.Zulassung.parallelimport ⟨true, true, true, true⟩ = .meldungNoetig ∧
    AMG.Strafen.strafbarkeit .parallelimportOhneGenehmigung false false = .verwaltungsstrafe 2500000 true ∧
    AMG.Strafen.strafbarkeit .parallelimportOhneGenehmigung false true = .verwaltungsstrafe 5000000 true := by
  decide

/-- Frage 9: Entstehung 2026, Fabrikabgabepreis 100 Euro, Lagermehrkosten 8 Euro, Euribor 2,00 % (200 Basispunkte): 5 Euro Lagerteil (Deckel) und 2,25 Euro Zinsen, zusammen 725 Cent; der Antrag für die Kosten des Jahres 2026 ist bis 31. Dezember 2027
    zu stellen; ein Anspruch, der am 1. Jänner 2028 entsteht, besteht nach §§ 94k und 94l nicht mehr. -/
theorem bevorratung_fall :
    AMG.Bevorratung.mehrkosten ⟨2026, 11, 1⟩ 800 10000 200 = .betrag 725 ∧
    AMG.Bevorratung.antragSpaetestens 2026 = ⟨2027, 12, 31⟩ ∧
    AMG.Bevorratung.mehrkosten ⟨2028, 1, 1⟩ 800 10000 200 = .keinAnspruch := by
  decide

/-- Frage 10: Stilllegung ab 1. Juli 2027: spätester Tag der Anzeige der 1. Mai 2027; Anzeige am 2. Mai 2027: verspätet, Übertragung längstens bis 2. Juli 2027; Betriebsurlaub verletzt die Betriebspflicht;
    der Verstoß gegen Öffnungszeiten kostet bis zu 5 000 Euro (500 000 Cent). -/
theorem stilllegung_fall :
    ApothekenG.Betrieb.spaetesteAnzeige ⟨2027, 7, 1⟩ = ⟨2027, 5, 1⟩ ∧
    ApothekenG.Betrieb.stilllegung ⟨2027, 7, 1⟩ (some ⟨2027, 5, 2⟩) = .verspaetet ⟨2027, 7, 2⟩ ∧
    ApothekenG.Betrieb.betriebspflicht .betriebsurlaub = .verletzt ∧
    ApothekenG.Betrieb.einordnung ⟨false, true, false, false⟩ false = .strafbar .abs2 500000 := by
  decide

end AustrianLawLean.Faelle.Arzneimittel
