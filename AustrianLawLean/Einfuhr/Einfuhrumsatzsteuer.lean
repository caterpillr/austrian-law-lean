import AustrianLawLean.Einfuhr.Zoll
import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.UStG.Vorsteuer

/-!
# Einfuhrumsatzsteuer: Tatbestand, Bemessungsgrundlage, Steuer, Schuldner, Erhebung und Vorsteuerabzug (§§ 1, 5, 10, 12, 26 UStG 1994)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Umsatzsteuergesetz 1994 (UStG 1994, BGBl. Nr. 663/1994, Gesetzesnummer 10004873) § 1 (`NOR40273698`),
§ 5 (`NOR40219092`), § 10 (`NOR40278068`), § 12 (`NOR40263528`), § 26 (`NOR40254355`; **ab 1. Jänner 2027** `NOR40279897`: Abs 3 Z 2 um einen Satz ergänzt);
ZollR-DG § 62 (`NOR40246189`), § 63 (`NOR40178665`).

Zitate:
* **§ 1 Abs 1 Z 3 UStG:** „die Einfuhr von Gegenständen (Einfuhrumsatzsteuer). Eine Einfuhr liegt vor, wenn ein Gegenstand aus dem Drittlandsgebiet in das Inland,
  ausgenommen die Gebiete Jungholz und Mittelberg, gelangt.“
* **§ 5 Abs 1 UStG:** „Der Umsatz wird bei der Einfuhr (§ 1 Abs. 1 Z 3) nach dem Zollwert des eingeführten Gegenstandes bemessen.“
* **§ 5 Abs 4 UStG:** „Der sich aus den Abs. 1 bis 3 ergebenden Bemessungsgrundlage sind hinzuzurechnen, soweit sie darin nicht enthalten sind: 1. die nicht im Inland,
  ausgenommen die Gebiete Jungholz und Mittelberg, für den eingeführten Gegenstand geschuldeten Beträge an Einfuhrabgaben, Steuern und sonstigen Abgaben; 2. die im
  Zeitpunkt der Entstehung der Steuerschuld auf den Gegenstand entfallenden Beträge an Zoll einschließlich der Abschöpfung, Verbrauchsteuern und Monopolabgaben sowie an
  anderen Abgaben mit gleicher Wirkung wie Zölle, wenn, diese Abgaben anläßlich oder im Zusammenhang mit der Einfuhr von Gegenständen vom Zollamt Österreich zu erheben
  sind; 3. die auf den eingeführten Gegenstand entfallenden Nebenkosten wie Beförderungs-, Versicherungs-, Verpackungskosten, Provisionen und Maklerlöhne bis zum ersten
  Bestimmungsort im Gebiet eines Mitgliedstaates der Europäischen Union.“
* **§ 5 Abs 6 UStG:** „Die Umsatzsteuer (Einfuhrumsatzsteuer) gehört nicht zur Bemessungsgrundlage.“
* **§ 10 Abs 1 UStG:** „Die Steuer beträgt für jeden steuerpflichtigen Umsatz 20% der Bemessungsgrundlage (§§ 4 und 5).“
* **§ 10 Abs 1a UStG:** „Die Steuer ermäßigt sich auf 4,9% für die Lieferungen und die Einfuhr der in Anlage 3 aufgezählten Gegenstände.“
* **§ 12 Abs 1 Z 2 UStG:** „die entrichtete Einfuhrumsatzsteuer für Gegenstände, die für sein Unternehmen eingeführt worden sind, b) in den Fällen des § 26 Abs. 3 Z 2 die
  geschuldete und auf dem Abgabenkonto verbuchte Einfuhrumsatzsteuer für Gegenstände, die für sein Unternehmen eingeführt worden sind“.
* **§ 26 Abs 1 Satz 1 UStG:** „Soweit in diesem Bundesgesetz nichts anderes bestimmt ist, gelten für die Einfuhrumsatzsteuer die Rechtsvorschriften für Zölle sinngemäß;
  ausgenommen sind die Vorschriften über den passiven Veredlungsverkehr und Art. 124 Abs. 1 lit. e des Zollkodex.“
* **§ 26 Abs 3 UStG:** „1. Für die Erhebung der Einfuhrumsatzsteuer ist das Zollamt Österreich zuständig. 2. Abweichend davon sind für die Einhebung und zwangsweise
  Einbringung der Einfuhrumsatzsteuer unter folgenden Voraussetzungen die Finanzämter zuständig: – Die Einfuhrumsatzsteuerschuld ist nach Art. 77 des Zollkodex entstanden und
  es handelt sich um keine nachträgliche Berichtigung, – der Schuldner der Einfuhrumsatzsteuer ist Unternehmer (§ 2), im Inland zur Umsatzsteuer erfasst und die Gegenstände
  werden für sein Unternehmen eingeführt und – der Schuldner der Einfuhrumsatzsteuer erklärt in der Zollanmeldung, dass er von dieser Regelung Gebrauch macht.“
* **§ 26 Abs 3 Z 2 letzter Satz UStG, Fassung ab 1. Jänner 2027 (`NOR40279897`):** „Liegt im Zusammenhang mit der Einfuhr von Gegenständen ein Verdacht auf das Vorliegen
  eines Finanzvergehens gemäß § 80 FinStrG vor, können die Ämter der Bundesfinanzverwaltung mit Bescheid für die Dauer von bis zu zwei Jahren eine verpflichtende Erhebung
  der Einfuhrumsatzsteuer gemäß Z 1 vorsehen.“
* **§ 26 Abs 5 lit a UStG:** „Die Einfuhrumsatzsteuer wird am 15. des Kalendermonates, der dem Tage der Verbuchung auf dem Abgabenkonto folgt, frühestens am 15. Tag des
  auf den Voranmeldungszeitraum, in dem die Einfuhrumsatzsteuerschuld entsteht, zweitfolgenden Kalendermonates fällig.“
* **§ 26 Abs 5 lit e UStG:** „Im Falle der indirekten Vertretung ist der Anmelder nicht Schuldner der Einfuhrumsatzsteuer, wenn dem Anmelder ein schriftlicher Auftrag des
  Vertretenen zur Anwendung der Regelung des Abs. 3 Z 2 vorliegt. Dies gilt nicht, wenn der Zollanmeldung unrichtige Angaben zugrunde liegen und der Anmelder wusste oder
  vernünftigerweise hätte wissen müssen, dass die Angaben unrichtig sind.“
* **§ 62 ZollR-DG:** „Die nachträgliche buchmäßige Erfassung von Einfuhrumsatzsteuer gemäß Art. 105 Abs. 4 des Zollkodex oder eine buchmäßige Erfassung gemäß Art. 105 Abs. 2
  Unterabsatz 2 des Zollkodex in Verbindung mit Art. 77 des Zollkodex, die Festsetzung von Einfuhrumsatzsteuer in Bescheiden gemäß § 201 BAO sowie die Abänderung der
  Festsetzung von Einfuhrumsatzsteuer im Rechtsbehelfsverfahren hat zu unterbleiben, soweit der Empfänger für diese Abgabe nach den umsatzsteuerrechtlichen Vorschriften zum
  vollen Vorsteuerabzug berechtigt ist, es sei denn, dass der Steuerschuldner ausdrücklich anderes verlangt. Die Einfuhrumsatzsteuer ist aber jedenfalls zu erheben, wenn ein
  unrichtiger Steuersatz zur Anwendung gelangt ist oder eine Ware, die nicht von der Einfuhrumsatzsteuer befreit ist, unversteuert in den freien Verkehr übergeführt worden
  ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "UStG 1994 §26" --gericht Vwgh --text` (27 Treffer, die ersten zehn gesehen); `"UStG 1994 §5"` (8 Treffer, keine zur Einfuhr: sie betreffen die
Kleinbusse-Verordnung); `"ZollR-DG §54"` und `"ZollR-DG §62"` (je 0 Treffer).
* VwGH 26.6.2024, Ro 2022/15/0002, ECLI:AT:VWGH:2024:RO2022150002.J02: „Gemäß § 26 UStG 1994 sind zwar für die Einfuhrumsatzsteuer - z.B. für deren Entstehung - die
  Rechtsvorschriften für Zölle sinngemäß anzuwenden, dies gilt aber nicht für die Definition des Tatbestandes der Einfuhr (§ 1 Abs. 1 Z 3 UStG 1994).“ Das Modell bestimmt
  die Einfuhr daher nach dem Wortlaut des § 1 Abs 1 Z 3 (`einfuhr`), nicht nach dem Zollverfahren.
* VwGH 19.9.2023, Ra 2022/16/0010, ECLI:AT:VWGH:2023:RA2022160010.L02: „Gemäß § 19 Abs. 5 iVm § 26 Abs. 1 UStG 1994 iVm Art. 201 ZK (nunmehr Art. 77 UZK) ist der Anmelder
  [der Zollanmeldung] Schuldner der Einfuhrumsatzsteuer. § 26 Abs. 5 lit. e UStG 1994 bestimmt die Voraussetzungen, unter denen der Anmelder im Falle der indirekten Vertretung
  nicht Schuldner der Einfuhrumsatzsteuer wird.“ Und `.L01` (Ra 2022/16/0010): die Schuldnerschaft des Anmelders sei „gemäß § 26 Abs. 5 lit. e UStG 1994 ausgeschlossen, sofern er
  nicht schuldhaft bei der unrichtigen Anmeldung mitgewirkt hat.“ Das Modell folgt dem Wortlaut der lit e („wusste oder vernünftigerweise hätte wissen müssen“, `anmelderSchuldner`). Im Entscheidungstext steht der Satz in Rn 13: Nach der Wiedergabe der Materialien (325 BlgNR 22. GP) folgert der VwGH „daher“ den Ausschluss, „sofern er nicht schuldhaft bei der unrichtigen Anmeldung mitgewirkt hat“, mit Verweis auf Ruppe/Achatz (Literatur); das Bundesfinanzgericht hatte nach der Wiedergabe im Entscheidungstext („gewusst hätte oder hätte wissen müssen“, „kein schuldhaftes Verhalten im Sinne des § 26 Abs. 5 lit. e letzter Satz UStG“) beide Wendungen gleichgesetzt. Der VwGH entschied die Revision über den schriftlichen Auftrag (Rn 14 ff), nicht über das Wissen des Anmelders; ob „schuldhaft … mitgewirkt“ (Rechtssatz `.L01`) und „wusste oder vernünftigerweise hätte wissen müssen“ (Wortlaut) dasselbe sind, ist nicht entschieden (Lesart des Modells: Wortlaut).
  Rechtssatz mit ECLI-Zusatz `.L04` (Dokumentnummer `JWR_2022160010_20230919L03`): Die Option des § 26 Abs 3 ist „durch eine Erklärung in der Zollanmeldung auszuüben“; es genüge der Hinweis, dass der Unternehmer von dieser Regelung Gebrauch machen will. Zum schriftlichen Auftrag der lit e (Rechtssätze `.L05`, `.L07`): Er muss den Auftrag zur Anwendung des Abs 3 Z 2 im Wortlaut erkennen lassen (Rechtssicherheit nach EuGH C-714/20); ein bloß aus dem Zweck erschlossener Auftrag genügt nicht. Das Modell kennt nur den Wahrheitswert `schriftlicherAuftrag` und nimmt ihn als erfüllt an, wenn der Auftrag diesen Mindestinhalt hat.

## Befunde

* **Der Zoll erhöht die Einfuhrumsatzsteuer (`zoll_erhoeht_einfuhrumsatzsteuer`):** Der Zoll gehört zur Bemessungsgrundlage (§ 5 Abs 4 Z 2), die Einfuhrumsatzsteuer selbst nicht
  (Abs 6). Ein Zoll von 5 Euro erhöht die Einfuhrumsatzsteuer zum Normalsatz um genau 1 Euro; mehr Zoll gibt nie weniger Einfuhrumsatzsteuer (`einfuhrumsatzsteuer_monoton_zoll`).
* **Rundung:** Das Modell rundet die Steuer nach § 204 Abs 1 BAO kaufmännisch (Lesart, Annahme (2)); das bestehende `UStG.Steuersatz.steuer` rundet ab. Die beiden weichen um höchstens
  einen Cent ab (`einfuhrumsatzsteuer_gegen_abgerundet`).
* **Die Befreiung der Nacherhebung bei vollem Vorsteuerabzug (`nacherhebung_unterbleibt`):** Die nachträgliche Erfassung unterbleibt nach § 62 ZollR-DG nur, wenn der Empfänger voll
  vorsteuerabzugsberechtigt ist, der Steuerschuldner nichts anderes verlangt, der Satz nicht unrichtig war und die Ware nicht (steuerpflichtig) unversteuert in den freien Verkehr
  gelangt ist; jede der drei Ausnahmen genügt allein, um die Erhebung zu verlangen.
* **Das Finanzamt statt des Zollamts (`zustaendig_*`):** Die Einhebung beim Finanzamt (§ 26 Abs 3 Z 2) braucht drei Voraussetzungen; ab 1. Jänner 2027 kann ein Bescheid wegen des Verdachts
  eines Finanzvergehens sie für höchstens zwei Jahre sperren (`bescheid_hoechstens_zwei_jahre`). Bis 31. Dezember 2026 gibt es diese Sperre nicht (`fassung_2026_ohne_sperre`, `fassung_2027_mit_sperre`).
* **Vorsteuer wie jede andere (`abzug_hoechstens_einfuhrumsatzsteuer`, `abzug_voll_neutral`, `pkw_kein_abzug`):** Wer einen Gegenstand voll unternehmerisch einführt und die Steuer entrichtet,
  zieht genau diese Steuer als Vorsteuer ab; Pkw sind nach § 12 Abs 2 Z 2 lit b ausgeschlossen (ohne Ausnahme und ohne 0-Gramm-Emission).

**Annahmen:** (1) Zollwert, Zoll, Verbrauchsteuern, Auslandsabgaben, Nebenkosten und Steuersatz sind Eingaben (Cent; die Beträge sind jene, die nicht schon im Zollwert stecken, „soweit sie darin
nicht enthalten sind“). (2) Rundung kaufmännisch nach § 204 Abs 1 BAO auf den ganzen Betrag der Einfuhrumsatzsteuer (der Wortlaut nennt keine Rundung für die Einfuhrumsatzsteuer; Lesart). (3) Der Anmelder
ist Schuldner nach Art. 77 des Zollkodex, soweit § 26 Abs 5 lit e ihn nicht ausnimmt (Unionsrecht nicht im RIS gelesen, VwGH Ra 2022/16/0010). (4) Der Satz kommt nach den Anlagen 1 bis 3 (nicht
modelliert, Eingabe der drei Wahrheitswerte). (5) Der Vorsteuerabzug rundet auf Cent ab (wie `UStG.Vorsteuer`).

## Nicht modelliert

Die Bemessung nach der Veredlung (§ 5 Abs 2), die Umrechnung fremder Währung (Abs 5, Zollwertkurse nach § 50 ZollR-DG), die Entstehung der Einfuhrumsatzsteuerschuld nach Art. 77 des Zollkodex, der Schuldner neben dem
Anmelder (der Vertretene bei indirekter Vertretung, Art. 77 Abs. 3), der Inhalt des schriftlichen Auftrags (das Modell kennt nur den Wahrheitswert `schriftlicherAuftrag`, Mindestinhalt siehe Rechtsprechung), die Haftung des Spediteurs, die Erstattung und der Erlass (§ 26 Abs 1 Satz 2), Sicherheiten (§ 56 ZollR-DG), die Sätze der Anlagen 1 bis 3
und der Einfuhr von Kunstgegenständen, die Fälle des § 26 Abs 4 (Gegenstände, die keine Waren im Sinn des Zollrechts sind), die Verwendung für nichtunternehmerische Zwecke im Einzelnen und die Berichtigung
des Vorsteuerabzugs (§ 12 Abs 10 bis 12). Die Steuerbefreiungen der Einfuhr stehen in `Einfuhr.Befreiungen`, das Zusammenspiel mit dem Zoll in `Einfuhr.Einfuhrabgaben`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer

open AustrianLawLean.Einfuhr.Zoll (rundeProm)
open AustrianLawLean.UStG.Steuersatz (Satz)
open AustrianLawLean.UStG

/-! ## Tatbestand (§ 1 Abs 1 Z 3) -/

/-- Wohin der Gegenstand gelangt. -/
inductive Ziel where
  /-- Das Inland ohne Jungholz und Mittelberg. -/
  | inland
  /-- Jungholz oder Mittelberg (zum Inland gehörend, aber von der Einfuhr ausgenommen). -/
  | jungholzMittelberg
  /-- Das übrige Gemeinschaftsgebiet. -/
  | uebrigesGemeinschaftsgebiet
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 3 Satz 2: Eine Einfuhr liegt vor, wenn ein Gegenstand aus dem Drittlandsgebiet in das Inland, ausgenommen Jungholz und Mittelberg, gelangt. (Das Zollverfahren spielt
    für den Tatbestand keine Rolle: VwGH Ro 2022/15/0002.) -/
def einfuhr (ausDrittland : Bool) (ziel : Ziel) : Bool := ausDrittland && decide (ziel = .inland)

example : einfuhr true .inland = true ∧ einfuhr false .inland = false ∧ einfuhr true .jungholzMittelberg = false ∧
    einfuhr true .uebrigesGemeinschaftsgebiet = false := by decide

/-- Aus dem Drittland nach Österreich: nur das Ziel Inland ist Einfuhr; Jungholz und Mittelberg sind nach dem Wortlaut ausgenommen. -/
theorem einfuhr_nur_inland (z : Ziel) : einfuhr true z = true ↔ z = .inland := by
  cases z <;> decide

/-! ## Bemessungsgrundlage und Steuer (§§ 5, 10) -/

/-- Ein Gegenstand der Einfuhr mit den Beträgen der Bemessung (Cent). Die Beträge sind jene, die nicht schon im Zollwert stecken. -/
structure Gegenstand where
  /-- § 5 Abs 1: der Zollwert. -/
  zollwert : Nat
  /-- § 5 Abs 4 Z 1: nicht im Inland für den Gegenstand geschuldete Einfuhrabgaben, Steuern und sonstige Abgaben. -/
  abgabenAusland : Nat
  /-- § 5 Abs 4 Z 2: der Zoll einschließlich Abschöpfung, vom Zollamt anlässlich der Einfuhr zu erheben. -/
  zoll : Nat
  /-- § 5 Abs 4 Z 2: Verbrauchsteuern, Monopolabgaben und Abgaben mit gleicher Wirkung wie Zölle, vom Zollamt zu erheben. -/
  verbrauchsteuern : Nat
  /-- § 5 Abs 4 Z 3: Nebenkosten (Beförderung, Versicherung, Verpackung, Provisionen, Maklerlöhne) bis zum ersten Bestimmungsort in der Union. -/
  nebenkosten : Nat
  /-- § 10: der Steuersatz (Normalsatz, 13, 10 oder 4,9 Prozent nach `satzNachAnlage`; nicht der Satz für Jungholz und Mittelberg: ein Gelangen dorthin ist keine Einfuhr, siehe `einfuhr`). -/
  satz : Satz
  deriving DecidableEq, Repr

/-- § 5 Abs 1, 4 und 6: die Bemessungsgrundlage: Zollwert plus Auslandsabgaben, Zoll, Verbrauchsteuern und Nebenkosten. Die Einfuhrumsatzsteuer selbst gehört nicht dazu (Abs 6). -/
def bemessung (g : Gegenstand) : Nat :=
  g.zollwert + g.abgabenAusland + g.zoll + g.verbrauchsteuern + g.nebenkosten

/-- § 10: die Einfuhrumsatzsteuer: Bemessungsgrundlage mal Satz, kaufmännisch auf Cent gerundet (Annahme 2). -/
def einfuhrumsatzsteuer (g : Gegenstand) : Nat := rundeProm (bemessung g) g.satz.promille

/-- Definitionssatz, ausgewiesen (§ 5 Abs 6): Der Satz ändert die Bemessungsgrundlage nicht. -/
theorem bemessung_unabhaengig_vom_satz (g : Gegenstand) (s : Satz) : bemessung { g with satz := s } = bemessung g := rfl

/-- Der Steuersatz der Einfuhr nach den Anlagen: Anlage 3 (4,9 Prozent) geht Anlage 1 (10 Prozent) und Anlage 2 (13 Prozent) vor (`UStG.Steuersatz.anzuwenden`). -/
def satzNachAnlage (anlage3 anlage1 anlage2 : Bool) : Satz := Steuersatz.anzuwenden anlage3 anlage1 anlage2

/-- Mehr Zoll, nie weniger Einfuhrumsatzsteuer: Der Zoll gehört zur Bemessungsgrundlage. -/
theorem einfuhrumsatzsteuer_monoton_zoll (g : Gegenstand) {a b : Nat} (h : a ≤ b) :
    einfuhrumsatzsteuer { g with zoll := a } ≤ einfuhrumsatzsteuer { g with zoll := b } := by
  unfold einfuhrumsatzsteuer bemessung
  apply Zoll.rundeProm_monoton_betrag
  simp only
  omega

/-- Ein Zoll von 5 Euro (500 Cent) erhöht die Einfuhrumsatzsteuer zum Normalsatz (20 Prozent) um genau 1 Euro (100 Cent), was immer die übrigen Beträge sind. Der Zoll steht in der
    Bemessungsgrundlage (§ 5 Abs 4 Z 2): Auf den Zoll wird Einfuhrumsatzsteuer erhoben. -/
theorem zoll_erhoeht_einfuhrumsatzsteuer (g : Gegenstand) (hs : g.satz = .normal) :
    einfuhrumsatzsteuer { g with zoll := g.zoll + 500 } = einfuhrumsatzsteuer g + 100 := by
  unfold einfuhrumsatzsteuer bemessung rundeProm
  rw [hs]
  simp only [Satz.promille]
  omega

/-- Die kaufmännisch gerundete Steuer liegt nie unter und höchstens einen Cent über der abgerundeten Steuer von `UStG.Steuersatz.steuer`. -/
theorem einfuhrumsatzsteuer_gegen_abgerundet (g : Gegenstand) :
    Steuersatz.steuer g.satz (bemessung g) ≤ einfuhrumsatzsteuer g ∧
    einfuhrumsatzsteuer g ≤ Steuersatz.steuer g.satz (bemessung g) + 1 := by
  unfold einfuhrumsatzsteuer Steuersatz.steuer rundeProm
  generalize bemessung g * g.satz.promille = x
  omega

/-- Ein Gegenstand: Zollwert 100 Euro, Zoll 5 Euro, Nebenkosten 10 Euro bis zum ersten Bestimmungsort, Normalsatz: Bemessungsgrundlage 115 Euro, Einfuhrumsatzsteuer 23 Euro. -/
def beispiel : Gegenstand :=
  { zollwert := 10000, abgabenAusland := 0, zoll := 500, verbrauchsteuern := 0, nebenkosten := 1000, satz := .normal }

example : bemessung beispiel = 11500 ∧ einfuhrumsatzsteuer beispiel = 2300 := by decide

/-- Der Zoll von 5 Euro im Beispiel kostet 1 Euro Einfuhrumsatzsteuer: ohne Zoll 22 Euro, mit Zoll 23 Euro. -/
example : einfuhrumsatzsteuer { beispiel with zoll := 0 } = 2200 := by decide

/-- Der Anlagensatz: Anlage 3, Anlage 1, Anlage 2, sonst Normalsatz. -/
example : satzNachAnlage true true true = .viereinhalbNeun ∧ satzNachAnlage false true false = .zehn ∧
    satzNachAnlage false false true = .dreizehn ∧ satzNachAnlage false false false = .normal := by decide

/-! ## Schuldner (§ 26 Abs 1, Abs 5 lit e; VwGH Ra 2022/16/0010) -/

/-- Die Umstände der Anmeldung. -/
structure Anmeldung where
  /-- Die Anmeldung erfolgt in indirekter Vertretung (der Anmelder handelt im eigenen Namen für Rechnung eines anderen). -/
  indirekteVertretung : Bool
  /-- Die Regelung des § 26 Abs 3 Z 2 ist anzuwenden (Unternehmer, im Inland erfasst, für sein Unternehmen, Erklärung in der Zollanmeldung). -/
  regelungAbs3Z2 : Bool
  /-- Dem Anmelder liegt ein schriftlicher Auftrag des Vertretenen zur Anwendung dieser Regelung vor. -/
  schriftlicherAuftrag : Bool
  /-- Der Zollanmeldung liegen unrichtige Angaben zugrunde. -/
  unrichtigeAngaben : Bool
  /-- Der Anmelder wusste oder hätte vernünftigerweise wissen müssen, dass die Angaben unrichtig sind. -/
  anmelderWussteOderMusste : Bool
  deriving DecidableEq, Repr

/-- Der Anmelder der Zollanmeldung ist Schuldner der Einfuhrumsatzsteuer (§ 26 Abs 1, Art. 77 des Zollkodex), außer bei indirekter Vertretung in den Fällen des Abs 3 Z 2 mit schriftlichem Auftrag (Abs 5
    lit e); das gilt nicht, wenn der Anmeldung unrichtige Angaben zugrunde liegen und der Anmelder wusste oder hätte wissen müssen, dass sie unrichtig sind. -/
def anmelderSchuldner (a : Anmeldung) : Bool :=
  !(a.regelungAbs3Z2 && a.indirekteVertretung && a.schriftlicherAuftrag) || (a.unrichtigeAngaben && a.anmelderWussteOderMusste)

/-- Ohne indirekte Vertretung schuldet der Anmelder immer. -/
theorem direkter_anmelder_schuldet (a : Anmeldung) (h : a.indirekteVertretung = false) : anmelderSchuldner a = true := by
  simp [anmelderSchuldner, h]

/-- Der Spediteur (indirekter Vertreter) ist nur dann nicht Schuldner, wenn die Regelung des Abs 3 Z 2 gilt, er einen schriftlichen Auftrag hat und er nicht wusste oder hätte wissen müssen, dass
    die Angaben unrichtig sind. -/
theorem spediteur_nicht_schuldner (a : Anmeldung) (h : anmelderSchuldner a = false) :
    a.regelungAbs3Z2 = true ∧ a.indirekteVertretung = true ∧ a.schriftlicherAuftrag = true ∧
    (a.unrichtigeAngaben = false ∨ a.anmelderWussteOderMusste = false) := by
  revert h
  rcases a with ⟨i, r, s, u, w⟩
  cases i <;> cases r <;> cases s <;> cases u <;> cases w <;> decide

/-- Jeder Ausgang kommt vor: Direkte Anmeldung (Schuldner), indirekte Vertretung mit Auftrag (nicht Schuldner), mit Auftrag aber wissentlich falscher Anmeldung (Schuldner). -/
example : anmelderSchuldner ⟨false, false, false, false, false⟩ = true ∧
    anmelderSchuldner ⟨true, true, true, false, false⟩ = false ∧
    anmelderSchuldner ⟨true, true, true, true, true⟩ = true ∧
    anmelderSchuldner ⟨true, true, true, true, false⟩ = false := by decide

/-! ## Zuständigkeit (§ 26 Abs 3) in beiden Fassungen -/

/-- Die Fassung von § 26 Abs 3 Z 2: bis 31. Dezember 2026 (`NOR40254355`) und ab 1. Jänner 2027 (`NOR40279897`, mit dem Satz über den Bescheid). -/
inductive Fassung where
  | bis2026
  | ab2027
  deriving DecidableEq, Repr

/-- Ein Bescheid wegen des Verdachts eines Finanzvergehens (ab 2027): Die Ämter können für bis zu zwei Jahre die verpflichtende Erhebung durch das Zollamt vorsehen. -/
structure Bescheid where
  /-- Es besteht ein Verdacht auf ein Finanzvergehen nach § 80 FinStrG im Zusammenhang mit der Einfuhr. -/
  verdacht : Bool
  /-- Die im Bescheid bestimmte Dauer in Monaten. -/
  dauerMonate : Nat
  /-- Die seit dem Bescheid vergangenen Monate. -/
  vergangeneMonate : Nat
  deriving DecidableEq, Repr

/-- Der Bescheid wirkt: Verdacht und die vergangene Zeit liegt unter der Dauer, höchstens aber unter 24 Monaten („bis zu zwei Jahren“). -/
def Bescheid.wirkt (b : Bescheid) : Bool := b.verdacht && decide (b.vergangeneMonate < min b.dauerMonate 24)

/-- Die drei Voraussetzungen der Z 2 (Schuld nach Art. 77 ohne nachträgliche Berichtigung; Unternehmer, im Inland erfasst, für sein Unternehmen; Erklärung in der Zollanmeldung). -/
structure Voraussetzungen where
  schuldNachArt77OhneBerichtigung : Bool
  unternehmerInlandFuerUnternehmen : Bool
  erklaerungInZollanmeldung : Bool
  deriving DecidableEq, Repr

/-- Wer die Einfuhrumsatzsteuer einhebt. -/
inductive Behoerde where
  | zollamt
  | finanzamt
  deriving DecidableEq, Repr

/-- § 26 Abs 3: Das Zollamt ist zuständig (Z 1), abweichend die Finanzämter, wenn alle drei Voraussetzungen der Z 2 vorliegen; ab 2027 nicht, solange ein wirkender Bescheid die Erhebung nach Z 1 vorschreibt. -/
def zustaendig (f : Fassung) (v : Voraussetzungen) (b : Bescheid) : Behoerde :=
  if v.schuldNachArt77OhneBerichtigung && v.unternehmerInlandFuerUnternehmen && v.erklaerungInZollanmeldung
      && !(decide (f = .ab2027) && b.wirkt) then .finanzamt else .zollamt

/-- Ein Bescheid wirkt nie nach 24 Monaten, auch wenn er eine längere Dauer nennt („bis zu zwei Jahren“). -/
theorem bescheid_hoechstens_zwei_jahre (b : Bescheid) (h : 24 ≤ b.vergangeneMonate) : b.wirkt = false := by
  simp only [Bescheid.wirkt]
  have : ¬ b.vergangeneMonate < min b.dauerMonate 24 := by omega
  simp [this]

/-- Bis 2026 gibt es die Sperre nicht: Ein Bescheid ändert nichts. -/
theorem fassung_2026_ohne_sperre (v : Voraussetzungen) (b : Bescheid) : zustaendig .bis2026 v b = zustaendig .bis2026 v { b with verdacht := false } := by
  simp [zustaendig]

/-- Ab 2027 sperrt ein wirkender Bescheid das Finanzamt: Sind alle Voraussetzungen erfüllt und wirkt der Bescheid, ist das Zollamt zuständig (bis 2026 das Finanzamt). -/
theorem fassung_2027_mit_sperre :
    zustaendig .bis2026 ⟨true, true, true⟩ ⟨true, 24, 0⟩ = .finanzamt ∧
    zustaendig .ab2027 ⟨true, true, true⟩ ⟨true, 24, 0⟩ = .zollamt ∧
    zustaendig .ab2027 ⟨true, true, true⟩ ⟨true, 24, 24⟩ = .finanzamt ∧
    zustaendig .ab2027 ⟨true, true, true⟩ ⟨false, 24, 0⟩ = .finanzamt ∧
    zustaendig .ab2027 ⟨true, true, false⟩ ⟨false, 24, 0⟩ = .zollamt := by decide

/-- Ohne die drei Voraussetzungen ist immer das Zollamt zuständig. -/
theorem ohne_voraussetzung_zollamt (f : Fassung) (b : Bescheid) (v : Voraussetzungen) (h : v.erklaerungInZollanmeldung = false) :
    zustaendig f v b = .zollamt := by
  simp [zustaendig, h]

/-! ## Fälligkeit (§ 26 Abs 5 lit a) -/

/-- Der Monatszähler: `12 * Jahr + Monat`. -/
def mz (jahr m : Nat) : Nat := 12 * jahr + m

/-- § 26 Abs 5 lit a (Fälle des Abs 3 Z 2): fällig am 15. des Kalendermonats, der dem Tag der Verbuchung folgt, frühestens am 15. des zweitfolgenden Kalendermonats nach dem Voranmeldungszeitraum, in
    dem die Schuld entsteht. `vaEnde` ist der Monat, in dem dieser Zeitraum endet, `verbuchung` der Monat der Verbuchung (beide als Monatszähler); das Ergebnis der Monat der Fälligkeit (Tag 15). -/
def faelligMonat (vaEnde verbuchung : Nat) : Nat := max (verbuchung + 1) (vaEnde + 2)

/-- Nie vor dem 15. des zweitfolgenden Kalendermonats nach dem Voranmeldungszeitraum und nie vor dem 15. des Monats nach der Verbuchung. -/
theorem faellig_nicht_frueher (vaEnde verbuchung : Nat) :
    vaEnde + 2 ≤ faelligMonat vaEnde verbuchung ∧ verbuchung + 1 ≤ faelligMonat vaEnde verbuchung := by
  unfold faelligMonat
  omega

/-- Beispiele: Entstehung im Dezember 2026 (Monatszeitraum), Verbuchung im Jänner 2027: fällig am 15. Februar 2027; Verbuchung erst im April 2027: 15. Mai 2027. -/
example : faelligMonat (mz 2026 12) (mz 2027 1) = mz 2027 2 ∧ faelligMonat (mz 2026 12) (mz 2027 4) = mz 2027 5 := by decide

/-! ## Nacherhebung (§ 62 ZollR-DG) -/

/-- § 62 ZollR-DG: Die nachträgliche Erfassung und Festsetzung unterbleibt, soweit der Empfänger zum vollen Vorsteuerabzug berechtigt ist, es sei denn, der Steuerschuldner verlangt ausdrücklich anderes;
    jedenfalls zu erheben ist die Steuer bei unrichtigem Steuersatz oder bei einer unversteuert in den freien Verkehr übergeführten, nicht befreiten Ware. -/
def nacherhebungUnterbleibt (vollerVorsteuerabzug verlangtAnderes unrichtigerSatz unversteuertNichtBefreit : Bool) : Bool :=
  vollerVorsteuerabzug && !verlangtAnderes && !unrichtigerSatz && !unversteuertNichtBefreit

/-- Die Nacherhebung unterbleibt nur bei vollem Vorsteuerabzug; jede der drei Ausnahmen genügt allein, um sie zu verlangen. -/
theorem nacherhebung_unterbleibt (v a s u : Bool) :
    nacherhebungUnterbleibt v a s u = true ↔ (v = true ∧ a = false ∧ s = false ∧ u = false) := by
  cases v <;> cases a <;> cases s <;> cases u <;> decide

/-- Ohne vollen Vorsteuerabzug wird immer nacherhoben; mit vollem Vorsteuerabzug nur, wenn eine Ausnahme vorliegt. -/
example : nacherhebungUnterbleibt false false false false = false ∧ nacherhebungUnterbleibt true false false false = true ∧
    nacherhebungUnterbleibt true true false false = false ∧ nacherhebungUnterbleibt true false true false = false ∧
    nacherhebungUnterbleibt true false false true = false := by decide

/-! ## Vorsteuerabzug (§ 12 Abs 1 Z 2, Abs 2) -/

/-- Ergebnis der Prüfung des Vorsteuerabzugs aus der Einfuhr. -/
inductive Abzug where
  /-- Abziehbarer Betrag in Cent. -/
  | abziehbar (betrag : Nat)
  /-- Die Steuer ist nicht entrichtet (lit a) und nicht im Fall der lit b auf dem Abgabenkonto verbucht. -/
  | nichtEntrichtet
  /-- Weniger als 10 Prozent unternehmerisch (Abs 2 Z 1). -/
  | nichtFuerUnternehmen
  /-- Abs 2 Z 2 lit a: Die Entgelte sind überwiegend keine abzugsfähigen Ausgaben. -/
  | keineAbzugsfaehigenAusgaben
  /-- Abs 2 Z 2 lit b: Pkw, Kombi oder Kraftrad ohne Ausnahme. -/
  | personenkraftwagen
  deriving DecidableEq, Repr

/-- § 12 Abs 1 Z 2 und Abs 2: der Vorsteuerabzug aus der Einfuhrumsatzsteuer `steuer` (Cent). `entrichtet` (lit a), `verbucht` (lit b, nur in den Fällen des § 26 Abs 3 Z 2, `abs3Z2`),
    `anteil` der unternehmerische Anteil in Prozent. Die Reihenfolge der Prüfung wie in `UStG.Vorsteuer.abzug`. -/
def vorsteuerAbzug (steuer : Nat) (abs3Z2 entrichtet verbucht : Bool) (anteil : Nat) (ausgabenNichtAbzugsfaehig : Bool)
    (fahrzeug : Vorsteuer.Fahrzeug) : Abzug :=
  if anteil < 10 then .nichtFuerUnternehmen
  else if ausgabenNichtAbzugsfaehig then .keineAbzugsfaehigenAusgaben
  else if fahrzeug = .pkw then .personenkraftwagen
  else if !(if abs3Z2 then verbucht else entrichtet) then .nichtEntrichtet
  else .abziehbar (steuer * min anteil 100 / 100)

/-- Der abziehbare Betrag ist nie höher als die Einfuhrumsatzsteuer. -/
theorem abzug_hoechstens_einfuhrumsatzsteuer (s : Nat) (a e v : Bool) (n : Nat) (g : Bool) (f : Vorsteuer.Fahrzeug) (x : Nat)
    (h : vorsteuerAbzug s a e v n g f = .abziehbar x) : x ≤ s := by
  have key : s * min n 100 / 100 ≤ s := by
    apply Nat.div_le_of_le_mul
    have := Nat.mul_le_mul_left s (Nat.min_le_right n 100)
    omega
  unfold vorsteuerAbzug at h
  repeat' (split at h)
  all_goals simp_all

/-- Wer die Einfuhrumsatzsteuer voll unternehmerisch (100 Prozent) entrichtet und keinen Pkw einführt, zieht genau diese Steuer ab: Die Einfuhr belastet ihn per Saldo nicht. -/
theorem abzug_voll_neutral (s : Nat) :
    vorsteuerAbzug s false true false 100 false .keines = .abziehbar s := by
  simp [vorsteuerAbzug]

/-- Pkw: kein Abzug der Einfuhrumsatzsteuer, auch bei voller Entrichtung. -/
theorem pkw_kein_abzug (s : Nat) (a e v : Bool) (n : Nat) (x : Nat) (hn : 10 ≤ n) :
    vorsteuerAbzug s a e v n false .pkw ≠ .abziehbar x := by
  simp [vorsteuerAbzug, Nat.not_lt.mpr hn]

/-- Jeder Ausgang kommt vor: voll abziehbar, nicht entrichtet, 9 Prozent unternehmerisch, nicht abzugsfähige Ausgaben, Pkw; lit b nur bei Verbuchung auf dem Abgabenkonto. -/
example : vorsteuerAbzug 2300 false true false 100 false .keines = .abziehbar 2300 ∧
    vorsteuerAbzug 2300 false false false 100 false .keines = .nichtEntrichtet ∧
    vorsteuerAbzug 2300 false true false 9 false .keines = .nichtFuerUnternehmen ∧
    vorsteuerAbzug 2300 false true false 100 true .keines = .keineAbzugsfaehigenAusgaben ∧
    vorsteuerAbzug 2300 false true false 100 false .pkw = .personenkraftwagen ∧
    vorsteuerAbzug 2300 true false true 100 false .keines = .abziehbar 2300 ∧
    vorsteuerAbzug 2300 true true false 100 false .keines = .nichtEntrichtet ∧
    vorsteuerAbzug 2300 false true false 30 false .keines = .abziehbar 690 ∧
    vorsteuerAbzug 2300 false true false 100 false .nullEmission = .abziehbar 2300 := by decide

end AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer
