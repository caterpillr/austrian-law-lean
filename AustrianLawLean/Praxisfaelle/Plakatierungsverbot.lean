import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.StGG.Meinung

/-!
# Praxisfall 22: Plakatierungsverordnung einer Stadt: weitreichendes Plakatierverbot ohne nachvollziehbare Abwägung (Art 10 EMRK, § 48 MedienG)

Der VfGH stellt fest, dass § 1 Abs 1 und 2 der Plakatierungsverordnung der Bundespolizeidirektion Linz vom 1. Februar 1983 gesetzwidrig war: Von den Flächen, auf denen im Stadtgebiet „frei“ plakatiert werden durfte, waren nach dem nicht widerlegten Vorbringen des Beschwerdeführers nur noch vier übrig, und in der Innenstadt war das Plakatieren unmöglich. Der Verordnungsgeber hatte nicht nachvollziehbar abgewogen, ob das Verbot noch zur Aufrechterhaltung der öffentlichen Ordnung erforderlich war.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH V20/2019, 26. 9. 2019 (Erkenntnis im Verordnungsprüfungsverfahren, Sammlungsnummer 20340)
* **ECLI:** ECLI:AT:VFGH:2019:V20.2019
* **RIS-Dokumentnummer:** JFT_20190926_19V00020_00 (Rechtssatz: JFR_20190926_19V00020_01)
* **Angewandter Rechtssatz:** VfGH V20/2019, 26. 9. 2019, Rechtssatz: „Das Anschlagen von Druckwerken im Verordnungsweg darf dort nicht beschränkt werden, wo keine überwiegenden öffentlichen Interessen (Interessen des Ortsbild-, Natur- und Umweltschutzes) entgegenstehen.“
* **Tragende Stelle (RIS-Volltext, Begründung 2.6.4 und 2.6.5):** „Die Regelungen der Verordnung führen aber nunmehr vor dem Hintergrund der gegenwärtig bestehenden tatsächlichen Verhältnisse nach dem im Verfahren vor dem Verfassungsgerichtshof nicht widerlegten Vorbringen des Beschwerdeführers – wonach im gesamten Stadtgebiet überhaupt nur noch vier Flächen für das "freie" Anschlagen von Druckwerken bestehen und im Bereich der Innenstadt das Plakatieren unmöglich ist – im Bereich ihrer Anwendung zu einem weitreichenden Plakatierungsverbot.“ „Das legitime Ziel des Ortsbildschutzes vermag nicht Eingriffe jedweder Intensität in die Plakatierfreiheit zu rechtfertigen. Ein derart weit gehendes Verbot ist der Bedeutung des verfolgten Zieles nicht mehr adäquat und sohin unverhältnismäßig“.

## Sachverhalt

Der Beschwerdeführer war Obmann eines Vereins. Mit Straferkenntnis der Landespolizeidirektion Oberösterreich vom 7. November 2017 wurde über ihn eine Verwaltungsstrafe von 80 Euro verhängt, weil er veranlasst hatte, dass im Stadtgebiet von Linz Plakate entgegen den Vorgaben der Plakatierungsverordnung ausgehängt wurden: an einem Blechkasten (in dem sich Mülltonnen befinden), an einem Abspannmasten, an mehreren Baustellengittern und an einer Überdachung an einer Baustelle.
In der Beschwerde an das Landesverwaltungsgericht Oberösterreich brachte er vor, es gebe in Linz nur noch vier „legale“ Möglichkeiten, Plakate anzubringen, alle am Stadtrand; bei Erlassung der Verordnung habe es 30 Flächen gegeben. Das Landesverwaltungsgericht setzte die Geldstrafe mit Erkenntnis vom 28. März 2018 auf 50 Euro herab und wies die Beschwerde im Übrigen ab; die Vorgaben seien im Sinn der öffentlichen Ordnung notwendig, um einen „Plakatwildwuchs“ in der Innenstadt zu verhindern.
Im Verfahren über die dagegen erhobene Beschwerde (Anlassfall E1890/2018) leitete der VfGH am 27. Februar 2019 von Amts wegen ein Verordnungsprüfungsverfahren ein. Die Verordnung wurde am 14. März 2019 durch eine neue Verordnung der Landespolizeidirektion Oberösterreich derogiert.

## Wertungen des Gerichts

* **Schutzbereich:** Das Verbreiten von Druckwerken durch Aushängen oder Anschlagen ist vom Schutzbereich des Art 13 StGG und des Art 10 EMRK umfasst; Verbote und Beschränkungen sind Eingriffe (**Wertung des VfGH**). Das Modell setzt `schutzbereich := ja` und `eingriff := true`.
* **Legitimes Ziel:** Der VfGH bezweifelt nicht, dass die Beschränkung dem Schutz eines legitimen Zieles dient; Interessen des Ortsbild-, Natur- und Umweltschutzes seien nach ständiger Rechtsprechung öffentliche Interessen, die Einschränkungen im Sinn des Art 10 Abs 2 EMRK rechtfertigen können (**Wertung des VfGH**). Das Modell ordnet das dem Ziel „Aufrechterhaltung der Ordnung“ zu, das § 48 MedienG als Voraussetzung nennt („zur Aufrechterhaltung der öffentlichen Ordnung“); das ist eine **Annahme des Modells**, der VfGH nennt kein Ziel des Katalogs des Art 10 Abs 2. `zielVerfolgt := ja`.
* **Gesetzliche Grundlage:** § 48 MedienG erlaubt, im Verordnungsweg anzuordnen, dass das Anschlagen nur an bestimmten Plätzen erfolgen darf, aber nur „zur Aufrechterhaltung der öffentlichen Ordnung“. Der VfGH stellt fest, die Verordnung überschreite „die gesetzliche Grundlage des §48 MedienG“, weil so weitreichende Einschränkungen nicht zur Aufrechterhaltung der öffentlichen Ordnung erforderlich und unverhältnismäßig seien (**Wertung des VfGH**). Das Modell setzt `gesetzlicheGrundlage := nein`; das ist eine **Übersetzung** des Modells: Der VfGH spricht von der Überschreitung der gesetzlichen Grundlage (Erforderlichkeit und Verhältnismäßigkeit nach § 48 MedienG), nicht von einer fehlenden Stufe der Eingriffsschablone.
* **Verhältnismäßigkeit:** unverhältnismäßig, weil das Verbot der Bedeutung des Ziels „nicht mehr adäquat“ ist (**Wertung des VfGH**); das Modell setzt `verhaeltnismaessig := nein`. Der VfGH begründet die Gesetzwidrigkeit mit beidem zugleich (Erforderlichkeit nach § 48 MedienG und Verhältnismäßigkeit). Das Modell zählt den **ersten** Mangel (gesetzliche Grundlage), der Grund unverhältnismäßig bleibt im Text (`ohne_grundlage_unverhaeltnismaessig`).
* **Keine nachvollziehbare Abwägung:** Der VfGH nennt als Voraussetzung einer auf § 48 MedienG gestützten Verordnung nachvollziehbare Erwägungen der Behörde, die hier fehlten; das Modell hat dafür keinen Parameter.

## Ergebnis

Spruch: § 1 Abs 1 und 2 der Verordnung der Bundespolizeidirektion Linz vom 1. Februar 1983 betreffend das Anschlagen von Druckwerken an öffentlichen Orten war gesetzwidrig; der Bundesminister für Inneres ist zur unverzüglichen Kundmachung verpflichtet. Modell: Die Eingriffsprüfung nach Art 10 EMRK ergibt `verletzt` (erste fehlende Stufe: gesetzliche Grundlage).
Die Entscheidung des VfGH im Anlassfall E1890/2018 ist hier nicht gelesen.

## Verwendete Module

* `AustrianLawLean.EMRK.Eingriff`: `Sachverhalt`, `pruefe`, `art10`, `Ziel`, `Ergebnis`, `Mangel`
* `AustrianLawLean.StGG.Meinung`: `PresseMassnahme`, `pressePruefe`, `gesamt`

## Nicht nachgerechnet

* Ob es bei Erlassung der Verordnung tatsächlich 30 und heute vier Flächen waren: Beides ist Vorbringen des Beschwerdeführers im Anlassverfahren. Die vier Flächen legt der VfGH als „nicht widerlegt“ zugrunde (Begründung 2.6.4); die 30 Flächen bei Erlassung der Verordnung gibt er nur als Vorbringen im Sachverhalt wieder und stützt seine Entscheidung nicht darauf. Eine Rechenregel, ab welcher Zahl von Flächen ein Plakatierverbot unverhältnismäßig ist, gibt es nicht; die Zahlen sind hier nur festgehalten.
* Die Prüfung des Landesverwaltungsgerichts, die Strafhöhe (80 und 50 Euro) und der Ausgang der Beschwerde im Anlassfall, die neue Verordnung vom 14. März 2019, der Plakatwildwuchs als Tatsache, die Rechtsprechung des EGMR (nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.Plakatierungsverbot

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Eingriff
open AustrianLawLean.StGG.Meinung

/-- Zahlen der Entscheidung: Flächen bei Erlassung der Verordnung (Vorbringen des Beschwerdeführers). -/
def flaechenBeiErlassung : Nat := 30

/-- Zahlen der Entscheidung: Flächen für das „freie“ Anschlagen im gesamten Stadtgebiet zur Zeit der Entscheidung (vom VfGH als nicht widerlegt zugrunde gelegt). -/
def flaechenHeute : Nat := 4

/-- Strafe der Behörde in Euro. -/
def strafeBehoerde : Nat := 80

/-- Strafe nach Herabsetzung durch das Landesverwaltungsgericht in Euro. -/
def strafeNachHerabsetzung : Nat := 50

/-- Die Zahlen der Entscheidung (festgehalten, keine Rechtsfolge hängt an ihnen): 26 Flächen weniger, die Strafe um 30 Euro herabgesetzt. -/
theorem zahlen_der_entscheidung :
    flaechenBeiErlassung - flaechenHeute = 26 ∧ strafeBehoerde - strafeNachHerabsetzung = 30 := by decide

/-- Die Eingriffsprüfung im Fall: Schutzbereich und Eingriff, gesetzliche Grundlage verneint (Verordnung überschreitet § 48 MedienG), legitimes Ziel bejaht,
    Verhältnismäßigkeit verneint (Wertungen des VfGH, die fehlende gesetzliche Grundlage als Übersetzung des Modells, siehe Kopf; das Ziel „Aufrechterhaltung der Ordnung“ ist eine Annahme des Modells). -/
def fall : Sachverhalt Ziel :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .nein, ziel := some .aufrechterhaltungDerOrdnung,
    zielVerfolgt := .ja, verhaeltnismaessig := .nein }

/-- Die Maßnahme im Sinn von Art 13 Satz 2 StGG: Eine Verordnung, die das Anschlagen auf bestimmte Plätze beschränkt, ohne Vorkontrolle, ohne Bewilligungspflicht (§ 48 Satz 1 MedienG: „keiner behördlichen Bewilligung“)
    und ohne Postverbot (Lesart des Modells; der VfGH prüft Art 13 Satz 2 StGG hier nicht). -/
def massnahme : PresseMassnahme :=
  { presse := .ja, vorKontrolle := .nein, bewilligungspflicht := .nein, postverbot := .nein, inlaendischeDruckschrift := true }

/-- **Frage:** Verletzt das weitreichende Plakatierverbot die Meinungsfreiheit? **Antwort:** Ja: Mit den Wertungen des VfGH ist der Eingriff nicht gerechtfertigt; der erste feststehende Mangel ist die fehlende gesetzliche Grundlage
    (die Verordnung überschreitet § 48 MedienG). -/
theorem verletzt_meinungsfreiheit : pruefe art10 fall = .verletzt .keineGesetzlicheGrundlage := by decide

/-- **Frage:** Bliebe der Eingriff auch dann verletzt, wenn die gesetzliche Grundlage bejaht oder offen wäre? **Antwort:** Ja: Er scheitert dann an der Verhältnismäßigkeit; bei offener gesetzlicher Grundlage schlägt der feststehende Mangel der Verhältnismäßigkeit das Offene.
    Das zeigt, dass der Grund der Gesetzwidrigkeit im VfGH-Erkenntnis (Erforderlichkeit und Verhältnismäßigkeit) im Modell beide Wege nimmt. -/
theorem ohne_grundlage_unverhaeltnismaessig :
    pruefe art10 { fall with gesetzlicheGrundlage := .ja } = .verletzt .unverhaeltnismaessig ∧
    pruefe art10 { fall with gesetzlicheGrundlage := .offen } = .verletzt .unverhaeltnismaessig := by decide

/-- **Frage:** Wäre das Verbot gerechtfertigt, wenn die Abwägung offen bliebe? **Antwort:** Nein: Ohne entschiedene Verhältnismäßigkeit ist das Ergebnis nicht „gerechtfertigt“, sondern `offen` an der Stufe der Verhältnismäßigkeit
    (bei bejahter gesetzlicher Grundlage); mit verneinter gesetzlicher Grundlage bleibt es verletzt. -/
theorem abwaegung_offen_nie_gerechtfertigt :
    pruefe art10 { fall with gesetzlicheGrundlage := .ja, verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    pruefe art10 { fall with verhaeltnismaessig := .offen } = .verletzt .keineGesetzlicheGrundlage := by decide

/-- **Frage:** Fällt die Verordnung unter das Konzessions- oder Zensurverbot des Art 13 Satz 2 StGG? **Antwort:** Nach der Lesart des Modells nicht: Sie bindet das Anschlagen weder an eine Bewilligung noch an eine Vorprüfung des Inhalts;
    maßgebend bleibt die Eingriffsprüfung nach Art 10 EMRK. -/
theorem keine_zensur_nur_eingriffspruefung :
    pressePruefe massnahme = .nichtErfasst ∧
    gesamt (pressePruefe massnahme) (pruefe art10 fall) = .eingriffspruefung (.verletzt .keineGesetzlicheGrundlage) := by decide

end AustrianLawLean.Praxisfaelle.Plakatierungsverbot
