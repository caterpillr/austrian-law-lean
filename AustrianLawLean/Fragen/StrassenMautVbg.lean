import AustrianLawLean.VbgStrG.Gebuehren
import AustrianLawLean.VbgStrG.Genossenschaft
import AustrianLawLean.VbgStrG.Widmung
import AustrianLawLean.VbgStrG.Planung

/-!
# Fragen: Maut, Straßengenossenschaft und öffentlicher Weg in Vorarlberg

Beispielfragen an die Module `VbgStrG.Gebuehren`, `VbgStrG.Genossenschaft`, `VbgStrG.Widmung` und `VbgStrG.Planung`. Die Antworten gelten
im Modell (siehe Dateikopf der Module), Stand des Vorarlberger Straßengesetzes laut RIS am 28. 12. 2026, und für Vorfälle ab dem
Geltungsbeginn der jeweiligen Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenMautVbg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie haben einen Behindertenausweis nach § 29b StVO und fahren in Vorarlberg in einem Kleinbus für neun Fahrgäste auf einer
mautpflichtigen Straße mit. Sind Sie von der Gebühr befreit?
**Antwort:** Nein. Für Ausweisinhaber nennt die Befreiung nur Personenkraftwagen (§ 58b Abs 7 Straßengesetz), und als Personenkraftwagen gilt
dort nur ein Fahrzeug für höchstens acht Fahrgäste. Im Pkw wären Sie befreit. -/
theorem frage_vbg_maut_ausweis :
    AustrianLawLean.VbgStrG.Gebuehren.befreit ⟨2026, 6, 1⟩
      (.ausweis29b (AustrianLawLean.VbgStrG.Gebuehren.klasse 3000 (.personen 9))) = some false ∧
    AustrianLawLean.VbgStrG.Gebuehren.befreit ⟨2026, 6, 1⟩
      (.ausweis29b (AustrianLawLean.VbgStrG.Gebuehren.klasse 3000 (.personen 8))) = some true := by decide

/-- **Frage:** Ein Grundeigentümer hält in Vorarlberg 60 % des Einheitswerts im künftigen Genossenschaftsgebiet, neun Nachbarn zusammen
40 %. Ist er allein die Mehrheit, die eine Straßengenossenschaft beantragen kann?
**Antwort:** Ja. Die Mehrheit wird in Vorarlberg nach dem Einheitswert der Grundstücke berechnet, nicht nach Köpfen (§ 25 Abs 3
Straßengesetz). Verfügt wird die Genossenschaft aber nur, wenn auch die übrigen Voraussetzungen vorliegen und die Straße offensichtlich
auch der Minderheit nützt. -/
theorem frage_vbg_genossenschaft_mehrheit :
    AustrianLawLean.VbgStrG.Genossenschaft.mehrheitNachEinheitswert ⟨2026, 6, 1⟩ 6000000 10000000 = some true ∧
    AustrianLawLean.VbgStrG.Genossenschaft.bildungZuVerfuegen ⟨2026, 6, 1⟩ true true .ja .nein = some .nein := by decide

/-- **Frage:** Über Ihr Grundstück in Vorarlberg gehen seit März 2006 alle, die zum See wollen. Sie haben nur den Nachbarn geschrieben,
dass Sie das nicht dulden. Ist der Weg nach 20 Jahren eine öffentliche Privatstraße?
**Antwort:** Ja, wenn ein Verkehrsbedürfnis der Allgemeinheit besteht. Schreiben an bestimmte Personen sind nach dem VwGH nicht
unmissverständlich; eine dauerhafte Absperrung oder Aufschrift vor Ablauf der 20 Jahre hätte die Widmung verhindert (§ 30 Abs 1
Straßengesetz). -/
theorem frage_vbg_weg_zwanzig_jahre :
    AustrianLawLean.VbgStrG.Widmung.stillschweigendGewidmet ⟨2026, 6, 1⟩ ⟨2006, 3, 2⟩ .ja
      (some ⟨.schreiben, ⟨2020, 1, 1⟩, false⟩) = some .ja ∧
    AustrianLawLean.VbgStrG.Widmung.stillschweigendGewidmet ⟨2026, 6, 1⟩ ⟨2006, 3, 2⟩ .ja
      (some ⟨.unmissverstaendlich, ⟨2026, 3, 1⟩, false⟩) = some .nein := by decide

/-- **Frage:** Ihre Gemeinde in Vorarlberg will, dass das Land die Hälfte der Erhaltung des erforderlichen Gehsteigs an der Landesstraße im Ort zahlt. Muss
es das ohne Vereinbarung?
**Antwort:** Nein. Die erforderlichen Gehsteige im Ortsgebiet an Landesstraßen zahlt in Vorarlberg zur Gänze die Gemeinde, Bau und Erhaltung (§ 14 Abs 2
Straßengesetz). -/
theorem frage_vbg_gehsteig_kosten :
    AustrianLawLean.VbgStrG.Planung.gemeindeAnteil ⟨2026, 6, 1⟩ .gehsteigErhaltung = some 100 := by decide

end AustrianLawLean.Fragen.StrassenMautVbg
