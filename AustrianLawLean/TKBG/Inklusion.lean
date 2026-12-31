import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TKBG.Errichtung

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: erhöhter Unterstützungsbedarf und Sprachförderung (§§ 18, 31a)

Wortlaut aus dem RIS (Landesrecht Tirol, Gesetzesnummer 20000439), CC BY 4.0.

**Fassung:** § 18 (`LTI40049363`, ab 1. September 2023; davor `LTI40047732`, 1. September 2022 bis 31. August 2023, mit einer
Prüffrist von vier statt zehn Wochen); § 31a (`LTI40049070`, ab 11. März 2023). Die Funktionen mit `stichtag` geben vor
dem Beginn der gelesenen Fassung `none`; auch § 18 Abs 1 wird vor dem 1. September 2023 nicht gerechnet. Die Fassungslisten des RIS
(gespeichert am 28. Dezember 2026) nennen zu §§ 18 und 31a keine spätere Fassung.

§ 18 Abs 1: „Um die Inklusion aller in einer Gruppe betreuten Kinder zu sichern, ist der Personalstand in
Kinderbetreuungsgruppen während der Kernzeit (§ 11 Abs. 3) durch das jeweils erforderliche Ausmaß an Stützstunden zu
verstärken, wenn“ „a) eine befürwortende schriftliche Situationsanalyse (Abs. 3) der Landesregierung vorliegt,“
„b) eine außergewöhnlich belastende Gruppenkonstellation vorliegt oder die soziale Integration aller in der Gruppe
betreuten Kinder nur mit Hilfe von Stützstunden möglich ist und der Bildungs- und Erziehungsauftrag sonst nicht erfüllbar
ist und“ „c) keine anderen Maßnahmen ergriffen werden können, die die Erfüllung des Bildungs- und Erziehungsauftrages
ermöglichen.“

§ 18 Abs 2: „Der Erhalter hat der Landesregierung die Einrichtung einer Kinderbetreuungsgruppe mit erhöhtem
Unterstützungsbedarf unverzüglich und für jedes Kinderbetreuungsjahr gesondert schriftlich anzuzeigen.“ Abs 4: „Die
Landesregierung hat die Einrichtung einer Kinderbetreuungsgruppe mit erhöhtem Unterstützungsbedarf binnen zehn Wochen
nach dem vollständigen Vorliegen der Anzeige zu prüfen. Ergibt sich dabei, dass die Voraussetzungen nach Abs. 1 nicht
vorliegen, so ist die Einrichtung zu untersagen.“ Abs 5: „Erfolgt innerhalb der im Abs. 4 genannten Frist keine
bescheidmäßige Erledigung der Anzeige oder stimmt die Landesregierung schriftlich ausdrücklich zu, so gilt die
Einrichtung der Kinderbetreuungsgruppe mit erhöhtem Unterstützungsbedarf als genehmigt.“

§ 31a: „Personen, die keine pädagogischen Fachkräfte sind und im Bereich der frühen sprachlichen Förderung eingesetzt
werden, haben nachzuweisen:“ „a) zumindest Kenntnisse der deutschen Sprache auf dem Referenzniveau C1 des Gemeinsamen
Europäischen Referenzrahmens für Sprachen; als Nachweis darüber gelten insbesondere“ „b) weiters eine Qualifikation
entsprechend dem Lehrgang zur Qualifizierung für die frühe sprachliche Förderung.“

## Geltungsbeginn

§ 18 ab 1. September 2023, § 31a ab 11. März 2023; frühere Tage und frühere Anzeigen geben `none`. Gelesen sind § 49 (Übergang) und § 51 (In- und Außerkrafttreten) des Gesetzes und die Inkrafttretensdaten der einzelnen
Fassungen im RIS; die Übergangs- und Inkrafttretensbestimmungen der Novellen selbst sind nicht gelesen.

## Rechtsprechung

Entscheidungen zu §§ 18 und 31a wurden nicht gefunden. Stand der Suche (28. Dezember 2026): LVwG mit ‚Kinderbildungs- und
Kinderbetreuungsgesetz‘ (20 Treffer, davon 16 aus Tirol, nach Titel und Stichwort gesichtet, sechs Volltexte gelesen) und mit
‚Stützstunden‘ (ein Treffer, zu einer Strafsache); VwGH mit dem Gesetzestitel (drei Treffer, keiner zum TKBG in diesen
Bestimmungen) und mit ‚Stützstunden‘ (keiner); VfGH mit dem Gesetzestitel (keiner). Nach der Norm wurde nur zu § 18 und nur mit dem
Langtitel und mit ‚TKBG‘ gefragt (keine Treffer), mit der Kurzbezeichnung der
Rechtsdatenbank (‚KinderbetreuungsG Tir‘, LVwG, 28. Dezember 2026) kamen 10 Treffer, nach den Normangaben keiner zu den hier behandelten
Paragraphen (Volltexte nicht gelesen).

## Befunde

* **Wie weit das „und“ in § 18 Abs 1 lit b reicht, sagt der Satzbau nicht.** ‚Konstellation oder Integration nur mit
  Stützstunden und Auftrag sonst nicht erfüllbar‘ lässt sich so lesen, dass die belastende Konstellation allein genügt,
  oder so, dass auch bei ihr der Auftrag sonst unerfüllbar sein muss. Das Modell führt beide Lesarten und gibt `offen`,
  wo sie auseinandergehen (`stuetzstunden_lesarten`). Für die zweite Lesart spricht, dass lit c Maßnahmen ausschließt,
  die den Auftrag erfüllbar machen; die Eingaben ‚Auftrag sonst nicht erfüllbar‘ und ‚keine anderen Maßnahmen‘ hängen
  also zusammen, was das Modell nicht erzwingt.
* **Genehmigt ist nach Ablauf der Frist nur die Gruppe.** § 18 Abs 1 lit a verlangt für Stützstunden eine befürwortende Analyse. Ob
  das Schweigen der Behörde sie ersetzt, sagt der Text nicht.

## Nicht modelliert

* § 18 Abs 1: dass die Verstärkung nur ‚während der Kernzeit (§ 11 Abs. 3)‘ zu leisten ist.
* § 18 Abs 2 Satz 2 und Abs 3: Inhalt der Anzeige und der Situationsanalyse (nur ob sie vollständig und befürwortend
  sind, als Eingaben); das „jeweils erforderliche Ausmaß“ der Stützstunden.
* § 18 Abs 2 Satz 1: die Pflicht zur unverzüglichen Anzeige für jedes Kinderbetreuungsjahr.
* § 19 (Aufgaben der Integrationsgruppen): ohne Rechenregel; ihre Größe steht in `TKBG.Gruppen`, ihre Besetzung in
  `TKBG.Personal`.
* § 31a lit a Z 1 bis 3 als Katalog der anerkannten Stellen; ob ein Zeugnis das Niveau belegt, ist Eingabe.
* Die Strafe nach § 48 Abs 1 lit j: in `TKBG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 31a TKBG (Tirol): Stützstunden (zwei Lesarten), Anzeige mit Zehn-Wochen-Frist und Fiktion, Sprachförderqualifikation | `stuetzstundenPflicht`, `anzeigeStand`, `stuetzstunden_lesarten`

namespace AustrianLawLean.TKBG.Inklusion

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.TKBG.Errichtung (Stand fiktion angabenUnmoeglich)

/-- § 18 in der Fassung, die das Modul liest, gilt ab diesem Tag. -/
def beginn18 : Datum := ⟨2023, 9, 1⟩

/-- § 31a gilt ab diesem Tag. -/
def beginn31a : Datum := ⟨2023, 3, 11⟩

/-- Zwei Lesarten von § 18 Abs 1 lit b. -/
inductive Lesart where
  /-- ‚außergewöhnlich belastende Gruppenkonstellation‘ genügt allein. -/
  | konstellationAllein
  /-- Auch bei der Konstellation muss der Bildungs- und Erziehungsauftrag sonst nicht erfüllbar sein. -/
  | auftragFuerBeide
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 18 Abs 1 als Wertungen. -/
structure Voraussetzungen where
  /-- lit a: befürwortende schriftliche Situationsanalyse der Landesregierung liegt vor. -/
  analyseBefuerwortend : Bool
  /-- lit b: außergewöhnlich belastende Gruppenkonstellation. -/
  belastendeKonstellation : Wertung := .offen
  /-- lit b: die soziale Integration aller ist nur mit Stützstunden möglich. -/
  integrationNurMitStunden : Wertung := .offen
  /-- lit b: der Bildungs- und Erziehungsauftrag ist sonst nicht erfüllbar. -/
  auftragSonstUnerfuellbar : Wertung := .offen
  /-- lit c: keine anderen Maßnahmen können die Erfüllung ermöglichen. -/
  keineAnderenMassnahmen : Wertung := .offen

/-- § 18 Abs 1 lit b nach einer Lesart. -/
def litB (l : Lesart) (v : Voraussetzungen) : Wertung :=
  match l with
  | .konstellationAllein =>
    Wertung.oder v.belastendeKonstellation (Wertung.und v.integrationNurMitStunden v.auftragSonstUnerfuellbar)
  | .auftragFuerBeide =>
    Wertung.und (Wertung.oder v.belastendeKonstellation v.integrationNurMitStunden) v.auftragSonstUnerfuellbar

/-- § 18 Abs 1 lit a bis c nach einer Lesart. -/
def stuetzstundenNach (l : Lesart) (v : Voraussetzungen) : Wertung :=
  Wertung.und (Wertung.ofBool v.analyseBefuerwortend) (Wertung.und (litB l v) v.keineAnderenMassnahmen)

/-- § 18 Abs 1: Ist der Personalstand zu verstärken? `ja` und `nein`, wenn beide Lesarten übereinstimmen, sonst `offen`. -/
def stuetzstundenPflicht (v : Voraussetzungen) : Wertung :=
  if stuetzstundenNach .konstellationAllein v = stuetzstundenNach .auftragFuerBeide v then
    stuetzstundenNach .konstellationAllein v
  else .offen

/-- § 18 Abs 1 am Stichtag; `none` vor `beginn18`. -/
def stuetzstundenAm (stichtag : Datum) (v : Voraussetzungen) : Option Wertung :=
  if Datum.lt stichtag beginn18 then none else some (stuetzstundenPflicht v)

/-- § 18 Abs 4 und 5: Stand einer Anzeige am Tag `heute`. `vollstaendig`: Tag, an dem die Anzeige vollständig vorlag;
`untersagung`: Erlassung eines untersagenden Bescheids; `zustimmung`: schriftlich ausdrücklich zugestimmt oder genehmigender Bescheid. Die Frist ist
zehn Wochen (70 Tage). `none`: vor `beginn18` oder bei unmöglichen Angaben. -/
def anzeigeStand (vollstaendig : Datum) (untersagung : Option Datum) (zustimmung : Bool) (heute : Datum) :
    Option Stand :=
  if Datum.lt vollstaendig beginn18 || angabenUnmoeglich vollstaendig untersagung zustimmung heute then none
  else if zustimmung then some .genehmigt
  else some (fiktion (vollstaendig.plusTage 70) untersagung heute)

/-- § 31a lit a: Belege, die das Gesetz ‚insbesondere‘ nennt. -/
inductive Sprachbeleg where
  /-- Z 1: Sprachdiplom C1 oder höher einer der genannten Stellen. -/
  | diplom
  /-- Z 2: Abschluss einer deutschsprachigen Schule mit allgemeiner Universitätsreife. -/
  | schulabschluss
  /-- Z 3: Hochschulabschluss in einem deutschsprachigen Studienfach in einem deutschsprachigen Land. -/
  | hochschulabschluss
  /-- Ein anderer Nachweis, der nicht in Z 1 bis 3 steht. -/
  | sonstiger
  /-- Kein Nachweis. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 31a lit a: Sind die C1-Kenntnisse nachgewiesen? Die Aufzählung ist ein Beispiel (‚insbesondere‘): ein anderer
Nachweis ist `offen`. -/
def deutschNachgewiesen : Sprachbeleg → Wertung
  | .diplom => .ja
  | .schulabschluss => .ja
  | .hochschulabschluss => .ja
  | .sonstiger => .offen
  | .keiner => .nein

/-- § 31a: `ja` heißt nur, dass § 31a nicht entgegensteht (die übrigen Anforderungen an das Personal prüft die Funktion
nicht). Darf eine Person, die keine pädagogische Fachkraft ist, in der frühen sprachlichen Förderung eingesetzt
werden? `fachkraft`: Sie ist pädagogische Fachkraft (dann gilt § 31a nicht). `lehrgang`: Qualifikation entsprechend dem
Lehrgang (lit b). -/
def sprachfoerderungErlaubt (fachkraft : Bool) (beleg : Sprachbeleg) (lehrgang : Bool) : Wertung :=
  if fachkraft then .ja
  else Wertung.und (deutschNachgewiesen beleg) (Wertung.ofBool lehrgang)

/-- § 31a am Stichtag; `none` vor `beginn31a`. -/
def sprachfoerderungAm (stichtag : Datum) (fachkraft : Bool) (beleg : Sprachbeleg) (lehrgang : Bool) : Option Wertung :=
  if Datum.lt stichtag beginn31a then none else some (sprachfoerderungErlaubt fachkraft beleg lehrgang)

/-! ## Sätze -/

/-- Grenztage des Beginns: § 18 ab 1. September 2023, § 31a ab 11. März 2023. -/
theorem stichtage_18_31a :
    stuetzstundenAm ⟨2023, 8, 31⟩ { analyseBefuerwortend := false } = none ∧
      stuetzstundenAm ⟨2023, 9, 1⟩ { analyseBefuerwortend := false } = some .nein ∧
      sprachfoerderungAm ⟨2023, 3, 10⟩ false .diplom true = none ∧
      sprachfoerderungAm ⟨2023, 3, 11⟩ false .diplom true = some .ja := by
  decide

/-- **Die zwei Lesarten gehen auseinander,** wenn die Konstellation belastend ist, der Auftrag aber auch sonst erfüllbar
wäre: nach der ersten Lesart sind Stützstunden Pflicht, nach der zweiten nicht. -/
theorem stuetzstunden_lesarten :
    let v : Voraussetzungen :=
      { analyseBefuerwortend := true, belastendeKonstellation := .ja, integrationNurMitStunden := .nein,
        auftragSonstUnerfuellbar := .nein, keineAnderenMassnahmen := .ja }
    stuetzstundenNach .konstellationAllein v = .ja ∧ stuetzstundenNach .auftragFuerBeide v = .nein ∧
      stuetzstundenPflicht v = .offen := by
  decide

/-- Ohne befürwortende Analyse besteht die Pflicht nie, was immer die übrigen Umstände sind. -/
theorem ohne_situationsanalyse_nein (v : Voraussetzungen) (h : v.analyseBefuerwortend = false) :
    stuetzstundenPflicht v = .nein := by
  unfold stuetzstundenPflicht stuetzstundenNach
  rw [h]
  cases litB .konstellationAllein v <;> cases litB .auftragFuerBeide v <;>
    cases v.keineAnderenMassnahmen <;> decide

example : stuetzstundenPflicht { analyseBefuerwortend := false } = .nein := ohne_situationsanalyse_nein _ rfl

/-- Steht fest, dass andere Maßnahmen genügen, besteht die Pflicht nie. -/
theorem andere_massnahmen_nein (v : Voraussetzungen) (h : v.keineAnderenMassnahmen = .nein) :
    stuetzstundenPflicht v = .nein := by
  unfold stuetzstundenPflicht stuetzstundenNach
  rw [h]
  cases v.analyseBefuerwortend <;> cases litB .konstellationAllein v <;> cases litB .auftragFuerBeide v <;> decide

example : stuetzstundenPflicht { analyseBefuerwortend := true, keineAnderenMassnahmen := .nein } = .nein :=
  andere_massnahmen_nein _ rfl

/-- Liegen Analyse, belastende Konstellation, Unerfüllbarkeit und keine anderen Maßnahmen vor, besteht die Pflicht. -/
theorem stuetzstunden_ja :
    stuetzstundenPflicht
      { analyseBefuerwortend := true, belastendeKonstellation := .ja, auftragSonstUnerfuellbar := .ja,
        keineAnderenMassnahmen := .ja } = .ja := by
  decide

/-- Anzeige vollständig am 1. September 2026: Die zehn Wochen enden am 10. November 2026. Bis dahin schwebt die Anzeige,
am Tag danach gilt die Einrichtung als genehmigt. -/
theorem fiktion_grenzen :
    anzeigeStand ⟨2026, 9, 1⟩ none false ⟨2026, 11, 10⟩ = some .schwebend ∧
      anzeigeStand ⟨2026, 9, 1⟩ none false ⟨2026, 11, 11⟩ = some .genehmigt ∧
      anzeigeStand ⟨2026, 9, 1⟩ (some ⟨2026, 11, 10⟩) false ⟨2026, 12, 1⟩ = some .untersagt ∧
      anzeigeStand ⟨2026, 9, 1⟩ (some ⟨2026, 11, 11⟩) false ⟨2026, 12, 1⟩ = some .genehmigt ∧
      anzeigeStand ⟨2026, 9, 1⟩ none true ⟨2026, 9, 2⟩ = some .genehmigt := by
  decide

/-- Eine Anzeige vor dem 1. September 2023 (damals vier Wochen Prüffrist) rechnet das Modul nicht. -/
example : anzeigeStand ⟨2023, 8, 31⟩ none false ⟨2023, 12, 1⟩ = none := by decide

/-- Fällt das Fristende auf einen Samstag, lässt das Modell offen, ob es sich verschiebt (wie `TKBG.Errichtung.fiktion`):
vollständig am 5. September 2026 enden die zehn Wochen am Samstag, dem 14. November 2026, verschoben am Montag, dem 16.
November. Am 14. schwebt die Anzeige, am 16. ist der Stand offen, am 17. gilt die Fiktion in beiden Lesarten. -/
theorem fiktion_wochenende :
    anzeigeStand ⟨2026, 9, 5⟩ none false ⟨2026, 11, 14⟩ = some .schwebend ∧
      anzeigeStand ⟨2026, 9, 5⟩ none false ⟨2026, 11, 16⟩ = some .offen ∧
      anzeigeStand ⟨2026, 9, 5⟩ none false ⟨2026, 11, 17⟩ = some .genehmigt := by
  decide

/-- Sprachförderung: Nichtfachkräfte brauchen beides, den Sprachnachweis und den Lehrgang. -/
theorem sprachfoerderung_beides :
    sprachfoerderungErlaubt false .diplom true = .ja ∧ sprachfoerderungErlaubt false .diplom false = .nein ∧
      sprachfoerderungErlaubt false .keiner true = .nein ∧ sprachfoerderungErlaubt false .sonstiger true = .offen ∧
      sprachfoerderungErlaubt false .sonstiger false = .nein ∧ sprachfoerderungErlaubt false .schulabschluss true = .ja ∧
      sprachfoerderungErlaubt false .hochschulabschluss true = .ja ∧ sprachfoerderungErlaubt true .keiner false = .ja := by
  decide

end AustrianLawLean.TKBG.Inklusion
