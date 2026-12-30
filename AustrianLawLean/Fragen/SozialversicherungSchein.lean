import AustrianLawLean.ASVG.Sachverhalt539a
import AustrianLawLean.ASVG.NachantraegeAltfaelle547

/-!
# Fragen: Sozialversicherung bei Werkvertrag, Abreden und alten Berufskrankheiten

Beispielfragen an die Module `ASVG/Sachverhalt539a.lean` (§§ 539, 539a ASVG) und `ASVG/NachantraegeAltfaelle547.lean`
(§ 575 Abs 11 ASVG). Wo der Text schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialversicherungSchein

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Vertrag und Wirklichkeit -/

/-- **Frage:** In Österreich steht auf Ihrem Vertrag „Werkvertrag“, gearbeitet wird aber wie bei einer Anstellung. Zählt für die Sozialversicherung die Überschrift?
    **Antwort:** Nein, es zählt, was tatsächlich gelebt wird (§ 539a Abs 1 ASVG). Ob daraus eine Pflichtversicherung folgt, richtet sich nach den Merkmalen des § 4 ASVG. Sammeln Sie, was Arbeitszeit, Weisungen und Arbeitsmittel belegt, bitten Sie die Österreichische Gesundheitskasse um Prüfung und verlangen Sie darüber einen Bescheid (§ 410 Abs 1 Z 7 ASVG). Warten Sie nicht: Das Recht, Beiträge festzustellen, verjährt grundsätzlich drei Jahre nach Fälligkeit, in manchen Fällen erst nach fünf (§ 68 Abs 1 ASVG). -/
theorem frage_werkvertrag_gelebt_als_anstellung :
    Sachverhalt539a.massgeblich ⟨1, .abweichend 2, .nein, none, .nein, none⟩ = some 2 := by
  decide

/-- **Frage:** Zum Schein haben Sie in Österreich einen Vertrag unterschrieben, in Wahrheit war etwas anderes vereinbart. Was gilt für die Sozialversicherung?
    **Antwort:** Es gilt das verdeckte Geschäft, der Scheinvertrag zählt nicht (§ 539a Abs 4 ASVG). Verdeckt er gar nichts, zählt nur, was wirklich geschehen ist. Ob ein Scheingeschäft vorliegt, muss im Verfahren festgestellt werden. -/
theorem frage_scheinvertrag :
    Sachverhalt539a.massgeblich ⟨1, .wieVereinbart, .ja, some 4, .nein, none⟩ = some 4 := by
  decide

/-- **Frage:** Sie haben in Österreich vorab unterschrieben, dass Sie auch die Sozialversicherungsbeiträge des Dienstgebers selbst zahlen. Gilt das?
    **Antwort:** Nein, eine solche Vereinbarung ist ohne Wirkung (§ 539 ASVG, Oberster Gerichtshof). Verlangen Sie den zu viel abgezogenen Betrag schriftlich vom Dienstgeber. Dafür können kurze Fristen gelten, warten Sie also nicht. Anders ist es, wenn der Dienstgeber nur vor dem Vertrag seine Gesamtkosten gerechnet und Ihnen dann das Entgelt angeboten hat. -/
theorem frage_dienstgeberanteil_selbst_zahlen :
    Sachverhalt539a.asvg_539 true false ja = .unwirksam ∧ Sachverhalt539a.asvg_539 true true ja = .nichtErfasst := by
  decide

/-! ## Alte Berufskrankheit -/

/-- **Frage:** Sie hatten am 1. August 1998 in Österreich eine Krankheit, die erst durch die Gesetzesänderung dieses Jahres als Berufskrankheit gilt, und haben nie einen Antrag gestellt. Geht das heute noch?
    **Antwort:** Ja, Sie können den Antrag noch stellen (§ 575 Abs 11 ASVG). Leistungen gibt es dann frühestens ab dem Tag Ihres Antrags, und nur, wenn die Erkrankung nach dem 31. Dezember 1955 eingetreten ist und die übrigen Voraussetzungen erfüllt sind, für eine Rente etwa eine ausreichende Minderung der Erwerbsfähigkeit. Stellen Sie den Antrag bei der Allgemeinen Unfallversicherungsanstalt und verlangen Sie einen Bescheid; gegen ihn können Sie beim Arbeits- und Sozialgericht klagen. -/
theorem frage_alte_berufskrankheit_heute :
    NachantraegeAltfaelle547.beginn .berufskrankheit1998 ja ⟨1990, 5, 2⟩ ⟨2026, 12, 30⟩ = .fruehestens ⟨2026, 12, 30⟩ := by
  decide +kernel

end AustrianLawLean.Fragen.SozialversicherungSchein
