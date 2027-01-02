import AustrianLawLean.AMG.Rezeptpflicht
import AustrianLawLean.AMG.Abgabe
import AustrianLawLean.AMG.Werbung
import AustrianLawLean.AMG.Strafen
import AustrianLawLean.ApothekenG.Konzession
import AustrianLawLean.ApothekenG.Hausapotheke

/-!
# Fragen: Arzneimittel und Apotheken

Beispielfragen an die Module von AP 153 (Arzneimittelgesetz, Apothekengesetz, Rezeptpflichtgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module); manche Fristen sind Lesarten, weil das
Gesetz keine Berechnungsregel nennt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Arzneimittel

/-! ## Rezept und Abgabe -/

open AMG.Rezeptpflicht in
/-- **Frage:** Mein Arzt hat mir am Dienstag, 12. Jänner 2027, ein Rezept ausgestellt, ohne besonderen Vermerk. Ich löse es erst am Freitag, 19. Februar 2027, in der Apotheke ein. Darf die Apotheke noch darauf abgeben?
    **Antwort:** Nein, die erste Abgabe muss binnen einem Monat nach dem Ausstellungsdatum erfolgen (§ 4 Abs 1 Rezeptpflichtgesetz), das Modell rechnet den letzten Tag mit dem 12. Februar 2027; die Gültigkeit des Rezepts von zwölf Monaten
    (bis 12. Jänner 2028) hilft dafür nicht. Die Berechnung der beiden Zeiträume als Jahrestag ist eine Lesart des Modells, das Gesetz nennt keine Berechnungsregel. -/
theorem frage_rezept_erste_abgabe :
    ersteAbgabeBis ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ = ⟨2027, 2, 12⟩ ∧
    pruefeAbgabe ⟨⟨2027, 1, 12⟩, none, none, false, true⟩ ⟨2027, 2, 19⟩ 0 false = .verbotenErsteAbgabeZuSpaet := by
  decide

open AMG.Abgabe in
/-- **Frage:** Meine öffentliche Apotheke in Österreich hat den Internetversand dem Bundesamt vorschriftsgemäß angezeigt. Darf ich ein rezeptpflichtiges, zugelassenes Arzneimittel an Verbraucher im Versand abgeben?
    **Antwort:** Nein, im Fernabsatz dürfen nur zugelassene oder registrierte Arzneimittel abgegeben werden, die nicht rezeptpflichtig sind (§ 59 Abs 9 AMG); die Anzeige nach § 59a ändert daran nichts. In der Apotheke über den Ladentisch darf das
    rezeptpflichtige Arzneimittel (mit Rezept) abgegeben werden. -/
theorem frage_versand_rezeptpflichtig :
    pruefeAbgabe .oeffentlicheApotheke ⟨true, true, false, false⟩ .fernabsatzInland true = .fernabsatzVerboten ∧
    pruefeAbgabe .oeffentlicheApotheke ⟨true, true, false, false⟩ .persoenlich false = .zulaessig := by
  decide

/-! ## Werbung und Strafe -/

open AMG.Werbung in
open AMG.Strafen in
/-- **Frage:** Ein Hersteller will in einer Publikumszeitschrift für ein zugelassenes, rezeptpflichtiges Arzneimittel werben. Ist das zulässig, und was droht bei unzulässiger Werbung? **Antwort:** Nein, an Laien darf für ein rezeptpflichtiges
    Arzneimittel nicht geworben werden (§ 51 Abs 1 Z 1 AMG), außer im Rahmen einer von einer Gebietskörperschaft durchgeführten oder unterstützten Impfkampagne (§ 51 Abs 2). Unzulässige Werbung ist eine Verwaltungsübertretung (§ 84 Abs 1 Z 19 AMG) mit einer Geldstrafe bis zu 25 000 Euro,
    im Wiederholungsfall bis zu 50 000 Euro, ohne Verfall der Arzneimittel nach Abs 3 (im Modell); Werbung an Fachkreise ist davon getrennt zu beurteilen. -/
theorem frage_werbung_rezeptpflichtig :
    pruefeWerbung ⟨.zugelassen, true, false⟩ .laien false false = .unzulaessigRezeptpflichtigAnLaien ∧
    pruefeWerbung ⟨.zugelassen, true, false⟩ .laien true false = .zulaessig ∧
    strafbarkeit .werbungUnzulaessig false false = .verwaltungsstrafe 2500000 false ∧
    strafbarkeit .werbungUnzulaessig false true = .verwaltungsstrafe 5000000 false := by
  decide

/-! ## Konzession und Hausapotheke -/

open ApothekenG.Konzession in
/-- **Frage:** In unserer Gemeinde ordiniert ein Arzt für Allgemeinmedizin mit Kassenvertrag und führt eine Hausapotheke; der Stellenplan enthält anderthalb Planstellen für Allgemeinmedizin. Ich möchte eine Apotheke eröffnen, die nächste öffentliche Apotheke ist
    7 800 m entfernt. Bekomme ich die Konzession, wenn besondere örtliche Verhältnisse für eine Apotheke sprechen? **Antwort:** Nein, nach § 10 Abs 2 Z 1 ApoG besteht kein Bedarf, wenn in der Gemeinde ein Vertragsarzt eine Hausapotheke führt und der Stellenplan weniger als zwei volle Planstellen
    enthält; die Ausnahmen für besondere örtliche Verhältnisse (§ 10 Abs 6 und 6a) betreffen nur die Entfernung von 500 m und die Zahl von 5 500 Personen, nicht diesen Grund. -/
theorem frage_konzession_hausapotheke :
    pruefe { grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 3, entfernungMeter := some 7800, ausnahmeEntfernung := true, ausnahmeZahl := true } =
      .keinBedarfHausapotheke ∧
    pruefe { grundfall with hausapothekeVertragsarzt := true, planstellenHalbe := 4, entfernungMeter := some 7800 } = .sachlichErfuellt := by
  decide

open ApothekenG.Hausapotheke in
/-- **Frage:** Ich bin Arzt für Allgemeinmedizin mit Kassenvertrag, in meiner Gemeinde gibt es keine öffentliche Apotheke, mein Berufssitz ist genau 6 000 Straßenmeter von der nächsten Apotheke entfernt. Habe ich Anspruch auf die Bewilligung einer Hausapotheke?
    **Antwort:** Nein, der Berufssitz muss von der Apotheke mehr als sechs Straßenkilometer entfernt sein (§ 29 Abs 1 Z 3 ApoG); genau 6 000 m genügen nicht, 6 001 m schon. Bei einem Nachfolger eines hausapothekenführenden Arztes genügen mehr als vier Straßenkilometer, gemessen vom
    Berufssitz des Vorgängers (§ 29 Abs 1a). -/
theorem frage_hausapotheke_sechs_kilometer :
    pruefe ⟨true, true, false, some 6000, false⟩ = .zuNah ∧
    pruefe ⟨true, true, false, some 6001, false⟩ = .anspruch ∧
    pruefe ⟨true, true, false, some 4001, true⟩ = .anspruch := by
  decide

end AustrianLawLean.Fragen.Arzneimittel
