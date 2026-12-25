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
/-- **Frage:** Sie waren wegen Ihrer politischen Haltung 13 Monate und 5 Tage in Haft und stellen 2026 den Antrag auf
Haftentschädigung. Zählen die 5 Tage als ganzer Monat?
**Antwort:** Ja. Angefangene Monate zählen voll, das sind 14 Monate zu 62,50 €, zusammen 875,00 € (Antrag 2026). Das gilt für
Haft zwischen 1933 und 1945, auch wegen Abstammung, Religion oder Nationalität. Sie brauchen eine Amtsbescheinigung oder
einen Opferausweis und dürfen an der Haft nicht mitschuldig sein. -/
theorem frage_angefangener_monat :
    entschaedigungOpfer beispielHaft = some 87500 ∧ entschaedigungOpfer { beispielHaft with mitschuld := .ja } = some 0 ∧
    entschaedigungOpfer { beispielHaft with ausweis := false } = some 0 ∧
    entschaedigungOpfer { beispielHaft with haftAusGruenden := .nein } = some 0 :=
  ⟨haft_opfer_14_monate.2, by decide, by decide, by decide⟩

open AustrianLawLean.OFG.Haftentschaedigung in
/-- **Frage:** Ihr Vater war 12 Monate und Ihre Mutter 8 Monate in Haft, davon 6 Monate gleichzeitig. Bekommen Sie als
Kind 2026 für alle 20 Monate Entschädigung?
**Antwort:** Nein. Für die 6 gemeinsamen Monate gibt es je 93,75 €, für die übrigen Monate nur nach einem Elternteil. Nach dem
Vater sind das noch 6 Monate zu 31,25 €, zusammen 750,00 € (2026). Das setzt voraus, dass Sie als Kind überhaupt Anspruch haben
und noch niemand die Entschädigung bekommen hat. -/
theorem frage_beide_eltern : kindBeiderEltern ⟨2026, 3, 1⟩ 12 8 6 = some 75000 := kind_nur_ein_elternteil.1

open AustrianLawLean.OFG.Haftentschaedigung in
/-- **Frage:** Sie mussten sechs Monate lang den Judenstern tragen und waren in dieser Zeit nicht zugleich eingesperrt. Wird
eine frühere Haftentschädigung davon abgezogen?
**Antwort:** Nein. Ohne zeitliche Überschneidung wird nichts abgezogen, Sie bekommen 436,04 € (Antrag 2026). Das gilt für
österreichische Staatsbürger und für Personen, die 1938 Bundesbürger waren oder davor mehr als zehn Jahre in Österreich
lebten. Muss ein anderer Staat zahlen, gibt es nichts. -/
theorem frage_stern_ohne_anrechnung :
    judenstern ⟨2026, 3, 1⟩ .ja 6 false .keine 20000 = some 43604 ∧ judenstern ⟨2026, 3, 1⟩ .nein 6 false .keine 0 = some 0 ∧
    judenstern ⟨2026, 3, 1⟩ .ja 6 true .keine 0 = some 0 :=
  ⟨judenstern_ohne_ueberschneidung.1, by decide, by decide⟩

open AustrianLawLean.OFG.Rentenfuersorge in
/-- **Frage:** Sie sind ein alleinstehendes Opfer mit Amtsbescheinigung, bekommen keine Opferrente und haben gar kein
Einkommen. Bekommen Sie 2026 die volle Unterhaltsrente?
**Antwort:** Ja. Sie bekommen 1 670,40 € im Monat (2026). Haben Sie eigenes Einkommen, verweist das Gesetz auf Regeln, die es
seit 2005 nicht mehr gibt. Dann ist der Betrag offen. -/
theorem frage_alleinstehend_ohne_opferrente :
    unterhaltsrenteZehntel { beispielRente with opferrente := false, einkommen := 0 } 2026 = some 1670400 ∧
    unterhaltsrenteZehntel { beispielRente with opferrente := false, einkommen := 1 } 2026 = none :=
  ⟨alleinstehend_ohne_opferrente_ohne_einkommen, alleinstehend_ohne_opferrente_mit_einkommen_offen.1⟩

open AustrianLawLean.OFG.Rentenfuersorge in
/-- **Frage:** Nach dem Tod eines Opfers werden 2026 aus diesem Anlass 1 000 € aus der Sozialversicherung gezahlt. Wird alles
vom Sterbegeld abgezogen?
**Antwort:** Nein. Abgezogen werden höchstens 732,30 €, vom vollen Sterbegeld von 1 828,00 € bleiben also 1 095,70 € (2026).
Sterbegeld gibt es nach § 12a Opferfürsorgegesetz, wenn die verstorbene Person eine Amtsbescheinigung hatte oder laufend Geld
nach diesem Gesetz bekam. Wer nur einen Opferausweis hatte, muss ein niedriges Einkommen gehabt haben. -/
theorem frage_sterbegeld_deckel :
    sterbegeld 100000 2026 = some 109570 ∧ sterbegeldAnspruch true false false 999999 2026 = some true ∧
    sterbegeldAnspruch false true false 167039 2026 = some true ∧ sterbegeldAnspruch false true false 167040 2026 = some false ∧
    sterbegeldAnspruch false false false 0 2026 = some false :=
  ⟨sterbegeld_2026.2.2.1, by decide, by decide, by decide, by decide⟩

open AustrianLawLean.OFG.Tatbestaende in
/-- **Frage:** Sie mussten wegen der Verfolgung fliehen und lebten drei Jahre in der Emigration. Gilt das als erhebliche
Schädigung?
**Antwort:** Nein. Eine erzwungene Emigration zählt erst ab dreieinhalb Jahren. Bei besonderen Umständen kann das Ministerium
auf Antrag der Opferfürsorgekommission davon absehen. -/
theorem frage_emigration_drei_jahre :
    erheblichGeschaedigt ⟨2026, 1, 1⟩ .ja .ja (.emigration 36) = some .nein ∧
    erheblichGeschaedigt ⟨2026, 1, 1⟩ .ja .ja (.emigration 42) = some .ja := by decide

open AustrianLawLean.OFG.Tatbestaende in
/-- **Frage:** Sie sind 2000 geboren und bekommen als Kind eines Opfers Leistungen, weil das Opfer für Ihren Unterhalt
gesorgt hat oder sorgen müsste. Enden sie schon an Ihrem 24. Geburtstag im Mai 2024?
**Antwort:** Nein. Sie enden erst mit Ende des Jahres 2024. Auf begründetes Ansuchen kann das Ministerium sie länger
gewähren. -/
theorem frage_kind_bis_jahresende :
    erloschen beispielKind = some none ∧ erloschen { beispielKind with stichtag := ⟨2025, 1, 1⟩ } = some (some .alter) ∧
    erloschen { beispielKind with stichtag := ⟨2025, 1, 1⟩, erstrecktBis := some 2025 } = some none :=
  ⟨erloeschen_kinder.1, erloeschen_kinder.2.1, by decide⟩

end AustrianLawLean.Fragen.Opferfuersorge
