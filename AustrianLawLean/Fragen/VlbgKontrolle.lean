import AustrianLawLean.VlbgLRH.Berichte
import AustrianLawLean.VlbgLVB.Empfehlungen

/-!
# Fragen: Landes-Rechnungshof und Landesvolksanwalt in Vorarlberg

Beispielfragen an die Module `VlbgLRH.Berichte` und `VlbgLVB.Empfehlungen` (Fassung am 31. Dezember 2026). Die Antworten gelten im
Modell; die Fristen sind Lesarten, wie im Kopf der Module beschrieben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VlbgKontrolle

open AustrianLawLean.VlbgLRH.Berichte AustrianLawLean.VlbgLVB.Empfehlungen

/-- **Frage:** In Vorarlberg hat der Landes-Rechnungshof einen Bericht mit Empfehlungen über eine Landesstelle vorgelegt. Der Landtag hat
ihn am 10. März 2026 behandelt. Muss der Rechtsträger, dem die Stelle zuzurechnen ist, bis zum 10. März 2027 dem Landtag berichten, welche
Maßnahmen er getroffen hat?
**Antwort:** Ja, bis zum 10. März 2027; am 11. März 2027 wäre es zu spät. Die Pflicht trifft den Rechtsträger, dem die geprüfte Stelle
zuzurechnen ist (§ 5 Abs 3 des Gesetzes über den Landes-Rechnungshof). Eine weitere Folge der Verspätung nennt das Gesetz nicht. -/
theorem frage_lrh_bericht_zwoelf_monate :
    rechtstraegerBericht .ja ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
      rechtstraegerBericht .ja ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Darf der Landes-Rechnungshof Vorarlberg einen Bericht, der seit dem 31. August 2026 online steht, am
1. März 2027 von seiner Homepage nehmen?
**Antwort:** Ja. Der Bericht muss mindestens sechs Monate online bleiben (§ 5 Abs 2); der sechste Monat endet am 28. Februar 2027. Ob der
28. Februar selbst noch zählt, ist offen; am 27. Februar darf er nicht weg. -/
theorem frage_lrh_veroeffentlichung :
    veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
      veroeffentlichungMindestens ⟨2026, 8, 31⟩ ⟨2027, 2, 27⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Vorarlberg ist einem Landesorgan am 2. März 2026 eine Empfehlung des Landesvolksanwalts zugegangen. Reicht es, ihr am
4. Mai 2026 zu entsprechen?
**Antwort:** Offen. Die zwei Monate enden am Samstag, 2. Mai 2026; ob sie dann auf Montag rücken, sagt das Gesetz nicht. Das Organ hat
den Empfehlungen möglichst rasch, längstens aber binnen zwei Monaten zu entsprechen oder schriftlich zu begründen, warum nicht (§ 3
Abs 2 des Gesetzes über den Landesvolksanwalt). -/
theorem frage_lvb_empfehlung_zwei_monate :
    empfehlungsfrist ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = .ja ∧
      empfehlungsfrist ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .offen := by
  decide +kernel

/-- **Frage:** Das Landesorgan in Vorarlberg hat den Empfehlungen erst am 5. Mai 2026 entsprochen, also einen Tag zu spät. Muss es
schriftlich begründen, warum nicht fristgerecht entsprochen wurde?
**Antwort:** Ja. Nach § 3 Abs 2 des Gesetzes über den Landesvolksanwalt muss es schriftlich begründen, warum nicht fristgerecht entsprochen
wird. Eine andere Folge nennt das Gesetz nicht. -/
theorem frage_lvb_verspaetet :
    empfehlungsfrist ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.VlbgKontrolle
