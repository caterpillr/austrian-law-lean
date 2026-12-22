import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BTVG.Vertrag
import AustrianLawLean.Grundlagen.Fristende

/-!
# Bauträgervertrag: gesetzliche Rücktrittsrechte des Erwerbers (§ 5 BTVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 5 (`NOR40097180`) ab 1. 7. 2008; zur Fristberechnung ABGB § 902 (`NOR12018626`), zur Rücktrittserklärung § 3 Abs 4 KSchG (`NOR40204682`). Diese Fassung des § 5 gilt nach § 18 Abs 6
BTVG für Bauträgerverträge, die nach dem 30. Juni 2008 abgeschlossen werden (`BTVG.Uebergang.regime`); die frühere Fassung des § 5
(eine Woche statt 14 Tage, Erlöschen nach einem Monat) steht in `BTVG.Uebergang`. Eine künftige Fassung ist nicht angekündigt.

Zitate:
* **§ 5 Abs 1 BTVG** (Einleitung): „Der Erwerber kann von seiner Vertragserklärung oder vom Vertrag zurücktreten, wenn ihm der
  Bauträger nicht spätestens eine Woche vor Abgabe der Vertragserklärung schriftlich Folgendes mitgeteilt hat: 1. den
  vorgesehenen Vertragsinhalt (§ 4); […]“ (Z 2 bis 5: der Wortlaut der jeweiligen Sicherung).
* **§ 5 Abs 2 BTVG:** „Der Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden. Die
  Rücktrittsfrist beginnt mit dem Tag, an dem der Erwerber die in Abs. 1 genannten Informationen sowie eine Belehrung über das
  Rücktrittsrecht schriftlich erhält, frühestens jedoch mit dem Zustandekommen des Vertrags. Das Rücktrittsrecht erlischt
  spätestens sechs Wochen nach dem Zustandekommen des Vertrags.“
* **§ 5 Abs 3 BTVG:** „Darüber hinaus kann der Erwerber von seiner Vertragserklärung zurücktreten, wenn eine von den Parteien dem
  Vertrag zugrunde gelegte Wohnbauförderung ganz oder in erheblichem Ausmaß aus nicht bei ihm gelegenen Gründen nicht gewährt
  wird. Der Rücktritt ist binnen 14 Tagen zu erklären. Die Rücktrittsfrist beginnt, sobald der Erwerber vom Unterbleiben der
  Wohnbauförderung informiert wird und gleichzeitig oder nachher eine schriftliche Belehrung über das Rücktrittsrecht erhält.
  Das Rücktrittsrecht erlischt jedoch spätestens sechs Wochen nach Erhalt der Information über das Unterbleiben der
  Wohnbauförderung.“
* **§ 5 Abs 4 Satz 1 und 2 BTVG:** „Der Erwerber kann den Rücktritt dem Bauträger oder dem Treuhänder gegenüber erklären. Für die
  Rücktrittserklärung gilt § 3 Abs. 4 KSchG sinngemäß.“
* **§ 5 Abs 4 Satz 3 BTVG:** „Rechte des Erwerbers, die Aufhebung oder Änderung des Vertrags nach anderen Bestimmungen zu verlangen,
  bleiben unberührt.“ **§ 5 Abs 5 BTVG:** „Der Rücktritt gilt im Fall des § 2 Abs. 4 auch für den mit dem Dritten geschlossenen
  Vertrag.“
* **§ 5 Abs 1 Z 2 bis 5 BTVG:** „2. wenn die Sicherungspflicht nach § 7 Abs. 6 Z 2 erfüllt werden soll, den vorgesehenen Wortlaut der
  Vereinbarung mit dem Kreditinstitut; 3. wenn die Sicherungspflicht nach § 7 Abs. 6 Z 3 erfüllt werden soll, den vorgesehenen Wortlaut
  der Bescheinigung nach § 7 Abs. 6 Z 3 lit. c; 4. wenn die Sicherungspflicht schuldrechtlich (§ 8) ohne Bestellung eines Treuhänders
  erfüllt werden soll, den vorgesehenen Wortlaut der ihm auszustellenden Sicherheit; 5. wenn die Sicherungspflicht des Bauträgers durch
  grundbücherliche Sicherstellung (§§ 9 und 10) erfüllt werden soll, gegebenenfalls den vorgesehenen Wortlaut der Zusatzsicherheit nach
  § 9 Abs. 4.“
* **§ 3 Abs 4 KSchG:** „Die Erklärung des Rücktritts ist an keine bestimmte Form gebunden. Die Rücktrittsfrist ist gewahrt, wenn die
  Rücktrittserklärung innerhalb der Frist abgesendet wird.“
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen,
  daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der
  Fristenlauf beginnt.“

Tage sind ganze Zahlen relativ zum Tag, an dem der Vertrag zustande kommt (Tag 0); negative Tage liegen davor. Für Abs 3 zählen
die Tage ab dem Tag, an dem der Erwerber vom Unterbleiben der Förderung erfährt (Tag 0).

## Rechtsprechung

Abgefragt: `ris.py judikatur "BTVG §5"` beim OGH (`Justiz`), 11. 12. 2026, ein Treffer: **OGH RS0119293** (6 Ob 85/04z,
ECLI:AT:OGH0002:2004:RS0119293): »Das Vorliegen der Rücktrittsvoraussetzungen hat der Erwerber zu behaupten und zu beweisen.« Das ist eine Beweislastregel; das Modell nimmt die Tatsachen (Tag der Information, Tag der Erklärung) als festgestellt und bildet die Beweislast nicht ab. Der Volltext (26. 8. 2004) begründet sie mit dem Vergleich zu § 3 KSchG (`ECLI:AT:OGH0002:2004:0060OB00085.04Z.0826.000`): »Anders als § 3 KSchG
normiert § 5 BTVG in seinem Abs 1 nur einen Grundtatbestand für das Rücktrittsrecht und sieht keine Ausnahme für den Ausschluss
des Rücktrittsrechtes vor.« Zu den Fristen selbst fand die Abfrage keinen Rechtssatz; die Suche der RIS-Webseite (Justiz, Norm
`BTVG §5`, Rechtssätze und Entscheidungstexte, 11. 12. 2026) ergab ebenfalls nur RS0119293.

VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum Suchwort ‚BTVG‘; Entscheidungstexte: VfGH 0, VwGH 9 (eine mit BTVG-Normen,
Ra 2018/04/0175 zu § 2; die übrigen nicht gelesen).

Zu § 903 Satz 3 ABGB (Fristende an einem freien Tag, siehe Lesarten): **OGH RS0017537** (4 Ob 546/92 u. a.,
ECLI:AT:OGH0002:1992:RS0017537): »§ 903 Satz 3 ABGB (in Verbindung mit Fristenablauf - HemmungsG BGBl 1961/37) bezieht sich
gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art).« Beisatz T1 (9 ObA 44/08y): „Nach
einhelliger Rechtsprechung gilt § 903 dritter Satz ABGB, soferne gesetzlich nicht anderes bestimmt ist, für alle
materiellrechtlichen Fristen, somit auch für einseitige Rechtsgeschäfte und Erklärungen, wie Setzung einer Rücktrittsfrist.“
Dass das auch für die gesetzliche Frist des § 5 Abs 2 und 3 gilt, ist eine Anwendung; eine Entscheidung zum BTVG fand sich nicht.
Auch RS0017546 (in `GlBG/Fristen.lean`: § 903 Satz 3 ABGB gelte »nur für rechtsgeschäftliche Fristen oder Termine«) ist nach den RIS-Angaben überholt
(das RIS führt die Entscheidungen seit 2 Ob 15/65 als ‚gegenteilig‘, siehe `Grundlagen.Fristende`) und schließt eine gesetzliche Rücktrittsfrist nicht aus.

## Lesarten

* **Fristberechnung:** Das BTVG sagt nicht, wie die 14 Tage und sechs Wochen zu zählen sind. Das Modell wendet § 902 ABGB an:
  der Tag des Ereignisses zählt nicht, die 14-Tage-Frist endet am Tag `Beginn + 14`, die Sechs-Wochen-Frist am Tag 42 (gleicher
  Wochentag sechs Wochen später, § 902 Abs 2 ABGB). Gegenlesart: „beginnt mit dem Tag, an dem“ könnte eine Festsetzung im Sinn von „vorbehaltlich anderer Festsetzung“ in
  § 902 Abs 1 ABGB sein, dann zählte der Tag des Erhalts mit und die Frist endete einen Tag früher (`Beginn + 13`). Das Modell
  folgt der für den Erwerber günstigeren Zählung nach § 902 ABGB; Rechtsprechung dazu fand die Abfrage nicht.
* **Fristende an einem freien Tag:** Fällt das Ende auf einen Sonntag oder Feiertag, tritt nach § 903 Satz 3 ABGB der nächste
  Werktag an seine Stelle; das Fristenablauf-Hemmungsgesetz (Samstag und Karfreitag; Wortlaut und
  Rechtsprechung dazu in `GlBG/Fristen.lean`) ist seit 1. 1. 2012 aufgehoben. Art 5 des Fristenübereinkommens (BGBl. Nr. 254/1983) nennt Samstag und
  notifizierte Feiertage (der Karfreitag ist notifiziert, seit 2019 aber kein Feiertag nach dem ARG: offen, Issue #832); das Modell wendet dessen Wortlaut als
  Voreinstellung des Zivilrechts an (`Grundlagen/Fristende.lean`, `Regel.zivilrecht`; eine Entscheidung zum BTVG fand sich nicht). **Ohne Kalender** (`pruefen`) kennt das
  Modell keine Wochentage (die Tage zählen ab dem Vertragsschluss) und weiß deshalb nicht, ob das Ende auf einen freien Tag fällt; es gibt für die ersten vier
  Tage nach dem rechnerischen Ende kein Ergebnis aus (`Ergebnis.offen`: der Kalender ist unbekannt, nicht die Rechtslage) und erst danach `verspaetet` (`verschiebungHoechstens`).
  Vier Tage sind die längste Folge von Tagen, die Samstag, Sonntag, Feiertag nach § 7 Abs 2 ARG oder Karfreitag sind
  (Karfreitag bis Ostermontag; 25. bis 28. Dezember, wenn der 25. ein Donnerstag ist; 23. bis 26. Dezember, wenn der 25. ein
  Montag ist); das ist nachgerechnet für die Jahre
  2000 bis 2399, nicht in Lean bewiesen. **Mit Kalender** (`pruefenKalender`, der Vertragsschluss als Tageszahl) entscheidet das Modell nach Art 5: Ein Ende am Samstag
  rückt auf den Montag, nur ein Ende am Karfreitag bleibt wegen der offenen Notifikation offen. Dass § 903 Satz 3 ABGB
  auch für Verjährungsfristen gilt, sagt RS0017550 (die ältere Linie RS0017546 ist nach den RIS-Angaben überholt, siehe die
  Spannung in `GlBG/Fristen.lean` und `Grundlagen.Fristende`); dass das auch für die Ausschlussfrist und das Erlöschen nach sechs Wochen gilt, ist eine Folgerung, eine Entscheidung dazu fand sich nicht. Art 5 braucht diese Frage nicht, wenn das Übereinkommen anwendbar ist.
* **„eine Woche vor Abgabe“ (Abs 1):** Eine Information, die genau sieben Tage vor der Vertragserklärung einlangt, gilt als
  rechtzeitig (`vorlauf_grenze`).
* **Erklärungstag:** Nach § 5 Abs 4 gilt § 3 Abs 4 KSchG sinngemäß: Der Tag `tag` ist der Tag der Absendung (`erklaerung`).

## Befunde

* **Spätestens nach sechs Wochen ist Schluss** (`nie_nach_sechs_wochen`): Für jede Lage der Information ist ein Rücktritt nach
  Abs 1 und 2 nach Tag 42 nie sicher rechtzeitig, auch wenn der Erwerber nie belehrt wurde (`ohne_info_sechs_wochen`); nach
  Tag 46 ist er verspätet, wenn das Recht überhaupt bestand (`nie_nach_tag_46`). Dazwischen hängt es davon ab, ob sich das Ende von einem freien Tag
  verschiebt (siehe Lesarten); mit Kalender entscheidet `pruefenKalender` (`kalender_grenze_samstag`).
* **Die 14 Tage laufen frühestens ab Vertragsschluss** (`info_vor_vertrag_wie_bei_vertrag`): Ist die Information zwar vor dem
  Vertrag, aber zu spät (weniger als eine Woche vor der Erklärung) gekommen, endet die Frist rechnerisch an Tag 14, wie bei
  einer Information am Tag des Vertragsschlusses (`frist_grenze`).
* **Ab Tag 29 schneidet die Sechs-Wochen-Grenze die 14 Tage ab** (`kappe_ab_tag_28`, `kappe_grenze`): Ab einer Information an
  Tag 28 endet die Frist immer an Tag 42; an Tag 28 sind das noch genau 14 Tage, ab Tag 29 weniger (an Tag 35: sieben Tage,
  `spaete_info_sieben_tage`). Das Ende der Frist rückt durch eine spätere Information nie nach vorn
  (`spaetere_info_nie_kuerzer`); die verbleibende Dauer kann aber schrumpfen (Information an Tag 20: 14 Tage, an Tag 35: 7).
* **Wohnbauförderung (Abs 3):** gleicher Aufbau, aber gezählt ab der Information über das Unterbleiben der Förderung
  (`foerderung_grenze`, `foerderung_nie_nach_sechs_wochen`). Eine Belehrung vor dieser Information zählt nach dem Wortlaut
  („gleichzeitig oder nachher“) nicht; das Modell zählt den Tag der Belehrung deshalb ab Tag 0 der Information (eine frühere
  Belehrung ist nicht einzugeben).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `alleMitteilungen`: 7 gültige Mutanten, alle getötet.

## Nicht modelliert

* Ob die Wohnbauförderung „von den Parteien dem Vertrag zugrunde gelegt“ war (§ 5 Abs 3): Tatsache, Eingabe
  zugrundeGelegt; wie sie festzustellen ist, ist nicht modelliert.
* Ob eine Angabe inhaltlich genügt (§ 4, `BTVG.Vertrag`): Welche Angaben nötig sind, rechnet `mitteilungVollstaendig`; Eingabe
  ist, wann die vollständige Information einlangte (vorlaufTage, gezählt vor der Vertragserklärung) und an welchem Tag Information und Belehrung beide schriftlich
  vorlagen (infoTag, gezählt ab dem Zustandekommen des Vertrags).
* Der Kalender in `pruefen` (welcher Tag ein Samstag, Sonntag oder Feiertag ist; mit Kalender: `pruefenKalender`), die Form der
  Erklärung (§ 3 Abs 4 KSchG: keine).
* Folgen des Rücktritts, andere Aufhebungsrechte (Abs 4 Satz 3).
* Das vertragliche Rücktrittsrecht des Bauträgers (§ 6, `BTVG.Vertrag`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 BTVG, § 3 Abs 4 KSchG, § 902 ABGB | `nie_nach_sechs_wochen`, `kappe_ab_tag_28`, `spaetere_info_nie_kuerzer`, `nie_nach_tag_46`, `foerderung_nie_nach_sechs_wochen`

namespace AustrianLawLean.BTVG.Ruecktritt

open Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung eines Rücktritts. -/
inductive Ergebnis where
  /-- Kein gesetzliches Rücktrittsrecht nach dieser Bestimmung. -/
  | keinRecht
  /-- Der Rücktritt ist rechtzeitig erklärt. -/
  | rechtzeitig
  /-- Das Rücktrittsrecht bestand, ist aber erloschen oder die Frist ist abgelaufen. -/
  | verspaetet
  /-- Das Modell entscheidet nicht: eine Wertung ist offen, oder der Tag liegt bis zu vier Tage nach dem rechnerischen Ende,
      das sich von einem freien Tag verschoben haben könnte, weil `pruefen` den Kalender nicht kennt (siehe Kopf, Lesarten);
      mit Kalender (`pruefenKalender`) bleibt es nur beim Karfreitag offen. -/
  | offen
  deriving DecidableEq, Repr

/-! ## § 5 Abs 1 und 2: fehlende Information vor der Vertragserklärung -/

/-- § 5 Abs 1: Das Rücktrittsrecht entsteht, wenn die Information nicht „spätestens eine Woche vor Abgabe der
    Vertragserklärung“ schriftlich vorlag. vorlaufTage: so viele Tage vor der Vertragserklärung lag die vollständige
    Information schriftlich vor; `none`: gar nicht vor der Erklärung.
    @key 10003474/p5/abs1/satz1 -/
def rechtEntsteht : Option Nat → Bool
  | none => true
  | some v => decide (v < 7)

/-- § 5 Abs 1 (Lesart „eine Woche“ = sieben Tage): sieben Tage vorher reicht, sechs nicht. -/
theorem vorlauf_grenze : rechtEntsteht (some 7) = false ∧ rechtEntsteht (some 6) = true ∧ rechtEntsteht none = true := by
  decide

/-- § 5 Abs 2 Satz 2: Beginn der Frist am Tag, an dem Information und Belehrung schriftlich einlangen, „frühestens jedoch mit
    dem Zustandekommen des Vertrags“ (Tag 0).
    @key 10003474/p5/abs2/satz2 -/
def fristbeginn (infoTag : Int) : Int := max infoTag 0

/-- § 5 Abs 2 mit § 902 ABGB (Lesart): letzter Tag für den Rücktritt. 14 Tage ab dem Beginn, aber höchstens Tag 42 („erlischt
    spätestens sechs Wochen nach dem Zustandekommen“). Ohne Information und Belehrung (`none`) beginnt die 14-Tage-Frist nie,
    es bleibt die Grenze von Tag 42.
    @key 10003474/p5/abs2/satz3 -/
def letzterTag : Option Int → Int
  | none => 42
  | some i => min (fristbeginn i + 14) 42

/-- Um höchstens so viele Tage kann sich ein Fristende verschieben, das auf einen Samstag, Sonntag,
    Feiertag oder Karfreitag fällt (längste Folge solcher Tage: vier; siehe Kopf). Gilt nur für `pruefen` ohne Kalender. -/
def verschiebungHoechstens : Nat := 4

/-- § 5 Abs 1 und 2: Prüfung eines Rücktritts am Tag `tag` (negativ: vor dem Zustandekommen, dann „bis zum Zustandekommen“
    jedenfalls möglich), **ohne Kalender**. Bis zum rechnerischen Ende `rechtzeitig`, in den vier Tagen danach `offen` (das Ende könnte
    auf einen freien Tag fallen und verschoben sein, der Kalender ist unbekannt), danach `verspaetet`. Mit Kalender: `pruefenKalender`.
    @key 10003474/p5/abs2/satz1 -/
def pruefen (vorlaufTage : Option Nat) (infoTag : Option Int) (tag : Int) : Ergebnis :=
  if !rechtEntsteht vorlaufTage then .keinRecht
  else if tag ≤ letzterTag infoTag then .rechtzeitig
  else if tag ≤ letzterTag infoTag + verschiebungHoechstens then .offen
  else .verspaetet

/-- § 5 Abs 2: Information zwei Tage vor der Vertragserklärung (zu spät, das Recht entsteht), Information und Belehrung
    schriftlich am Tag des Vertragsschlusses: Tag 14 ist rechtzeitig; Tag 15 bis 18 hängt davon ab, ob Tag 14
    ein freier Tag ist (`offen`); Tag 19 ist verspätet. -/
theorem frist_grenze :
    pruefen (some 2) (some 0) 14 = .rechtzeitig ∧ pruefen (some 2) (some 0) 15 = .offen ∧
    pruefen (some 2) (some 0) 18 = .offen ∧ pruefen (some 2) (some 0) 19 = .verspaetet := by decide

/-- § 5 Abs 1 und 2: Prüfung eines Rücktritts am Tag `tag` **mit Kalender**. schluss ist die Tageszahl des Vertragsschlusses (Tag 0, `Grundlagen.Datum.toTag`), ‚w‘ die Wertung zur
    Notifikation des Karfreitags. Das rechnerische Ende (`letzterTag`) rückt nach Art 5 des Fristenübereinkommens auf den nächsten Werktag, wenn es auf einen Samstag, Sonntag, Feiertag
    nach § 7 Abs 2 ARG oder (nach der Wertung) den Karfreitag fällt (`Grundlagen.Fristende.Regel.zivilrecht`, `argKalender`): `rechtzeitig`, `verspaetet`, und nur `offen`, wenn es
    vom Karfreitag abhängt und ‚w‘ offen ist. -/
def pruefenKalender (w : Wertung) (schluss : Nat) (vorlaufTage : Option Nat) (infoTag : Option Int) (tag : Int) : Ergebnis :=
  if !rechtEntsteht vorlaufTage then .keinRecht
  else if tag ≤ letzterTag infoTag then .rechtzeitig
  else
    match (Grundlagen.Fristende.Regel.zivilrecht.ende (Grundlagen.Fristende.argKalender w) (schluss + (letzterTag infoTag).toNat)).rechtzeitig
        (schluss + tag.toNat) with
    | .ja => .rechtzeitig
    | .nein => .verspaetet
    | .offen => .offen

/-- § 5 Abs 1: Wurde rechtzeitig vorher mitgeteilt, gibt es auch mit Kalender kein Recht. -/
theorem kalender_ohne_recht : pruefenKalender .offen 0 (some 7) (some 0) 3 = .keinRecht := by decide

/-- **Mit Kalender sicher rechtzeitig, wenn es ohne Kalender sicher rechtzeitig ist:** Das Ende rückt nie nach vorn (für alle Eingaben und Wertungen). -/
theorem kalender_behaelt_rechtzeitig (w : Wertung) (schluss : Nat) (v : Option Nat) (i : Option Int) (t : Int)
    (h : pruefen v i t = .rechtzeitig) : pruefenKalender w schluss v i t = .rechtzeitig := by
  unfold pruefen at h
  unfold pruefenKalender
  split at h
  · cases h
  · rename_i hr
    split at h
    · rename_i ht; simp [hr, ht]
    · split at h <;> cases h

/-- **Samstag als Fristende, beidseitig, mit Kalender (Art 5):** Information und Belehrung am Tag des Vertragsschlusses (zu spät, das Recht entsteht), Vertragsschluss am Samstag,
    10. Juli 2027: Tag 14 ist Samstag, 24. Juli; das Ende rückt auf Montag, 26. Juli (Tag 16). Tag 14 bis 16 rechtzeitig, Tag 17 verspätet (ohne Kalender: Tag 15 bis 18 offen,
    `frist_grenze`). Ein Vertragsschluss am Montag, 12. Juli 2027: Tag 14 ist Montag, 26. Juli, Tag 15 verspätet. -/
theorem kalender_grenze_samstag :
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 7, 10⟩) (some 2) (some 0) 14 = .rechtzeitig ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 7, 10⟩) (some 2) (some 0) 15 = .rechtzeitig ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 7, 10⟩) (some 2) (some 0) 16 = .rechtzeitig ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 7, 10⟩) (some 2) (some 0) 17 = .verspaetet ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 7, 12⟩) (some 2) (some 0) 14 = .rechtzeitig ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 7, 12⟩) (some 2) (some 0) 15 = .verspaetet := by decide

/-- **Karfreitag als Fristende, mit Kalender (Issue #832):** Vertragsschluss am Freitag, 12. März 2027, Information und Belehrung am selben Tag: Tag 14 ist der Karfreitag, 26. März. Bei
    offener Notifikation ist Tag 14 rechtzeitig, Tag 15 bis 18 (Samstag, Sonntag, Ostermontag, Dienstag, 30. März) `offen`, Tag 19 verspätet; gilt die Notifikation, ist Tag 18 rechtzeitig, gilt sie nicht,
    schon Tag 15 verspätet. -/
theorem kalender_grenze_karfreitag :
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 3, 12⟩) (some 2) (some 0) 14 = .rechtzeitig ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 3, 12⟩) (some 2) (some 0) 15 = .offen ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 3, 12⟩) (some 2) (some 0) 18 = .offen ∧
    pruefenKalender .offen (Grundlagen.Datum.toTag ⟨2027, 3, 12⟩) (some 2) (some 0) 19 = .verspaetet ∧
    pruefenKalender .ja (Grundlagen.Datum.toTag ⟨2027, 3, 12⟩) (some 2) (some 0) 18 = .rechtzeitig ∧
    pruefenKalender .nein (Grundlagen.Datum.toTag ⟨2027, 3, 12⟩) (some 2) (some 0) 15 = .verspaetet := by decide

/-- § 5 Abs 1: Lag die Information eine Woche vorher vor, gibt es kein Rücktrittsrecht nach § 5 Abs 1. -/
theorem kein_recht_bei_rechtzeitiger_information : pruefen (some 7) (some (-7)) 3 = .keinRecht := by decide

/-- § 5 Abs 2 Satz 1: Vor dem Zustandekommen ist der Rücktritt immer rechtzeitig, wenn das Recht besteht (für alle Tage). -/
theorem vor_zustandekommen_rechtzeitig (v : Option Nat) (i : Option Int) (t : Int) (hv : rechtEntsteht v = true)
    (ht : t ≤ 0) : pruefen v i t = .rechtzeitig := by
  have : t ≤ letzterTag i := by
    cases i with
    | none => simp [letzterTag]; omega
    | some i => simp [letzterTag, fristbeginn]; omega
  simp [pruefen, hv, this]

/-- Beispiel zu `vor_zustandekommen_rechtzeitig`: vier Tage Vorlauf, Information nie, Rücktritt am Tag des Vertragsschlusses. -/
example : pruefen (some 4) none 0 = .rechtzeitig := vor_zustandekommen_rechtzeitig (some 4) none 0 (by decide) (by decide)

/-- § 5 Abs 2 Satz 2 („frühestens jedoch“): Eine Information vor dem Vertrag wirkt wie eine bei Vertragsschluss, für alle
    Tage davor. -/
theorem info_vor_vertrag_wie_bei_vertrag (i : Int) (h : i ≤ 0) : letzterTag (some i) = letzterTag (some 0) := by
  simp [letzterTag, fristbeginn]; omega

/-- Beispiel zu `info_vor_vertrag_wie_bei_vertrag`: Information drei Tage vor dem Vertrag, Ende wie bei Information am Tag des
    Vertrags (Tag 14). -/
example : letzterTag (some (-3)) = letzterTag (some 0) := info_vor_vertrag_wie_bei_vertrag (-3) (by decide)

/-- **Befund:** § 5 Abs 2 Satz 3: Ein Rücktritt nach Abs 1 und 2 ist im Modell nur bis Tag 42 rechtzeitig, für alle Eingaben
    (danach offen, verspätet oder kein Recht). Ausgewiesen: folgt unmittelbar aus der Kappung in `letzterTag`. -/
theorem nie_nach_sechs_wochen (v : Option Nat) (i : Option Int) (t : Int) (h : pruefen v i t = .rechtzeitig) : t ≤ 42 := by
  have hl : letzterTag i ≤ 42 := by
    cases i with
    | none => simp [letzterTag]
    | some i => simp [letzterTag]; omega
  unfold pruefen at h
  split at h
  · cases h
  · split at h
    · omega
    · split at h <;> cases h

/-- Beispiel zu `nie_nach_sechs_wochen`: Information an Tag 30, ein Rücktritt an Tag 43 ist nicht rechtzeitig. -/
example : pruefen none (some 30) 43 ≠ .rechtzeitig := fun h => absurd (nie_nach_sechs_wochen none (some 30) 43 h) (by decide)

/-- **Befund:** Nach Tag 46 (sechs Wochen und die längste mögliche Verschiebung) ist ein Rücktritt nach Abs 1 und 2 nie
    rechtzeitig und nie offen, für alle Eingaben: Entweder gab es kein Recht, oder er ist verspätet. Ausgewiesen: folgt aus der
    Kappung in `letzterTag` und `verschiebungHoechstens`. -/
theorem nie_nach_tag_46 (v : Option Nat) (i : Option Int) (t : Int) (ht : 46 < t) :
    pruefen v i t = .keinRecht ∨ pruefen v i t = .verspaetet := by
  have hl : letzterTag i ≤ 42 := by
    cases i with
    | none => simp [letzterTag]
    | some i => simp [letzterTag]; omega
  unfold pruefen
  split
  · exact Or.inl rfl
  · have h1 : ¬ t ≤ letzterTag i := by omega
    have h2 : ¬ t ≤ letzterTag i + (verschiebungHoechstens : Int) := by simp [verschiebungHoechstens]; omega
    simp [h1, h2]

/-- Beispiel zu `nie_nach_tag_46`: ohne Information, Rücktritt an Tag 47. -/
example : pruefen none none 47 = .keinRecht ∨ pruefen none none 47 = .verspaetet := nie_nach_tag_46 none none 47 (by decide)

/-- § 5 Abs 2 Satz 3: Ohne Information und Belehrung bleibt das Recht bis Tag 42; Tag 43 bis 46 hängt vom Kalender ab, an
    Tag 47 ist es jedenfalls erloschen. -/
theorem ohne_info_sechs_wochen :
    pruefen none none 42 = .rechtzeitig ∧ pruefen none none 43 = .offen ∧ pruefen none none 46 = .offen ∧
    pruefen none none 47 = .verspaetet := by decide

/-- **Befund (ausgewiesen: folgt unmittelbar aus `letzterTag`):** Ab einer Information an Tag 28 endet die Frist immer an Tag 42 (für alle späteren Tage); an Tag 28 sind das
    noch genau 14 Tage, ab Tag 29 werden sie gekürzt. -/
theorem kappe_ab_tag_28 (i : Int) (h : 28 ≤ i) : letzterTag (some i) = 42 := by
  simp [letzterTag, fristbeginn]; omega

/-- Beispiel zu `kappe_ab_tag_28`: Information an Tag 40, das rechnerische Ende bleibt Tag 42. -/
example : letzterTag (some 40) = 42 := kappe_ab_tag_28 40 (by decide)

/-- Grenzen an Tag 27 und 28: An Tag 27 informiert, endet die Frist an Tag 41 (volle 14 Tage), an Tag 28 an Tag 42. -/
theorem kappe_grenze : letzterTag (some 27) = 41 ∧ letzterTag (some 28) = 42 ∧ letzterTag (some 29) = 42 := by decide

/-- An Tag 35 informiert: noch sieben Tage, Tag 42 rechtzeitig, Tag 43 offen (Kalender), Tag 47 verspätet. -/
theorem spaete_info_sieben_tage :
    pruefen none (some 35) 42 = .rechtzeitig ∧ pruefen none (some 35) 43 = .offen ∧
    pruefen none (some 35) 47 = .verspaetet := by decide

/-- **Befund (ausgewiesen: folgt unmittelbar aus `letzterTag`):** Das Ende der Frist rückt durch eine spätere Information nie
    nach vorn (für alle Tage). Die verbleibende Dauer ab
    der Information kann trotzdem kürzer werden (`spaete_info_sieben_tage`). -/
theorem spaetere_info_nie_kuerzer (i i' : Int) (h : i ≤ i') : letzterTag (some i) ≤ letzterTag (some i') := by
  simp [letzterTag, fristbeginn]; omega

/-- Beispiel zu `spaetere_info_nie_kuerzer`: Information an Tag 20 (Ende Tag 34) und an Tag 35 (Ende Tag 42). -/
example : letzterTag (some 20) ≤ letzterTag (some 35) := spaetere_info_nie_kuerzer 20 35 (by decide)

/-! ## § 5 Abs 3: Wohnbauförderung bleibt aus -/

/-- § 5 Abs 3 mit § 902 ABGB (Lesart): letzter Tag, gezählt ab der Information über das Unterbleiben der Förderung (Tag 0).
    belehrungTag: Tag der schriftlichen Belehrung, „gleichzeitig oder nachher“ (also ab Tag 0); `none`: keine. -/
def letzterTagFoerderung : Option Nat → Nat
  | none => 42
  | some b => min (b + 14) 42

/-- § 5 Abs 3 Satz 1: Rücktritt, wenn eine „von den Parteien dem Vertrag zugrunde gelegte“ Förderung (zugrundeGelegt,
    Tatsache) „ganz oder in erheblichem Ausmaß aus nicht bei ihm gelegenen Gründen nicht gewährt wird“. Die beiden letzten Teile
    sind Wertungen: `erheblich` (bei völligem Ausbleiben `ja`) und nichtBeimErwerber.
    @key 10003474/p5/abs3/satz1-4 -/
def pruefenFoerderung (zugrundeGelegt : Bool) (erheblich nichtBeimErwerber : Wertung) (belehrungTag : Option Nat)
    (tag : Nat) : Ergebnis :=
  if !zugrundeGelegt then .keinRecht else
  match Grundlagen.Wertung.Wertung.und erheblich nichtBeimErwerber with
  | .nein => .keinRecht
  | .offen => .offen
  | .ja =>
    if tag ≤ letzterTagFoerderung belehrungTag then .rechtzeitig
    else if tag ≤ letzterTagFoerderung belehrungTag + verschiebungHoechstens then .offen
    else .verspaetet

/-- § 5 Abs 3 Satz 4: Ohne Belehrung erlischt das Recht sechs Wochen nach der Information. -/
theorem foerderung_ohne_belehrung_sechs_wochen : letzterTagFoerderung none = 42 := by decide

/-- § 5 Abs 3: Belehrung mit der Information (Tag 0): Tag 14 rechtzeitig, Tag 15 offen (Kalender), Tag 19 verspätet;
    Belehrung an Tag 30: Tag 42 rechtzeitig, Tag 46 offen, Tag 47 verspätet; die übrigen Ausgänge. -/
theorem foerderung_grenze :
    pruefenFoerderung true .ja .ja (some 0) 14 = .rechtzeitig ∧ pruefenFoerderung true .ja .ja (some 0) 15 = .offen ∧
    pruefenFoerderung true .ja .ja (some 0) 19 = .verspaetet ∧
    pruefenFoerderung true .ja .ja (some 30) 42 = .rechtzeitig ∧ pruefenFoerderung true .ja .ja (some 30) 46 = .offen ∧
    pruefenFoerderung true .ja .ja (some 30) 47 = .verspaetet ∧
    pruefenFoerderung true .ja .nein (some 0) 3 = .keinRecht ∧ pruefenFoerderung true .offen .ja (some 0) 3 = .offen ∧
    pruefenFoerderung false .ja .ja (some 0) 3 = .keinRecht := by decide

/-- § 5 Abs 3 Satz 4: Auch nach Abs 3 ist ein Rücktritt nach Tag 42 nie rechtzeitig, für alle Eingaben. -/
theorem foerderung_nie_nach_sechs_wochen (z : Bool) (e n : Wertung) (b : Option Nat) (t : Nat)
    (h : pruefenFoerderung z e n b t = .rechtzeitig) : t ≤ 42 := by
  have hl : letzterTagFoerderung b ≤ 42 := by
    cases b with
    | none => simp [letzterTagFoerderung]
    | some b => simp [letzterTagFoerderung]; omega
  unfold pruefenFoerderung at h
  split at h
  · cases h
  split at h
  · cases h
  · cases h
  · split at h
    · omega
    · split at h <;> cases h

/-- Beispiel zu `foerderung_nie_nach_sechs_wochen`: Belehrung an Tag 30, ein Rücktritt an Tag 43 ist nicht rechtzeitig. -/
example : pruefenFoerderung true .ja .ja (some 30) 43 ≠ .rechtzeitig :=
  fun h => absurd (foerderung_nie_nach_sechs_wochen true .ja .ja (some 30) 43 h) (by decide)

/-! ## Was mitzuteilen ist (§ 5 Abs 1 Z 1 bis 5) -/

/-- § 5 Abs 1 Z 1 bis 5: die Mitteilungen vor der Vertragserklärung. -/
inductive Mitteilung where
  /-- Z 1: der vorgesehene Vertragsinhalt (§ 4). -/
  | vertragsinhalt
  /-- Z 2: der Wortlaut der Vereinbarung mit dem Kreditinstitut (§ 7 Abs 6 Z 2). -/
  | kreditinstitutVereinbarung
  /-- Z 3: der Wortlaut der Bescheinigung nach § 7 Abs 6 Z 3 lit c. -/
  | bescheinigungWortlaut
  /-- Z 4: der Wortlaut der auszustellenden Sicherheit (schuldrechtlich ohne Treuhänder). -/
  | sicherheitWortlaut
  /-- Z 5: gegebenenfalls der Wortlaut der Zusatzsicherheit nach § 9 Abs 4. -/
  | zusatzsicherheitWortlaut
  deriving DecidableEq, Repr

/-- Wie die Sicherungspflicht erfüllt werden soll. -/
structure Sicherungsplan where
  /-- § 7 Abs 6 Z 2: Treuhandkonto beim Kreditinstitut. -/
  treuhandkonto : Bool
  /-- § 7 Abs 6 Z 3: Förderungsmodell. -/
  foerderungsmodell : Bool
  /-- § 8 ohne Bestellung eines Treuhänders. -/
  schuldrechtlichOhneTreuhaender : Bool
  /-- §§ 9 und 10 mit Zusatzsicherheit nach § 9 Abs 4 („gegebenenfalls“). -/
  grundbuchMitZusatzsicherheit : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Ist diese Mitteilung nach dem Sicherungsplan nötig?
    @key 10003474/p5/abs1/z1-5 -/
def mitteilungNoetig (p : Sicherungsplan) : Mitteilung → Bool
  | .vertragsinhalt => true
  | .kreditinstitutVereinbarung => p.treuhandkonto
  | .bescheinigungWortlaut => p.foerderungsmodell
  | .sicherheitWortlaut => p.schuldrechtlichOhneTreuhaender
  | .zusatzsicherheitWortlaut => p.grundbuchMitZusatzsicherheit

/-- Alle Mitteilungen. -/
def alleMitteilungen : List Mitteilung :=
  [.vertragsinhalt, .kreditinstitutVereinbarung, .bescheinigungWortlaut, .sicherheitWortlaut, .zusatzsicherheitWortlaut]

/-- § 5 Abs 1: Sind alle nötigen Mitteilungen erfolgt? -/
def mitteilungVollstaendig (p : Sicherungsplan) (erfolgt : List Mitteilung) : Bool :=
  alleMitteilungen.all fun m => !mitteilungNoetig p m || erfolgt.contains m

/-- § 5 Abs 1 Z 1 bis 5: Festhalten der Liste (kein Rechtssatz): die fünf Mitteilungen. -/
theorem alle_fuenf_mitteilungen :
    alleMitteilungen = [.vertragsinhalt, .kreditinstitutVereinbarung, .bescheinigungWortlaut, .sicherheitWortlaut,
      .zusatzsicherheitWortlaut] := by decide

/-- § 5 Abs 1: Bei bloßem Grundbuchmodell ohne Zusatzsicherheit genügt der Vertragsinhalt; mit Zusatzsicherheit fehlt ihr Wortlaut; ohne
    Vertragsinhalt ist nie vollständig. -/
theorem mitteilung_je_sicherung :
    mitteilungVollstaendig ⟨false, false, false, false⟩ [.vertragsinhalt] = true ∧
    mitteilungVollstaendig ⟨false, false, false, true⟩ [.vertragsinhalt] = false ∧
    mitteilungVollstaendig ⟨false, false, false, true⟩ [.vertragsinhalt, .zusatzsicherheitWortlaut] = true ∧
    mitteilungVollstaendig ⟨true, false, false, false⟩ [.vertragsinhalt] = false ∧
    mitteilungVollstaendig ⟨false, true, true, false⟩ [.vertragsinhalt, .bescheinigungWortlaut] = false ∧
    mitteilungVollstaendig ⟨false, false, false, false⟩ [] = false := by decide

/-! ## Erklärung (§ 5 Abs 4) und Vertrag mit dem Dritten (Abs 5) -/

/-- An wen der Rücktritt erklärt wird. -/
inductive Adressat where
  | bautraeger
  | treuhaender
  | anderer
  deriving DecidableEq, Repr

/-- § 5 Abs 4 Satz 1 und 2 mit § 3 Abs 4 KSchG: Rücktritt gegenüber Bauträger oder Treuhänder; maßgeblich ist allein der Tag der
    Absendung (der Zugang geht nicht in die Frist ein). `none`: andere Adressaten regelt der Absatz nicht.
    @key 10003474/p5/abs4/satz1
    @key 10003474/p5/abs4/satz2
    @nicht-modelliert 10003474/p5/abs4/satz3: Vorbehalt anderer Aufhebungs- und Änderungsrechte, ohne eigene Rechtsfolge.
    @key 10002462/p3/abs4
    @nicht-modelliert 10002462/p3/abs1: das eigene Rücktrittsrecht des KSchG; hier gilt nur § 3 Abs 4 sinngemäß.
    @nicht-modelliert 10002462/p3/abs2: betrifft das Rücktrittsrecht des KSchG.
    @nicht-modelliert 10002462/p3/abs3: Ausnahmen vom Rücktrittsrecht des KSchG.
    @nicht-modelliert 10002462/p3/abs5: weiteres Rücktrittsrecht des KSchG.
    @key 10001622/p902/abs1
    @key 10001622/p902/abs2
    @nicht-modelliert 10001622/p902/abs3: halbe Monate und Monatsmitte kommen in § 5 nicht vor. -/
def erklaerung (vorlaufTage : Option Nat) (infoTag : Option Int) (an : Adressat) (absendeTag : Int) : Option Ergebnis :=
  match an with
  | .anderer => none
  | _ => some (pruefen vorlaufTage infoTag absendeTag)

/-- § 5 Abs 4: Absendung an Tag 14 rechtzeitig, an Tag 19 nicht; an andere Adressaten nicht geregelt. -/
theorem absendung_genuegt :
    erklaerung (some 2) (some 0) .bautraeger 14 = some .rechtzeitig ∧
    erklaerung (some 2) (some 0) .treuhaender 14 = some .rechtzeitig ∧
    erklaerung (some 2) (some 0) .bautraeger 19 = some .verspaetet ∧
    erklaerung (some 2) (some 0) .anderer 1 = none := by decide

/-- § 5 Abs 5: Erfasst der Rücktritt auch den mit dem Dritten geschlossenen Vertrag? Im Fall des § 2 Abs 4 (Erwerb vom Dritten in
    wirtschaftlicher Einheit, `BTVG.Vertrag.bautraegervertrag`).
    @key 10003474/p5/abs5 -/
def erfasstDrittvertrag (v : BTVG.Vertrag.Vertragslage) : Wertung :=
  if v.rechtVomDritten then BTVG.Vertrag.bautraegervertrag v else .nein

/-- § 5 Abs 5: nur beim Erwerb vom Dritten; die wirtschaftliche Einheit entscheidet, offen bleibt offen. -/
theorem drittvertrag_ausgaenge :
    erfasstDrittvertrag BTVG.Vertrag.musterVertrag = .nein ∧
    erfasstDrittvertrag { BTVG.Vertrag.musterVertrag with rechtVomDritten := true } = .offen ∧
    erfasstDrittvertrag { BTVG.Vertrag.musterVertrag with rechtVomDritten := true, wirtschaftlicheEinheit := .ja } = .ja := by decide

end AustrianLawLean.BTVG.Ruecktritt
