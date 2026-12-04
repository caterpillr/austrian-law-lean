import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.GmbHG.Gesellschafter
import AustrianLawLean.GmbHG.Organe

/-!
# Prüfung 6: Gesellschaftsvertrag einer GmbH (GmbHG §§ 3, 4, 6, 6a, 10, 15, 20, 39, 76, 82)

Frei erfundener Muster-Gesellschaftsvertrag, zweistufig geprüft gegen das GmbH-Gesetz in der Fassung
vom 4. Dezember 2026, samt Gegenbeispielen.

**Stufe 1** (Mindestinhalt, Kapital, Einlagen, Form; `GmbHG.Gruendung.befund`): § 4 Abs 1 (Firma, Sitz,
Gegenstand, Stammkapital, Stammeinlagen), § 6 Abs 1 (10 000 Euro, 70 Euro je Einlage), § 6a (Hälfte
bar), § 10 Abs 1 (Einzahlung), § 4 Abs 3 (Notariatsakt). **Stufe 2** (Klauseln): Jede zwingende
Vorschrift des Gesetzes, die der Vertrag nicht abbedingen darf (§ 4 Abs 2: „haben keine rechtliche
Wirkung“), mit der jeweiligen Rechtsfolge: `.ohneRechtlicheWirkung`, `.nurImInnenverhaeltnis` (§ 20
Abs 2) oder `.bestellungNichtMoeglich` (§ 15 Abs 1).

**Wichtig zu den Rechtsfolgen:** Eine unzulässige Klausel macht nicht den ganzen Vertrag nichtig,
sondern ist wirkungslos (§ 4 Abs 2); ein Mangel in Stufe 1 (fehlender Mindestinhalt, Formmangel) ist
dagegen ein Mangel, der die Eintragung hindert (§ 3 Abs 1 Z 1: Abschluss des Gesellschaftsvertrags
ist Voraussetzung der Eintragung). Die weiteren Rechtsfolgen sind nicht modelliert.

## Geprüftes Musterdokument (Donaustahl Werkzeuge GmbH, frei erfunden)

Notariatsakt vom 4. Dezember 2026 zwischen Frau A und Herrn B.
* **Firma und Sitz:** „Donaustahl Werkzeuge GmbH“, Sitz in Linz. **Gegenstand:** Herstellung und Handel
  mit Werkzeugen.
* **Stammkapital:** 20 000 Euro. **Stammeinlagen:** Frau A 12 000 Euro, Herr B 8 000 Euro, beide in bar;
  eingezahlt Frau A 6 000 Euro, Herr B 4 000 Euro (zusammen 10 000 Euro; mindestens ein Viertel je
  Einlage und 5 000 Euro insgesamt).
* **Geschäftsführung:** Frau A und Herr B als Geschäftsführer, Vertretung gemeinsam (so im Gesetz,
  § 18 Abs 2). Keine Zinsen an Gesellschafter, Abtretung nur mit Notariatsakt und Zustimmung der
  Gesellschaft (§ 76 Abs 2 Satz 3), Stimmrecht je 10 Euro eine Stimme.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in
`GmbHG.Gruendung`, `GmbHG.Gesellschafter` und `GmbHG.Organe`.

* GmbHG § 3 (`NOR12038606`), § 4 (`NOR40208405`), § 6 (`NOR40258368`), § 6a (`NOR40098230`), § 9a
  (`NOR40258369`), § 10 (`NOR40258370`), § 15 (`NOR40258362`), § 20 (`NOR12023007`), § 39
  (`NOR12040500`), § 76 (`NOR40233217`), § 82 (`NOR12023081`)
* OGH RS0060256 (zu § 76 Abs 2)

## Nicht modelliert

* Die Prüfung von Sacheinlagen, Nebenleistungen, Vinkulierung im Einzelnen, Aufsichtsrat,
  Gewinnverteilung abweichend vom Gesetz, Kündigungs- und Austrittsregeln, Wettbewerbsverbote,
  Vorkaufsrechte, Schiedsklauseln, steuerliche Gestaltung (Fremdvergleich).
* Ob eine Klausel im Einzelfall tatsächlich dem Gesetz widerspricht (hier: Merkmale als Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Gesellschaftsvertrag

open GmbHG.Gruendung GmbHG.Gesellschafter

/-- Zu prüfende Klauseln, die gegen zwingendes GmbH-Recht verstoßen. -/
inductive Klausel where
  /-- Zinsen von bestimmter Höhe an Gesellschafter (§ 82 Abs 3). -/
  | zinsenAnGesellschafter
  /-- Gesellschafter können die Stammeinlage zurückfordern (§ 82 Abs 1). -/
  | stammeinlageRueckforderbar
  /-- Abtretung von Geschäftsanteilen ohne Notariatsakt (§ 76 Abs 2). -/
  | abtretungOhneNotariatsakt
  /-- Vertretungsbeschränkung, die auch gegen Dritte wirken soll (§ 20 Abs 2). -/
  | vertretungsbeschraenkungGegenDritte
  /-- Eine juristische Person als Geschäftsführerin (§ 15 Abs 1). -/
  | juristischePersonAlsGeschaeftsfuehrer
  /-- Ein Gesellschafter ohne Stimme (§ 39 Abs 2 Satz 2: mindestens eine Stimme). -/
  | gesellschafterOhneStimme
  deriving DecidableEq, Repr

/-- Rechtsfolge einer unzulässigen Klausel. -/
inductive Folge where
  /-- § 4 Abs 2: „haben keine rechtliche Wirkung“. -/
  | ohneRechtlicheWirkung
  /-- § 20 Abs 2: gegen Dritte ohne Wirkung, im Innenverhältnis aber verbindlich (§ 20 Abs 1). -/
  | nurImInnenverhaeltnis
  /-- § 15 Abs 1: Zum Geschäftsführer können nur physische Personen bestellt werden. -/
  | bestellungNichtMoeglich
  deriving DecidableEq, Repr

/-- Die Rechtsfolge jeder Klausel. -/
def Klausel.folge : Klausel → Folge
  | .zinsenAnGesellschafter => .ohneRechtlicheWirkung
  | .stammeinlageRueckforderbar => .ohneRechtlicheWirkung
  | .abtretungOhneNotariatsakt => .ohneRechtlicheWirkung
  | .vertretungsbeschraenkungGegenDritte => .nurImInnenverhaeltnis
  | .juristischePersonAlsGeschaeftsfuehrer => .bestellungNichtMoeglich
  | .gesellschafterOhneStimme => .ohneRechtlicheWirkung

/-- Ein zu prüfender Entwurf: der Vertrag und die auffälligen Klauseln. -/
structure Entwurf where
  /-- Stufe 1: Mindestinhalt, Kapital, Einlagen, Form. -/
  vertrag : Vertrag
  /-- Stufe 2: Klauseln, die dem zwingenden Recht widersprechen. -/
  klauseln : List Klausel := []

/-- Stufe 2: die Rechtsfolgen der unzulässigen Klauseln, in der Reihenfolge des Entwurfs. -/
def pruefeKlauseln (e : Entwurf) : List (Klausel × Folge) :=
  e.klauseln.map fun k => (k, k.folge)

/-- Gesamtergebnis: Stufe 1 und Stufe 2. -/
def pruefe (e : Entwurf) : Befund × List (Klausel × Folge) :=
  (befund mindestStammeinlage e.vertrag, pruefeKlauseln e)

/-- Der Muster-Gesellschaftsvertrag der Donaustahl Werkzeuge GmbH. -/
def musterVertrag : Vertrag where
  firma := true
  sitz := true
  gegenstand := true
  stammkapitalAngabe := some 2000000
  einlagen := [bareinlage 1200000 600000, bareinlage 800000 400000]
  form := .notariatsakt

/-- Der Muster-Entwurf ohne beanstandete Klauseln. -/
def muster : Entwurf := { vertrag := musterVertrag }

/-- **Frage:** Besteht der Muster-Gesellschaftsvertrag beide Prüfstufen?
    **Antwort:** Ja. Firma, Sitz, Gegenstand, Stammkapital von 20 000 Euro und die Stammeinlagen
    (12 000 plus 8 000 Euro) sind bestimmt, mindestens die Hälfte ist bar, ein Viertel je Einlage und
    insgesamt 10 000 Euro (mindestens 5 000 Euro) sind eingezahlt, der Vertrag liegt im
    Notariatsakt vor, und keine Klausel verstößt gegen zwingendes Recht. -/
theorem muster_ist_tauglich : pruefe muster = (.tauglich, []) := by decide

/-! ## Gegenbeispiele -/

/-- Der Muster-Entwurf mit einem anderen Vertrag. -/
def mitVertrag (v : Vertrag) : Entwurf := { vertrag := v }

/-- Nur schriftlich, kein Notariatsakt. -/
def nurSchriftlich : Vertrag := { musterVertrag with form := .schriftlich }

/-- 8 000 Euro Stammkapital, eine Einlage, 4 000 Euro eingezahlt. -/
def niedrigesKapital : Vertrag :=
  { musterVertrag with stammkapitalAngabe := some 800000, einlagen := [bareinlage 800000 400000] }

/-- Kein Gegenstand, keine Stammkapitalhöhe, keine Einlagen. -/
def lueckenhaft : Vertrag :=
  { musterVertrag with gegenstand := false, stammkapitalAngabe := none, einlagen := [] }

/-- Frau A 19 950 Euro, Herr B 50 Euro. -/
def kleineEinlage : Vertrag :=
  { musterVertrag with einlagen := [bareinlage 1995000 500000, bareinlage 5000 5000] }

/-- Zwei Gesellschafter wählen die vereinfachte Gründung. -/
def zuZweitElektronisch : Vertrag :=
  { musterVertrag with form := .elektronischIdentifiziert, vereinfachtVoraussetzungen := true }

/-- Vier unzulässige Klauseln. -/
def schlechteKlauseln : List Klausel :=
  [.zinsenAnGesellschafter, .abtretungOhneNotariatsakt, .juristischePersonAlsGeschaeftsfuehrer,
   .vertretungsbeschraenkungGegenDritte]

/-- **Frage:** Gegenbeispiel 1 (Formmangel): Die Gründer schließen den Vertrag nur schriftlich, ohne
    Notariatsakt. Was meldet die Prüfung?
    **Antwort:** Genau einen Mangel: `.formfehler` (§ 4 Abs 3). Der Inhalt ist in Ordnung; ohne
    Notariatsakt fehlt der Abschluss des Gesellschaftsvertrags, der nach § 3 Abs 1 Z 1 Voraussetzung der
    Eintragung ist. -/
theorem gegenbeispiel_formmangel :
    pruefe (mitVertrag nurSchriftlich) =
      (.mitMaengeln [.formfehler], []) := by decide

/-- **Frage:** Gegenbeispiel 2 (Mindestkapital): Der Vertrag nennt 8 000 Euro Stammkapital, eine Einlage
    von 8 000 Euro, eingezahlt 4 000 Euro. Was meldet die Prüfung?
    **Antwort:** Zwei Mängel: Das Stammkapital liegt unter 10 000 Euro (§ 6 Abs 1 Satz 2), und die
    Einzahlung von 4 000 Euro erreicht die 5 000 Euro des § 10 Abs 1 nicht. Eine Gründung mit weniger
    Kapital gibt es nicht mehr. -/
theorem gegenbeispiel_mindestkapital :
    pruefe (mitVertrag niedrigesKapital) =
      (.mitMaengeln [.stammkapitalZuNiedrig, .einzahlungZuGering], []) := by decide

/-- **Frage:** Gegenbeispiel 3 (Mindestinhalt): Der Entwurf nennt keinen Unternehmensgegenstand und
    keine Höhe des Stammkapitals. Was meldet die Prüfung?
    **Antwort:** `.gegenstandFehlt` und `.stammkapitalFehlt` (§ 4 Abs 1 Z 2 und 3), außerdem
    `.stammeinlageFehlt` und, weil nichts eingezahlt ist, `.einzahlungZuGering`; die Reihenfolge folgt dem
    Gesetz. -/
theorem gegenbeispiel_mindestinhalt :
    pruefe (mitVertrag lueckenhaft) =
      (.mitMaengeln [.gegenstandFehlt, .stammkapitalFehlt, .stammeinlageFehlt,
        .einzahlungZuGering], []) := by decide

/-- **Frage:** Gegenbeispiel 4 (zu kleine Einlage und Einzahlung): Frau A übernimmt 19 950 Euro, Herr B
    nur 50 Euro; Herr B zahlt 50 Euro ein. Ist das in Ordnung?
    **Antwort:** Nein: Die Stammeinlage Herrn Bs ist unter 70 Euro (`.stammeinlageZuGering`, § 6 Abs 1
    Satz 2); bei der FlexCo wäre das ab 1 Euro möglich. -/
theorem gegenbeispiel_kleine_einlage :
    pruefe (mitVertrag kleineEinlage) =
      (.mitMaengeln [.stammeinlageZuGering], []) := by decide

/-- **Frage:** Gegenbeispiel 5 (zwingende Klauseln): Der Vertrag verspricht den Gesellschaftern feste
    Zinsen auf ihre Einlage, erlaubt die formlose Abtretung von Anteilen, lässt eine Gesellschaft als
    Geschäftsführerin zu und beschränkt die Vertretung „auch gegenüber Dritten“. Was meldet die Prüfung?
    **Antwort:** Der Vertrag besteht Stufe 1, aber vier Klauseln sind wirkungslos: Die Zinsen (§ 82
    Abs 3) und die formlose Abtretung (§ 76 Abs 2) haben „keine rechtliche Wirkung“ (§ 4 Abs 2), die
    Bestellung einer juristischen Person ist nicht möglich (§ 15 Abs 1), und die
    Vertretungsbeschränkung gilt nur im Innenverhältnis (§ 20 Abs 2). Der Vertrag bleibt im Übrigen
    aufrecht. -/
theorem gegenbeispiel_zwingende_klauseln :
    pruefe { muster with klauseln := schlechteKlauseln } =
      (.tauglich, [(.zinsenAnGesellschafter, .ohneRechtlicheWirkung),
        (.abtretungOhneNotariatsakt, .ohneRechtlicheWirkung),
        (.juristischePersonAlsGeschaeftsfuehrer, .bestellungNichtMoeglich),
        (.vertretungsbeschraenkungGegenDritte, .nurImInnenverhaeltnis)]) := by decide

/-- **Frage:** Gegenbeispiel 6 (kein Schnellweg für zwei): Zwei Gründer versuchen die vereinfachte
    Gründung nach § 9a GmbHG mit elektronischer Erklärung statt Notariatsakt. Geht das?
    **Antwort:** Nein. Die vereinfachte Gründung gibt es nur für einen einzigen Gesellschafter, der
    zugleich einziger Geschäftsführer ist; bei zwei Gesellschaftern bleibt `.formfehler`. -/
theorem gegenbeispiel_vereinfachte_gruendung_zu_zweit :
    pruefe (mitVertrag zuZweitElektronisch) = (.mitMaengeln [.formfehler], []) := by decide

/-- Hilfssatz: Eine Stufe-2-Prüfung hat so viele Ergebnisse wie Klauseln, keine Klausel geht
    verloren. -/
theorem pruefeKlauseln_laenge (e : Entwurf) : (pruefeKlauseln e).length = e.klauseln.length := by
  simp [pruefeKlauseln]

/-- Befund: Eine unzulässige Klausel macht den Vertrag nie unwirksam, sie ändert nur Stufe 2: Das
    Ergebnis der Stufe 1 hängt nicht von den Klauseln ab. -/
theorem klauseln_aendern_stufe1_nicht (v : Vertrag) (ks : List Klausel) :
    (pruefe { vertrag := v, klauseln := ks }).1 = (pruefe { vertrag := v }).1 := rfl

end AustrianLawLean.Pruefungen.Gesellschaftsvertrag
