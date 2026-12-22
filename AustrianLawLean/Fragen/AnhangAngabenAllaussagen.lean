import AustrianLawLean.UGB.AnhangAngabenAllaussagen

/-!
# Fragen: Anhang des Jahresabschlusses (§§ 236 bis 242 UGB)

Beispielfragen an das Modul `UGB.AnhangAngabenAllaussagen`. Die Antworten gelten im Modell (Größenklasse und Wertungen als Eingaben; siehe Dateikopf von
`UGB.AnhangAngaben`, Fassung vom 16. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AnhangAngabenAllaussagen

open AustrianLawLean.UGB.AnhangAngaben
open AustrianLawLean.UGB.AnhangAngabenAllaussagen
open AustrianLawLean.UGB.JahresabschlussGliederung (Regelungslage Rechtsform)

/-- **Frage:** Meine kleine GmbH wächst zur mittelgroßen Gesellschaft heran. Verliere ich dadurch irgendeine Angabe im Anhang, die ich bisher machen musste?
**Antwort:** Nein. Im Modell gilt für jede Angabe der §§ 237 bis 241 und jede Rechtsform: Besteht die Pflicht bei der kleineren Klasse, besteht sie auch bei der größeren
(`pflicht_mono_klasse`; die Entlastungen des § 242 bleiben außer Betracht). Beispiel: Die Zahl der Arbeitnehmer (§ 237 Abs 1 Z 6) ist bei jeder Klasse anzugeben. -/
theorem frage_wachsen_verliert_nichts :
    (∀ (k k' : AustrianLawLean.UGB.Rechnungslegung.Klasse) (r : Rechtsform) (a : Angabe), k.rang ≤ k'.rang →
      pflicht k r a = .besteht → pflicht k' r a = .besteht) ∧
    pflicht .klein .gmbh .arbeitnehmerZahl = .besteht ∧ pflicht .mittel .gmbh .arbeitnehmerZahl = .besteht :=
  ⟨fun k k' r a h hb => pflicht_mono_klasse k k' r a h hb, by decide, by decide⟩

/-- **Frage:** Wir sind eine kleine Aktiengesellschaft. Müssen wir im Anhang über Ereignisse nach dem Abschlussstichtag berichten, wie es mittelgroße Gesellschaften müssen?
**Antwort:** Ja, über wesentliche Ereignisse, die weder in der Bilanz noch in der Gewinn- und Verlustrechnung berücksichtigt sind (§ 237 Abs 2 mit § 238 Abs 1 Z 11 UGB; Entlastungen des § 242, etwa für eine Kleinstkapitalgesellschaft nach Abs 1, sind hier nicht geprüft). Im Modell gilt das für kleine und Kleinstgesellschaften genau dann, wenn die Rechtsform Aktiengesellschaft ist (`pflicht_klein_ag_gdw`);
eine kleine GmbH hat dazu im Modell keine Pflicht (`nichtGeregelt`, nicht ‚verboten‘). -/
theorem frage_kleine_ag_ereignisse :
    pflicht .klein .ag .ereignisseNachStichtag = .besteht ∧ pflicht .klein .gmbh .ereignisseNachStichtag = .nichtGeregelt :=
  ⟨by decide, by decide⟩

/-- **Frage:** Unser Anhang führt bei den „folgenden fünf Jahren“ der Verpflichtungen aus nicht bilanzierten Sachanlagen (§ 238 Abs 1 Z 14) einmal die Jahre 1 bis 5, einmal die Jahre 2 bis 6.
Wie hängen die beiden Summen zusammen?
**Antwort:** Im Modell gilt ab sechs Jahresbeträgen: erste Summe + sechster Betrag = zweite Summe + erster Betrag (`fuenfJahresSummen_unterschied`); die zweite Summe weicht von der ersten also genau um den Unterschied zwischen sechstem und erstem Betrag ab. Eine Höchstgrenze der Abweichung gibt es nicht.
Beispiel 1, 2, 3, 4, 5, 6, 7: Die Summen sind 15 und 20, und 15 + 6 = 20 + 1. Welche Lesart das Gesetz meint, sagt der Wortlaut nicht. -/
theorem frage_anhang_fuenf_jahre :
    (fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7]).1 = 15 ∧ (fuenfJahresSummen [1, 2, 3, 4, 5, 6, 7]).2 = 20 ∧
    (∀ (a b c d e f : Nat) (rest : List Nat), (fuenfJahresSummen (a :: b :: c :: d :: e :: f :: rest)).1 + f =
      (fuenfJahresSummen (a :: b :: c :: d :: e :: f :: rest)).2 + a) :=
  ⟨by decide, by decide, fun a b c d e f rest => fuenfJahresSummen_unterschied a b c d e f rest⟩

/-- **Frage:** Ein Vorstandsmitglied ist im Geschäftsjahr ausgeschieden, war aber vorher tätig. Muss es im Anhang einer großen Gesellschaft genannt werden (§ 239 Abs 2)?
**Antwort:** Ja. Im Modell steht jede Person in der Angabe, die im Geschäftsjahr tätig war; ob sie ausgeschieden ist, ändert nichts (`anzugebendeMitglieder_ausgeschieden_egal`). -/
theorem frage_ausgeschiedenes_mitglied :
    anzugebendeMitglieder [(1, true, true)] = [1] ∧ anzugebendeMitglieder [(1, true, false)] = [1] ∧
    anzugebendeMitglieder [(1, false, true)] = [] :=
  ⟨by decide, by decide, by decide⟩

end AustrianLawLean.Fragen.AnhangAngabenAllaussagen
