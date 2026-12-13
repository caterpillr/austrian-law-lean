import AustrianLawLean.LandesAbg.UmlagenAllaussagen

/-!
# Fragen: Landesumlage und Bezirksumlage für beliebige Jahre und Beträge

Beispielfragen an `LandesAbg/UmlagenAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf von `LandesAbg/Umlagen.lean`);
Beträge sind erfunden. Stand 13.12.2026 (RIS). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesumlagen

open LandesAbg.Umlagen

/-- **Frage:** Kann die Landesumlage, die Tirol von seinen Gemeinden einhebt (7,46 v. H. der ungekürzten Ertragsanteile), je den Höchstsatz des
    Finanzausgleichs (7,66 %) übersteigen, wie hoch die Ertragsanteile auch sind?
    **Antwort:** Nein, im Modell nie: Der Satz liegt unter dem Höchstsatz und die Abrundung auf ganze Cent kann die Umlage nur verkleinern. Im Modell gilt das für jedes Jahr (die Befristung des FAG 2024 ab 2029 ist nicht modelliert) und, mit der Annahme, dass der Betrag die Bemessungsgrundlage ohne die im Gesetz genannten Ausnahmen (Spielbankabgabe, Werbeabgabe, Selbstträgerschaft) ist, für alle gelesenen Sätze außer Oberösterreich (dort wegen des festen Zusatzbetrags nicht für jeden Betrag).
    Beispiel: bei Ertragsanteilen von 1.234.567,89 Euro liegt sie im Rahmen. -/
theorem frage_tirol_rahmen :
    (∀ j ea, imFagRahmen .tirol j ea ≠ some false) ∧ imFagRahmen .tirol 2026 123456789 = some true :=
  ⟨fun j ea => umlage_ohne_festbetrag_im_rahmen .tirol j ea (by decide), by decide⟩

/-- **Frage:** Die Ertragsanteile aller oberösterreichischen Gemeinden zusammen betragen 400 Mio. Euro. Hält die Landesumlage (6,93 % zuzüglich des festen
    Jahresbetrags von 3 Mio. Euro) dann den Höchstsatz des Finanzausgleichs von 7,66 % ein?
    **Antwort:** Nein, in der Lesart des Modells (Höchstsatz gilt für die Landesumlage insgesamt, auch für den Festbetrag): Der Rahmen ist erst ab Ertragsanteilen von
    410.958.904,11 Euro sicher eingehalten; knapp darunter hängt es an der Abrundung (`ooe_rundung_nicht_monoton`); bei 2 Mrd. Euro ist er eingehalten. Ab dem Jahr 2044 entfällt der Festbetrag, dann ist er für jeden Betrag eingehalten. -/
theorem frage_ooe_festbetrag :
    imFagRahmen .oberoesterreich 2026 40000000000 = some false ∧
    imFagRahmen .oberoesterreich 2026 200000000000 = some true ∧
    imFagRahmen .oberoesterreich 2044 40000000000 = some true := by
  decide

/-- **Frage:** Eine Gemeinde hat im Oö. Bezirksgemeindeverband eine Berechnungsgrundlage von 40 Mio. Euro. Darf die Bezirksumlage ohne Verordnung der
    Landesregierung mehr als 10 Mio. Euro betragen?
    **Antwort:** Nein: Ohne Verordnung ist der Hebesatz höchstens 25 v. H. der Berechnungsgrundlage (§ 3 Abs 2 Oö. Bezirksumlagegesetz 1960), also höchstens ein Viertel,
    hier 10 Mio. Euro (Grundlage mal Hebesatz, auf ganze Cent abgerundet). 26 v. H. wären 10,4 Mio. Euro und gehen nur mit Verordnung nach § 3 Abs 4. -/
theorem frage_bezirksumlage :
    bezirksumlage 4000000000 25 = 1000000000 ∧ bezirksumlage 4000000000 26 = 1040000000 ∧
    bezirksHebesatzZulaessig 26 false = false ∧ bezirksHebesatzZulaessig 26 true = true := by
  decide

end AustrianLawLean.Fragen.Landesumlagen
