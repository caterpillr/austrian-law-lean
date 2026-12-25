/-!
# Burgenland: Kostenersatz und Kostenbeitrag Dritter (§§ 22, 23 Bgld. SHG 2024)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Burgenländisches Sozialhilfegesetz 2024 (Bgld. SHG 2024,
Gesetzesnummer 20001460, LGBl. Nr. 30/2024, in Kraft 1. Oktober 2024). Dokumentnummern der Paragraphen:
§ 22 `LBG40026464`, § 23 `LBG40026465`, § 4 `LBG40026446`.

Zitate (wörtlich, Auszüge):
* **§ 22 Abs 5 Satz 1:** „Der Anspruch auf Kostenersatz nach dieser Bestimmung verjährt nach drei Jahren vom
  Ablauf des Jahres an, in dem die Sozialhilfe gewährt worden ist.“
* **§ 22 Abs 5 Satz 3:** „Ausgenommen davon sind Ersatzansprüche für Sozialhilfen, die grundbücherlich
  sichergestellt sind, sowie Ersatzansprüche gegenüber den Erben.“
* **§ 22 Abs 5 Satz 4:** „Ersatzansprüche gegenüber den Erben dürfen nicht mehr geltend gemacht werden, wenn seit
  dem Ablauf des Kalenderjahres, in dem die Hilfe gewährt worden ist, mehr als fünf Jahre vergangen sind.“
* **§ 22 Abs 4 Satz 2:** „Diese haften jedoch nur bis zum Wert des Nachlasses.“
* **§ 23 Abs 1:** „Personen, die gesetzlich oder vertraglich zum Unterhalt des Hilfeempfangenden verpflichtet
  sind, haben im Rahmen ihrer Unterhaltspflicht für die für den Hilfeempfangenden aufgewendeten Kosten Ersatz zu
  leisten, wenn nachträglich hervorkommt, dass sie zur Zeit der Hilfeleistung für den Hilfeempfangenden über ein
  höheres Einkommen verfügt haben. Ausgenommen von dieser Kostenersatzpflicht sind Kinder für ihre Eltern im
  mobilen, teilstationären und stationären Bereich in den Fällen gemäß § 4 Abs. 1, 2 und 4 Z 1.“
* **§ 23 Abs 3:** „Großeltern, Enkel und weiter entfernte Verwandte dürfen, sofern sie eine gesetzliche
  Unterhaltspflicht trifft, nicht zur Ersatzleistung herangezogen werden.“
* **§ 23 Abs 5:** „§ 22 Abs. 5 ist auf Abs. 1 und 2 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Bgld. SHG 2024 gilt seit 1. Oktober 2024 (§ 51 Abs 1, `LBG40029292`). Die Funktionen dieses Moduls rechnen mit Jahreszahlen und
prüfen das nicht: Für Leistungen aus der Zeit davor gilt nach § 48 Abs 7 (`LBG40026490`) weiter das Bgld. SHG 2000, und ihre Antworten
gelten nicht. Weitere
Regeln des Gesetzes (Anzeige, Rückerstattung, Übergang, Ersatzansprüche Dritter, Strafen) stehen in `BgldSHG.Ansprueche`.

## Rechtsprechung

Abgefragt (15. 12. 2026, RIS): `judikatur "Sozialhilfe Kostenersatz Verjährung" --gericht Vwgh` (0 Treffer), `judikatur "Sozialhilfe Ersatzanspruch Erben" --gericht Justiz` (0 Treffer), `judikatur "Sozialhilfe Kostenersatz Erben Nachlass" --gericht Lvwg` (0 Treffer), `judikatur "Sozialhilfe" --gericht Vwgh` (72 Treffer, davon 10 gezeigt). Unter den gezeigten Treffern ist ein Rechtssatz zum Kostenersatz, der die Ländervereinbarung über den Kostenersatz in Angelegenheiten der Sozialhilfe betrifft (VwGH Ra 2019/10/0085, ECLI:AT:VWGH:2021:RA2019100085.L01). Er betrifft den Kostenausgleich zwischen den Ländern und nicht die Fristen oder Ausnahmen dieses Gesetzes; er ist deshalb kein Rechtssatz zu den hier modellierten Regeln.
Die Regeln selbst sind Wortlaut; eine Auslegung ist hier nicht behauptet.

## Befunde

* **Erben haften länger als die übrigen Ersatzpflichtigen (`erbe_frist_laenger`):** Gegenüber Hilfeempfangenden
  und Dritten gilt die Dreijahresfrist (`dreijahresfrist_grenze`), gegenüber den Erben die Fünfjahresfrist
  (`erbenfrist_grenze`). Für jedes Jahr, in dem die Dreijahresfrist noch läuft, läuft auch die Erbenfrist
  (`erbe_frist_laenger`). Die Dreijahresfrist gilt dabei nicht für Erben (Satz 3 des Absatzes).
* **Grundbuch ohne Dreijahresfrist (`grundbuch_ohne_frist`):** Grundbücherlich gesicherte Ersatzansprüche gegen Hilfeempfangende
  und Dritte unterliegen der Dreijahresfrist nicht. Für Erben gilt weiter die Fünfjahresgrenze; ob sie auch für einen grundbücherlich
  gesicherten Anspruch gegen Erben gilt, sagt der Text nicht ausdrücklich (Lesart des Modells: ja, `erbe_grundbuch_unerheblich`).
* **Kinder für Eltern nur im Pflegebereich (`kind_ausgenommen_nur_im_pflegebereich`):** Die Ausnahme des § 23
  Abs 1 Satz 2 greift nur in den Fällen des § 4 Abs 1, 2 und 4 Z 1. Außerhalb dieser Fälle ist das Kind nicht
  ausgenommen; ob es ersatzpflichtig ist, entscheiden Unterhaltspflicht und höheres Einkommen (zweiter Teil
  desselben Satzes). Der Satz `kind_ausgenommen_nur_im_pflegebereich` entfaltet die Definition
  `vomErsatzDritterAusgenommen` (ausgewiesene Entfaltung, kein eigener Befund); weitläufig Verwandte sind unabhängig vom Pflegebereich
  ausgenommen (`weitlaeufig_unabhaengig_vom_pflegebereich`).
* **Erbenhaftung nach dem Nachlass (`erbenhaftung_min`):** Die Erben haften höchstens bis zum Nachlasswert und
  höchstens bis zur Höhe der Kosten.

**Annahmen:** Fristen werden jahresgenau gezählt (Jahr der Hilfe und Jahr der Geltendmachung). „Nach drei Jahren
vom Ablauf des Jahres an“ wird als Frist gelesen, die am Ablauf des dritten Jahres nach dem Hilfejahr endet
(Lesart). „Mehr als fünf Jahre vergangen“ wird so gelesen, dass die Geltendmachung im fünften Jahr nach dem
Hilfejahr noch zulässig ist (Lesart; nach dem Wortlaut ist am Ablauf des fünften Jahres noch nichts „mehr als
fünf Jahre“). Die Ausnahme für Eltern und Kinder ist eine Tatsachenfrage (Pflegebereich) und wird als Eingabe
übernommen. Die Erbenhaftung nach § 22 Abs 4 wird auf Ersatz aus Einkommen (§ 22 Abs 1) bezogen (Lesart).

## Nicht modelliert

* Die Härteklauseln als Wertungen: § 22 Abs 3 und § 22 Abs 5 Satz 5 (Verzicht gegenüber den Erben), § 23 Abs 2
  (Sittlichkeit und soziale Härte). Sie können eine Ersatzpflicht verhindern, auch wenn die Frist noch läuft. Nicht
  modelliert ist ferner § 23 Abs 4 (Pflegedienste durch Angehörige selbst erbracht).
* Der Kostenbeitrag des § 8 (Vorabzug im laufenden Bezug, Höchstsatz nach § 13 Bgld. SUG) und die Verordnung der
  Landesregierung nach § 8 Abs 3.
* Der Inhalt von § 4 (die Fälle werden als Tatsache übernommen) und die Hemmung und Unterbrechung der
  Verjährung (§ 22 Abs 5 Satz 2 verweist auf § 1497 ABGB, nicht ausgeführt). Die Ausnahmen des § 22 Abs 2 sind
  nur als Tatsachenschalter in `ersatzAusgenommen` modelliert.

## Pflegeregress

Seit 1. Jänner 2018 ist der Zugriff auf das Vermögen von in stationären Pflegeeinrichtungen aufgenommenen Personen, deren Angehörigen,
Erben und Geschenknehmern zur Abdeckung der Pflegekosten unzulässig (§§ 330a, 707a Abs 2 ASVG, `NOR40196124`, `NOR40196132`), auch für
ältere Kosten (VwGH Ra 2018/10/0100, OGH RS0132059). `erbenhaftung` rechnet das; die Fristfunktionen sagen nur etwas zur Zeit, nicht
dazu. Einkommen bleibt heranziehbar.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23 Bgld. SHG 2024 (Ersatz durch Hilfeempfangende, Erben und Dritte, Fristen) | `dreijahresfrist_grenze`, `erbenfrist_grenze`, `erbe_frist_laenger`, `kind_ausgenommen_nur_im_pflegebereich`

namespace AustrianLawLean.BgldSHG.Ersatz

/-- Wer den Ersatz schuldet (Begriffe aus § 22 Abs 1, Abs 4 und § 23 Abs 1). -/
inductive Gegner where
  /-- Die Hilfeempfängerin oder der Hilfeempfänger selbst (§ 22 Abs 1). -/
  | hilfeempfaenger
  /-- Die Erben, bis zum Wert des Nachlasses (§ 22 Abs 4). -/
  | erbe
  /-- Eine unterhaltspflichtige Person (§ 23 Abs 1). -/
  | dritter
  deriving DecidableEq, Repr

/-- Verwandtschaft der unterhaltspflichtigen Person (§ 23 Abs 1 Satz 2 und Abs 3). -/
inductive Beziehung where
  /-- Kind für ihre Eltern (§ 23 Abs 1 Satz 2). -/
  | kindGegenueberElternteil
  /-- Großeltern, Enkel und weiter entfernte Verwandte mit gesetzlicher Unterhaltspflicht (§ 23 Abs 3). -/
  | weitlaeufigVerwandt
  /-- Alle übrigen gesetzlich oder vertraglich Unterhaltspflichtigen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Satz 2 und Abs 3: Ist die Person vom Ersatz durch Dritte ausgenommen?
    `pflegebereich` ist die Tatsache, ob der Fall unter § 4 Abs 1, 2 oder 4 Z 1 fällt (mobile, teilstationäre
    oder stationäre Dienste). Sie hat keine Voreinstellung. -/
def vomErsatzDritterAusgenommen (b : Beziehung) (pflegebereich : Bool) : Bool :=
  match b with
  | .kindGegenueberElternteil => pflegebereich
  | .weitlaeufigVerwandt => true
  | .sonstige => false

/-- § 22 Abs 2 Z 1, Z 2 und Z 3: Ausnahmen vom Ersatz durch die Hilfeempfängerin oder den Hilfeempfänger.
    Die Argumente sind Tatsachen: Leistung vor der Volljährigkeit, Leistung wegen einer Krankheit nach dem
    Epidemiegesetz, Leistung zur Sicherung des Lebensunterhalts, und ob bereits ein bekanntes, aber noch nicht
    verfügbares Einkommen bestand (dann greift Z 3 nicht). -/
def ersatzAusgenommen (vorVolljaehrig epidemie lebensunterhalt einkommenBekannt : Bool) : Bool :=
  vorVolljaehrig || epidemie || (lebensunterhalt && !einkommenBekannt)

/-- § 22 Abs 5 Satz 1 und § 23 Abs 5: Dreijahresfrist. Jahresgenau: `jahrHilfe` ist das Jahr der Hilfe,
    `jahrGeltend` das Jahr der Geltendmachung. Lesart: Die Frist endet am Ablauf des dritten Jahres nach dem
    Hilfejahr, eine Geltendmachung im dritten Jahr ist noch rechtzeitig. -/
def dreijahresfristOffen (jahrHilfe jahrGeltend : Nat) : Bool :=
  decide (jahrGeltend ≤ jahrHilfe + 3)

/-- § 22 Abs 5 Satz 4: Fünfjahresfrist gegenüber den Erben. Lesart wie oben: Im fünften Jahr nach dem
    Hilfejahr ist noch nichts „mehr als fünf Jahre vergangen“. -/
def erbenfristOffen (jahrHilfe jahrGeltend : Nat) : Bool :=
  decide (jahrGeltend ≤ jahrHilfe + 5)

/-- § 22 Abs 5 Satz 1 und 3, § 23 Abs 5: Ist der Ersatzanspruch noch geltend zu machen?
    Gegenüber den Erben gilt nur die Fünfjahresfrist (Satz 3 nimmt die Erben von der Dreijahresfrist aus).
    Gegenüber Hilfeempfangenden und Dritten gilt die Dreijahresfrist, außer bei grundbücherlicher Sicherung. -/
def nochGeltendZuMachen (g : Gegner) (grundbuch : Bool) (jahrHilfe jahrGeltend : Nat) : Bool :=
  match g with
  | .erbe => erbenfristOffen jahrHilfe jahrGeltend
  | .hilfeempfaenger => grundbuch || dreijahresfristOffen jahrHilfe jahrGeltend
  | .dritter => grundbuch || dreijahresfristOffen jahrHilfe jahrGeltend

/-- § 22 Abs 4 Satz 2: Die Erben haften nur bis zum Wert des Nachlasses; höchstens bis zur Höhe der Kosten. Das Modell setzt das als
    Minimum von Nachlass und Kosten (`erbenhaftung_min` zeigt beide Schranken, `erbenhaftung_groesste`, dass keine größere Summe beide einhält).
    Bei Pflegekosten in einer stationären Pflegeeinrichtung (`pflegekostenStationaer`) ist der Zugriff auf das Vermögen der Erben
    unzulässig (§ 330a ASVG, seit 1. Jänner 2018): 0. -/
def erbenhaftung (pflegekostenStationaer : Bool) (nachlass kosten : Nat) : Nat :=
  if pflegekostenStationaer then 0 else min nachlass kosten

/-! ## Beispiele und Sätze -/

/-- § 23 Abs 1 Satz 2: Kind für die Eltern im Pflegebereich ist ausgenommen (Entfaltung von `vomErsatzDritterAusgenommen`, kein eigener
    Gesetzessatz). -/
theorem kind_ausgenommen_nur_im_pflegebereich :
    vomErsatzDritterAusgenommen .kindGegenueberElternteil true = true ∧
    vomErsatzDritterAusgenommen .kindGegenueberElternteil false = false := by
  decide

/-- § 23 Abs 1 Satz 2: Ohne Pflegebereich ist das Kind nicht ausgenommen. Ob es ersatzpflichtig ist, entscheiden
    Unterhaltspflicht und höheres Einkommen (nicht hier). -/
example : vomErsatzDritterAusgenommen .kindGegenueberElternteil false = false := by decide

/-- § 23 Abs 3: Großeltern, Enkel und weiter entfernte Verwandte sind ausgenommen. -/
theorem grossangehoerige_ausgenommen :
    vomErsatzDritterAusgenommen .weitlaeufigVerwandt false = true := by
  decide

/-- § 23 Abs 3: Großeltern, Enkel und weiter entfernte Verwandte sind unabhängig vom Pflegebereich ausgenommen. -/
theorem weitlaeufig_unabhaengig_vom_pflegebereich (p : Bool) :
    vomErsatzDritterAusgenommen .weitlaeufigVerwandt p = true := by
  cases p <;> rfl

/-- Gegenüber Erben ist das Grundbuch unerheblich (Satz 3: Erben sind ohnehin nur an die Fünfjahresgrenze gebunden; Lesart zu Satz 4).
    Das ist nur die Entfaltung von `nochGeltendZuMachen` (die Lesart steckt in der Definition, `rfl`), kein eigener Beleg; ob die
    Grundbuch-Ausnahme gegenüber Erben gilt, sagt der Text nicht ausdrücklich. -/
theorem erbe_grundbuch_unerheblich (j k : Nat) :
    nochGeltendZuMachen .erbe true j k = nochGeltendZuMachen .erbe false j k := rfl

/-- Beispiel: Eine nicht verwandte Unterhaltspflichtige (vertraglich) ist nicht ausgenommen. -/
example : vomErsatzDritterAusgenommen .sonstige false = false := by decide

/-- § 22 Abs 5 Satz 1: Dreijahresfrist, Grenze beidseitig. Hilfe 2020: Im Jahr 2023 noch rechtzeitig,
    im Jahr 2024 nicht mehr. -/
theorem dreijahresfrist_grenze :
    nochGeltendZuMachen .hilfeempfaenger false 2020 2023 = true ∧
    nochGeltendZuMachen .hilfeempfaenger false 2020 2024 = false := by
  decide

/-- § 22 Abs 5 Satz 4: Fünfjahresfrist gegenüber den Erben, Grenze beidseitig. Hilfe 2020: Im Jahr 2025
    noch rechtzeitig, im Jahr 2026 nicht mehr. -/
theorem erbenfrist_grenze :
    nochGeltendZuMachen .erbe false 2020 2025 = true ∧
    nochGeltendZuMachen .erbe false 2020 2026 = false := by
  decide

/-- § 22 Abs 5 Satz 3: Gegenüber den Erben gilt die Dreijahresfrist nicht. Beispiel: Im Jahr 2024 ist ein
    Anspruch gegen einen Dritten (Dreijahresfrist) verjährt, gegen die Erben aber noch geltend zu machen. -/
example :
    nochGeltendZuMachen .dritter false 2020 2024 = false ∧
    nochGeltendZuMachen .erbe false 2020 2024 = true := by
  decide

/-- Befund `erbe_frist_laenger`: Wenn die Dreijahresfrist gegenüber Hilfeempfangenden noch läuft, läuft
    die Fünfjahresfrist gegenüber den Erben erst recht. -/
theorem erbe_frist_laenger (j k : Nat)
    (h : nochGeltendZuMachen .hilfeempfaenger false j k = true) :
    nochGeltendZuMachen .erbe false j k = true := by
  simp only [nochGeltendZuMachen, Bool.false_or, dreijahresfristOffen, erbenfristOffen,
    decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel: Gegenüber Dritten ist im Jahr 2023 (Hilfe 2020) die Dreijahresfrist noch offen. -/
example : nochGeltendZuMachen .dritter false 2020 2023 = true := by decide

/-- Befund `grundbuch_ohne_frist`: Grundbücherlich gesicherte Ansprüche gegen Hilfeempfangende oder Dritte
    unterliegen der Dreijahresfrist nicht, auch nach Jahren. Beispiel: Hilfe 2010, Geltendmachung 2030. -/
theorem grundbuch_ohne_frist (g : Gegner) (j k : Nat) (h : g ≠ .erbe) :
    nochGeltendZuMachen g true j k = true := by
  cases g with
  | hilfeempfaenger => rfl
  | erbe => exact absurd rfl h
  | dritter => rfl

example : nochGeltendZuMachen .hilfeempfaenger true 2010 2030 = true := by decide

/-- § 22 Abs 2 Z 1 und Z 3: Kosten für Leistungen vor der Volljährigkeit sind nicht zu ersetzen (Z 1); Lebensunterhalt
    ist nicht zu ersetzen, außer ein bekanntes, aber vorerst nicht verfügbares Einkommen bestand (Z 3). -/
theorem ersatz_ausnahme_minderjaehrig :
    ersatzAusgenommen true false false false = true ∧
    ersatzAusgenommen false false true false = true ∧
    ersatzAusgenommen false false true true = false := by
  decide

/-- § 22 Abs 2 Z 2: Leistungen wegen einer ansteckenden Krankheit nach dem Epidemiegesetz sind ausgenommen. -/
example : ersatzAusgenommen false true false false = true := by decide

/-- § 22 Abs 4 Satz 2: Die Erben haften höchstens bis zum Nachlasswert und höchstens bis zur Höhe der Kosten. -/
theorem erbenhaftung_min (p : Bool) (nachlass kosten : Nat) :
    erbenhaftung p nachlass kosten ≤ nachlass ∧ erbenhaftung p nachlass kosten ≤ kosten := by
  unfold erbenhaftung
  cases p
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- Die Haftung der Erben ist die größte Summe, die beide Schranken (Nachlasswert, Kosten) einhält: jede Summe unter beiden Schranken liegt
    nicht über `erbenhaftung`. Zusammen mit `erbenhaftung_min` legt das den Wert fest. -/
theorem erbenhaftung_groesste (nachlass kosten h : Nat) (h1 : h ≤ nachlass) (h2 : h ≤ kosten) :
    h ≤ erbenhaftung false nachlass kosten := by
  unfold erbenhaftung
  exact Nat.le_min.mpr ⟨h1, h2⟩

/-- Beispiel: Nachlass 3 000 €, Kosten 5 000 €: die Erben haften nur bis 3 000 € (in Cent: 300 000 bis 500 000). -/
example : erbenhaftung false 300000 500000 = 300000 := by decide

/-- Beispiel: Nachlass 8 000 €, Kosten 5 000 €: die Erben haften bis zu den Kosten, 5 000 €. -/
example : erbenhaftung false 800000 500000 = 500000 ∧ erbenhaftung true 800000 500000 = 0 := by decide

end AustrianLawLean.BgldSHG.Ersatz
