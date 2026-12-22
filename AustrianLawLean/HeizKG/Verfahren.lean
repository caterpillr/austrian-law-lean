import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.HeizKG.Uebergang
import AustrianLawLean.MRG.Verfahren

/-!
# Heizkosten: Zusatzheizung und Außerstreitverfahren (§§ 24a, 25 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 24a (`NOR40234284`), § 25 (`NOR40234285`). Vorfassung am 1. Juni 2021: § 24a (`NOR12091306`), § 25 (`NOR40105115`).

Zitate:
* **§ 24a HeizKG:**
  * § 24a: „Nimmt ein Abnehmer, nachdem bereits die Voraussetzungen für die Ermittlung der Verbrauchsanteile (§ 5 Abs. 1) vorgelegen sind, eine Zusatzheizung in Betrieb, so berechtigt ihn allein dieser Umstand nicht, eine Untauglichkeit im Sinn des § 5 Abs. 2 und 3 geltend zu machen oder Einwendungen gegen die Abrechnung zu erheben.“
* **§ 25 HeizKG:**
  * § 25 Abs 1 Satz 1: „Über Anträge in den im folgenden genannten Angelegenheiten entscheidet das für Zivilrechtssachen zuständige Bezirksgericht, in dessen Sprengel das Gebäude liegt:“
  * § 25 Abs 1 Z 1: „Vorliegen der überwiegenden Beeinflußbarkeit des Energieverbrauchs als Voraussetzung der verbrauchsabhängigen Aufteilung (§ 5 Abs. 1);“
  * § 25 Abs 1 Z 2: „Aufteilung der gesamten Versorgungskosten auf die einzelnen Nutzungsobjekte (§ 5 Abs. 1, §§ 10 bis 13);“
  * § 25 Abs 1 Z 3: „Bestimmung der verbrauchsunabhängigen Aufteilung der Energiekosten infolge Untauglichkeit oder Unwirtschaftlichkeit der Messung (§ 5 Abs. 2);“
  * § 25 Abs 1 Z 4: „Durchsetzung des Anspruchs auf Ausstattung mit Vorrichtungen zur Erfassung (Messung) der Verbrauchsanteile (§ 6 Abs. 1 und 2) und der dazu erforderlichen Duldungspflichten (§ 6 Abs. 3);“
  * § 25 Abs 1 Z 5: „Erhaltung, Wartung, Betrieb und Anpassung im Sinne einer Einregulierung der gemeinsamen Versorgungsanlage (§ 7 Abs. 1);“
  * § 25 Abs 1 Z 6: „Trennung der Heiz- und Warmwasserkosten (§ 9);“
  * § 25 Abs 1 Z 7: „Duldung der Erfassung (Messung) der Verbrauchsanteile sowie der Feststellung der versorgbaren Nutzfläche (§ 11 Abs. 2);“
  * § 25 Abs 1 Z 8: „Legung der Abrechnung (§§ 17 bis 20, 22 Abs. 1 und 3);“
  * § 25 Abs 1 Z 8a: „Überprüfung der inhaltlichen Richtigkeit der Abrechnung (§§ 17 bis 20, 22 Abs. 1 und 3);“
  * § 25 Abs 1 Z 9: „Durchsetzung des Anspruchs auf Zwischenermittlung der Verbrauchsanteile (§ 23 Abs. 1);“
  * § 25 Abs 1 Z 10: „Änderung der vor dem 1. Jänner 1993 angewendeten Aufteilungsschlüssel (§ 29 Abs. 5).“
  * § 25 Abs 2 Satz 1: „In den im Abs. 1 genannten Angelegenheiten entscheidet das Gericht im Verfahren außer Streitsachen.“
  * § 25 Abs 2 Satz 2: „§ 37 Abs. 3 und 4 und die §§ 39, 40 und 41 MRG sind sinngemäß anzuwenden.“
  * § 25 Abs 3 Satz 1: „Soweit in diesem Bundesgesetz nichts anderes bestimmt wird, können in den im Abs. 1 genannten Angelegenheiten Anträge sowohl von jedem Abnehmer als auch vom Abgeber gestellt werden.“
  * § 25 Abs 3 Satz 2: „In den Verfahren nach Abs. 1 sind auch der Verwalter des Gebäudes und das mit der Abrechnung beauftragte Unternehmen, in den Verfahren nach Abs. 1 Z 1, 4 und 5 auch ein gewerbsmäßiger Versorger im Sinn des § 4 Abs. 2 Z 2 von Amts wegen beizuziehen.“
  * § 25 Abs 3 Satz 3: „Wenn an einem Nutzungsobjekt Wohnungseigentum begründet ist, kommt dem Verwalter in den Verfahren nach Abs. 1 Z 8 auch Parteistellung zu.“
  * § 25 Abs 3 Satz 4: „In den in Abs. 1 Z 8 und 8a genannten Angelegenheiten können Anträge auch von den Abnehmern gleichgestellten Personen (§ 24b Abs. 1) gestellt werden.“
  * § 25 Abs 4: „Wird ein Verfahren nach Abs. 1 Z 2, 3, 6, 8 oder 10 anhängig gemacht, so wird der Fortlauf der in § 21 Abs. 6 angeführten Frist für die Dauer dieses Verfahrens gehemmt.“
  * § 25 Abs 5 Satz 1: „Die Bundesministerin für Digitalisierung und Wirtschaftsstandort kann durch Verordnung für verbindlich erklärte ÖNORMEN bezeichnen, die in besonderem Maß geeignet sind, das Vorliegen der Voraussetzungen“
  * § 25 Abs 5 Z 1: „für die Verbrauchsermittlung im Sinn des § 5 und“
  * § 25 Abs 5 Z 2: „für die nachträgliche Ausstattung mit Vorrichtungen zur Erfassung (Messung) der Verbrauchsanteile nach § 6 Abs. 1 Z 1 und 2“
  * § 25 Abs 5 Schlussteil: „festzustellen.“
  * § 25 Abs 6 Satz 1: „Die Bundesministerin für Digitalisierung und Wirtschaftsstandort kann im Einvernehmen mit der Bundesministerin für Justiz durch Verordnung vorsehen:“
  * § 25 Abs 6 Z 1: „Formblätter für die in Abs. 1 genannten Anträge, um zu sichern, daß die für die Entscheidung über den Antrag erheblichen tatsächlichen und rechtlichen Angaben gemacht werden;“
  * § 25 Abs 6 Z 2: „Formblätter für nach § 8 zu führende Stammblätter zur Sicherung der notwendigen Daten für eine verläßliche Verbrauchsermittlung.“
  * § 25 Abs 7 Satz 1: „Liegt einem Antrag ein Formblatt nach Abs. 6 Z 1 zugrunde, so sind diejenigen Personen, welche trotz gehöriger Zustellung im Sinn des § 37 Abs. 3 MRG nicht erschienen sind, als diesem Antrag zustimmend zu behandeln.“
  * § 25 Abs 7 Satz 2: „Der wesentliche Inhalt des Antrages und die mit dem Nichterscheinen verbundenen Rechtsfolgen sind in der Ladung aufzunehmen.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz: § 24a 0 Treffer; § 25 14 Treffer, die ersten zehn gelesen (unten), die übrigen nicht. Fast alle stammen aus Verfahren zu früheren Fassungen. Nicht abgefragt: VwGH und VfGH.
* **RS0111294** (`ECLI:AT:OGH0002:1998:RS0111294`, 5Ob307/98b; 5Ob74/06b; 5Ob88/12w; 5Ob99/17w; 5Ob13/22f; 8Ob37/23h; 2023-05-24): »Die in § 17 Abs 1 HeizKG normierte Verpflichtung zur periodischen schriftlichen Abrechnung der Heizkosten trifft nur den Wärmeabgeber. Der nach § 14 Abs 1 Z 5, § 17 Abs 2 WEG bestellte Wohnungseigentumsverwalter scheidet als Adressat des im Verfahren nach § 25 Abs 1 Z 8 HeizKG durchzusetzenden gesetzlichen Rechnungslegungsanspruchs nach § 17 Abs 1, § 20 HeizKG aus.« Zu Z 8: im Modell `HeizKG.Abrechnung.istAdressat`.
* **RS0134298** (`ECLI:AT:OGH0002:2023:RS0134298`, 5Ob203/22x; 2023-02-16): »Nur ein Wärmeabnehmer, dessen Räumlichkeiten mit beiden Arten der Wärme (also sowohl Heizungswärme als auch Warmwasser) versorgt sind, ist für beide Bereiche zur umfassenden Antragstellung im Sinne des § 6 HeizKG berechtigt. Fehlt hingegen eine Versorgung mit Warmwasser, so können diese Wärmeabnehmer nicht verlangen, dass das Gebäude nachträglich mit entsprechenden Vorrichtungen zur Erfassung des Warmwasserverbrauchs ausgestattet wird.« Zu Z 4 und § 6 (im Modell `HeizKG.Ausstattung.antragsUmfang`).
* **RS0132061** (`ECLI:AT:OGH0002:2018:RS0132061`, 5Ob39/18y; 5Ob13/22f; 2022-11-02): »Der Verweis auf die „Regelungen des Heizkostenabrechnungsgesetzes“ in § 20 Abs 3 WEG 2002 betreffend die Abrechnungspflicht des Verwalters für Heiz‑ und Warmwasserkosten erfasst nach seinem Wortlaut und nach Sinn und Zweck des Gesetzes nicht § 25 Abs 2 HeizKG. Will der Wärmeabnehmer unmittelbar vom Verwalter die Legung der Abrechnung nach § 25 Abs 1 Z 8 oder die Überprüfung der inhaltlichen Richtigkeit der Abrechnung nach § 25 Abs 1 Z 8a HeizKG erreichen, bedarf es auch in Gemeinden mit eingerichteter Schlichtungsstelle nicht deren vorheriger Anrufung.« Zum Verwalter als Antragsgegner nach § 20 Abs 3 WEG 2002: im Modell `kompetenz` und `HeizKG.Abrechnung.istAdressat`.
* **RS0117385** (`ECLI:AT:OGH0002:2002:RS0117385`, 5Ob224/02f; 5Ob168/04y; 5Ob13/08k; 5Ob175/18y; 5Ob101/21w; 2021-08-05): »Ein mit dem Wohnungseigentümer abgeschlossener Hauptmietvertrag verleiht dem Hauptmieter nicht die Stellung eines Wärmeabnehmers. Abweichungen vom Nutzflächenschlüssel bei der Verteilung der Kosten einer gemeinsamen Wärmeversorgungsanlage können vom Mieter einer Eigentumswohnung nicht auf die Bestimmungen des Heizkostenabrechnungsgesetz gestützt und in einem Verfahren nach § 25 Abs 1 leg cit durchgesetzt werden; hiefür bieten sich nur die Bestimmungen des MRG (§§ 17, 24, 37 Abs 1 Z 9 und Z 12) an.« Zum Hauptmieter: nicht Abnehmer; gerechnet in `HeizKG.Begriffe`. Gleichgestellte (§ 24b) sind ein anderer Weg.
* **RS0116552** (`ECLI:AT:OGH0002:2002:RS0116552`, 5Ob66/02w; 5Ob274/03k; 5Ob74/06b; 5Ob285/08k; 5Ob193/09g; 5Ob22/11p; 5Ob87/11x; 5Ob82/16v; 5Ob39/18y; 2018-04-10): »Ein Antrag auf Überprüfung der Heizkostenabrechnung auf ihre inhaltliche Richtigkeit ist im Verfahren nach § 25 Abs 1 HeizKG nicht zulässig.« Zu Z 8a: Die geltende Fassung lässt die Überprüfung der inhaltlichen Richtigkeit ausdrücklich zu; der Rechtssatz passt dazu nicht (vgl. Spannungen).
* **RS0118538** (`ECLI:AT:OGH0002:2003:RS0118538`, 5Ob274/03k; 5Ob40/07d; 5Ob193/09g; 5Ob99/17w; 2017-10-23): »§ 25 Abs 1 HeizKG enthält eine taxative Aufzählung der Kompetenztatbestände.« Die Aufzählung in `Angelegenheit` ist abschließend: im Modell `kompetenz`.
* **RS0113451** (`ECLI:AT:OGH0002:2000:RS0113451`, 5Ob75/00s; 5Ob57/17v; 2017-05-23): »Die nach § 25 Abs 3 Satz 2 HeizKG einem Verfahren nach Abs 1 leg cit von Amts wegen beizuziehenden Personen - der Verwalter des Gebäudes und der mit der Wärmeabrechnung beauftragte Unternehmer - haben nur beratende Funktion und keine Parteistellung.« Zum Abs 3 Satz 2: im Modell `parteistellung`.
* **RS0062932** (`ECLI:AT:OGH0002:1993:RS0062932`, 5Ob18/93; 5Ob22/11p; 5Ob87/11x; 2011-07-07): »Ist bei Inkrafttreten des HeizKG bereits ein Verfahren anhängig, in dem schon genau jener Anspruch geltend gemacht wird, für den § 3 Abs 1; § 6; § 7 Abs 2 und § 25 Abs 1 Z 4 dieses Gesetzes die Voraussetzungen schafft, dann ist der Antragsteller nicht aus die Einleitung eines neuen auf das HeizKG gestützten Verfahrens zu verweisen, sondern - soweit erforderlich - zur Verbesserung seines Vorbringens aufzufordern.« Übergang 1992 (anhängige Verfahren); nicht modelliert.
* **RS0125916** (`ECLI:AT:OGH0002:2010:RS0125916`, 5Ob193/09g; 2010-04-20): »Werden Mängel der Abrechnung während des Verfahrens behoben, ist das Rechnungslegungsbegehren abzuweisen.« Zum Verfahrensausgang beim Rechnungslegungsbegehren; nicht modelliert.
* **RS0116551** (`ECLI:AT:OGH0002:2002:RS0116551`, 5Ob66/02w; 5Ob274/03k; 5Ob193/09g; 2010-04-20): »Sachanträge nach § 25 Abs 1 Z 2 oder Z 3 HeizKG zielen auf eine zukünftige Änderung der Heizkostenverteilung und haben mit der Überprüfung bereits gelegter Abrechnungen nichts gemein.« Zu Z 2 und 3 (Wirkung für die Zukunft); in `HeizKG.Ausstattung.ausspruchWirkt`.

## Spannungen

**Wortlautfragen:**
* RS0116552 erklärt die Überprüfung der inhaltlichen Richtigkeit im Verfahren nach § 25 Abs 1 für unzulässig, die geltende Fassung nennt sie in Z 8a. Er ist zu einer Fassung ohne Z 8a ergangen (5Ob66/02w, 9. April 2002; Z 8a
  steht in der Fassung `NOR40105115`, seit 1. April 2009, BGBl. I Nr. 25/2009) und für die geltende Fassung überholt;
  kein Widerspruch zum geltenden Text.
* § 25 Abs 7: Was gilt, wenn die Ladung den Antrag oder die Rechtsfolge nicht enthält, sagt der Text nicht.

## Befunde

* **Taxativ (`kompetenz_nur_aufgezaehlt`):** Außerhalb der Liste gibt es kein Verfahren nach § 25.
* **Schlichtungsstelle zuerst (`kompetenz_beispiele`):** In Gemeinden mit Schlichtungsstelle (etwa Wien) ist zuerst diese
  anzurufen (§ 39 MRG sinngemäß), außer beim Antrag gegen den Verwalter nach Z 8 und 8a (RS0132061).
* **Hemmung nur in fünf Angelegenheiten (`hemmung_nur_fuenf`):** Z 2, 3, 6, 8 und 10, nicht Z 8a.
* **Gleichgestellte nur in Z 8 und 8a (`antrag_beispiele`).**

**Annahmen:** (1) § 25 in der Fassung BGBl. I Nr. 101/2021 gilt für Verfahren, die ab dem 5. Juni 2021 anhängig werden. (2) Die Antragsberechtigung des Abgebers gilt auch bei Z 9 (§ 25 Abs 3 Satz 1 ‚soweit nichts anderes bestimmt‘).

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach der Behebung der Review-Befunde): geänderte Definitionen 45 gültige Mutanten, alle getötet.

## Nicht modelliert

* Von § 25 Abs 2 Satz 2 rechnet `kompetenz` nur § 39 MRG; die Verfahrensregeln der §§ 37 und 40 MRG (dort für Verfahren nach dem MRG) und § 41 MRG sind hier nicht sinngemäß übertragen.
* @nicht-modelliert p25/abs5/satz1: Verordnungsermächtigung zur Bezeichnung von ÖNORMEN.
* @nicht-modelliert p25/abs5/z1: Teil derselben Verordnungsermächtigung.
* @nicht-modelliert p25/abs5/z2: Teil derselben Verordnungsermächtigung.
* @nicht-modelliert p25/abs5/s1: Teil derselben Verordnungsermächtigung.
* @nicht-modelliert p25/abs6/satz1: Verordnungsermächtigung für Formblätter.
* @nicht-modelliert p25/abs6/z1: Teil derselben Verordnungsermächtigung.
* @nicht-modelliert p25/abs6/z2: Teil derselben Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24a, 25 HeizKG, OGH RS0118538, RS0113451 | `antrag_beispiele`, `beiziehung_beispiele`, `kompetenz_beispiele`, `hemmung_nur_fuenf`, `kompetenz_nur_aufgezaehlt`, `zustimmung_beispiele`

namespace AustrianLawLean.HeizKG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HeizKG.Uebergang (inkrafttreten2021 zusatzheizungsRegelAnwendbar)

/-! ## Zusatzheizung (§ 24a) -/

/-- § 24a: Wer nach dem Vorliegen der Voraussetzungen des § 5 Abs 1 eine Zusatzheizung in Betrieb nimmt, kann allein
    deswegen keine Untauglichkeit geltend machen und keine Einwendungen erheben (`some false`). `none`: weitere Gründe,
    Voraussetzungen fehlen, oder Art 9 Z 9 (anhängige Verfahren am 1. September 1999).

    @key p24a/t1 -/
def zusatzheizungBerechtigt (voraussetzungenLagenVor weitereGruende amStichtag1999Anhaengig : Bool) (abs1Z : Nat) :
    Option Bool :=
  if !zusatzheizungsRegelAnwendbar amStichtag1999Anhaengig abs1Z then none
  else if voraussetzungenLagenVor && !weitereGruende then some false else none

/-- Allein die Zusatzheizung berechtigt nicht; mit anderen Gründen keine Aussage; altes anhängiges Verfahren
    ausgenommen. -/
theorem zusatzheizung_beispiele :
    zusatzheizungBerechtigt true false false 1 = some false ∧ zusatzheizungBerechtigt true true false 1 = none ∧
    zusatzheizungBerechtigt false false false 1 = none ∧ zusatzheizungBerechtigt true false true 1 = none ∧
    zusatzheizungBerechtigt true false true 4 = some false := by decide

/-! ## Angelegenheiten und Zuständigkeit (§ 25 Abs 1, 2) -/

/-- Die Angelegenheiten des § 25 Abs 1. -/
inductive Angelegenheit where
  /-- Z 1: überwiegende Beeinflussbarkeit. -/
  | beeinflussbarkeit
  /-- Z 2: Aufteilung der gesamten Versorgungskosten. -/
  | aufteilung
  /-- Z 3: verbrauchsunabhängige Aufteilung wegen Untauglichkeit oder Unwirtschaftlichkeit. -/
  | untauglichkeit
  /-- Z 4: Ausstattung und Duldung. -/
  | ausstattung
  /-- Z 5: Erhaltung, Wartung, Betrieb, Einregulierung. -/
  | erhaltung
  /-- Z 6: Trennung Heiz- und Warmwasserkosten. -/
  | trennung
  /-- Z 7: Duldung der Erfassung und der Nutzflächenfeststellung. -/
  | duldung
  /-- Z 8: Legung der Abrechnung. -/
  | legung
  /-- Z 8a: inhaltliche Richtigkeit. -/
  | richtigkeit
  /-- Z 9: Zwischenermittlung. -/
  | zwischenermittlung
  /-- Z 10: Änderung der vor 1993 angewendeten Schlüssel. -/
  | altSchluessel
  deriving DecidableEq, Repr

/-- Die Nummer der Ziffer (Z 8a als 8). -/
def Angelegenheit.ziffer : Angelegenheit → Nat
  | .beeinflussbarkeit => 1
  | .aufteilung => 2
  | .untauglichkeit => 3
  | .ausstattung => 4
  | .erhaltung => 5
  | .trennung => 6
  | .duldung => 7
  | .legung => 8
  | .richtigkeit => 8
  | .zwischenermittlung => 9
  | .altSchluessel => 10

/-- Gegenstand eines Antrags. -/
inductive Sache where
  | ausAbs1 (a : Angelegenheit)
  | sonstige
  deriving DecidableEq, Repr

/-- Wo ein Antrag zuerst einzubringen ist. -/
inductive Stelle where
  /-- Das Bezirksgericht, in dessen Sprengel das Gebäude liegt, im Verfahren außer Streitsachen. -/
  | bezirksgericht (sprengel : String)
  /-- Zuerst die Schlichtungsstelle der Gemeinde (§ 39 MRG). -/
  | schlichtungsstelle
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 2: Für die aufgezählten Angelegenheiten entscheidet das Bezirksgericht, in dessen Sprengel das Gebäude
    liegt, im Verfahren außer Streitsachen. Weil § 39 MRG sinngemäß gilt, ist in Gemeinden mit Schlichtungsstelle
    (`schlichtungsstelle`) zuerst diese anzurufen, solange die Sache dort noch nicht anhängig war
    (`MRG.Verfahren.gerichtsverfahrenEinleitbar`). Ausnahme nach RS0132061: Legung oder Überprüfung der Abrechnung
    (Z 8, 8a) unmittelbar gegen den Verwalter nach § 20 Abs 3 WEG 2002 (`gegenVerwalter`). `none`: nicht aufgezählt
    (RS0118538: die Liste ist taxativ).

    @key p25/abs1/satz1, p25/abs1/z1, p25/abs1/z2, p25/abs1/z3, p25/abs1/z4, p25/abs1/z5, p25/abs1/z6, p25/abs1/z7, p25/abs1/z8, p25/abs1/z8a, p25/abs1/z9, p25/abs1/z10, p25/abs2/satz1, p25/abs2/satz2 -/
def kompetenz (s : Sache) (gebaeudeSprengel : String) (schlichtungsstelle vorherAnhaengig gegenVerwalter : Bool) :
    Option Stelle :=
  match s with
  | .ausAbs1 a =>
    if MRG.Verfahren.gerichtsverfahrenEinleitbar schlichtungsstelle vorherAnhaengig = .nein
        && !(gegenVerwalter && (a = .legung || a = .richtigkeit)) then some .schlichtungsstelle
    else some (.bezirksgericht gebaeudeSprengel)
  | .sonstige => none

/-- Aufgezählt ja, sonst nein. -/
theorem kompetenz_nur_aufgezaehlt (g : String) (s v w : Bool) :
    (∀ a, (kompetenz (.ausAbs1 a) g s v w).isSome = true) ∧ kompetenz .sonstige g s v w = none :=
  ⟨fun a => by unfold kompetenz; dsimp only; split <;> rfl, rfl⟩

/-- Die Ziffern aller Angelegenheiten. -/
theorem ziffern_beispiele :
    [Angelegenheit.beeinflussbarkeit, .aufteilung, .untauglichkeit, .ausstattung, .erhaltung, .trennung, .duldung,
      .legung, .richtigkeit, .zwischenermittlung, .altSchluessel].map Angelegenheit.ziffer
      = [1, 2, 3, 4, 5, 6, 7, 8, 8, 9, 10] := by decide

/-- Wien: zuerst die Schlichtungsstelle, danach das Gericht; gegen den Verwalter bei Z 8 und 8a das Gericht, bei anderen
    Angelegenheiten nicht; ohne Schlichtungsstelle gleich das Gericht. -/
theorem kompetenz_beispiele :
    kompetenz (.ausAbs1 .legung) "Leopoldstadt" true false false = some .schlichtungsstelle ∧
    kompetenz (.ausAbs1 .legung) "Leopoldstadt" true true false = some (.bezirksgericht "Leopoldstadt") ∧
    kompetenz (.ausAbs1 .legung) "Leopoldstadt" true false true = some (.bezirksgericht "Leopoldstadt") ∧
    kompetenz (.ausAbs1 .richtigkeit) "Leopoldstadt" true false true = some (.bezirksgericht "Leopoldstadt") ∧
    kompetenz (.ausAbs1 .aufteilung) "Leopoldstadt" true false true = some .schlichtungsstelle ∧
    kompetenz (.ausAbs1 .legung) "Zwettl" false false false = some (.bezirksgericht "Zwettl") := by decide

/-- § 29 Abs 1e: Die neue Fassung des § 25 gilt nicht für Verfahren, die bei ihrem Inkrafttreten anhängig waren.
    Gegen die Vorfassung (`NOR40105115`) verglichen: Zuständigkeit (Abs 2), Beiziehung, Parteistellung und Hemmung
    sind gleich; neu ist nur Abs 3 Satz 4 (Gleichgestellte, `antragsberechtigt`). -/
def neuesVerfahrensrecht (anhaengigSeit : Datum) : Bool := Datum.le inkrafttreten2021 anhaengigSeit

/-- Beidseitig. -/
theorem verfahrensrecht_beispiele :
    neuesVerfahrensrecht ⟨2021, 6, 4⟩ = false ∧ neuesVerfahrensrecht ⟨2021, 6, 5⟩ = true := by decide

/-! ## Antragsteller, Beiziehung, Parteistellung (§ 25 Abs 3) -/

/-- Wer sich am Verfahren beteiligen will. -/
inductive Person where
  | abnehmer
  | abgeber
  /-- Gleichgestellte Person nach § 24b Abs 1. -/
  | gleichgestellt
  | verwalter
  | abrechnungsunternehmen
  /-- Gewerbsmäßiger Versorger nach § 4 Abs 2 Z 2. -/
  | versorger
  | sonstige
  deriving DecidableEq, Repr

/-- § 25 Abs 3 Satz 1 und 4: Antragsberechtigt sind Abnehmer und Abgeber; Gleichgestellte in Z 8 und 8a, wenn das
    Verfahren ab dem 5. Juni 2021 anhängig wird (`neuesVerfahrensrecht`). `none`: Der Absatz nennt keine Berechtigung.

    @key p25/abs3/satz1, p25/abs3/satz4 -/
def antragsberechtigt (anhaengigSeit : Datum) (a : Angelegenheit) (p : Person) : Option Bool :=
  match p with
  | .abnehmer => some true
  | .abgeber => some true
  | .gleichgestellt =>
    if neuesVerfahrensrecht anhaengigSeit && (a = .legung || a = .richtigkeit) then some true else none
  | _ => none

/-- Alle Personen, Gleichgestellte nur in Z 8 und 8a und nur in neuen Verfahren. -/
theorem antrag_beispiele :
    let n : Datum := ⟨2025, 1, 1⟩
    antragsberechtigt n .erhaltung .abnehmer = some true ∧ antragsberechtigt n .erhaltung .abgeber = some true ∧
    antragsberechtigt n .legung .gleichgestellt = some true ∧ antragsberechtigt n .richtigkeit .gleichgestellt = some true ∧
    antragsberechtigt n .aufteilung .gleichgestellt = none ∧ antragsberechtigt n .legung .verwalter = none ∧
    antragsberechtigt ⟨2021, 6, 4⟩ .legung .gleichgestellt = none ∧
    antragsberechtigt ⟨2021, 6, 5⟩ .legung .gleichgestellt = some true := by decide

/-- § 25 Abs 3 Satz 2: Von Amts wegen beizuziehen sind Verwalter und Abrechnungsunternehmen in allen Angelegenheiten,
    der gewerbsmäßige Versorger in Z 1, 4 und 5.

    @key p25/abs3/satz2 -/
def beizuziehen (a : Angelegenheit) (p : Person) : Option Bool :=
  match p with
  | .verwalter => some true
  | .abrechnungsunternehmen => some true
  | .versorger => if a.ziffer = 1 || a.ziffer = 4 || a.ziffer = 5 then some true else none
  | _ => none

/-- Versorger nur in drei Ziffern. -/
theorem beiziehung_beispiele :
    beizuziehen .legung .verwalter = some true ∧ beizuziehen .legung .abrechnungsunternehmen = some true ∧
    beizuziehen .beeinflussbarkeit .versorger = some true ∧ beizuziehen .ausstattung .versorger = some true ∧
    beizuziehen .erhaltung .versorger = some true ∧ beizuziehen .aufteilung .versorger = none ∧
    beizuziehen .legung .abnehmer = none := by decide

/-- § 25 Abs 3 Satz 3 und RS0113451: Der Verwalter hat in Z 8 Parteistellung, wenn an einem Nutzungsobjekt
    Wohnungseigentum begründet ist; sonst haben Verwalter und Abrechnungsunternehmen nur beratende Funktion
    (Rechtsprechung). `none`: nicht beigezogen oder, beim Versorger, weder Satz 3 noch der Rechtssatz sagen etwas.

    @key p25/abs3/satz3 -/
def parteistellung (a : Angelegenheit) (p : Person) (wohnungseigentumBegruendet : Bool) : Option Bool :=
  if p = .verwalter && a = .legung && wohnungseigentumBegruendet then some true
  else if beizuziehen a p = some true && p ≠ .versorger then some false
  else none

/-- Nur mit Wohnungseigentum und in Z 8. -/
theorem parteistellung_beispiele :
    parteistellung .legung .verwalter true = some true ∧ parteistellung .legung .verwalter false = some false ∧
    parteistellung .richtigkeit .verwalter true = some false ∧ parteistellung .legung .abrechnungsunternehmen true = some false ∧
    parteistellung .legung .abnehmer true = none ∧ parteistellung .erhaltung .versorger true = none := by decide

/-! ## Hemmung und Säumnis (§ 25 Abs 4, 7) -/

/-- § 25 Abs 4: Ein Verfahren nach Abs 1 Z 2, 3, 6, 8 oder 10 hemmt die Frist des § 21 Abs 6.

    @key p25/abs4 -/
def hemmt : Angelegenheit → Bool
  | .aufteilung => true
  | .untauglichkeit => true
  | .trennung => true
  | .legung => true
  | .altSchluessel => true
  | _ => false

/-- Die Hemmung für `HeizKG.Abrechnung.nachforderungInFrist`: Anhängigkeit und Abschluss, wenn das Verfahren hemmt.
    Abs 4 ist gegenüber der Vorfassung unverändert, deshalb ohne Zeitpunkt. -/
def hemmung (a : Angelegenheit) (anhaengig abschluss : Datum) : Option (Datum × Datum) :=
  if hemmt a then some (anhaengig, abschluss) else none

/-- Fünf Angelegenheiten hemmen. -/
theorem hemmung_nur_fuenf :
    [Angelegenheit.beeinflussbarkeit, .aufteilung, .untauglichkeit, .ausstattung, .erhaltung, .trennung, .duldung,
      .legung, .richtigkeit, .zwischenermittlung, .altSchluessel].filter hemmt
      = [.aufteilung, .untauglichkeit, .trennung, .legung, .altSchluessel] ∧
    hemmung .legung ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some (⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩) ∧
    hemmung .richtigkeit ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = none := by decide

/-- § 25 Abs 7 Satz 1: Bei Antrag auf Formblatt gelten trotz gehöriger Zustellung (§ 37 Abs 3 MRG) nicht Erschienene als
    zustimmend. Satz 2 verlangt, den wesentlichen Inhalt und die Rechtsfolgen in die Ladung aufzunehmen; fehlt das, ist
    die Folge offen. `none`: die Fiktion ist nicht anwendbar.

    @key p25/abs7/satz1-2 -/
def giltAlsZustimmend (formblattAntrag gehoerigZugestellt erschienen ladungVollstaendig : Bool) : Option Wertung :=
  if formblattAntrag && gehoerigZugestellt && !erschienen then
    some (if ladungVollstaendig then .ja else .offen)
  else none

/-- Alle vier Voraussetzungen. -/
theorem zustimmung_beispiele :
    giltAlsZustimmend true true false true = some .ja ∧ giltAlsZustimmend true true false false = some .offen ∧
    giltAlsZustimmend false true false true = none ∧ giltAlsZustimmend true false false true = none ∧
    giltAlsZustimmend true true true true = none := by decide

end AustrianLawLean.HeizKG.Verfahren
