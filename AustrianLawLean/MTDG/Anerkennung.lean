import AustrianLawLean.MTDG.Berechtigung
import AustrianLawLean.HebG.Pflichten
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ausländische Qualifikationen und partieller Berufszugang (§§ 44, 46, 47, 49, 52, 53 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummern: § 44 (`NOR40264049`), § 46
(`NOR40264051`), § 47 (`NOR40264052`), § 49 (`NOR40264054`), § 52 (`NOR40264057`), § 53 (`NOR40264058`).

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 44 Abs 2 MTD-Gesetz 2024:** „Einem Qualifikationsnachweis gemäß Abs. 1 gleichgestellt ist ein im Vereinigten Königreich Großbritannien und Nordirland vor dem 1. Jänner 2021 ausgestellter Ausbildungsnachweis in einem MTD-Beruf.“
* **§ 44 Abs 3 Z 2 MTD-Gesetz 2024:** „eine Bescheinigung des Staates gemäß Z 1 darüber vorlegt, dass sie / er drei Jahre den entsprechenden MTD-Beruf im Hoheitsgebiet dieses Staates rechtmäßig ausgeübt hat.“
* **§ 44 Abs 4 MTD-Gesetz 2024:** „Die Anerkennung ist an die Bedingung der erfolgreichen Absolvierung eines höchstens dreijährigen Anpassungslehrgangs (§ 45) oder einer Eignungsprüfung (§ 46) zu knüpfen, wenn sich die absolvierte Ausbildung unter Berücksichtigung der im Rahmen der Berufserfahrung erworbenen Kenntnisse wesentlich von der entsprechenden österreichischen Ausbildung unterscheidet.“
* **§ 44 Abs 6 MTD-Gesetz 2024:** „hat innerhalb eines Monats den Empfang der Unterlagen zu bestätigen und mitzuteilen, welche Unterlagen fehlen. Die Entscheidung über die Anerkennung hat innerhalb von vier Monaten nach vollständiger Vorlage der erforderlichen Unterlagen zu erfolgen.“
* **§ 44 Abs 7 MTD-Gesetz 2024:** „Unterbleibt ein Antrag auf Fortsetzung des Verfahrens, ist das Anerkennungsverfahren nach Ablauf von einem Jahr ab Einbringung des Aussetzungsantrags ohne weiteres Verfahren formlos einzustellen.“
* **§ 44 Abs 11 MTD-Gesetz 2024:** „sind berechtigt, innerhalb von zwei Jahren ab Erlassung des Anerkennungsbescheids die Röntgenassistenz gemäß MABG auszuüben. Diese Frist ist nicht verlängerbar.“
* **§ 47 Abs 1 MTD-Gesetz 2024:** „Ein Anpassungslehrgang oder eine Eignungsprüfung, der bzw. die mit „nicht bestanden“ beurteilt wird, darf höchstens zweimal wiederholt werden.“
* **§ 49 Abs 1 Z 5 MTD-Gesetz 2024:** „dem partiellen Zugang stehen keine zwingenden Gründe des Allgemeininteresses entgegen.“
* **§ 53 Abs 1 MTD-Gesetz 2024:** „mit einer Bewilligung der Landeshauptfrau / des Landeshauptmannes bis zur Höchstdauer von zwei Jahren ausüben.“
* **§ 53 Abs 2 MTD-Gesetz 2024:** „Fehlendes Wissen in grundlegenden berufsspezifischen Fächern oder mangelnde Kenntnisse der deutschen Sprache schließen eine Tätigkeit zu Fortbildungszwecken aus.“
* **§ 59 Abs 3 MTD-Gesetz 2024** (`NOR40264064`): „Die zum Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 100/2024 anhängigen Verfahren gemäß §§ 6b, 6f, 6g, 8a, 8b und 9 MTD-Gesetz, BGBl. Nr. 460/1992, sind nach den Bestimmungen des Bundesgesetzes BGBl. I Nr. 100/2024 fortzusetzen und abzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. September 2024 (§ 60 Abs 1). Die am 1. September 2024 anhängigen Verfahren nach §§ 6b, 6f, 6g, 8a, 8b
und 9 MTD-Gesetz 1992 sind nach dem neuen Gesetz fortzusetzen (§ 59 Abs 3); das alte Recht ist nicht gelesen. Die
Fristfunktionen nehmen dafür die Eingabe `anhaengig`; ohne sie geben sie für frühere Tage `none`. Die übrigen Funktionen
formulieren nur die Regel der gelesenen Fassung.

## Rechtsprechung

Abgefragt am 25. Dezember 2026: `ris.py judikatur "MTDG 2024 §44"` und `"§49"` bei Vwgh und Justiz, je 0 Treffer. Unter `"MTDG §6b"`
(Vwgh) 9 Treffer zum MTD-Gesetz 1992 (Anerkennung vor dem neuen Gesetz), nicht eingearbeitet, weil sie die Vorgängerfassung betreffen.

## Befunde

* **Die Wahl zwischen Lehrgang und Prüfung hängt am Qualifikationsniveau (`wahlrecht_ausgenommen_litb`):** Bei wesentlichen
  Unterschieden hat die antragstellende Person die Wahl, außer bei einer Qualifikation nach Art 11 lit b der Richtlinie 2005/36/EG.
  Bei lit a kann die Behörde beides verlangen.
* **Drei Antritte, nicht zwei (`antritte_grenze`):** „höchstens zweimal wiederholt“ lässt drei Versuche zu.
* **Die vorläufige Assistenztätigkeit gibt es nur für zwei Berufe (`assistenz_nur_rt_bma`):** Radiologietechnologie (Röntgenassistenz)
  und Biomedizinische Analytik (Laborassistenz), zwei Jahre ab dem Bescheid.

## Annahmen

Die Aussetzung des § 44 Abs 7 zählt ab dem Aussetzungsantrag (*Lesart*). Ob bei einem anhängigen Verfahren die Frist ab dem alten
Tag oder ab dem 1. September 2024 zählt, sagt § 59 Abs 3 nicht: Das Ergebnis ist nur dort offen,
wo die beiden Zählweisen auseinandergehen. ‚Drei Jahre‘ Berufsausübung (§ 44 Abs 3) wird als Summe der Monate eingegeben (Unterbrechungen kennt das Modell nicht);
die Höchstdauern des Lehrgangs und der Fortbildungstätigkeit rechnen vom ersten bis zum letzten Tag. Behördenfristen (§ 44 Abs 6, Abs 7) enden nach § 33 Abs 2 AVG
am nächsten Werktag, wenn sie auf einen freien Tag fallen (*Lesart*; die AVG-Anwendung folgt aus dem Verwaltungsverfahren). Die
Zweijahresfrist des § 44 Abs 11 und 12 ist ein bloßer Zeitablauf ohne Handlung und bleibt am rechnerischen Tag stehen (*Lesart*;
Gegenlesart: Verschiebung nach § 33 Abs 2 AVG). Am Jahrestag des Bescheids besteht die Berechtigung noch (*Lesart*).

## Nicht modelliert

* @nicht-modelliert 20012653/p44/abs1: Zuständigkeit und Antrag: Anerkennung „gleichwertig“ ist die Eingabe `gleichwertig` in `drittlandGleichgestellt` und `ausgleich`.
* @nicht-modelliert 20012653/p44/abs5: Unterlagen des Antrags: Katalog der Beilagen.
* @nicht-modelliert 20012653/p44/abs8: Eintrag der erfüllten Ausgleichsmaßnahme in den Bescheid: Vollzug.
* @nicht-modelliert 20012653/p44/abs9: Meldung gefälschter Nachweise über das IMI binnen drei Tagen: Amtsinterna.
* @nicht-modelliert 20012653/p44/abs10: Amtshilfe.
* @nicht-modelliert 20012653/p46/abs1: Beschreibung der Eignungsprüfung; Ort und Gegenstand ohne Schwelle.
* @nicht-modelliert 20012653/p46/abs2: Verzeichnis der Sachgebiete: Katalog.
* @nicht-modelliert 20012653/p47/abs2: Bestätigung mit Unterschrift und Stampiglie.
* @nicht-modelliert 20012653/p49/abs2: Verweis auf § 44 Abs 2 bis 10 (dieses Modul).
* @nicht-modelliert 20012653/p49/abs3: Bezeichnung und Information bei partiellem Zugang (Verbot steht in § 57 Abs 1 Z 4).
* @nicht-modelliert 20012653/p53/abs3: Beschränkung der Bewilligung auf eine Einrichtung: Inhalt des Bescheids.
* @nicht-modelliert 20012653/p53/abs4: Nachweise der Einrichtung.
* § 45 (Inhalt des Anpassungslehrgangs), § 48 (Europäischer Berufsausweis), §§ 42 und 43 (Ausbildungen).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 44, 47, 49, 52, 53 MTD-Gesetz 2024 | `wahlrecht_ausgenommen_litb`, `antritte_grenze`, `assistenz_nur_rt_bma`

namespace AustrianLawLean.MTDG.Anerkennung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MTDG.Berechtigung (Beruf)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-! ## § 44 Abs 2 und 3: gleichgestellte Nachweise -/

/-- § 44 Abs 2: Nachweise des Vereinigten Königreichs, ausgestellt vor dem 1. Jänner 2021, stehen EWR-Nachweisen gleich.
@key 20012653/p44/abs2 -/
def ukGleichgestellt (ausgestellt : Datum) : Bool := Datum.lt ausgestellt ⟨2021, 1, 1⟩

theorem uk_stichtag : ukGleichgestellt ⟨2020, 12, 31⟩ = true ∧ ukGleichgestellt ⟨2021, 1, 1⟩ = false := by decide +kernel

/-- § 44 Abs 3: ein Drittlanddiplom steht gleich, wenn die Person in einem EWR-Staat oder der Schweiz zur Ausübung berechtigt ist **und**
dort drei Jahre rechtmäßig tätig war (36 Monate) und das durch eine Bescheinigung dieses Staates nachweist.
@key 20012653/p44/abs3 -/
def drittlandGleichgestellt (berechtigtImEwr bescheinigungVorgelegt : Bool) (monateAusgeuebt : Nat) : Bool :=
  berechtigtImEwr && bescheinigungVorgelegt && decide (36 ≤ monateAusgeuebt)

theorem drittland_drei_jahre :
    drittlandGleichgestellt true true 36 = true ∧ drittlandGleichgestellt true true 35 = false ∧
    drittlandGleichgestellt true false 60 = false ∧ drittlandGleichgestellt false true 60 = false := by
  decide

/-! ## § 44 Abs 4: Ausgleichsmaßnahmen -/

/-- Niveau der Berufsqualifikation nach Art 11 der Richtlinie 2005/36/EG, soweit § 44 Abs 4 darauf abstellt. -/
inductive Niveau where
  | litA
  | litB
  | hoeher
  deriving DecidableEq, Repr

/-- Die Folge wesentlicher Unterschiede. -/
structure Ausgleich where
  /-- Die antragstellende Person wählt zwischen Lehrgang und Prüfung. -/
  wahlDerPerson : Bool
  /-- Die Behörde darf beides verlangen. -/
  beideZulaessig : Bool
  deriving DecidableEq, Repr

/-- Ergebnis nach § 44 Abs 4. -/
inductive Ausgleichsfolge where
  /-- Keine wesentlichen Unterschiede: keine Ausgleichsmaßnahme. -/
  | keine
  /-- Bedingung eines Lehrgangs oder einer Prüfung. -/
  | bedingung (a : Ausgleich)
  /-- Ob die Ausbildung sich wesentlich unterscheidet, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 44 Abs 4: `unterschied` ist die Wertung, ob sich die Ausbildung unter Berücksichtigung der Berufserfahrung wesentlich unterscheidet.
@key 20012653/p44/abs4 -/
def ausgleich (unterschied : Wertung) (n : Niveau) : Ausgleichsfolge :=
  match unterschied with
  | .nein => .keine
  | .offen => .offen
  | .ja => .bedingung ⟨n != .litB, n == .litA⟩

/-- Die Wahl steht der Person zu, außer bei lit b; beides darf nur bei lit a verlangt werden. -/
theorem wahlrecht_ausgenommen_litb :
    ausgleich .ja .litB = .bedingung ⟨false, false⟩ ∧ ausgleich .ja .litA = .bedingung ⟨true, true⟩ ∧
    ausgleich .ja .hoeher = .bedingung ⟨true, false⟩ := by decide

/-- § 44 Abs 4: der Anpassungslehrgang dauert höchstens drei Jahre. `erster` und `letzter` sind der erste und der letzte Tag des
Lehrgangs (beide zählen mit, *Lesart*). `some true` heißt nur, dass die Höchstdauer eingehalten ist; `none`: der letzte Tag
liegt vor dem ersten.
@key 20012653/p44/abs4/satz1 -/
def lehrgangsDauerZulaessig (erster letzter : Datum) : Option Bool :=
  if Datum.lt letzter erster then none else some (Datum.lt letzter (erster.plusJahre 3))

example : lehrgangsDauerZulaessig ⟨2026, 1, 1⟩ ⟨2028, 12, 31⟩ = some true ∧
    lehrgangsDauerZulaessig ⟨2026, 1, 1⟩ ⟨2029, 1, 1⟩ = some false ∧
    lehrgangsDauerZulaessig ⟨2026, 1, 1⟩ ⟨2025, 12, 31⟩ = none := by
  decide +kernel

/-! ## § 44 Abs 6 und 7: Verfahrensfristen -/

/-- Ende einer Behördenfrist von `monate` Monaten ab `beginn` (§ 32 Abs 2 AVG), verschoben nach § 33 Abs 2 AVG. -/
def behoerdenfristEnde (beginn : Datum) (monate : Nat) : Fristende.Ende :=
  Fristende.Regel.avg33.ende Fristende.argKalender (beginn.plusMonate monate).toTag

/-- Ist eine Frist von `monate` Monaten ab `beginn` am Tag `tag` noch offen? `massgeblich` ist der Tag, an den die Geltung
anknüpft. Liegt er vor dem 1. September 2024, gilt das neue Recht nur für ein damals anhängiges Verfahren (§ 59 Abs 3,
`anhaengig`; nur für die dort genannten Verfahren), sonst `none`. Für ein solches Verfahren sagt das Gesetz nicht, ob die
Frist ab `beginn` oder ab dem 1. September 2024 zählt: offen, wo die beiden Lesarten auseinandergehen (*Lesart*). -/
def fristNochOffen (anhaengig : Bool) (massgeblich beginn : Datum) (monate : Nat) (tag : Datum) : Option Wertung :=
  let alt := (behoerdenfristEnde beginn monate).rechtzeitig tag.toTag
  if Datum.lt massgeblich ⟨2024, 9, 1⟩ then
    if anhaengig then
      some (match alt, (behoerdenfristEnde ⟨2024, 9, 1⟩ monate).rechtzeitig tag.toTag with
        | .ja, _ => .ja
        | _, .nein => .nein
        | _, _ => .offen)
    else none
  else some alt

/-- § 44 Abs 6 Satz 1 und 2: ist die Behörde am Tag `tag` noch innerhalb der Frist? Empfangsbestätigung binnen eines Monats ab Einlangen,
Entscheidung binnen vier Monaten ab vollständiger Vorlage. `anhaengig`: das Verfahren war am 1. September 2024 anhängig
(§ 59 Abs 3). `none` für frühere Unterlagen ohne anhängiges Verfahren und für einen Tag vor dem Einlangen.
@key 20012653/p44/abs6/satz1 -/
def bestaetigungsfristOffen (anhaengig : Bool) (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt tag einlangen then none else fristNochOffen anhaengig einlangen einlangen 1 tag

/-- § 44 Abs 6 Satz 2 und 3 mit § 6 Abs 4 Satz 3 DLG (`NOR40202675`): Entscheidung binnen vier Monaten ab vollständiger Vorlage. Wurde
beim Einheitlichen Ansprechpartner eingebracht, beginnt die Frist „erst mit dem dritten Werktag nach der Einbringung“; diesen Tag gibt
der Aufrufer als `eapBeginn` an (ob der Samstag als Werktag zählt, ist offen). `anhaengig` wie oben; `none` für einen Tag vor
der vollständigen Vorlage.
@key 20012653/p44/abs6/satz2
@key 20012653/p44/abs6/satz3 -/
def entscheidungsfristOffen (anhaengig : Bool) (vollstaendig : Datum) (eapBeginn : Option Datum) (tag : Datum) :
    Option Wertung :=
  -- Die Frist läuft ab vollständiger Vorlage, beim Einheitlichen Ansprechpartner nicht vor `eapBeginn`.
  let beginn := match eapBeginn with
    | some e => if Datum.lt vollstaendig e then e else vollstaendig
    | none => vollstaendig
  if Datum.lt tag vollstaendig then none else fristNochOffen anhaengig vollstaendig beginn 4 tag

/-- § 44 Abs 7: Nach einer Aussetzung von länger als sechs Monaten sind mit dem Fortsetzungsantrag neue Nachweise vorzulegen.
`none`: der Fortsetzungsantrag liegt vor dem Aussetzungsantrag (unmögliche Eingabe).
@key 20012653/p44/abs7/satz1-3
@key 20012653/p44/abs7/z1
@key 20012653/p44/abs7/z2
@key 20012653/p44/abs7/s1/satz1 -/
def neueNachweise (aussetzungsantrag fortsetzung : Datum) : Option Bool :=
  if Datum.lt fortsetzung aussetzungsantrag then none
  else some (Datum.lt (aussetzungsantrag.plusMonate 6) fortsetzung)

/-- § 44 Abs 7 letzter Satz: ohne rechtzeitigen Fortsetzungsantrag wird das Verfahren ein Jahr nach dem Aussetzungsantrag eingestellt.
`ja`: einzustellen (Stand am Tag `tag`). `fortsetzung = none`: kein Antrag. `anhaengig` wie oben (§ 59 Abs 3). `none`:
Aussetzungsantrag vor dem 1. September 2024 ohne anhängiges Verfahren, oder Fortsetzung oder Tag vor dem Aussetzungsantrag.
@key 20012653/p44/abs7/s1/satz2 -/
def einzustellen (anhaengig : Bool) (aussetzungsantrag : Datum) (fortsetzung : Option Datum) (tag : Datum) : Option Wertung :=
  let offenAm (d : Datum) := fristNochOffen anhaengig aussetzungsantrag aussetzungsantrag 12 d
  if Datum.lt tag aussetzungsantrag then none else
    match fortsetzung with
    | some f =>
      if Datum.lt f aussetzungsantrag then none
      else (offenAm f).bind fun rf => (offenAm tag).map fun rt => Wertung.und (Wertung.nicht rf) (Wertung.nicht rt)
    | none => (offenAm tag).map Wertung.nicht

/-- Die Sechsmonatsgrenze: am Tag sechs Monate nach dem Antrag genügt der alte Nachweis, am Tag danach nicht mehr (Beispieldatum). -/
theorem anerkennung_sechs_monate_grenze :
    neueNachweise ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some false ∧ neueNachweise ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some true ∧
    neueNachweise ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- Fällt der Jahrestag auf einen Sonntag (1. November 2026), läuft die Frist erst am Montag ab. -/
theorem einstellung_an_wochenende :
    einzustellen false ⟨2025, 11, 1⟩ none ⟨2026, 11, 2⟩ = some .nein ∧
    einzustellen false ⟨2025, 11, 1⟩ none ⟨2026, 11, 3⟩ = some .ja := by
  decide +kernel

example : einzustellen false ⟨2025, 11, 1⟩ (some ⟨2026, 5, 1⟩) ⟨2027, 1, 1⟩ = some .nein ∧
    einzustellen false ⟨2024, 8, 31⟩ none ⟨2026, 1, 1⟩ = none ∧
    einzustellen false ⟨2025, 11, 1⟩ (some ⟨2025, 10, 1⟩) ⟨2027, 1, 1⟩ = none ∧
    einzustellen false ⟨2025, 11, 1⟩ none ⟨2025, 10, 1⟩ = none ∧
    bestaetigungsfristOffen false ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    bestaetigungsfristOffen false ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = some .nein ∧
    bestaetigungsfristOffen false ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none ∧
    entscheidungsfristOffen false ⟨2026, 3, 2⟩ none ⟨2026, 7, 2⟩ = some .ja ∧
    entscheidungsfristOffen false ⟨2026, 3, 2⟩ none ⟨2026, 7, 3⟩ = some .nein ∧
    entscheidungsfristOffen false ⟨2026, 3, 2⟩ (some ⟨2026, 3, 5⟩) ⟨2026, 7, 3⟩ = some .ja ∧
    entscheidungsfristOffen false ⟨2026, 6, 1⟩ (some ⟨2026, 3, 5⟩) ⟨2026, 9, 1⟩ = some .ja ∧
    entscheidungsfristOffen false ⟨2024, 8, 1⟩ none ⟨2024, 9, 2⟩ = none ∧
    entscheidungsfristOffen false ⟨2026, 3, 2⟩ none ⟨2026, 3, 1⟩ = none := by decide +kernel

/-- § 59 Abs 3: ein am 1. September 2024 anhängiges Verfahren. Läuft die Frist auch ab dem alten Tag noch, ist sie nicht abgelaufen;
ist sie ab dem 1. September 2024 abgelaufen, ist sie es jedenfalls; dazwischen ist offen. -/
theorem anhaengiges_verfahren_fristen :
    entscheidungsfristOffen true ⟨2024, 8, 1⟩ none ⟨2024, 9, 2⟩ = some .ja ∧
    entscheidungsfristOffen true ⟨2024, 8, 1⟩ none ⟨2024, 12, 20⟩ = some .offen ∧
    entscheidungsfristOffen true ⟨2024, 8, 1⟩ none ⟨2025, 2, 1⟩ = some .nein ∧
    einzustellen true ⟨2024, 8, 1⟩ none ⟨2025, 8, 15⟩ = some .offen ∧
    einzustellen true ⟨2024, 8, 1⟩ none ⟨2025, 9, 10⟩ = some .ja := by decide +kernel

/-- Grenztage: der 1. September 2024 selbst, gleiche Tage, und die Frist ab dem 1. September bei anhängigem Verfahren. -/
example : bestaetigungsfristOffen false ⟨2024, 9, 1⟩ ⟨2024, 9, 1⟩ = some .ja ∧
    entscheidungsfristOffen false ⟨2024, 9, 1⟩ none ⟨2024, 9, 1⟩ = some .ja ∧
    bestaetigungsfristOffen true ⟨2024, 8, 1⟩ ⟨2024, 8, 15⟩ = some .ja ∧
    bestaetigungsfristOffen true ⟨2024, 8, 1⟩ ⟨2024, 10, 1⟩ = some .offen ∧
    bestaetigungsfristOffen true ⟨2024, 8, 1⟩ ⟨2024, 10, 2⟩ = some .nein ∧
    neueNachweise ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some false ∧
    einzustellen false ⟨2025, 11, 1⟩ none ⟨2025, 11, 1⟩ = some .nein ∧
    einzustellen false ⟨2025, 11, 1⟩ (some ⟨2025, 11, 1⟩) ⟨2027, 1, 1⟩ = some .nein := by decide +kernel

example : lehrgangsDauerZulaessig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ = some true := by decide +kernel

/-! ## § 44 Abs 11 und 12, § 52 Abs 2 und 3: vorläufige Assistenztätigkeit -/

/-- Die Assistenzberufe nach dem MABG, die während fehlender Ausgleichsmaßnahmen ausgeübt werden dürfen. -/
inductive Assistenz where
  | roentgen
  | labor
  deriving DecidableEq, Repr

/-- Welche Assistenz der anerkannte Beruf eröffnet; `none` bei allen anderen.
@key 20012653/p44/abs11
@key 20012653/p44/abs12 -/
def assistenzBeruf : Beruf → Option Assistenz
  | .radiologietechnologie => some .roentgen
  | .biomedizinischeAnalytik => some .labor
  | _ => none

/-- § 44 Abs 11 und 12, § 52 Abs 2 und 3: Darf am Tag `tag` die Assistenz ausgeübt werden? `bescheid` ist der Anerkennungs- oder
Nostrifizierungsbescheid; `false` heißt nur: nicht mehr nach diesen Absätzen (ein abgeschlossener Lehrgang oder
das MABG können weiter berechtigen). `mitAusgleich` sagt, dass die Anerkennung unter der Bedingung von Ausgleichsmaßnahmen erfolgte (bei der
Nostrifizierung: nur Ergänzungen fehlen). Zwei Jahre ab Erlassung, nicht verlängerbar. `none` vor dem 1. September 2024.
@key 20012653/p52/abs2
@key 20012653/p52/abs3 -/
def assistenzAm (beruf : Beruf) (mitAusgleich : Bool) (bescheid tag : Datum) (a : Assistenz) : Option Bool :=
  abStichtag ⟨2024, 9, 1⟩ bescheid
    (mitAusgleich && decide (assistenzBeruf beruf = some a) && Datum.le bescheid tag && Datum.le tag (bescheid.plusJahre 2))

/-- Nur Radiologietechnologie (Röntgen) und Biomedizinische Analytik (Labor). -/
theorem assistenz_nur_rt_bma (b : Beruf) (h : assistenzBeruf b ≠ none) :
    b = .radiologietechnologie ∨ b = .biomedizinischeAnalytik := by
  cases b <;> simp [assistenzBeruf] at h <;> simp

theorem assistenz_zwei_jahre :
    assistenzAm .radiologietechnologie true ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ .roentgen = some true ∧
    assistenzAm .radiologietechnologie true ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ .roentgen = some false ∧
    assistenzAm .radiologietechnologie true ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ .roentgen = some false ∧
    assistenzAm .radiologietechnologie true ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .labor = some false ∧
    assistenzAm .biomedizinischeAnalytik true ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .labor = some true ∧
    assistenzAm .biomedizinischeAnalytik false ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .labor = some false ∧
    assistenzAm .physiotherapie true ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .labor = some false ∧
    assistenzAm .radiologietechnologie true ⟨2024, 8, 1⟩ ⟨2025, 1, 1⟩ .roentgen = none := by decide +kernel

/-! ## § 47 Abs 1: Wiederholungen -/

/-- § 47 Abs 1 Satz 2: Ein nicht bestandener Lehrgang oder eine nicht bestandene Prüfung darf höchstens zweimal wiederholt werden.
`nichtBestanden`: bisherige Beurteilungen „nicht bestanden“.
@key 20012653/p47/abs1 -/
def antrittZulaessig (nichtBestanden : Nat) : Bool := decide (nichtBestanden ≤ 2)

/-- Drei Versuche insgesamt: nach zwei Misserfolgen noch einer, nach dreien keiner. -/
theorem antritte_grenze : antrittZulaessig 0 = true ∧ antrittZulaessig 2 = true ∧ antrittZulaessig 3 = false := by decide

/-! ## § 49: Partieller Berufszugang -/

/-- Die Voraussetzungen des § 49 Abs 1: Nachweis in einem Teilgebiet (in EWR oder Schweiz erworben), Antrag und Z 1 bis 5. -/
structure Teilzugang where
  /-- Nachweis in einem Teilgebiet, in EWR oder Schweiz erworben; nach § 49 Abs 2 mit § 44 Abs 2 bis 10 zählen auch die
  dort gleichgestellten Nachweise (Drittstaat, Vereinigtes Königreich), was der Aufrufer hier einträgt. -/
  nachweisTeilgebietEwrCh : Bool
  antragGestellt : Bool
  imHerkunftsstaatUneingeschraenkt : Wertung
  keineVergleichbareAnerkennung : Wertung
  unterschiedSoGrossWieVolleAusbildung : Wertung
  taetigkeitenTrennbar : Wertung
  keineZwingendenGruende : Wertung

/-- § 49 Abs 1: der partielle Zugang „ist“ zu gewähren, wenn sämtliche Bedingungen erfüllt sind.
@key 20012653/p49/abs1 -/
def partiellZuGewaehren (t : Teilzugang) : Wertung :=
  Wertung.und (Wertung.ofBool (t.nachweisTeilgebietEwrCh && t.antragGestellt))
    (Wertung.und t.imHerkunftsstaatUneingeschraenkt (Wertung.und t.keineVergleichbareAnerkennung
      (Wertung.und t.unterschiedSoGrossWieVolleAusbildung (Wertung.und t.taetigkeitenTrennbar t.keineZwingendenGruende))))

/-- Fehlt die Trennbarkeit, scheidet der Teilzugang aus, auch wenn alles andere offen ist. -/
theorem nicht_trennbar_kein_zugang (n g : Bool) (a b c e : Wertung) : partiellZuGewaehren ⟨n, g, a, b, c, .nein, e⟩ = .nein := by
  cases n <;> cases g <;> cases a <;> cases b <;> cases c <;> cases e <;> rfl

example : partiellZuGewaehren ⟨true, true, .ja, .ja, .ja, .ja, .ja⟩ = .ja ∧
    partiellZuGewaehren ⟨true, true, .ja, .ja, .offen, .ja, .ja⟩ = .offen ∧
    partiellZuGewaehren ⟨false, true, .ja, .ja, .ja, .ja, .ja⟩ = .nein := by decide

/-! ## §§ 52 Abs 1 und 53: außerhalb des EWR und Fortbildung -/

/-- § 52 Abs 1: Eine ausländische Urkunde, die nicht unter die §§ 44 ff. fällt, gilt als Qualifikationsnachweis, wenn der an einer
ausländischen tertiären Bildungseinrichtung erworbene Grad nostrifiziert wurde. `false` heißt nur: nicht nach diesem Absatz.
@key 20012653/p52/abs1 -/
def nachweisAusserhalbEwr (faelltUnter44 tertiaererGrad nostrifiziert : Bool) : Bool :=
  !faelltUnter44 && tertiaererGrad && nostrifiziert

example : nachweisAusserhalbEwr false true true = true ∧ nachweisAusserhalbEwr true true true = false ∧
    nachweisAusserhalbEwr false false true = false ∧ nachweisAusserhalbEwr false true false = false := by decide

/-- § 53 Abs 1 und 2: Kommt eine Bewilligung zu Fortbildungszwecken in Betracht? Fehlen Grundlagenwissen oder Deutsch, ist sie
ausgeschlossen; sonst entscheidet die Behörde „unter Bedachtnahme“ auf Kenntnisse und Deutsch (offen).
Gleichwertigkeit, fehlende Grundlagen und fehlendes Deutsch sind Wertungen.
@key 20012653/p53/abs1
@key 20012653/p53/abs2 -/
def bewilligungMoeglich (gleichwertigeAusbildung grundlagenFehlen deutschFehlt : Wertung) : Wertung :=
  Wertung.und (Wertung.und gleichwertigeAusbildung (Wertung.und (Wertung.nicht grundlagenFehlen) (Wertung.nicht deutschFehlt))) .offen

theorem deutsch_schliesst_aus (g f : Wertung) : bewilligungMoeglich g f .ja = .nein := by
  cases g <;> cases f <;> rfl

example : bewilligungMoeglich .ja .nein .nein = .offen ∧ bewilligungMoeglich .ja .ja .nein = .nein ∧
    bewilligungMoeglich .nein .nein .nein = .nein := by decide

/-- § 53 Abs 1: „bis zur Höchstdauer von zwei Jahren“.
Erster und letzter Tag der Tätigkeit zählen mit (*Lesart*). `some true` heißt nur, dass die Höchstdauer eingehalten ist;
`none`: der letzte Tag liegt vor dem ersten.
@key 20012653/p53/abs1/satz1 -/
def bewilligungsDauerZulaessig (erster letzter : Datum) : Option Bool :=
  if Datum.lt letzter erster then none else some (Datum.lt letzter (erster.plusJahre 2))

example : bewilligungsDauerZulaessig ⟨2026, 3, 2⟩ ⟨2028, 3, 1⟩ = some true ∧
    bewilligungsDauerZulaessig ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ = some false ∧
    bewilligungsDauerZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

example : bewilligungsDauerZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some true := by decide +kernel

end AustrianLawLean.MTDG.Anerkennung
