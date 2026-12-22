import AustrianLawLean.BKJHG.Mitteilung
import AustrianLawLean.BKJHG.Verfahren
import AustrianLawLean.SchUG.Verstaendigung

/-!
# Fall 1.30: Die Lehrerin, die Hausärztin und die Nachbarin (fiktiver Fall)

## Sachverhalt

Eine Volksschullehrerin bemerkt, dass ein Mädchen ihrer Klasse seit Wochen mit blauen Flecken kommt und von Schlägen zu Hause
erzählt. Sie ist beruflich an der Schule tätig, es geht um ein bestimmtes Kind, und sie hält den Verdacht für begründet. Ob die
Gefährdung auch durch ein Gespräch mit den Eltern verhindert werden kann, ist offen. Dieselbe Beobachtung macht die Hausärztin
des Mädchens in ihrer eigenen Ordination (nicht in einer Krankenanstalt), und die Nachbarin hört die Schläge durch die Wand. Zum
Vergleich eine zweite Lage ohne Schläge: Ein Kind kommt wiederholt ohne Jause und in unpassender Kleidung, der Träger betreut die
Familie schon mit einer Hilfe, die das abdeckt (Annahme).
Die Schule fragt sich außerdem, wie die Mitteilung aussehen muss und wer sie entscheiden darf. Später ersucht der
Kinder- und Jugendhilfeträger den Arbeitgeber des Vaters, der den Unterhalt schuldet und nicht mitwirkt, um Auskunft über die Höhe
seines Gehalts und darüber, ob er beschäftigt ist.

## Was der Fall zeigt

* **Schule und Hausärztin werden bei gleichem Sachverhalt gleich beurteilt** (`schule_und_aerztin_gleich`, hier beide offen, solange
  die Subsidiarität offen ist; mit `ja` trifft die Pflicht beide, `aerztin_pflicht`): Die Schule als Einrichtung zur
  Betreuung oder zum Unterricht (Abs 1 Z 2), die Ärztin als Gesundheitsberuf außerhalb einer Einrichtung (Abs 3 Z 3).
* **Die Nachbarin hat nach § 37 Abs 1 und 3 keine Pflicht, auch wenn alles offen ist** (`nachbarin_keine_pflicht`): Sie ist nicht genannt und
  nicht beruflich tätig. Das ist kein Verbot einer Meldung, sondern nur die Aussage, dass § 37 sie nicht verpflichtet.
* **Offen bleibt die Pflicht der Schule nach § 37, solange die Wertung ‚anders nicht verhindert werden‘ offen ist** (`schule_offen`);
  entscheidet man sie mit `ja`, besteht sie (`schule_pflicht`). Dass sie mit `nein` entfällt, zeigt nur die Vergleichslage der
  Vernachlässigung mit laufender Hilfe (`vernachlaessigung_anders_verhinderbar`). Bei den Schlägen durch die Eltern entscheidet das
  Modell nichts dazu; ein Gespräch mit den Eltern gilt nicht als gesichert ausreichend.
* **§ 48 Abs 2 SchUG** kann die Schulleitung daneben verpflichten; ob sein Verweis ‚gemäß § 37‘ die Voraussetzungen des § 37
  übernimmt, ist offen (`schulleitung_lesarten`).
* **Hinweis (keine Modellaussage):** Bei solchen Anzeichen nicht zuwarten, im Zweifel an den Kinder- und Jugendhilfeträger wenden;
  jede Person kann das, auch die Nachbarin. Bei akuter Gefahr Polizei 133. Das Modell entscheidet nur die Pflicht, nicht, was ratsam
  oder erlaubt ist.
* **Mitteilung:** Zwei Fachkräfte genügen, wenn Abs 2 sie verlangt (`zwei_fachkraefte`; allgemein `abs2_zwei_genuegen`); eine Mitteilung
  ohne die Adresse der Lehrerin ist unvollständig und entspricht damit Abs 4 nicht (ob die Pflicht aus Abs 1 dennoch erfüllt ist, bleibt offen). Dass
  die Lehrerin als „mitteilungspflichtige Person“ genannt wird und die Direktion als zweite Fachkraft mitwirkt, ist angenommen.
* **Auskunft:** Die Frage nach dem Beschäftigungsverhältnis erfasst § 39 (`auskunft_beschaeftigung_ja`); die Höhe des Gehalts nennt der
  Wortlaut nicht, ob sie zum „Beschäftigungsverhältnis“ gehört, bleibt offen (`auskunft_gehalt_offen`).

## Verwendete Normen

§§ 37 (Abs 1 bis 4) und 39 B-KJHG 2013 (`BKJHG/Mitteilung.lean`, `BKJHG/Verfahren.lean`), § 48 Abs 2 SchUG
(`SchUG/Verstaendigung.lean`).

## Nicht modelliert

Wer in der Schule die Mitteilung abgibt; ob der Verdacht tatsächlich „begründet“ ist und die Gefährdung „erheblich“; Verschwiegenheit
und Anzeigepflichten außerhalb des B-KJHG (etwa § 54 Abs 4 ÄrzteG für die Hausärztin, siehe `AerzteG/Verschwiegenheit`, und § 78
StPO für Behörden und öffentliche Dienststellen); Datenschutz; Folgen einer Unterlassung. Die Angaben der Wertungen sind angenommen, nicht
entschieden. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.30: Die Lehrerin, die Hausärztin und die Nachbarin (§§ 37, 39 B-KJHG 2013, § 48 Abs 2 SchUG) | `schule_offen`, `nachbarin_keine_pflicht`, `auskunft_gehalt_offen`

namespace AustrianLawLean.Faelle.Kindeswohlmitteilung

open AustrianLawLean.BKJHG.Mitteilung
open AustrianLawLean.BKJHG.Verfahren (Auskunftgeber Gegenstand Ersuchen auskunft)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Schule: beruflich, bestimmtes Kind, Verdacht als begründet angenommen (`ja`); ob die Gefährdung anders verhindert werden
    kann, bleibt offen. -/
def schule : Lage where
  rolle := .betreuungUnterricht
  beruflicheTaetigkeit := true
  kindOderJugendlicher := true
  bestimmtesKind := true
  begruendeterVerdacht := .ja

/-- Die Hausärztin in der eigenen Ordination: derselbe Sachverhalt, Rolle Abs 3 Z 3. -/
def aerztin : Lage := { schule with rolle := .gesundheitsberufAusserhalb }

/-- Die Nachbarin: privat, nicht genannt; die Wertungen sind offen. -/
def nachbarin : Lage where
  rolle := .sonstige
  beruflicheTaetigkeit := false
  kindOderJugendlicher := true
  bestimmtesKind := true

/-- Solange „anders nicht verhindert werden“ offen ist, ist die Pflicht der Schule offen. -/
theorem schule_offen : pflicht schule = .offen := by decide

/-- Wird die Wertung mit `ja` entschieden (Annahme: die Gefährdung kann anders nicht verhindert werden), besteht die Pflicht. -/
theorem schule_pflicht : pflicht { schule with andersNichtVerhinderbar := .ja } = .ja := by decide

/-- Vergleichslage ohne Schläge: Vernachlässigung (keine Jause, unpassende Kleidung), bei der die laufende Hilfe des Trägers die
    Gefährdung abdeckt (Annahme). -/
def vernachlaessigungMitHilfe : Lage := { schule with andersNichtVerhinderbar := .nein }

/-- In der Vergleichslage entfällt die Pflicht nach § 37. -/
theorem vernachlaessigung_anders_verhinderbar : pflicht vernachlaessigungMitHilfe = .nein := by decide

/-- Die Schulleitung nimmt an, dass die Eltern ihre Pflichten offenbar nicht erfüllen (Annahme), ‚anders nicht verhindert werden‘ ist
    offen. -/
def schulleitung : AustrianLawLean.SchUG.Verstaendigung.Lage where
  schuleNachSchUG := true
  pflichtenOffenbarNichtErfuellt := .ja
  nach37 := schule

/-- § 48 Abs 2 SchUG: Ohne Übernahme der Voraussetzungen des § 37 besteht die Pflicht der Schulleitung, mit Übernahme ist sie offen. -/
theorem schulleitung_lesarten :
    AustrianLawLean.SchUG.Verstaendigung.pflichtSchUG { schulleitung with verweisUebernimmtVoraussetzungen := .nein } = .ja ∧
    AustrianLawLean.SchUG.Verstaendigung.pflichtSchUG { schulleitung with verweisUebernimmtVoraussetzungen := .ja } = .offen := by
  decide

/-- Schule und Hausärztin haben bei gleichem Sachverhalt dasselbe Ergebnis. -/
theorem schule_und_aerztin_gleich : pflicht aerztin = pflicht schule := by decide

/-- Mit `ja` entschieden trifft die Pflicht auch die Hausärztin. -/
theorem aerztin_pflicht : pflicht { aerztin with andersNichtVerhinderbar := .ja } = .ja := by decide

/-- Die Nachbarin hat nach § 37 Abs 1 und 3 keine Pflicht, auch nicht bei offenen Wertungen. -/
theorem nachbarin_keine_pflicht : pflicht nachbarin = .nein := by decide

/-- Die Mitteilung der Schule: schriftlich, mit Wahrnehmungen und Namen und Adressen des Kindes, aber ohne die Adresse der
    Lehrerin. -/
def mitteilungOhneAdresse : Inhalt where
  schriftlich := true
  wahrnehmungenUndSchluesse := true
  nameAdresseKind := true
  nameAdressePflichtige := false

/-- Der Mangel der Mitteilung ist genau die fehlende Angabe der mitteilungspflichtigen Person; sie entspricht damit den Vorgaben der Abs 1 und 4 nicht, auch wenn „unverzüglich“ offen ist. -/
theorem mitteilung_unvollstaendig :
    maengel mitteilungOhneAdresse = [Mangel.pflichtigeAngabenFehlen] ∧ entsprichtAbs1Und4 mitteilungOhneAdresse .offen = .nein := by
  decide

/-- Entscheidung der Schule: Zwei Fachkräfte (Lehrerin und Direktion) genügen. -/
theorem zwei_fachkraefte : abs2Eingehalten .ja 2 = .ja := by decide

/-- Das Ersuchen des Trägers an den Arbeitgeber des Vaters. -/
def ersuchen : Ersuchen where
  geber := .arbeitgeber
  gegenstand := .beschaeftigungsverhaeltnis
  vomTraegerErsucht := true
  imEinzelfall := true
  unterhaltspflichtigePerson := true
  mitwirkungFehlt := .ja

/-- Die Frage, ob der Vater beschäftigt ist, ist von § 39 erfasst (Annahme: Mitwirkung fehlt). -/
theorem auskunft_beschaeftigung_ja : auskunft ersuchen = .ja := by decide

/-- Die Höhe des Gehalts nennt § 39 nicht; ob sie zum Beschäftigungsverhältnis gehört, bleibt offen. -/
theorem auskunft_gehalt_offen : auskunft { ersuchen with gegenstand := .einkommenshoehe } = .offen := by decide

end AustrianLawLean.Faelle.Kindeswohlmitteilung
