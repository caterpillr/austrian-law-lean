import AustrianLawLean.AlVG.PensionsleistungenAllaussagen

/-!
# Fragen: Arbeitslosengeld als Vorschuss auf die Pension (§ 23 AlVG)

Beispielfragen an `AlVG.PensionsleistungenAllaussagen` und `AlVG.Pensionsleistungen`. Die Antworten gelten im Modell (siehe Dateikopf dort: Beträge in Cent,
Bestätigungen und Gutachten sind feststehende Eingaben, die Zuerkennung beurteilt der Aufrufer). Stand 20. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PensionsleistungenAllaussagen

open AustrianLawLean.AlVG.Pensionsleistungen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich habe eine Pension beantragt und bekomme bis zur Entscheidung Arbeitslosengeld als Vorschuss. Mein Arbeitslosengeld wäre 30 € am Tag, der Pensionsversicherungsträger
    hat der regionalen Geschäftsstelle schriftlich mitgeteilt, dass die Pension nur 25 € am Tag betragen wird. Bekomme ich mehr als 25 €?
    **Antwort:** Nein: Der Vorschuss ist „entsprechend zu vermindern“ (§ 23 Abs 5 Satz 2 AlVG); das Modell liest das als Minimum (Lesart), und dann übersteigt er die
    bekannte zu erwartende Leistung nie. -/
theorem frage_vorschuss_nicht_mehr_als_pension :
    vorschussHoehe 3000 (some 2500) = 2500 ∧ (∀ g x : Nat, vorschussHoehe g (some x) ≤ x) :=
  ⟨by decide, hoehe_le_erwartet⟩

/-- **Frage:** Die Wartezeit für die beantragte Pension ist noch nicht erfüllt, ich erfülle aber alle anderen Voraussetzungen und habe die Bestätigung des Pensionsversicherungsträgers.
    Kann das Arbeitslosengeld als Vorschuss gewährt werden, wenn sich die übrigen Umstände nicht sicher beurteilen lassen?
    **Antwort:** Nein: Ohne erfüllte Wartezeit ist mit der Zuerkennung nicht zu rechnen (§ 23 Abs 3 AlVG), und das gilt, auch wenn die Umstände offen sind;
    das Ergebnis ist `nein`, nicht `offen`. Das gilt für jede Eingabe der übrigen Voraussetzungen. -/
theorem frage_ohne_wartezeit_kein_vorschuss (u : Wertung) (m a be uv al b : Bool) :
    vorschussMoeglich be uv (zuerkennungZuRechnen u false m a) al b = .nein := by
  rw [zuerkennung_ohne_wartezeit_nein]
  cases be <;> cases uv <;> cases al <;> cases b <;>
    simp [vorschussMoeglich, Wertung.ofBool, Wertung.und]

/-- **Frage:** Ich bin während des Vorschusses in einer Heil- oder Pflegeanstalt untergebracht. Ruht mein Anspruch deshalb?
    **Antwort:** Nein, nicht deshalb: Beim Vorschuss ruht der Anspruch entgegen § 16 Abs 1 lit c AlVG nicht wegen der Unterbringung (§ 23 Abs 4 Satz 1 AlVG); die übrigen
    Ruhensgründe gelten weiter. Im Modell ändert die Unterbringung für keine Lage etwas. -/
theorem frage_anstalt_ruht_nicht (l : AustrianLawLean.AlVG.Ruhen.Lage) (g : Bool) :
    ruhtBeiVorschuss { l with unterbringungAnstalt := true } g = ruhtBeiVorschuss { l with unterbringungAnstalt := false } g :=
  ruht_anstalt_unerheblich l g true false

end AustrianLawLean.Fragen.PensionsleistungenAllaussagen
