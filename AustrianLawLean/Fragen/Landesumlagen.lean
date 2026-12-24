import AustrianLawLean.LandesAbg.UmlagenAllaussagen

/-!
# Fragen: Landesumlage und Bezirksumlage für beliebige Jahre und Beträge

Beispielfragen an `LandesAbg/UmlagenAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf von `LandesAbg/Umlagen.lean`);
Beträge sind erfunden. Stand 24.12.2026 (RIS). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesumlagen

open LandesAbg.Umlagen

/-- **Frage:** Kann die Landesumlage, die Tirol von seinen Gemeinden einhebt (7,46 v. H. der ungekürzten Ertragsanteile), in den Jahren 2024 bis 2028
    den Höchstsatz des Finanzausgleichs (7,66 %) übersteigen, wie hoch die Ertragsanteile auch sind?
    **Antwort:** Nein, im Modell nie: Der Satz liegt unter dem Höchstsatz und die Abrundung auf ganze Cent kann die Umlage nur verkleinern. Für 2029 und
    später sagt das Modell nichts, weil § 7 FAG 2024 mit Ablauf des 31. 12. 2028 außer Kraft tritt (eine vorläufige
    Weiteranwendung nach § 33 Abs 2 FAG 2024 ist nicht modelliert). Angenommen ist, dass der Betrag die
    Bemessungsgrundlage ohne die im Gesetz genannten Ausnahmen ist (Spielbankabgabe, Werbeabgabe, Selbstträgerschaft). -/
theorem frage_tirol_rahmen :
    (∀ j ea, imFagRahmen .tirol j ea ≠ some false) ∧ imFagRahmen .tirol 2026 123456789 = some true ∧
    imFagRahmen .tirol 2029 123456789 = none :=
  ⟨fun j ea => umlage_ohne_festbetrag_im_rahmen .tirol j ea (by decide), by decide, by decide⟩

/-- **Frage:** Die Ertragsanteile aller oberösterreichischen Gemeinden zusammen betragen 400 Mio. Euro. Hält die Landesumlage 2026 (6,93 % zuzüglich des
    festen Jahresbetrags von 3 Mio. Euro) den Höchstsatz des Finanzausgleichs von 7,66 % ein?
    **Antwort:** Nein, in der Lesart des Modells (Höchstsatz gilt für die Landesumlage insgesamt, auch für den Festbetrag): Der Rahmen ist erst ab
    Ertragsanteilen von 410.958.904,11 Euro sicher eingehalten; knapp darunter hängt es an der Abrundung (`ooe_rundung_nicht_monoton`); bei 2 Mrd. Euro
    ist er eingehalten. Ab 2044 entfällt der Festbetrag (`ooe_ab_2044_ohne_festbetrag`), ein Höchstsatz für diese Jahre ist nicht gelesen. -/
theorem frage_ooe_festbetrag :
    imFagRahmen .oberoesterreich 2026 40000000000 = some false ∧
    imFagRahmen .oberoesterreich 2026 200000000000 = some true ∧
    imFagRahmen .oberoesterreich 2044 40000000000 = none := by
  decide

/-- **Frage:** Eine Gemeinde hat im Oö. Bezirksgemeindeverband eine Berechnungsgrundlage von 40 Mio. Euro. Darf die Bezirksumlage ohne Verordnung der
    Landesregierung mehr als 10 Mio. Euro betragen?
    **Antwort:** Nein: Ohne Verordnung ist der Hebesatz höchstens 25 v. H. der Berechnungsgrundlage (§ 3 Abs 2 Oö. Bezirksumlagegesetz 1960), hier also
    höchstens 10 Mio. Euro. Ein Hebesatz von 25,64 v. H. (10.256.000 Euro) braucht eine Verordnung nach § 3 Abs 4, und die setzt voraus, dass der
    „unbedingt notwendige Bedarf“ durch die Umlage nach Abs 2 nicht mehr gedeckt werden kann; ob das so ist, entscheidet das Modell nicht. -/
theorem frage_bezirksumlage :
    bezirksumlage 4000000000 2500 = 1000000000 ∧ bezirksumlage 4000000000 2564 = 1025600000 ∧
    hebesatzImRahmen 2564 none .offen .offen = .nein ∧ hebesatzImRahmen 2564 (some 2564) .offen .offen = .offen := by
  decide

/-- **Frage:** Muss eine oberösterreichische Stadt mit eigenem Statut Bezirksumlage zahlen?
    **Antwort:** Nein. § 1 Abs 1 Oö. Bezirksumlagegesetz 1960 nimmt die Städte mit eigenem Statut aus; die Landesumlage trifft sie. -/
theorem frage_statutarstadt : ∀ g h, bezirksumlageGemeinde true g h = 0 := by
  intro g h; rfl

end AustrianLawLean.Fragen.Landesumlagen
