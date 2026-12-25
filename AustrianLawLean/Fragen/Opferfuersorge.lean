import AustrianLawLean.OFG.Tatbestaende
import AustrianLawLean.OFG.Rentenfuersorge
import AustrianLawLean.OFG.Haftentschaedigung

/-!
# Fragen: Opferfürsorge (Entschädigungen, Renten, Hinterbliebene)

Beispielfragen an die Module `OFG/Tatbestaende.lean`, `OFG/Rentenfuersorge.lean` und `OFG/Haftentschaedigung.lean`. Die
Antworten gelten im Modell (siehe die Dateiköpfe mit Fassung, Annahmen und Lesarten). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Opferfuersorge

/-! ## Opferfürsorge -/

open AustrianLawLean.OFG.Haftentschaedigung in
/-- **Frage:** Ich war 13 Monate und 5 Tage in Haft, habe eine Amtsbescheinigung und stelle den Antrag im März 2026. Zählen
die 5 Tage als eigener Monat?
**Antwort:** Ja. Angefangene Monate gelten als volle (§ 13a Abs 5 OFG): 14 Monate zu 62,50 € sind 875,00 €, wenn die Haft aus
den genannten Gründen war und keine Mitschuld vorliegt. -/
theorem frage_angefangener_monat : entschaedigungOpfer beispielHaft = some 87500 := haft_opfer_14_monate.2

open AustrianLawLean.OFG.Haftentschaedigung in
/-- **Frage:** Mein Vater war 12 und meine Mutter 8 Monate in Haft, davon 6 gleichzeitig. Bekomme ich für alle 20 Monate
Entschädigung?
**Antwort:** Nein. Für die 6 gemeinsamen Monate je 93,75 €, für die übrigen Monate nur nach einem Elternteil (VwGH 1369/67),
hier nach dem Vater: 6 Monate zu 31,25 €, zusammen 750,00 €. Vorausgesetzt ist, dass der Anspruch nach § 13a besteht (auch dass Sie als Kind die Unterhaltsvoraussetzung erfüllen), keine
Witwe vorgeht, niemand die Entschädigung schon erhalten hat und Sie nicht mit Geschwistern teilen. -/
theorem frage_beide_eltern : kindBeiderEltern ⟨2026, 3, 1⟩ 12 8 6 = some 75000 := kind_nur_ein_elternteil.1

open AustrianLawLean.OFG.Haftentschaedigung in
/-- **Frage:** Ich habe den Judenstern sechs Monate getragen und in dieser Zeit keine andere Freiheitsbeschränkung erlitten.
Wird eine frühere Haftentschädigung angerechnet?
**Antwort:** Nein. Ohne Überschneidung wird nicht angerechnet (§ 14a Abs 2 OFG): 436,04 €, wenn Sie zum Personenkreis des
Abs 1 gehören und kein anderer Staat zu entschädigen hat. -/
theorem frage_stern_ohne_anrechnung : judenstern ⟨2026, 3, 1⟩ .ja 6 false .keine 20000 = some 43604 :=
  judenstern_ohne_ueberschneidung.1

open AustrianLawLean.OFG.Rentenfuersorge in
/-- **Frage:** Ich bin ein alleinstehendes Opfer mit Amtsbescheinigung, habe keinen Anspruch auf Opferrente und kein
Einkommen. Sagt das Gesetz, wie hoch meine Unterhaltsrente 2026 ist?
**Antwort:** Offen. § 11 Abs 5 OFG verweist für diesen Fall auf Sätze des Abs 7, die es seit 1. Juli 2005 nicht mehr gibt. -/
theorem frage_alleinstehend_ohne_opferrente :
    unterhaltsrenteZehntel { beispielRente with opferrente := false, einkommen := 0 } 2026 = none :=
  alleinstehend_ohne_opferrente_offen.1

open AustrianLawLean.OFG.Rentenfuersorge in
/-- **Frage:** Beim Tod des Opfers wurden 1 000 € aus der Sozialversicherung gezahlt. Wird alles auf das Sterbegeld 2026
angerechnet?
**Antwort:** Nein. Angerechnet werden höchstens 732,30 €; vom vollen Sterbegeld von 1 828,00 € bleiben 1 095,70 €. -/
theorem frage_sterbegeld_deckel : sterbegeld 100000 2026 = some 109570 := sterbegeld_2026.2.2.1

open AustrianLawLean.OFG.Tatbestaende in
/-- **Frage:** Die erzwungene Emigration eines Opfers dauerte drei Jahre. Ist das eine Schädigung in erheblichem Ausmaß?
**Antwort:** Nein. § 1 Abs 2 lit f OFG verlangt mindestens dreieinhalb Jahre (42 Monate). Eine Nachsicht nach § 1 Abs 6 und andere Buchstaben bleiben unberührt. -/
theorem frage_emigration_drei_jahre :
    erheblichGeschaedigt ⟨2026, 1, 1⟩ .ja .ja (.emigration 36) = some .nein := by decide

open AustrianLawLean.OFG.Tatbestaende in
/-- **Frage:** Ich bin 2000 geboren und bekomme Leistungen als Kind eines Opfers. Endet die Anspruchsberechtigung schon an
meinem 24. Geburtstag im Mai 2024?
**Antwort:** Nein. Sie erlischt mit Ende des Jahres, in dem das 24. Lebensjahr vollendet wird (§ 15 Abs 1 lit c OFG), hier mit Ende 2024. Eine Erstreckung darüber hinaus kann beantragt werden. -/
theorem frage_kind_bis_jahresende : erloschen beispielKind = some none := erloeschen_kinder.1

end AustrianLawLean.Fragen.Opferfuersorge
