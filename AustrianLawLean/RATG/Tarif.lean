import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsanwaltstarifgesetz (RATG): Bemessungsgrundlage bei Störungsklagen (§ 10 Z 1 und Z 1a)

Fassung: RIS, Gesamte Rechtsvorschrift für Rechtsanwaltstarifgesetz (Gesetzesnummer 10002143), geltende
Fassung am 15. Dezember 2026, CC BY 4.0. Die Fassung enthält die Novelle BGBl. I Nr. 112/2025 (Kundmachung
29. Dezember 2025). Dokumentnummern (NOR): § 10 in der geltenden Fassung (gültig 1. Jänner 2026 bis 31. Dezember 2033)
NOR40273751; § 26a NOR40273752; § 10 in der Fassung vom 31. Dezember 2025 (gültig 2024 bis 2025) NOR40258438; die
Folgefassung des § 10 (gültig ab 1. Jänner 2034) ist nicht abgerufen.

Zitate (Wortlaut der geltenden Fassung):
* **§ 10 Z 1 RATG:** „in Streitigkeiten über Besitzstörungsklagen, sofern sie nicht unter Z 1a fallen, mit 800 Euro;“
* **§ 10 Z 1a RATG:** „in Streitigkeiten über Klagen mit einem auf die Abwehr oder Unterlassung einer störenden Handlung mittels eines Kraftfahrzeugs gerichteten Rechtsschutzziel, sofern es in der ersten Tagsatzung zur mündlichen Streitverhandlung noch vor einer Erörterung des Sachverhalts zu einem Versäumungs- oder Anerkenntnisurteil oder einem Versäumungs- oder Anerkenntnisendbeschluss oder zum Abschluss eines Vergleichs kommt, mit 40 Euro;“
* **§ 10 Z 1 RATG in der Fassung vor der Novelle 112/2025** (NOR40258438): „in Streitigkeiten über Besitzstörungsklagen mit 800 Euro;“ (keine Z 1a).
* **§ 26a Abs 8 Z 1 RATG:** „§ 10 Z 1 und 1a in der Fassung des genannten Bundesgesetzes tritt mit 1. Jänner 2026 in Kraft und ist auf Verfahren anzuwenden, bei denen die Klage nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 bei Gericht eingebracht wird.“
* **§ 26a Abs 8 Z 2 RATG:** „§ 10 Z 1 und 1a in der Fassung des genannten Bundesgesetzes tritt mit Ablauf des 31. Dezember 2033 außer Kraft; gleichzeitig tritt § 10 Z 1 in der Fassung vor der genannten Novelle wieder in Kraft.“
* § 3 RATG (Bemessungsgrundlage): „Der für die Anwendung eines bestimmten Tarifsatzes maßgebende Betrag (Bemessungsgrundlage) ist im Zivilprozeß nach dem Wert des Streitgegenstandes“ (NOR40237056, gültig ab 17. Juli 2021; der Satz geht über die Zivilprozess-Fälle hinaus, das Modell verwendet ihn nur als Verweis). Die Beträge des § 10 sind Werte des Streitgegenstandes, auf die § 3 den Tarif anwendet.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: Verfassungsgerichtshof, Geschäftszahl G129/2026 ua, Entscheidungsdatum 7. Oktober 2026, ECLI:AT:VFGH:2026:G129.2026 (Norm ‚RechtsanwaltstarifG § 10 Z1a‘, Rechtssatz JFR_20261007_26G00129_01). Der Rechtssatz des Erkenntnisses lautet im RIS: »Dem Gesetzgeber ist nicht entgegenzutreten, wenn er die Bemessungsgrundlage für unbestrittene Besitz- bzw Eigentumsstörungen durch Kraftfahrzeuge gemäß §10 Z1a RATG geringer bewertet als bei anderen Fällen der Besitzstörung.« Spruch (`JFT_20261007_26G00129_00`): »Die Anträge werden abgewiesen.« In den Erwägungen (Abschnitt IV) beschreibt der VfGH den Anwendungsbereich so (`JFT_20261007_26G00129_00`): »Der (stark) reduzierte Streitwert von € 40,- gilt nur in Streitigkeiten über Klagen mit einem auf die Abwehr oder Unterlassung einer störenden Handlung mittels eines Kraftfahrzeugs gerichteten Rechtsschutzziel (Besitzstörungsklagen oder Eigentumsfreiheitsklagen)« und (`JFT_20261007_26G00129_00`) »In strittigen Fällen bleibt es demgegenüber beim bisherigen Kostenregime (vgl §10 Z1 RATG).« Anlass waren drei Unterlassungsklagen gegen das Befahren eines Grundstücks mit Kraftfahrzeugen (Motocrossmaschinen), die in der ersten Tagsatzung vor der Erörterung mit Anerkenntnisurteilen endeten; das Bezirksgericht sprach Kosten nur auf Basis des Streitwertes von 40 € zu (`vfgh_g129_2026_eigentumsfreiheitsklage`).

Abgefragt außerdem: Norm „RATG“ beim OGH (347 Treffer, erste Seite gelesen) und Suchwort ‚Rechtsanwaltstarifgesetz‘ (82 Treffer). Unter den Treffern seit 2025 steht keine Entscheidung zu § 10 Z 1a RATG; der OGH 4 Ob 158/25a (26. März 2026, RS0143767) betrifft die Streitverkündung nach TP 2, nicht § 10.

## Befunde

* **Der Betrag hängt von zwei Tatsachen ab, nicht nur von der Klageart.** Eine Besitzstörungsklage ist mit 800 € zu bewerten (`bewertung`, Fall Z 1), außer die Störung erfolgt mittels Kraftfahrzeugs und es kommt in der ersten Tagsatzung noch vor der Erörterung zu einem Versäumungs- oder Anerkenntnisurteil, einem entsprechenden Endbeschluss oder einem Vergleich. Dann gilt 40 € (`bewertung`, `z1a_hinreichend`).
* **Die Herabsetzung wirkt nur im frühen Ende.** Eine Besitzstörungsklage mit Kraftfahrzeug, die streitig bleibt oder erst nach der Erörterung endet, behält den Betrag 800 €: die Bedingung des Frühendes ist Teil des Tatbestands (`kfz_streitig_bleibt_800`, Beweis mit `besitzstoerung = true`).
* **Die Bestimmung fasst Besitz- und Eigentumsstörungen nicht auseinander.** Der Wortlaut der Z 1a sagt „Klagen … mit einem … Rechtsschutzziel“ und nennt den Besitz nicht; so kann auch eine Eigentumsstörung durch ein Kraftfahrzeug unter Z 1a fallen (`bewertung`). Der VfGH spricht ebenfalls von „Besitz- bzw Eigentumsstörungen“. Das ist eine **Lesart** (siehe unten).
* **Ohne Besitzstörung und ohne Kraftfahrzeug gibt es in § 10 Z 1 und 1a keinen Betrag** (`sonst_nicht_bewertet`): das Modell sagt dann „nicht geregelt“ (`none`), nicht „kostenlos“ oder „0 €“.
* **Die Novelle ändert den Betrag genau in den Fällen der Z 1a.** Verglichen mit § 10 Z 1 in der Fassung vor BGBl. I Nr. 112/2025 (`bewertungVorfassung`) weicht `bewertung` genau dann ab, wenn die Klage unter Z 1a fällt (`novelle_aendert_genau_z1a`): eine streitige Besitzstörungsklage bleibt bei 800 €, eine früh beendete Kraftfahrzeug-Besitzstörung sinkt von 800 € auf 40 €, und eine früh beendete Eigentumsfreiheitsklage wegen eines Kraftfahrzeugs bekommt in § 10 erstmals einen Betrag (40 €).
* **Zeitliche Anwendung (§ 26a Abs 8 Z 1):** die Fassung 112/2025 gilt für Klagen, die nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht werden (`fassung112Anwendbar`, Satz `fassung112_grenzen`, Grenzen beidseitig). `bewertung` ist nicht an das Datum gekoppelt: die Beträge gelten nur für Klagen mit `fassung112Anwendbar = true`. Für andere Klagen sagt das Modell nichts über den Betrag; `false` bedeutet nur, dass § 26a Abs 8 Z 1 die Fassung nicht anordnet.

## Annahmen und Lesarten

* **Lesart: „noch vor einer Erörterung des Sachverhalts“** bezieht sich nach dem Satzbau auf alle drei Erledigungen (Versäumungs- oder Anerkenntnisurteil, Endbeschluss und Vergleich). Dass auch der Vergleich vor der Erörterung liegen muss, ist die grammatische Lesart; der Wortlaut lässt eine andere offen. Das Modell übernimmt die grammatische Lesart (`fruehesEnde` gilt für alle drei).
* **Lesart: Z 1a und Eigentumsstörung.** Der Begriff „Klagen … mit einem … Rechtsschutzziel“ wird weit gelesen (Besitz und Eigentum). Der VfGH legt sie in den Erwägungen von G129/2026 ebenso aus („Besitzstörungsklagen oder Eigentumsfreiheitsklagen“), und der Anlassfall war eine Unterlassungsklage mit Anerkenntnisurteil. Eine Entscheidung des OGH dazu ist nicht gefunden; das Modell folgt der weiten Lesart.
* **Anwendung, nicht Analogie:** die Bewertung betrifft den Streitwert (Bemessungsgrundlage) nach § 3, nicht die Tarifsätze der Tarifposten. Wie viel Anwaltskosten daraus folgen, ist nicht modelliert.
* **Zeitgrenze in § 26a Abs 8 Z 1 und Z 2:** Z 2 sagt, dass die Fassung „mit Ablauf des 31. Dezember 2033 außer Kraft“ tritt; Z 1 sagt, dass sie für Klagen bis 31. Dezember 2030 gilt. Das Modell rechnet die Zeitgrenze nur nach Z 1 (Einbringung). Für Klagen ab 1. Jänner 2031 sagt es nichts; ob die Fassung dann anders als nach Z 1 weitergilt, bleibt offen (**Issue-Kandidat**).
* Die Beträge sind Cent (`Nat`): 800 € = 80 000 ct, 40 € = 4 000 ct.

## Nicht modelliert

* Welche Fassung für welche Klage gilt, außer der Anordnung des § 26a Abs 8 Z 1: Die Fassung vor der Novelle 112/2025 ist nur als Wortlaut-Vergleich modelliert (`bewertungVorfassung`), nicht mit ihrem zeitlichen Anwendungsbereich. Das Modell sagt für Klagen vor 2026 und ab 2031 nichts über den Betrag; die Folgefassung ab 1. Jänner 2034 ist nicht gelesen.
* In diesem Modul nicht: die übrigen Z des § 10. Die Tarifposten 1 bis 9 stehen in `AustrianLawLean.RATG.Tariftabelle`, `AustrianLawLean.RATG.Schriftsaetze` und den weiteren Modulen der Anlage 1. Bemessungsgrundlage, Bemängelung und Neufestsetzung (§§ 4 bis 9, 11 bis 14) stehen in `AustrianLawLean.RATG.Bemessungsgrundlage.grundlage4`, `AustrianLawLean.RATG.BewertungBemaengeln.bemaengelung`, `AustrianLawLean.RATG.MehrereAnsprueche.werte12`.
* Die tatsächliche Erledigung in der ersten Tagsatzung: das Modell nimmt die Tatsache als Eingabe, es prüft nicht, ob eine Tagsatzung stattfand.
* Kostenersatz, Pauschalbeträge und die Frage, wer die Kosten zu tragen hat; die Rundung nach § 1 Abs 1 steht in `AustrianLawLean.RATG.Geltung.ratgRunden`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Z 1 und Z 1a RATG (Streitwert 800 € und 40 €), § 26a Abs 8 RATG (Zeitgrenzen), VfGH G129/2026 ua | `bewertung`, `novelle_aendert_genau_z1a`, `vfgh_g129_2026_eigentumsfreiheitsklage`, `fassung112_grenzen`

namespace AustrianLawLean.RATG.Tarif

open AustrianLawLean.Grundlagen

/-- Eine Störungsklage, das heißt eine Klage auf Abwehr oder Unterlassung einer störenden Handlung (Besitzstörungsklage oder petitorische Unterlassungsklage wie die Eigentumsfreiheitsklage), soweit § 10 Z 1 und Z 1a RATG sie unterscheiden. Andere Klagen (etwa auf Schadenersatz) liegen außerhalb dieses Typs. Alle drei Felder sind Tatsachen aus dem Verfahren; sie haben keine Voreinstellung. -/
structure Stoerungsklage where
  /-- Besitzstörungsklage im Sinn des § 10 Z 1. -/
  besitzstoerung : Bool
  /-- Die störende Handlung erfolgt mittels eines Kraftfahrzeugs (§ 10 Z 1a). -/
  kraftfahrzeug : Bool
  /-- In der ersten Tagsatzung kommt es noch vor einer Erörterung des Sachverhalts zu einem Versäumungs- oder Anerkenntnisurteil, einem entsprechenden Endbeschluss oder zum Abschluss eines Vergleichs (§ 10 Z 1a; Lesart, siehe Dateikopf). -/
  fruehesEnde : Bool

/-- Der Tatbestand der Z 1a: Kraftfahrzeug-Störung und frühes Ende zusammen. -/
def faelltUnterZ1a (k : Stoerungsklage) : Bool :=
  k.kraftfahrzeug && k.fruehesEnde

/-- Bewertungsbetrag in Cent nach § 10 Z 1 und Z 1a RATG (Z 1a geht vor: „sofern sie nicht unter Z 1a fallen“). `none` heißt: weder Z 1 noch Z 1a erfasst die Klage; das Modell sagt dafür nichts. -/
def bewertung (k : Stoerungsklage) : Option Nat :=
  if faelltUnterZ1a k then some 4000
  else if k.besitzstoerung then some 80000
  else none

/-- § 26a Abs 8 Z 1 RATG: die Fassung BGBl. I Nr. 112/2025 gilt für Klagen, die nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031 eingebracht werden. Beide Grenzen schließen nach dem Wortlaut („nach dem“, „vor dem“) den genannten Tag aus. `false` heißt nur: § 26a Abs 8 Z 1 ordnet die Anwendung der Fassung 112/2025 für diese Klage nicht an; welcher Betrag dann gilt, sagt das Modell nicht (`bewertung` ist vom Datum unabhängig und gilt nur für Klagen, für die dieses Prädikat `true` ist). -/
def fassung112Anwendbar (eingebracht : Datum) : Bool :=
  Datum.lt ⟨2025, 12, 31⟩ eingebracht && Datum.lt eingebracht ⟨2031, 1, 1⟩

/-- § 10 Z 1 RATG in der Fassung vor der Novelle BGBl. I Nr. 112/2025 (NOR40258438): „in Streitigkeiten über Besitzstörungsklagen mit 800 Euro;“, ohne Z 1a. `none` heißt wie bei `bewertung`: § 10 Z 1 erfasst die Klage nicht. Nach § 26a Abs 8 Z 2 tritt dieser Wortlaut mit Ablauf des 31. Dezember 2033 wieder in Kraft. Die Definition dient dem Vergleich der Wortlaute; ihr zeitlicher Anwendungsbereich ist nicht modelliert. -/
def bewertungVorfassung (k : Stoerungsklage) : Option Nat :=
  if k.besitzstoerung then some 80000 else none

/-! ## Sätze -/

/-- Was die Novelle BGBl. I Nr. 112/2025 an § 10 Z 1 und Z 1a ändert: Für jede Störungsklage weicht der Betrag nach der neuen Fassung genau dann von dem nach der Vorfassung ab, wenn die Klage unter Z 1a fällt. Außerhalb der Z 1a, insbesondere bei jeder streitig gebliebenen Besitzstörungsklage, bleibt der Betrag wie vorher; innerhalb der Z 1a sinkt er von 800 € auf 40 € (Besitzstörung) oder entsteht neu mit 40 € (Eigentumsfreiheitsklage, Lesart). Vergleich der Wortlaute, nicht der zeitlichen Anwendung. -/
theorem novelle_aendert_genau_z1a (k : Stoerungsklage) :
    bewertung k ≠ bewertungVorfassung k ↔ faelltUnterZ1a k = true := by
  cases k with
  | mk b c d => cases b <;> cases c <;> cases d <;> decide

/-- Rechtsprechungssatz, VfGH G129/2026 ua, 7. Oktober 2026, ECLI:AT:VFGH:2026:G129.2026: Der VfGH zählt zu Z 1a auch Eigentumsfreiheitsklagen („Besitzstörungsklagen oder Eigentumsfreiheitsklagen“); im Anlassfall endete eine Unterlassungsklage gegen das Befahren eines Grundstücks mit Motocrossmaschinen in der ersten Tagsatzung vor der Erörterung mit Anerkenntnisurteil, bewertet mit 40 €. Ist sie streitig, bleibt es „beim bisherigen Kostenregime“: § 10 Z 1 und Z 1a geben dann keinen Betrag (`none`), denn Z 1 erfasst nur Besitzstörungsklagen. -/
theorem vfgh_g129_2026_eigentumsfreiheitsklage :
    bewertung ⟨false, true, true⟩ = some 4000 ∧ bewertung ⟨false, true, false⟩ = none := by decide

/-- Ausgewiesene Entfaltung der Definition `bewertung`: § 10 Z 1a: der Betrag 40 € setzt eine Kraftfahrzeug-Störung und ein frühes Ende voraus, ohne eines von beiden nie. -/
theorem z1a_nur_mit_kfz_und_fruehem_ende :
    ∀ b c d : Bool, bewertung ⟨b, c, d⟩ = some 4000 → c = true ∧ d = true := by decide

/-- Ausgewiesene Entfaltung der Definition `bewertung` an Einzelfällen: § 10 Z 1 (Besitzstörungsklage): Eine Besitzstörung mit Kraftfahrzeug ohne frühes Ende bleibt bei 800 €; eine Besitzstörungsklage ohne Kraftfahrzeug bleibt bei 800 €, unabhängig vom Ende. -/
theorem kfz_streitig_bleibt_800 :
    ∀ d : Bool, bewertung ⟨true, true, false⟩ = some 80000 ∧ bewertung ⟨true, false, d⟩ = some 80000 := by decide

/-- Ausgewiesene Entfaltung der Definition `bewertung` an Einzelfällen: Ohne Besitzstörung und ohne Z 1a-Tatbestand sagt das Modell nichts über den Betrag: `none`, nicht 0 €. -/
theorem sonst_nicht_bewertet :
    ∀ d : Bool, bewertung ⟨false, false, d⟩ = none ∧ bewertung ⟨false, true, false⟩ = none := by decide

/-- Hinreichende Richtung zu `z1a_nur_mit_kfz_und_fruehem_ende` (ausgewiesene Entfaltung der Definition): Kraftfahrzeug und frühes Ende ergeben 40 €, auch ohne Besitzstörung (Lesart zur Eigentumsstörung, siehe Dateikopf). -/
theorem z1a_hinreichend : ∀ b : Bool, bewertung ⟨b, true, true⟩ = some 4000 := by decide

/-- Nicht-Leerheit der Fallunterscheidung: Z 1a, Z 1 und „nicht erfasst“ kommen alle vor. -/
theorem drei_ausgaenge_erreicht :
    bewertung ⟨true, true, true⟩ = some 4000 ∧ bewertung ⟨true, true, false⟩ = some 80000 ∧
    bewertung ⟨false, false, false⟩ = none := by decide

/-- Fassungsgrenze § 26a Abs 8 Z 1, beidseitig: der 31. Dezember 2025 gilt nicht mehr als „nach dem 31. Dezember 2025“, der 1. Januar 2026 schon; der 31. Dezember 2030 gilt noch, der 1. Januar 2031 nicht mehr. -/
theorem fassung112_grenzen :
    fassung112Anwendbar ⟨2025, 12, 31⟩ = false ∧ fassung112Anwendbar ⟨2026, 1, 1⟩ = true ∧
    fassung112Anwendbar ⟨2030, 12, 31⟩ = true ∧ fassung112Anwendbar ⟨2031, 1, 1⟩ = false := by decide

-- Beispiele (Nicht-Leerheit der Sätze oben)

-- Beispiel: Ein Autofahrer parkt auf einer Einfahrt, die Besitzstörung wird mit dem Auto begangen, der Beklagte erkennt in der ersten Tagsatzung vor jeder Erörterung an: 40 €.
example : bewertung ⟨true, true, true⟩ = some 4000 := by decide

-- Beispiel: Derselbe Fall, aber der Beklagte bestreitet die Störung; die Sache wird erörtert: 800 €.
example : bewertung ⟨true, true, false⟩ = some 80000 := by decide

-- Beispiel: Eine Besitzstörung ohne Kraftfahrzeug, mit frühem Anerkenntnis, bleibt bei 800 € (Z 1a verlangt das Kraftfahrzeug).
example : bewertung ⟨true, false, true⟩ = some 80000 := by decide

-- Beispiel für die Lesart Eigentum: Störung des Eigentums durch ein Kraftfahrzeug mit frühem Versäumungsurteil: nach dem Wortlaut 40 € (Lesart).
example : bewertung ⟨false, true, true⟩ = some 4000 := by decide

-- Beispiel zu `novelle_aendert_genau_z1a`: die früh beendete Kraftfahrzeug-Besitzstörung kostete nach der Vorfassung 800 €, jetzt 40 €.
example : bewertungVorfassung ⟨true, true, true⟩ = some 80000 ∧
    bewertung ⟨true, true, true⟩ ≠ bewertungVorfassung ⟨true, true, true⟩ :=
  ⟨by decide, (novelle_aendert_genau_z1a _).mpr rfl⟩

-- Beispiel zu `novelle_aendert_genau_z1a`: die streitige Kraftfahrzeug-Besitzstörung fällt nicht unter Z 1a, der Betrag bleibt gleich (800 €).
example : bewertung ⟨true, true, false⟩ = bewertungVorfassung ⟨true, true, false⟩ :=
  Decidable.byContradiction fun h => absurd ((novelle_aendert_genau_z1a _).mp h) (by decide)

-- Beispiel ohne Betrag: eine Nachbarstreitigkeit ohne Kraftfahrzeug und ohne Besitzstörung wird von § 10 Z 1 und Z 1a nicht erfasst.
example : bewertung ⟨false, false, true⟩ = none := by decide

end AustrianLawLean.RATG.Tarif
