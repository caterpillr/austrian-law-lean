import AustrianLawLean.MTDG.Anordnung
import AustrianLawLean.MTDG.Notfall
import AustrianLawLean.MTDG.Vorbehalt

/-!
# Fragen: Was die MTD-Berufe dürfen und wann sie eine Anordnung brauchen

Beispielfragen an die Module `MTDG.Kompetenzen`, `MTDG.Anordnung`, `MTDG.Notfall` und `MTDG.Vorbehalt` (MTD-Gesetz 2024). Stand der
Vorschriften: 28. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MtdKompetenzen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MTDG

/-- **Frage:** Ihre Zahnärztin ordnet Ergotherapie an. Darf der Ergotherapeut danach behandeln?
**Antwort:** Nein, so ist das Gesetz am ehesten zu verstehen: Die Ergotherapie braucht eine ärztliche Anordnung, die zahnärztliche
nennt es dort nicht (§ 11 Abs 1). Das gilt außerhalb der Prävention; von Verordnungen nach § 12 abgesehen. -/
theorem frage_zahnarzt_ergotherapie :
    Anordnung.anordnungGenuegt ⟨2026, 12, 28⟩ .ergotherapie false (some ⟨.zahnarzt, false⟩) = some .nein := by decide +kernel

/-- **Frage:** Dieselbe Zahnärztin ordnet Physiotherapie an (nicht bloß eine allgemeine Überweisung). Darf die Physiotherapeutin behandeln?
**Antwort:** Ja, was die Anordnung betrifft: Für die Physiotherapie genügt auch die zahnärztliche Anordnung (§ 20 Abs 1). -/
theorem frage_zahnarzt_physiotherapie :
    Anordnung.anordnungGenuegt ⟨2026, 12, 28⟩ .physiotherapie false (some ⟨.zahnarzt, false⟩) = some .ja := by decide +kernel

/-- **Frage:** Sie bekommen nur eine allgemeine Überweisung „Physiotherapie“ vom Arzt. Reicht das?
**Antwort:** Offen. Das Gesetz verlangt eine ärztliche oder zahnärztliche Anordnung (§ 20 Abs 1) und sagt nicht, wie genau sie sein
muss. Zum früheren Gesetz hat der Oberste Gerichtshof gesagt, eine bloß allgemeine Überweisung sei keine Anordnung (RS0106558). -/
theorem frage_ueberweisung :
    Anordnung.anordnungGenuegt ⟨2026, 12, 28⟩ .physiotherapie false (some ⟨.arzt, true⟩) = some .offen := by decide +kernel

/-- **Frage:** Ihre Physiotherapeutin bietet einen Rückenkurs zur Vorbeugung an, ohne dass ein Arzt ihn angeordnet hat. Darf sie das?
**Antwort:** Ja, was die Anordnung betrifft: In Gesundheitsförderung, Primär- und Sekundärprävention braucht sie keine (§ 20 Abs 2). -/
theorem frage_praevention :
    Anordnung.anordnungGenuegt ⟨2026, 12, 28⟩ .physiotherapie true none = some .ja := by decide +kernel

/-- **Frage:** Darf ein Radiologietechnologe Sie zur Vorsorge ohne ärztliche oder zahnärztliche Anordnung röntgen?
**Antwort:** Nein, nach diesem Gesetz: Für die Radiologietechnologie gibt es die Ausnahme für die Prävention nicht (§ 23 Abs 1). Daneben gelten
andere Vorschriften, etwa zum Strahlenschutz. -/
theorem frage_roentgen_vorsorge :
    Anordnung.anordnungGenuegt ⟨2026, 12, 28⟩ .radiologietechnologie true none = some .nein := by decide +kernel

/-- **Frage:** Darf Ihre Diätologin Ihnen heute ein Medikament verordnen?
**Antwort:** Offen. Das hängt davon ab, ob eine Verordnung der Gesundheitsministerin oder des Gesundheitsministers dieses Mittel erlaubt
(§ 7 Abs 2 Z 4, § 9). Ob es eine solche Verordnung gibt, müssen Sie gesondert nachsehen. -/
theorem frage_verordnen :
    Anordnung.verordnenOhneAnordnung ⟨2026, 12, 28⟩ = some .offen := by decide +kernel

/-- **Frage:** Durfte sie Ihnen schon im Juli 2025 etwas verordnen?
**Antwort:** Nein, nach diesem Gesetz: Die Befugnis zu verordnen gilt erst seit 1. September 2025 (§ 60 Abs 2). -/
theorem frage_verordnen_frueher :
    Anordnung.verordnenOhneAnordnung ⟨2025, 7, 1⟩ .ja = some .nein := by decide +kernel

/-- **Frage:** Sie brechen bei Ihrer Logopädin zusammen, kein Arzt ist da. Darf sie Ihnen mit einem halbautomatischen
Defibrillator helfen?
**Antwort:** Ja. Das gehört zur Notfallkompetenz (§ 26); die Verständigung eines Arztes muss sie sofort veranlassen. -/
theorem frage_defibrillator :
    Notfall.sofortmassnahmeErlaubt ⟨2026, 12, 28⟩ true (.defibrillation true) false = some .ja ∧
    Notfall.verstaendigungZuVeranlassen ⟨2026, 12, 28⟩ true = some .ja := by decide +kernel

/-- **Frage:** Dürfen Sie ohne Ausbildung als Physiotherapeut Tiere physiotherapeutisch behandeln, ohne gegen den Vorbehalt des
MTD-Gesetzes zu verstoßen?
**Antwort:** Ja, was diesen Vorbehalt betrifft: Er gilt nur für die Humanmedizin (§ 2 Abs 2). Die Behandlung von Tieren kann aber nach dem
Tierärztegesetz Tierärztinnen und Tierärzten vorbehalten sein (§ 4 Abs 1). -/
theorem frage_tiere : Vorbehalt.vorbehalten ⟨2026, 12, 28⟩ false none = some false := by decide +kernel

/-- **Frage:** Darf Ihre Ergotherapeutin für Sie eine Schiene selbst herstellen?
**Antwort:** Ja, was den Kompetenzbereich betrifft: Die Herstellung von Hilfsmitteln für selbst behandelte Personen gehört dazu, wenn
sie im Rahmen des ergotherapeutischen Prozesses dessen Ziele erreichen soll (§ 10 Abs 2 Z 5). Die Behandlung selbst braucht außerhalb
der Prävention eine ärztliche Anordnung (§ 11 Abs 1). -/
theorem frage_schiene :
    Kompetenzen.imKompetenzbereich ⟨2026, 12, 28⟩ .ergotherapie (.hilfsmittelHerstellen true true) = some .ja := by decide +kernel

end AustrianLawLean.Fragen.MtdKompetenzen
