import AustrianLawLean.FMedG.Zulaessigkeit
import AustrianLawLean.FMedG.Verfahren
import AustrianLawLean.IVFFondsG.Anspruch

/-!
# Fall 1.17: Zwei Paare mit Kinderwunsch (fiktiver Fall)

## Sachverhalt

Lena (geboren am 12. 4. 1987) und Tobias (geboren am 20. 8. 1984) sind verheiratet und versuchen seit Jahren vergeblich,
ein Kind zu bekommen. Bei Lena wird eine Sterilität tubaren Ursprungs festgestellt; die Ärztin hält alle anderen zumutbaren
Behandlungen für aussichtslos (Wertung der Z 1 des § 2 Abs 2 FMedG, im Fall bejaht). Beide sind gesetzlich
krankenversichert, österreichische Staatsbürger und in Wien gemeldet; die Klinik ist zugelassen und Vertragspartnerin des
IVF-Fonds. Der erste Versuch einer In-vitro-Fertilisation mit den eigenen Keimzellen beginnt am 1. 3. 2027 mit der ersten
Verordnung von Arzneimitteln; er bleibt erfolglos. Der zweite soll am 15. 5. 2027 beginnen.

Mira und Anna leben in eingetragener Partnerschaft. Keine von beiden ist steril; sie wollen, dass Mira mit dem Samen eines
Spenders schwanger wird, zuerst durch Insemination, später notfalls durch In-vitro-Fertilisation. Zum Vergleich: dieselben
zwei Frauen, aber verheiratet.

Ist die Behandlung jeweils zulässig, welche Form braucht die Zustimmung, wo darf behandelt werden, und zahlt der IVF-Fonds?

## Was der Fall zeigt

* **Die Altersgrenze kommt vor den vier Versuchen** (`lena_tobias`): Der erste Versuch ist nach § 2 FMedG zulässig und vom
  Fonds gedeckt (70 %). Der zweite ist nach dem FMedG ebenso zulässig, aber nicht mehr gedeckt: Am 15. 5. 2027 hat Lena das
  40. Lebensjahr vollendet (§ 4 Abs 4 Z 1 IVF-Fonds-Gesetz), obwohl erst ein Versuch verbraucht ist.
* **Zulässig, aber nicht gefördert** (`mira_anna`): Für Mira und Anna ist die Behandlung nach § 2 Abs 2 Z 3 FMedG ohne
  ärztliche Wertung zulässig, der Samen eines Dritten nach § 3 Abs 2 erlaubt. Weil Keimzellen eines Dritten verwendet werden,
  muss die Insemination in einer zugelassenen Krankenanstalt stattfinden (§ 11 Satz 1), und die Zustimmung braucht die Form
  eines Notariatsakts samt Beratung durch einen Notar (§ 8 Abs 1, § 7 Abs 4). Der IVF-Fonds zahlt weder die Insemination
  (§ 1) noch eine spätere In-vitro-Fertilisation, weil keine in § 4 Abs 1 genannte Sterilität vorliegt.
* **Verheiratet statt verpartnert** (`mira_anna_verheiratet`): Für zwei verheiratete Frauen nennt der Wortlaut weder die Z 3
  des § 2 Abs 2 noch die Ausnahme des § 3 Abs 2. Ob Z 3 entsprechend gilt, bleibt im Modell eine offene Wertung; solange sie
  offen ist, ist das Ergebnis `offen`, für den Samen eines Dritten `nichtGenannt`. Für die entsprechende Geltung spricht
  VfGH G230/2021, der beiläufig davon ausgeht, dass auch Ehefrauen die Behandlung offensteht (siehe
  `FMedG/Zulaessigkeit.lean`, Befunde).

## Verwendete Normen

RIS, geltende Fassung am 12. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FMedG § 1
(`NOR40168489`), § 2 (`NOR40168490`), § 3 (`NOR40168491`), § 4 (`NOR40168492`), § 7 (`NOR40168494`), § 8 (`NOR40204955`),
§ 11 (`NOR40168498`); IVF-Fonds-Gesetz § 1 (`NOR12057329`), § 2 (`NOR40168412`), § 4 (`NOR40235176`).

## Nicht modelliert

* Die ärztliche Wertung der Z 1 (im Fall angenommen: bejaht) und ob die Keimzellen fortpflanzungsfähig sind (Tatsache).
* Abstammung des Kindes (§§ 144, 145 ABGB), Kosten der Insemination, Beratung nach § 7 Abs 2 und 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.17: Zwei Paare mit Kinderwunsch (FMedG, IVF-Fonds-Gesetz) | `lena_tobias`, `mira_anna`, `mira_anna_verheiratet`

namespace AustrianLawLean.Faelle.Kinderwunsch

open AustrianLawLean.FMedG.Zulaessigkeit
open AustrianLawLean.FMedG.Verfahren (notariatsaktNoetig notarBeratungNoetig)
open AustrianLawLean.IVFFondsG.Anspruch (Antrag Ergebnis Grund Versuch fondsanteil)

/-- Lena und Tobias nach § 2 FMedG (Ehe, Z 1 bejaht). -/
def lenaTobiasLage : Lage :=
  { beziehung := .ehe, paarung := .frauUndMann, beziehungAufrecht := true,
    andereBehandlungenErfolglos := .ja }

/-- Lena und Tobias: Antrag auf Kostentragung für den ersten Versuch (Beginn 1. 3. 2027). -/
def lenaTobiasAntrag : Antrag :=
  { paarung := .frauUndMann, sterilitaet := [.tubar], sterilitaetPartnerin := [], gewuenschteFolge := false, geburtFrau := ⟨1987, 4, 12⟩,
    geburtPartner := ⟨1984, 8, 20⟩, beginn := ⟨2027, 3, 1⟩, leistungFrau := true, leistungPartner := true,
    hauptwohnsitzInOesterreich := true, statusFrau := true, statusPartner := true, krankenanstaltPasst := true,
    bisher := [] }

/-- Der erste Versuch, erfolglos. -/
def ersterVersuch : Versuch :=
  { fondsfinanziert := true, schwangerschaft := false, ivfNachgewiesen := false, eileiterschwangerschaft := false,
    eileiterSpontanRueckgebildet := false }

/-- **Lena und Tobias:** Die Behandlung ist zulässig; der erste Versuch ist gedeckt (bei Kosten von 3 400 € trägt der Fonds
    2 380 €), der zweite (Beginn 15. 5. 2027) wegen Lenas 40. Geburtstag am 12. 4. 2027 nicht mehr, obwohl erst ein Versuch
    verbraucht ist. -/
theorem lena_tobias :
    pruefen lenaTobiasLage = .zulaessig ∧
    IVFFondsG.Anspruch.pruefen lenaTobiasAntrag = .anspruch ∧ fondsanteil 340000 = 238000 ∧
    IVFFondsG.Anspruch.pruefen { lenaTobiasAntrag with beginn := ⟨2027, 5, 15⟩, bisher := [ersterVersuch] } =
      .keinAnspruch .frauZuAlt ∧
    IVFFondsG.Anspruch.versuchGedeckt [ersterVersuch] = true := by
  decide

/-- Mira und Anna nach § 2 FMedG (eingetragene Partnerschaft; keine Wertung entschieden). -/
def miraAnnaLage : Lage :=
  { beziehung := .eingetragenePartnerschaft, paarung := .zweiFrauen, beziehungAufrecht := true }

/-- Mira und Anna: Antrag auf Kostentragung für eine In-vitro-Fertilisation (beide 1995 geboren, keine Sterilität). -/
def miraAnnaAntrag : Antrag :=
  { lenaTobiasAntrag with
      paarung := .zweiFrauen, sterilitaet := [], geburtFrau := ⟨1995, 1, 10⟩, geburtPartner := ⟨1995, 9, 3⟩ }

/-- **Mira und Anna:** zulässig ohne Wertung, Samen eines Dritten erlaubt, Insemination nur in der zugelassenen
    Krankenanstalt, Notariatsakt und Notar nötig; der Fonds zahlt weder die Insemination noch eine In-vitro-Fertilisation. -/
theorem mira_anna :
    pruefen miraAnnaLage = .zulaessig ∧
    fremdsamen .eingetragenePartnerschaft .zweiFrauen false = .zulaessig ∧
    ort .samenEinbringen .dritte = .nurZugelasseneKrankenanstalt ∧
    notariatsaktNoetig .eingetragenePartnerschaft true = true ∧ notarBeratungNoetig .eingetragenePartnerschaft true = true ∧
    IVFFondsG.Anspruch.istIvf .samenEinbringen = false ∧
    IVFFondsG.Anspruch.pruefen miraAnnaAntrag = .keinAnspruch .keineGenannteSterilitaet := by
  decide

/-- **Variante, verheiratet:** Z 3 und § 3 Abs 2 nennen die Ehe zweier Frauen nicht; mit offener Wertung
    `Lage.z3EntsprechendFuerEhe` sagt das Modell `offen` und für den Samen eines Dritten `nichtGenannt`. -/
theorem mira_anna_verheiratet :
    pruefen { miraAnnaLage with beziehung := .ehe } = .offen ∧
    fremdsamen .ehe .zweiFrauen false = .nichtGenannt := by
  decide

end AustrianLawLean.Faelle.Kinderwunsch
