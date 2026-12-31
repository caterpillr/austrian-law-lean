import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Inkrafttreten der Stammfassung und der Novellen ab 2026 (§§ 324, 325 StGB)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0. StGB (Gesetzesnummer `10002296`): § 324 `NOR40281270`, § 325 `NOR40283198`. § 324 steht in der Fassung des Strafrechtsänderungsgesetzes 2026, BGBl. I Nr. 92/2026; § 325 hat seit dem Bundesgesetz BGBl. I Nr. 109/2026 zwei Absätze (Vorfassung `NOR40281279`, die dort den ganzen Inhalt als einen Absatz hatte). Das Stammgesetz selbst ist BGBl. Nr. 60/1974.

§ 324 enthält die Inkrafttretens- und Übergangsregeln der Stammfassung von 1975 (Inkrafttreten, Anstalt für gefährliche Rückfallstäter, Bewährungshelfer für junge Erwachsene), § 325 die Inkrafttretensregel für die Teile, die das Strafrechtsänderungsgesetz 2026 neu fasst. Die Übergangsbestimmungen zum Urteil erster Instanz, zu Antragsdelikten und zur Verjährung (§ 326) stehen im Modul `StGB.UebergangStammfassung`; die Schlussbestimmungen §§ 322, 323, 327, 328 im Modul `StGB.Schlussbestimmungen`.

Zitate:
* **§ 324 Abs. 1 StGB:** „Dieses Bundesgesetz tritt mit dem 1. Jänner 1975 in Kraft.“
* **§ 324 Abs. 2 StGB (Einleitung, Z 1 und Z 2):** „§ 23 und die damit zusammenhängenden Bestimmungen über die Unterbringung in einer Anstalt für gefährliche Rückfallstäter sind auf Taten (§ 23 Abs. 1 Z 1), die vor dem Inkrafttreten dieses Bundesgesetzes begangen worden sind, mit folgender Maßgabe anzuwenden:“ Z 1: „Die Unterbringung in einer Anstalt für gefährliche Rückfallstäter ist nur anzuordnen, wenn zugleich mit den Voraussetzungen nach § 23 auch die Voraussetzungen für die Unterbringung in einem Arbeitshaus nach § 1 Abs. 2 des Arbeitshausgesetzes 1951, BGBl. Nr. 211, vorliegen.“ Z 2: „Die Unterbringung darf nicht länger als fünf Jahre dauern.“
* **§ 324 Abs. 3 StGB:** „Die §§ 50 und 52 Abs. 3 sind bis zum 31. Dezember 1978 auf Personen, die zur Tatzeit zwar das einundzwanzigste, nicht aber das achtundzwanzigste Lebensjahr vollendet haben, mit der Maßgabe anzuwenden, daß diesen Personen ein Bewährungshelfer nur zu bestellen ist, wenn dies aus besonderen Gründen geboten ist, um den Rechtsbrecher von weiteren mit Strafe bedrohten Handlungen abzuhalten. Das Entsprechende gilt bis zum 31. Dezember 1982 für Personen, die zur Tatzeit bereits das achtundzwanzigste Lebensjahr vollendet haben.“
* **§ 324 Abs. 4 StGB:** „Welche Bundesgesetze mit dem Tag des Inkrafttretens dieses Bundesgesetzes aufgehoben oder an die Bestimmungen dieses Bundesgesetzes angepaßt werden, bestimmen besondere Bundesgesetze.“
* **§ 325 Abs 1 StGB:** „§ 33 Abs. 2 und 4, die Überschrift des § 52b, § 64 Abs. 1 Z 4a und 5a, § 90 Abs. 4, § 104a Abs. 3, § 104b samt Überschrift, der 3a. Abschnitt des Besonderen Teils, § 190 Abs. 1a und 1b, § 278 Abs. 2, die Überschrift des fünfundzwanzigsten Abschnitts des Besonderen Teils, § 321c Z 1, § 321f Abs. 1 Z 2, 4 und 5, die Überschrift nach § 321k sowie die §§ 322 bis 328 samt Überschriften in der Fassung des Strafrechtsänderungsgesetzes 2026, BGBl. I Nr. 92/2026 treten mit 1. November 2026 in Kraft.“
* **§ 325 Abs 2 StGB:** „§ 165 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 109/2026 tritt mit dem der Kundmachung folgenden Tag in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026 (`tools/paket_vorbereiten.py`, je Paragraph die ersten zehn Treffer, mit Text): § 324 0 Treffer, § 325 0 Treffer. Die Rechtssätze, die das RIS unter der Norm „StGB § 322“ führt (9 Treffer, alle gespeichert und gelesen), betreffen nach ihrem Inhalt die Übergangsbestimmungen der Stammfassung, also den heutigen § 324 (Gleichklang von Inhalt und Wortlaut: § 23, fünf Jahre, Bewährungshelfer bis 31. Dezember 1982); eine Umnummerierungsvorschrift wurde nicht gelesen (siehe `StGB.Schlussbestimmungen`). Die beiden Rechtssätze zur Berufung (RS0091617, RS0087447) gehören inhaltlich zu § 326 und stehen im Modul `StGB.UebergangStammfassung`. Nicht abgefragt: VwGH und VfGH.

* **Maßnahme nach § 23 bei Taten vor dem Inkrafttreten (OGH RS0090177 `ECLI:AT:OGH0002:1975:RS0090177`, 10Os103/75, 12Os29/76, 1976-05-25):** »Ob bei Anlaßtaten, die vor dem Inkrafttreten des StGB begangen, jedoch erst nach dem 31.12.1974 abgeurteilt wurden, eine Maßnahme nach § 23 StGB angeordnet werden darf, bestimmt sich ausschließlich nach § 322 Abs 1 und 2 StGB (und somit unabhängig von den Vorschriften der §§ 1 und 61 StGB).« Einordnung: Das ist Auslegung (Verhältnis zu den allgemeinen Regeln über das mildere Recht), nicht bloße Wiederholung des Wortlauts. Das Modell prüft die Unterbringung nach Abs. 2 allein und führt keinen Günstigkeitsvergleich (`unterbringung_nur_abs2`).
* **Verweis auf eine außer Kraft getretene Norm (OGH RS0096435 `ECLI:AT:OGH0002:1976:RS0096435`, 12Os29/76, 1976-05-25):** »Daß Z 1 des § 322 Abs 1 StGB auf eine zur Tatzeit geltende, inzwischen aber außer Kraft getretene Norm verweist, schließt seine Gültigkeit und damit Anwendbarkeit keineswegs aus.« Einordnung: Der Verweis auf das Arbeitshausgesetz 1951 macht Z 1 nicht unanwendbar; das Modell nimmt die Voraussetzungen des Arbeitshauses als Eingabe und fragt nicht nach der Geltung des Arbeitshausgesetzes. Die Absatzzählung des Rechtssatzes („Abs 1“) weicht von der heutigen Zählung (Z 1 steht in Abs. 2) ab; das ist eine Wortlautfrage der Zählung, keine inhaltliche Spannung.
* **Probezeit in diesen Fällen höchstens fünf Jahre (OGH RS0087231 `ECLI:AT:OGH0002:1976:RS0087231`, 13Os38/76, 1976-04-06):** »Eine (ausdrückliche) Bestimmung über die Dauer der Probezeit bei Beschlußfassung gemäß § 24 Abs 2 StGB in jenen Fällen, die gemäß Art V Z 1 StVAG erfolgte Einweisungen betreffen und sohin auf (frühere) Arbeitshauseinweisungen zurückgehen, ist dem Gesetz nicht zu entnehmen. Unter Berücksichtigung der aus § 322 Abs 2 Z 2 StGB und Art V Z 2 StVAG erkennbaren Absicht des Gesetzgebers, vor allem aber der (generellen) Regelung des § 1 Abs 2 StGB ergibt sich jedoch, daß in diesen Fällen die aus Anlaß der Beschlußfassung nach § 24 Abs 2 StGB festzusetzende Probezeit zwar nach § 48 Abs 2 StGB zu bestimmen ist, deren Höchstdauer aber die im § 8 Abs 1 ArbHG 1951 mit fünf Jahren limitierte Probezeit nicht übersteigen darf.« Einordnung: Auslegung zur Lücke bei der Probezeit (§ 24 Abs 2, § 48 Abs 2 StGB, nicht in diesem Paket); das Modell führt nur die Höchstdauer der Unterbringung (Z 2), nicht die Probezeit (nicht modelliert).
* **Feststellungsverfahren nach Art V StVAG (OGH RS0087331 `ECLI:AT:OGH0002:1974:RS0087331`, 13Os139/74, 1976-07-01):** »Im Feststellungsverfahren nach Art V StVAG ist die Prüfung der Unterbringungsvoraussetzungen nach § 23 StGB auf den Zeitpunkt der seinerzeitigen, auf Arbeitshausunterbringung (nach § 1 Abs 2 ArbHG) lautenden Anlaßverurteilung abzustellen; nachfolgende Verurteilungen sind nicht zu berücksichtigen (hier: Anlaßverurteilung zu zwanzig Monaten, Nachverurteilung zu zweieinhalb Jahren, keine weitere Anhaltung.« Ebenso (OGH RS0087204 `ECLI:AT:OGH0002:1975:RS0087204`, 9Os52/75, 1975-06-06): »Die gemäß § 2 Abs 2 lit a und c StRegG 1968, BGBl 1968/277, als getilgt geltenden Verurteilungen finden im Feststellungsverfahren gemäß Art V Z 1 StVAG keine Berücksichtigung.« Einordnung: Beide betreffen das Verfahren nach Art V StVAG (Strafvollzugsanpassungsgesetz), nicht den Wortlaut von § 324; nicht modelliert, nur als Quelle.
* **Bewährungshelfer für Achtundzwanzigjährige ab 1. Jänner 1975 (OGH RS0096447 `ECLI:AT:OGH0002:1976:RS0096447`, 9Os164/76, 1976-12-22):** »Der 31.12. 1982 ist der Endpunkt eines Zeitraumes (in dem die Bestellung eines Bewährungshelfers für einen zur Tatzeit bereits achtundzwanzigjährigen besonderer Gründe bedarf), der schon ab 01.01.1975 (nicht erst ab 31.12.1978) läuft.« Ebenso (OGH RS0096442 `ECLI:AT:OGH0002:1976:RS0096442`, 9Os164/76, 1976-12-22): »Schon ab 01.01.1975 (nicht erst ab 31.12.1978) kann für bereits achtundzwanzigjährige Täter eine Bewährungshelfer bestellt werden, bis 31.12.1982 sind jedoch dafür besondere Gründe nötig.« Einordnung: Auslegung von Abs. 3 Satz 2 („bis zum 31. Dezember 1982“ nennt nur das Ende; der Zeitraum beginnt mit dem Inkrafttreten). Das Modell folgt dem (`bewaehrungshelfer_28_ab_1975`).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen und Zählung** (nicht als Spannung geführt):
* Die Rechtssätze zitieren „§ 322 Abs 1 Z 1“ (RS0096435) und „§ 322 Abs 2 Z 2“ (RS0087231) für dieselbe Gliederung; der heutige Wortlaut hat Z 1 und Z 2 im Absatz 2 (Abs. 1 ist das Inkrafttreten). Das Modell folgt dem heutigen Wortlaut.
* Abs. 3 Satz 1 „bis zum 31. Dezember 1978“: Der Wortlaut zählt den Endtag mit (Lesart: „bis zum“ schließt den Tag ein); der Zeitraum beginnt mit dem Inkrafttreten (RS0096447 sagt es ausdrücklich für Satz 2; für Satz 1 ist das Lesart des Modells, weil der Wortlaut „bis zum“ ebenso nur ein Ende nennt).
* Abs. 3 „Lebensjahr vollendet haben“: Das Modell zählt vollendete Lebensjahre zur Tatzeit (Alter 21 bis 27 für Satz 1, ab 28 für Satz 2); die Grenzen 21 und 28 sind Grenzfälle in `bewaehrungshelfer_beispiele`.
* Abs. 2 Z 2 „nicht länger als fünf Jahre“: Das Modell rechnet das Ende der Unterbringung als spätestens fünf Jahre nach ihrem Beginn (`Datum.plusJahre`); der Wortlaut sagt nicht, ob der Endtag mitzählt (Annahme).
* § 325 „treten mit 1. November 2026 in Kraft“: Das Modell liest den Tag als Beginn des Inkrafttretens (Tagesbeginn); vor dem 1. November 2026 sagt § 325 nichts (`none`). § 324 selbst steht unter den Paragraphen, die § 325 nennt: Der Text von § 324 gilt in dieser Fassung ab 1. November 2026, sein Inhalt nennt den 1. Jänner 1975 (`inkraft_zwei_daten`).

## Befunde

* **§ 324 Abs. 1 (`inkraft_stammfassung_beispiele`):** Ab dem 1. Jänner 1975 ist das StGB in Kraft; für frühere Tage sagt der Absatz nichts (`none`).
* **§ 324 Abs. 2 (`unterbringung_beispiele`, `unterbringung_nur_abs2`, `dauer_beispiele`):** Für Taten vor dem 1. Jänner 1975 schließt Z 1 die Unterbringung aus, wenn eine der beiden Voraussetzungen (§ 23 und Arbeitshaus) feststehend fehlt, ist sie nicht ausgeschlossen, wenn beide vorliegen (die Anordnung hängt dann von § 23), und offen, wenn eine offen ist und keine feststehend fehlt. Z 2: höchstens fünf Jahre. Für Taten ab dem 1. Jänner 1975 sagt Abs. 2 nichts.
* **§ 324 Abs. 3 (`bewaehrungshelfer_beispiele`, `bewaehrungshelfer_28_ab_1975`, `bewaehrungshelfer_nach_frist_keine_aussage`):** Besondere Gründe sind für die Bestellung eines Bewährungshelfers nötig: bei Personen von 21 bis 27 Jahren zur Tatzeit bis 31. Dezember 1978, ab 28 Jahren bis 31. Dezember 1982; nach Ablauf und für Jüngere sagt Abs. 3 nichts.
* **§ 325 (`inkraft325_beispiele`, `inkraft325_grenzen`, `inkraft_zwei_daten`, `inkraft325Abs2_grenze`):** Die in Abs 1 genannten Bestimmungen treten am 1. November 2026 in Kraft; § 322 bis § 328 liegen im Bereich, § 321 und § 329 nicht. § 165 Abs 5 in der neuen Fassung gilt seit dem 24. Dezember 2026 (Abs 2; Kundmachung am 23. Dezember 2026).

**Annahmen:** (1) Alle Zeitpunkte sind Kalendertage (`Datum`); die Gültigkeit der Tage wird nicht geprüft. (2) Tage, die der Wortlaut nennt („bis zum 31. Dezember 1978“), zählen mit; „mit 1. November 2026 in Kraft“ heißt Beginn des Tages. (3) Bei `none` sagt das Modell nichts, kein Umkehrschluss. (4) Die Voraussetzungen von § 23 und des Arbeitshauses sind Wertungen des Aufrufers (Voreinstellung `.offen`); die Frage, ob das Arbeitshausgesetz noch gilt, stellt sich nach RS0096435 nicht. (5) Das Alter zur Tatzeit ist in vollendeten Lebensjahren gegeben. (6) Unterbringungsbeginn und -ende sind Kalendertage; ob der Beginn mitzählt, sagt der Wortlaut nicht.

## Nicht modelliert

* @nicht-modelliert p324/abs4: Verweis auf besondere Bundesgesetze (Aufhebung und Anpassung anderer Bundesgesetze); sie sind nicht Teil des StGB.
* Der Inhalt von § 23 (Voraussetzungen der Unterbringung in einer Anstalt für gefährliche Rückfallstäter), von §§ 50 und 52 Abs. 3 (Bewährungshilfe) und des Arbeitshausgesetzes 1951; die Probezeit nach §§ 24, 48 (RS0087231) und das Feststellungsverfahren nach Art V StVAG (RS0087331, RS0087204).
* Der Günstigkeitsvergleich nach §§ 1 und 61 StGB (RS0090177: für die Maßnahme nach § 23 maßgeblich ist Abs. 2 allein); der Inhalt der geänderten Bestimmungen, die § 325 aufzählt (nur Bereich und Zeitpunkt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 324, 325 StGB (Inkrafttreten der Stammfassung am 1. 1. 1975, Unterbringung, Bewährungshelfer 21 bis 27 Jahre), OGH RS0090177 und weitere zum alten § 322 | `inkraft_zwei_daten`, `inkraft325Abs2_grenze`, `dauerZulaessig`, `bewaehrungshelfer`

namespace AustrianLawLean.StGB.InkrafttretenStammfassung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 324 Abs. 1: Das Bundesgesetz tritt mit dem 1. Jänner 1975 in Kraft.
    @key p324/abs1 -/
def inkraftStammfassung : Datum := ⟨1975, 1, 1⟩

/-- § 324 Abs. 1: Ist das StGB am Tag `tag` in Kraft? Ab dem 1. Jänner 1975 `some true`; für frühere Tage sagt der Absatz nichts (`none`).
    @key p324/abs1 -/
def inKraftStammfassung (tag : Datum) : Option Bool :=
  if Datum.le inkraftStammfassung tag then some true else none

/-- **Befund (§ 324 Abs. 1):** Am 1. Jänner 1975 in Kraft; am 31. Dezember 1974 keine Aussage. -/
theorem inkraft_stammfassung_beispiele :
    inKraftStammfassung ⟨1975, 1, 1⟩ = some true ∧ inKraftStammfassung ⟨1974, 12, 31⟩ = none ∧
    inKraftStammfassung ⟨2026, 12, 13⟩ = some true := by
  decide

/-- Das Ergebnis der Prüfung von § 324 Abs. 2 Z 1. -/
inductive Anordnung where
  /-- Z 1 steht der Anordnung der Unterbringung entgegen (eine der beiden Voraussetzungen fehlt). -/
  | ausgeschlossen
  /-- Z 1 steht der Anordnung nicht entgegen; ob sie angeordnet wird, bestimmt § 23 (nicht modelliert). -/
  | nichtAusgeschlossen
  /-- Mindestens eine Wertung ist offen und keine fehlt feststehend. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Tat, für die § 324 Abs. 2 die Unterbringung in einer Anstalt für gefährliche Rückfallstäter regelt (Wertungen haben die Voreinstellung `.offen`). -/
structure Anlasstat where
  /-- Der Tag der Tat. -/
  tatzeit : Datum
  /-- Die Voraussetzungen der Unterbringung nach § 23 liegen vor (Wertung). -/
  voraussetzungenParagraph23 : Wertung := .offen
  /-- Die Voraussetzungen der Unterbringung in einem Arbeitshaus nach § 1 Abs. 2 des Arbeitshausgesetzes 1951 liegen vor (Wertung). -/
  voraussetzungenArbeitshaus : Wertung := .offen
  deriving Repr

/-- § 324 Abs. 2 Z 1: Für Taten, die vor dem Inkrafttreten begangen worden sind, ist die Unterbringung nur anzuordnen, wenn zugleich mit den Voraussetzungen nach § 23 auch die des Arbeitshauses vorliegen; fehlt eine feststehend, ist sie ausgeschlossen. Für Taten ab dem Inkrafttreten regelt Abs. 2 nichts (`none`).
    @key p324/abs2/satz1, p324/abs2/z1 -/
def unterbringung (s : Anlasstat) : Option Anordnung :=
  if Datum.lt s.tatzeit inkraftStammfassung then
    some (match und s.voraussetzungenParagraph23 s.voraussetzungenArbeitshaus with
      | ja => .nichtAusgeschlossen
      | nein => .ausgeschlossen
      | offen => .offen)
  else none

/-- Eine Tat vor dem Inkrafttreten, bei der beide Voraussetzungen vorliegen (Beispiel). -/
def vollAnlasstat : Anlasstat :=
  { tatzeit := ⟨1974, 12, 31⟩, voraussetzungenParagraph23 := .ja, voraussetzungenArbeitshaus := .ja }

/-- **Befund (§ 324 Abs. 2 Z 1):** Beide Voraussetzungen: nicht ausgeschlossen; eine fehlt: ausgeschlossen; eine offen: offen; Tat am 1. Jänner 1975: keine Aussage. -/
theorem unterbringung_beispiele :
    unterbringung vollAnlasstat = some .nichtAusgeschlossen ∧
    unterbringung { vollAnlasstat with voraussetzungenParagraph23 := .nein } = some .ausgeschlossen ∧
    unterbringung { vollAnlasstat with voraussetzungenArbeitshaus := .nein } = some .ausgeschlossen ∧
    unterbringung { vollAnlasstat with voraussetzungenArbeitshaus := .offen } = some .offen ∧
    unterbringung { vollAnlasstat with voraussetzungenParagraph23 := .offen, voraussetzungenArbeitshaus := .nein } = some .ausgeschlossen ∧
    unterbringung { vollAnlasstat with tatzeit := ⟨1975, 1, 1⟩ } = none := by
  decide

/-- **Satz (nur Abs. 2, OGH RS0090177):** Das Ergebnis hängt bei einer Tat vor dem Inkrafttreten nur von den beiden Voraussetzungen ab, nicht vom Tag der Tat: Wird der Tag der Tat durch einen anderen Tag vor dem 1. Jänner 1975 ersetzt, bleibt das Ergebnis gleich. -/
theorem unterbringung_nur_abs2 (s : Anlasstat) (d : Datum) (hs : Datum.lt s.tatzeit inkraftStammfassung = true)
    (hd : Datum.lt d inkraftStammfassung = true) : unterbringung s = unterbringung { s with tatzeit := d } := by
  simp [unterbringung, hs, hd]

/-- Nicht-Leerheit von `unterbringung_nur_abs2`: Zwei Taten an verschiedenen Tagen vor dem Inkrafttreten. -/
example : unterbringung vollAnlasstat = unterbringung { vollAnlasstat with tatzeit := ⟨1970, 6, 1⟩ } := by decide

/-- § 324 Abs. 2 Z 2: Die Unterbringung darf nicht länger als fünf Jahre dauern: Das Ende liegt spätestens fünf Jahre nach dem Beginn (Lesart: der Endtag zählt mit).
    @key p324/abs2/z2 -/
def dauerZulaessig (beginn ende : Datum) : Bool := Datum.le ende (Datum.plusJahre beginn 5)

/-- **Befund (§ 324 Abs. 2 Z 2):** Genau fünf Jahre sind zulässig, fünf Jahre und ein Tag nicht; auch bei einem Schaltjahr am Rand. -/
theorem dauer_beispiele :
    dauerZulaessig ⟨1980, 3, 1⟩ ⟨1985, 3, 1⟩ = true ∧ dauerZulaessig ⟨1980, 3, 1⟩ ⟨1985, 3, 2⟩ = false ∧
    dauerZulaessig ⟨1980, 3, 1⟩ ⟨1984, 12, 31⟩ = true ∧ dauerZulaessig ⟨1976, 2, 29⟩ ⟨1981, 2, 28⟩ = true ∧
    dauerZulaessig ⟨1976, 2, 29⟩ ⟨1981, 3, 1⟩ = false := by
  decide

/-- Die Maßgabe für die Bestellung eines Bewährungshelfers nach § 324 Abs. 3. -/
inductive Bestellung where
  /-- Ein Bewährungshelfer ist nur zu bestellen, wenn dies aus besonderen Gründen geboten ist, um den Rechtsbrecher von weiteren mit Strafe bedrohten Handlungen abzuhalten. -/
  | nurAusBesonderenGruenden
  deriving DecidableEq, Repr

/-- § 324 Abs. 3: Die §§ 50 und 52 Abs. 3 gelten bis zum 31. Dezember 1978 für Personen, die zur Tatzeit das einundzwanzigste, nicht aber das achtundzwanzigste Lebensjahr vollendet haben, mit der Maßgabe, dass ein Bewährungshelfer nur aus besonderen Gründen zu bestellen ist (Satz 1); das Entsprechende gilt bis zum 31. Dezember 1982 für Personen, die zur Tatzeit bereits das achtundzwanzigste Lebensjahr vollendet haben (Satz 2; nach OGH RS0096447 ab dem 1. Jänner 1975). In allen anderen Fällen sagt Abs. 3 nichts (`none`). `alterZurTatzeit` ist das vollendete Lebensjahr zur Tatzeit; `tag` ist der Tag, an dem die Bestellung eines Bewährungshelfers in Frage kommt (Tag der Entscheidung), nicht der Tatzeit.
    @key p324/abs3 -/
def bewaehrungshelfer (alterZurTatzeit : Nat) (tag : Datum) : Option Bestellung :=
  if Datum.le inkraftStammfassung tag ∧ 21 ≤ alterZurTatzeit ∧ alterZurTatzeit < 28 ∧ Datum.le tag ⟨1978, 12, 31⟩ then
    some .nurAusBesonderenGruenden
  else if Datum.le inkraftStammfassung tag ∧ 28 ≤ alterZurTatzeit ∧ Datum.le tag ⟨1982, 12, 31⟩ then
    some .nurAusBesonderenGruenden
  else none

/-- **Befund (§ 324 Abs. 3):** Die Grenzen 21 und 28 Jahre zur Tatzeit und die Stichtage 31. Dezember 1978 und 1982. -/
theorem bewaehrungshelfer_beispiele :
    bewaehrungshelfer 20 ⟨1976, 5, 1⟩ = none ∧ bewaehrungshelfer 21 ⟨1976, 5, 1⟩ = some .nurAusBesonderenGruenden ∧
    bewaehrungshelfer 27 ⟨1976, 5, 1⟩ = some .nurAusBesonderenGruenden ∧ bewaehrungshelfer 28 ⟨1976, 5, 1⟩ = some .nurAusBesonderenGruenden ∧
    bewaehrungshelfer 27 ⟨1978, 12, 31⟩ = some .nurAusBesonderenGruenden ∧ bewaehrungshelfer 27 ⟨1979, 1, 1⟩ = none ∧
    bewaehrungshelfer 28 ⟨1982, 12, 31⟩ = some .nurAusBesonderenGruenden ∧ bewaehrungshelfer 28 ⟨1983, 1, 1⟩ = none := by
  decide

/-- **Befund (OGH RS0096447, RS0096442):** Für bereits Achtundzwanzigjährige gilt die Maßgabe schon ab dem 1. Jänner 1975 (nicht erst ab dem 31. Dezember 1978) und bis zum 31. Dezember 1982; vor dem Inkrafttreten sagt Abs. 3 nichts. -/
theorem bewaehrungshelfer_28_ab_1975 :
    bewaehrungshelfer 30 ⟨1975, 1, 1⟩ = some .nurAusBesonderenGruenden ∧ bewaehrungshelfer 30 ⟨1979, 1, 1⟩ = some .nurAusBesonderenGruenden ∧
    bewaehrungshelfer 30 ⟨1974, 12, 31⟩ = none ∧ bewaehrungshelfer 21 ⟨1975, 1, 1⟩ = some .nurAusBesonderenGruenden ∧
    bewaehrungshelfer 21 ⟨1974, 12, 31⟩ = none := by
  decide

/-- **Satz (Abs. 3, nach Ablauf):** Nach dem 31. Dezember 1978 gilt Satz 1 nicht mehr: Für Personen unter 28 Jahren zur Tatzeit sagt Abs. 3 dann nichts, auch nicht bis 1982. -/
theorem bewaehrungshelfer_nach_frist_keine_aussage (alter : Nat) (h2 : alter < 28) :
    bewaehrungshelfer alter ⟨1979, 6, 1⟩ = none := by
  simp [bewaehrungshelfer, Datum.le, inkraftStammfassung]
  omega

/-- Nicht-Leerheit von `bewaehrungshelfer_nach_frist_keine_aussage`: Ein Vierundzwanzigjähriger im Jahr 1979. -/
example : bewaehrungshelfer 24 ⟨1979, 6, 1⟩ = none := by decide

/-- § 325: Die Bestimmungen, die das Strafrechtsänderungsgesetz 2026 neu fasst und die mit dem 1. November 2026 in Kraft treten. `paragraphen n` steht für „die §§ 322 bis 328 samt Überschriften“ (Eingabe: die Nummer des Paragraphen). -/
inductive Bestimmung where
  /-- § 33 Abs. 2. -/
  | p33Abs2
  /-- § 33 Abs. 4. -/
  | p33Abs4
  /-- Die Überschrift des § 52b. -/
  | ueberschrift52b
  /-- § 64 Abs. 1 Z 4a. -/
  | p64Abs1Z4a
  /-- § 64 Abs. 1 Z 5a. -/
  | p64Abs1Z5a
  /-- § 90 Abs. 4. -/
  | p90Abs4
  /-- § 104a Abs. 3. -/
  | p104aAbs3
  /-- § 104b samt Überschrift. -/
  | p104b
  /-- Der 3a. Abschnitt des Besonderen Teils. -/
  | abschnitt3a
  /-- § 190 Abs. 1a. -/
  | p190Abs1a
  /-- § 190 Abs. 1b. -/
  | p190Abs1b
  /-- § 278 Abs. 2. -/
  | p278Abs2
  /-- Die Überschrift des fünfundzwanzigsten Abschnitts des Besonderen Teils. -/
  | ueberschrift25Abschnitt
  /-- § 321c Z 1. -/
  | p321cZ1
  /-- § 321f Abs. 1 Z 2. -/
  | p321fAbs1Z2
  /-- § 321f Abs. 1 Z 4. -/
  | p321fAbs1Z4
  /-- § 321f Abs. 1 Z 5. -/
  | p321fAbs1Z5
  /-- Die Überschrift nach § 321k. -/
  | ueberschriftNach321k
  /-- Ein Paragraph mit der angegebenen Nummer (ohne Buchstabenzusatz), samt Überschrift. -/
  | paragraph (nummer : Nat)
  /-- Jede andere Bestimmung (nicht genannt). -/
  | andere
  deriving DecidableEq, Repr

/-- § 325: Wird die Bestimmung genannt? Die §§ 322 bis 328 sind als Bereich genannt (beide Grenzen eingeschlossen).
    @key p325/abs1 -/
def genannt325 : Bestimmung → Bool
  | .paragraph n => 322 ≤ n && n ≤ 328
  | .andere => false
  | _ => true

/-- § 325 Abs 1: Die genannten Bestimmungen treten mit dem 1. November 2026 in Kraft.
    @key p325/abs1 -/
def inkraft325 : Datum := ⟨2026, 11, 1⟩

/-- § 325: Tritt die Bestimmung am Tag `tag` in der Fassung des Strafrechtsänderungsgesetzes 2026 in Kraft? Ab dem 1. November 2026 `some true`, wenn die Bestimmung genannt ist; sonst sagt § 325 Abs 1 nichts (`none`).
    @key p325/abs1 -/
def inKraft325 (b : Bestimmung) (tag : Datum) : Option Bool :=
  if genannt325 b && Datum.le inkraft325 tag then some true else none

/-- § 325 Abs 2: § 165 Abs 5 in der Fassung BGBl. I Nr. 109/2026 gilt ab dem 24. Dezember 2026, dem Tag nach der Kundmachung (ausgegeben am 23. Dezember 2026); davor sagt Abs 2 nichts (`none`).
    @key p325/abs2 -/
def inKraft325Abs2 (tag : Datum) : Option Bool :=
  if Datum.le ⟨2026, 12, 24⟩ tag then some true else none

/-- **Befund (§ 325 Abs 2):** Am 24. Dezember 2026 gilt die neue Fassung, am 23. Dezember sagt der Absatz nichts. -/
theorem inkraft325Abs2_grenze : inKraft325Abs2 ⟨2026, 12, 24⟩ = some true ∧ inKraft325Abs2 ⟨2026, 12, 23⟩ = none := by decide

/-- **Befund (§ 325):** Genannte Bestimmungen sind ab dem 1. November 2026 in Kraft, davor keine Aussage; nicht genannte nie. -/
theorem inkraft325_beispiele :
    inKraft325 .p33Abs2 ⟨2026, 11, 1⟩ = some true ∧ inKraft325 .p33Abs2 ⟨2026, 10, 31⟩ = none ∧
    inKraft325 .p321fAbs1Z5 ⟨2026, 12, 13⟩ = some true ∧ inKraft325 .ueberschriftNach321k ⟨2026, 11, 1⟩ = some true ∧
    inKraft325 .andere ⟨2026, 12, 13⟩ = none := by
  decide

/-- **Befund (§ 325, Bereich):** § 322 und § 328 liegen im Bereich der §§ 322 bis 328, § 321 und § 329 nicht. -/
theorem inkraft325_grenzen :
    genannt325 (.paragraph 321) = false ∧ genannt325 (.paragraph 322) = true ∧ genannt325 (.paragraph 328) = true ∧
    genannt325 (.paragraph 329) = false := by
  decide

/-- **Befund (zwei Daten):** § 324 (Text in der Fassung seit 2026) liegt im Bereich von § 325 und gilt ab dem 1. November 2026; sein Inhalt nennt den 1. Jänner 1975 als Inkrafttreten des Bundesgesetzes. Beide Aussagen gelten nebeneinander. -/
theorem inkraft_zwei_daten :
    inKraft325 (.paragraph 324) ⟨2026, 11, 1⟩ = some true ∧ inKraftStammfassung ⟨1975, 1, 1⟩ = some true ∧
    inKraft325 (.paragraph 324) ⟨1975, 1, 1⟩ = none := by
  decide

end AustrianLawLean.StGB.InkrafttretenStammfassung
