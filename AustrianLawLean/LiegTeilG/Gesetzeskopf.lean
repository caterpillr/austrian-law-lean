import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Liegenschaftsteilungsgesetzes (§ 0 LiegTeilG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Liegenschaftsteilungsgesetz (LiegTeilG, BGBl. Nr. 3/1930, Gesetzesnummer `10001787`): § 0 (`NOR11001809`, Kopfdokument, mit Inkrafttreten 7. 4. 1930 angezeigt).

Zitate:
* **§ 0 LiegTeilG (Kopfdokument), Titel:** „Bundesgesetz vom 19. Dezember 1929 über grundbücherliche Teilungen, Ab- und Zuschreibungen (Liegenschaftsteilungsgesetz [Lieg. Teil. G.]).“
* **§ 0 LiegTeilG, Stammfassung:** „StF: BGBl. Nr. 3/1930“.
* **§ 0 LiegTeilG, jüngste genannte Novelle:** „BGBl. I Nr. 190/2013“ (Verwaltungsgerichtsbarkeits-Anpassungsgesetz – Justiz).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zum Kopfdokument wurde keine Rechtsprechung abgefragt (es enthält keine Rechtsfolge).

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke.

## Befunde

* **Das Gesetz trat nach dem Tag seines Beschlusses in Kraft (`liegteilg_kopf`).**

**Annahme:** Das Datum des Inkrafttretens ist aus dem im RIS angezeigten Kopf gelesen (‚07.04.1930‘); die Inkrafttretensbestimmungen der Novellen modelliert `Uebergangsrecht`.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge. Modelliert sind nur die Daten; die einzelnen Novellen mit Fundstellen sind nur im RIS genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 0 LiegTeilG (Kopf: Stammfassung, Beschluss, Inkrafttreten, jüngste Novelle) | `liegteilg_kopf`

namespace AustrianLawLean.LiegTeilG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Kundmachung der Stammfassung: Nummer 3 des Jahres 1930. -/
def stammfassungBgbl : Nat × Nat := (3, 1930)

/-- Tag des Gesetzesbeschlusses laut Titel. -/
def beschluss : Datum := ⟨1929, 12, 19⟩

/-- Inkrafttreten laut Kopfdokument. -/
def inkrafttreten : Datum := ⟨1930, 4, 7⟩

/-- Jüngste im Kopf genannte Novelle: BGBl. I Nr. 190/2013. -/
def juengsteNovelleBgbl : Nat × Nat := (190, 2013)

/-- Befund (§ 0): Inkrafttreten nach dem Beschluss, im Jahr der Kundmachung; die jüngste Novelle ist jünger als die Stammfassung. -/
theorem liegteilg_kopf :
    stammfassungBgbl = (3, 1930) ∧ beschluss = ⟨1929, 12, 19⟩ ∧ inkrafttreten = ⟨1930, 4, 7⟩ ∧ juengsteNovelleBgbl = (190, 2013) ∧
    Datum.lt beschluss inkrafttreten = true ∧ inkrafttreten.jahr = stammfassungBgbl.2 ∧ stammfassungBgbl.2 < juengsteNovelleBgbl.2 := by decide

end AustrianLawLean.LiegTeilG.Gesetzeskopf
