import AustrianLawLean.WrTHG.Hundefuehrschein
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Hundeführschein im Kalender: Frist nach der Aufnahme, Wiederholungsfenster, Wiederholung nach Nichtbestehen, Maulkorbverstoß (§ 5a Abs 4, 8, 8a, 12)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (Landesrecht Wien), CC BY 4.0. Wiener Tierhaltegesetz § 5a (`LWI40016668`).
`Hundefuehrschein` rechnet dieselben Fristen in ganzen Monaten (Monatsnummern); dieses Modul rechnet sie mit Kalenderdaten
(`Grundlagen.Datum`) und zeigt, was daraus für jeden Tag folgt.

## Zitate

* **§ 5a Abs 1:** „Jede Person, die einen mindestens 6 Monate alten Hund hält bzw. verwahrt, der bei unsachgemäßer Haltung bzw.
  Verwahrung ein erhöhtes Potential hat, Menschen oder Tiere zu verletzen, hat die positive Absolvierung der Hundeführscheinprüfung
  gemäß § 8 Abs. 8 zu erbringen.“
* **§ 5a Abs 4 Satz 1:** „Die Halterin oder der Halter muss die Hundeführscheinprüfung innerhalb von drei Monaten nach Aufnahme der
  Haltung eines Hundes gemäß Abs. 1 positiv absolviert haben.“
* **§ 5a Abs 8 Satz 1 und 2:** „Die Halterin bzw. der Halter eines hundeführscheinpflichtigen Hundes ist verpflichtet, die
  Hundeführscheinprüfung mit dem entsprechenden Hund im Zeitraum von 21 bis 24 Monaten – gerechnet ab der erstmaligen positiven
  Absolvierung – zu wiederholen. Die Prüferin bzw. der Prüfer kann im Hinblick auf das Prüfungsergebnis Auflagen vorschreiben wie z.B.
  die Verkürzung bzw. die Verlängerung der Frist von 21 Monaten“ […].
* **§ 5a Abs 8a Satz 2 und 5:** „Bei Nichtbestehen der Hundeführscheinprüfung ist eine zweimalige Wiederholung innerhalb von sechs
  Monaten zulässig.“ und „Für die Verwahrerin bzw. den Verwahrer eines hundeführscheinpflichtigen Hundes ist bei Nichtbestehen der
  Hundeführscheinprüfung eine einmalige Wiederholung innerhalb von drei Monaten zulässig.“
* **§ 5a Abs 12 Satz 5 und 6:** „Wenn gegen die normierte Maulkorbpflicht das erste Mal zuwidergehandelt wird, sind der Behörde binnen 3
  Monaten sechs Trainingsstunden bei einer tierschutzqualifizierten Hundetrainerin bzw. bei einem tierschutzqualifizierten
  Hundetrainer nachzuweisen. Wird ein weiteres Mal gegen die Maulkorbpflicht binnen 2 Jahren zuwidergehandelt oder werden die sechs
  Trainingsstunden nicht rechtzeitig nachgewiesen, ist der Hundeführschein gemäß Abs. 8 binnen 3 Monaten zu wiederholen.“

Quelle aller Normzitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TierhalteG Wr §5a Abs4"` (und die Schreibweisen „TierhalteG Wr 1987“, „TierhaltG Wr. 1987“) beim
Verwaltungsgericht Wien, `--suchworte "Hundeführscheinprüfung wiederholen"` beim Verwaltungsgericht Wien (2 Treffer, nur Zitate des
Wortlauts von Abs 8 und 8a), `--suchworte "hundeführscheinpflichtig"` beim VwGH (0 Treffer); Abfragen vom 11. 12. 2026. Die beiden
Treffer in den Entscheidungstexten des VwGH (23. 12. 2026, siehe `Pflichthunde`) sagen zu den Fristen nichts; eine Entscheidung eines
Höchstgerichts dazu ist nicht gefunden. Im Volltext gelesen (Verwaltungsgericht Wien, ein Landesverwaltungsgericht):

* **VGW-001/042/9497/2025, 28. 7. 2025** (Beschluss, `ECLI:AT:LVWGWI:2025:VGW.001.042.9497.2025`): § 5a Abs 4 Satz 1 verpflichtet den
  Halter erst mit Ablauf der Frist von drei Monaten, in einer Klammer: »daher mit Ablauf der Dreimonatsfrist beginnend mit dem Zeitpunkt, in welchem kumulativ die
  Voraussetzung der Vollendung des sechsten Lebensmonats und zudem der Beginn der Haltung dieses mindestens sechsmonatigen Hundes in Wien
  erfüllt sind«; und: »Damit ist aber geklärt, dass vor diesem Zeitpunkt des Ablaufs dieser Dreimonatsfrist i.S.d. § 5a Abs. 4 erster
  Satz Wr. TierhalteG die Ablegung der Hundeprüfung noch nicht erforderlich ist«. Der Hund war etwa 2014 erworben worden, also längst
  erwachsen; das Verfahren wurde eingestellt, weil sich nicht erweisen ließ, dass er länger als etwa eine Woche in Wien gehalten wurde.
  Die Aussage über den sechsten Lebensmonat ist daher eine nicht tragende Nebenbemerkung; die Revision wurde nicht zugelassen
  (`beginn_spaeteres`, `erforderlich_erst_nach_ablauf`).
* **VGW-001/019/10957/2019, 30. 9. 2019** (Rechtssatz, `ECLI:AT:LVWGWI:2019:VGW.001.019.10957.2019`): »Die Haltung oder Verwahrung
  mehrere Hunde, für die ein Hundeführschein zu absolvieren ist, ohne im Besitz eines entsprechenden Sachkundenachweises
  (Hundeführschein) zu sein, begründet selbstständige, gesondert zu verfolgende und zu ahndende Verwaltungsübertretungen.« (Im Modell:
  Die Fristen laufen je Hund.)

## Spannungen

### Beim Welpen nennt nur eine Nebenbemerkung den Fristbeginn mit sechs Monaten
**Art:** Ergänzung

**Wortlaut:** § 5a Abs 4 Satz 1: „innerhalb von drei Monaten nach Aufnahme der Haltung eines Hundes gemäß Abs. 1“ (`LWI40016668`);
Abs 1 erfasst nur einen „mindestens 6 Monate alten Hund“.

**Rechtsprechung:** Verwaltungsgericht Wien VGW-001/042/9497/2025, 28. 7. 2025 (Beschluss; nicht tragende Nebenbemerkung in einer
Klammer, der Fall betraf einen erwachsenen Hund): »mit Ablauf der Dreimonatsfrist beginnend mit dem
Zeitpunkt, in welchem kumulativ die Voraussetzung der Vollendung des sechsten Lebensmonats und zudem der Beginn der Haltung dieses
mindestens sechsmonatigen Hundes in Wien erfüllt sind«.

**Modell:** Drei Lesarten. Nach der Bemerkung läuft die Frist ab dem späteren der beiden Tage (`halterFristEnde`). Nach dem Wortlaut
allein kann sie auch drei Monate ab Aufnahme laufen, frühestens aber mit dem sechsten Lebensmonat enden, weil erst dann Abs 1 gilt
(`halterFristFrueh`). Die Rechnung nur ab Aufnahme ohne Rücksicht auf das Alter (`halterFristEndeAbAufnahme`) endet beim Welpen, bevor
die Pflicht entsteht; sie steht nur zum Vergleich. `rechtzeitig` antwortet `ja` bis `halterFristFrueh`, `nein` nach `halterFristEnde`
(samt Verschiebung) und dazwischen `offen`. Für einen Welpen, der am 1. März 2026 geboren und am 15. Mai 2026 aufgenommen wird, sind das
der 1. September und der 1. Dezember 2026 (`welpe_lesarten`). Eine frühere Fassung des Abs 4 (`LWI40010416`) sagte ‚frühestens jedoch ab dem sechsten Lebensmonat des
Hundes‘; sie gilt nicht mehr.

## Befunde

* **Beim Welpen läuft die Frist im Modell ab dem sechsten Lebensmonat (Lesart nach einer Nebenbemerkung in VGW-001/042/9497/2025;
  `beginn_spaeteres`, `frist_nie_frueher_als_ab_aufnahme`, `welpe_lesarten`):** Für jedes Geburtsdatum und jeden Tag der Aufnahme
  (gültig, ab 2000) endet die Dreimonatsfrist nach dieser Lesart nie früher als drei Monate nach der Aufnahme; bei einem Hund, der bei der Aufnahme schon sechs Monate alt ist, fallen
  beide Lesarten zusammen (`gleich_wenn_schon_sechs_monate`). Vor dem Ablauf der Frist ist der Hundeführschein nicht „erforderlich“
  (`erforderlich_erst_nach_ablauf`); am letzten Tag der Frist noch nicht, am Tag danach schon (`halter_frist_grenze`).
* **Die Frist ist 89 bis 92 Tage lang (`halterfrist_laenge`)**, gerechnet ab dem Beginn nach der Lesart (Tag gleicher Benennung).
* **Das Wiederholungsfenster ist nie leer und 89 bis 92 Tage lang (`fenster_nie_leer`, `fenster_laenge`, `fenster_laenge_scharf`):**
  Für jeden Tag der ersten positiven Prüfung (gültig, ab 2000) liegt das Ende des Fensters (24 Monate) mindestens 89 und höchstens 92 Tage
  nach seinem Beginn (21 Monate); beide Werte werden erreicht. Verkürzt die Prüferin die 21 Monate, beginnt das Fenster nie später
  (`fenster_auflage_verkuerzt`). Wer am 31. Mai 2026 die erste Prüfung bestand, wiederholt zwischen dem 29. Februar 2028 und dem
  31. Mai 2028 (`fenster_31_mai`).
* **Nach Nichtbestehen hat der Verwahrer nie mehr Zeit als der Halter (`verwahrer_nie_laenger`):** drei gegen sechs Monate, für jeden
  Tag des Nichtbestehens.
* **„Binnen 2 Jahren“ beim zweiten Maulkorbverstoß (`zweiter_verstoss_tage`, `zweiter_verstoss_grenze`):** Ein zweiter Verstoß bis zum
  730. Tag nach dem ersten ist immer „binnen 2 Jahren“, ab dem 732. Tag nie; am 731. Tag hängt es an einem 29. Februar dazwischen. Die
  Folge (Training oder Wiederholung des Hundeführscheins) rechnet `maulkorbFolgeAm` aus Kalenderdaten (`maulkorb_kalender_beispiele`).

## Geltungsbeginn

§ 5a in dieser Fassung (LGBl. Nr. 6/2024) gilt seit dem 8. Februar 2024 (`geltungsbeginn`). Frühere Fassungen sagten teils anderes, etwa
‚eine einmalige Wiederholung innerhalb von drei Monaten‘ (`LWI40010416` Abs 8, bis 2. März 2018); ihr Übergang ist nicht gelesen. Beginnt
eine Frist vor dem 8. Februar 2024, oder sind die Angaben unmöglich (ungültiges Datum, Aufnahme vor der Geburt, weiterer Verstoß vor dem
ersten), geben die Fristfunktionen `none`.

**Annahmen (Lesarten):** (1) Fristen nach Monaten und Jahren enden am Tag gleicher Benennung, mit der Klemmregel am Monatsende
(`Grundlagen.Datum.plusMonate`); das Gesetz regelt die Berechnung nicht, das Modell überträgt §§ 902, 903 ABGB (materiell-rechtliche Frist
des Verwaltungsrechts, analog nach OGH RS0117587, siehe `Grundlagen/Lebensalter.lean`). (2) Der Hund ist „mindestens 6 Monate alt“ ab
dem Tag gleicher Benennung sechs Monate nach der Geburt (Konvention `vollendetAmAnfang` in `Grundlagen/Lebensalter.lean`). (3) Die Frist
nach Abs 8a läuft ab dem Tag des Nichtbestehens, die Frist für den Nachweis nach Abs 12 Satz 5 ab dem ersten Verstoß, „binnen 2 Jahren“
ab dem ersten Verstoß. (4) Der Zeitraum „von 21 bis 24 Monaten“ umfasst beide Enden: Er beginnt am Tag gleicher Benennung 21 Monate
nach der ersten positiven Prüfung und endet am Tag gleicher Benennung 24 Monate danach (Lesart). (5) Die Frist des Halters beginnt am
späteren der beiden Tage Aufnahme und Vollendung des sechsten Lebensmonats oder endet jedenfalls nicht vor dieser (Lesarten, siehe
Spannung). `aufnahme` ist der Beginn der Haltung dieses Hundes in Wien (so VGW-001/042/9497/2025), bei Zuzug also nicht der Tag des Erwerbs. (6) Eine Auflage, die die 21 Monate über 24 Monate hinaus verlängert, ist nicht modelliert (das Fenster wäre im
Modell leer).

## Nicht modelliert

* Die Frist des Verwahrers (Abs 4 Satz 2: „ab Beginn ihrer oder seiner Tätigkeit“, mit der Berechtigung, „auch mit einem ungeprüften Hund“
  tätig zu sein).
* Wann die Wiederholung nach einem zweiten Maulkorbverstoß „binnen 3 Monaten“ (Abs 12 Satz 6) beginnt; weitere Wiederholungen, die die
  Prüferin anordnet (Abs 8 Satz 3); die zehn Trainingsstunden vor der Anmeldung (Abs 8 Satz 2, Abs 8a Satz 1).
* Was gilt, wenn die Wiederholung im Fenster nach Abs 8 nicht bestanden wird und die sechs Monate des Abs 8a über das Ende des Fensters
  hinausreichen.
* Ob das Fristende an einem freien Tag auf den nächsten Werktag rückt, sagt das Gesetz nicht: `rechtzeitig`, `erforderlichAm`,
  `imFenster`, `wiederholungRechtzeitig` und `maulkorbFolgeAm` führen beide Enden und antworten dazwischen `offen` bzw. nicht. Die
  Funktionen, die ein Datum liefern, rechnen ohne Verschiebung.
* Frühere Fassungen und das Übergangsrecht (§ 15).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5a Abs 4, 8, 8a, 12 Wiener Tierhaltegesetz im Kalender, Verwaltungsgericht Wien VGW-001/042/9497/2025 | `frist_nie_frueher_als_ab_aufnahme`, `welpe_lesarten`, `fenster_laenge`, `zweiter_verstoss_tage`

namespace AustrianLawLean.WrTHG.HundefuehrscheinFristen

open AustrianLawLean.Grundlagen

/-! ## Frist des Halters nach der Aufnahme (§ 5a Abs 1 und 4) -/

/-- § 5a Abs 1 (Annahme 2): der Tag, ab dem ein Hund, der am `geb` geboren ist, „mindestens 6 Monate alt“ ist. -/
def sechsMonateAlt (geb : Datum) : Datum := geb.plusMonate 6

/-- Das spätere von zwei Daten. -/
def spaeteres (a b : Datum) : Datum := if Datum.le a b then b else a

/-- § 5a Abs 4 Satz 1, Lesart (Annahme 5, nach einer Nebenbemerkung in VGW-001/042/9497/2025): Die Frist beginnt mit dem späteren
    der beiden Tage, an dem der Hund sechs Monate alt ist und an dem die Haltung beginnt (Aufnahme). -/
def beginn (geb aufnahme : Datum) : Datum := spaeteres aufnahme (sechsMonateAlt geb)

/-- § 5a Abs 4 Satz 1: letzter Tag der Dreimonatsfrist des Halters, drei Monate nach `beginn` (Annahme 1). -/
def halterFristEnde (geb aufnahme : Datum) : Datum := (beginn geb aufnahme).plusMonate 3

/-- Gegenlesart zu § 5a Abs 4 Satz 1: drei Monate ab dem Tag der Aufnahme, ohne Rücksicht auf das Alter des Hundes. -/
def halterFristEndeAbAufnahme (aufnahme : Datum) : Datum := aufnahme.plusMonate 3

/-- Seit diesem Tag gilt § 5a in der modellierten Fassung (LGBl. Nr. 6/2024). -/
def geltungsbeginn : Datum := ⟨2024, 2, 8⟩

/-- Ein gültiges Datum, an dem oder nach dem die Fassung gilt. -/
def zulaessig (d : Datum) : Bool := d.gueltig && Datum.le geltungsbeginn d

/-- Lesart zu § 5a Abs 4 Satz 1 (siehe Spannung): drei Monate ab Aufnahme, frühestens aber der Tag, an dem der Hund sechs Monate alt ist. -/
def halterFristFrueh (geb aufnahme : Datum) : Datum := spaeteres (halterFristEndeAbAufnahme aufnahme) (sechsMonateAlt geb)

/-- Eine Handlung am Tag `tag`, wenn die Frist nach den Lesarten zwischen den Tagen `frueh` und `spaet` endet: `ja` bis `frueh`, `nein`
    nach `spaet` samt Verschiebung auf den nächsten Werktag (Tage wie § 33 Abs 2 AVG), dazwischen `offen`. **Lesart:** Ob §§ 902, 903 ABGB
    oder § 33 AVG diese Fristen verlängern, sagt das Gesetz nicht. Nur für Tage ab 2000. -/
def urteil (frueh spaet tag : Datum) : Grundlagen.Wertung.Wertung :=
  (Grundlagen.Fristende.Ende.aus frueh.toTag
    ((Grundlagen.Fristende.Fristfunktion.handlung .avg33).ende (Grundlagen.Fristende.argKalender .offen) spaet.toTag).spaet).rechtzeitig tag.toTag

/-- § 5a Abs 4 Satz 1: Ist eine Prüfung am Tag `bestanden` rechtzeitig? `none` bei unmöglichen Angaben, wenn die Frist vor dem
    `geltungsbeginn` begann oder die Prüfung vor 2000 lag. `aufnahme`: Beginn der Haltung in Wien. -/
def rechtzeitig (geb aufnahme bestanden : Datum) : Option Grundlagen.Wertung.Wertung :=
  if geb.gueltig && zulaessig (beginn geb aufnahme) && aufnahme.gueltig && Datum.le geb aufnahme && bestanden.gueltig &&
      decide (2000 ≤ bestanden.jahr) then
    some (urteil (halterFristFrueh geb aufnahme) (halterFristEnde geb aufnahme) bestanden)
  else none

/-- § 5a Abs 4 Satz 1, nach VGW-001/042/9497/2025: Ist der Hundeführschein am `stichtag` „erforderlich“, also die Dreimonatsfrist
    abgelaufen? `ja`, wenn eine Prüfung an diesem Tag jedenfalls zu spät wäre; `offen` zwischen den Lesarten. -/
def erforderlichAm (geb aufnahme stichtag : Datum) : Option Grundlagen.Wertung.Wertung :=
  (rechtzeitig geb aufnahme stichtag).map Grundlagen.Wertung.Wertung.nicht

/-- Die Halterfrist eines am 15. Dezember 2025 geborenen, am 15. August 2026 aufgenommenen Hundes endet am Sonntag, 15. November
    2026: Am Montag, 16. November, ist offen, ob die Prüfung noch rechtzeitig ist. -/
theorem halterfrist_sonntag :
    halterFristEnde ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ = ⟨2026, 11, 15⟩ ∧
    halterFristFrueh ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ = ⟨2026, 11, 15⟩ ∧
    rechtzeitig ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ ⟨2026, 11, 15⟩ = some .ja ∧
    rechtzeitig ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ ⟨2026, 11, 16⟩ = some .offen ∧
    rechtzeitig ⟨2025, 12, 15⟩ ⟨2026, 8, 15⟩ ⟨2026, 11, 17⟩ = some .nein := by
  decide +kernel

/-- Keine Antwort bei unmöglichen Angaben oder vor der Geltung: Aufnahme vor der Geburt; Frist, die am 7. Februar 2024 begann (am
    8. Februar 2024 schon eine Antwort). -/
theorem halterfrist_ohne_antwort :
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 9, 1⟩ = none ∧
    rechtzeitig ⟨2023, 1, 1⟩ ⟨2024, 2, 7⟩ ⟨2024, 3, 1⟩ = none ∧
    rechtzeitig ⟨2023, 1, 1⟩ ⟨2024, 2, 8⟩ ⟨2024, 3, 1⟩ = some .ja ∧
    rechtzeitig ⟨2025, 1, 1⟩ ⟨2026, 2, 30⟩ ⟨2026, 9, 1⟩ = none := by
  decide +kernel

/-- Das Datum sechs Monate nach einem gültigen Datum ist gültig und liegt nicht vor 2000, wenn das Ausgangsdatum es nicht tut
    (Hilfssatz). -/
theorem plusMonate_gueltig_2000 (d : Datum) (n : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (d.plusMonate n).gueltig = true ∧ 2000 ≤ (d.plusMonate n).jahr :=
  ⟨(Datum.plusMonate_klemmt d n hd).1, by simp only [Datum.plusMonate]; omega⟩

/-- Zwei Daten, die je nicht nach dem anderen liegen, sind gleich (für beliebige Werte; Hilfssatz). -/
theorem datum_le_antisymm (a b : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b a = true) : a = b := by
  obtain ⟨j, m, t⟩ := a
  obtain ⟨j', m', t'⟩ := b
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2
  simp only [Datum.mk.injEq]
  omega

/-- **Befund (Annahme 5): Die Frist beginnt am späteren Tag.** Für beliebige Daten: Ist der Hund bei der Aufnahme schon sechs Monate
    alt, ist der Beginn die Aufnahme; sonst (der Hund wird erst nach der Aufnahme sechs Monate alt) der Tag, an dem er sechs Monate alt
    wird. Dass der Beginn nicht vor der Aufnahme liegt, zeigt `aufnahme_le_beginn`. -/
theorem beginn_spaeteres (geb aufnahme : Datum) :
    (Datum.le (sechsMonateAlt geb) aufnahme = true → beginn geb aufnahme = aufnahme) ∧
    (Datum.le (sechsMonateAlt geb) aufnahme = false → Datum.le aufnahme (sechsMonateAlt geb) = true →
      beginn geb aufnahme = sechsMonateAlt geb) := by
  constructor
  · intro h
    simp only [beginn, spaeteres]
    split
    · next hle => exact datum_le_antisymm _ _ h hle
    · rfl
  · intro _ h2
    simp [beginn, spaeteres, h2]

/-- Der Beginn liegt nicht vor der Aufnahme (für beliebige Daten, ausgewiesen: Eigenschaft von `spaeteres`). -/
theorem aufnahme_le_beginn (geb aufnahme : Datum) : Datum.le aufnahme (beginn geb aufnahme) = true := by
  simp only [beginn, spaeteres]
  split
  · assumption
  · simp [Datum.le]

/-- Ist der Hund bei der Aufnahme schon sechs Monate alt, fallen beide Lesarten zusammen (für beliebige Daten). -/
theorem gleich_wenn_schon_sechs_monate (geb aufnahme : Datum) (h : Datum.le (sechsMonateAlt geb) aufnahme = true) :
    halterFristEnde geb aufnahme = halterFristEndeAbAufnahme aufnahme := by
  simp only [halterFristEnde, halterFristEndeAbAufnahme, (beginn_spaeteres geb aufnahme).1 h]

/-- **Befund: Die Frist nach der Lesart des Verwaltungsgerichts endet nie früher als drei Monate nach der Aufnahme.** Für jedes gültige
    Geburtsdatum und jeden gültigen Tag der Aufnahme ab 2000 (in Tageszahlen). -/
theorem frist_nie_frueher_als_ab_aufnahme (geb aufnahme : Datum) (hg : geb.gueltig = true) (ha : aufnahme.gueltig = true)
    (ha2 : 2000 ≤ aufnahme.jahr) :
    Datum.toTag (halterFristEndeAbAufnahme aufnahme) ≤ Datum.toTag (halterFristEnde geb aufnahme) := by
  have hb : (beginn geb aufnahme).gueltig = true := by
    simp only [beginn, spaeteres]
    split
    · exact (Datum.plusMonate_klemmt geb 6 hg).1
    · exact ha
  exact Datum.plusMonate_mono _ _ 3 ha hb ha2 (aufnahme_le_beginn geb aufnahme)

/-- **Befund: Die Dreimonatsfrist ist 89 bis 92 Tage lang**, gerechnet ab ihrem Beginn, für jedes gültige Geburtsdatum und jeden gültigen
    Tag der Aufnahme, beide ab 2000 (aus `Grundlagen.Datum.monate_laenge` mit drei Monaten). -/
theorem halterfrist_laenge (geb aufnahme : Datum) (hg : geb.gueltig = true) (hg2 : 2000 ≤ geb.jahr)
    (ha : aufnahme.gueltig = true) (ha2 : 2000 ≤ aufnahme.jahr) :
    Datum.toTag (beginn geb aufnahme) + 89 ≤ Datum.toTag (halterFristEnde geb aufnahme) ∧
    Datum.toTag (halterFristEnde geb aufnahme) ≤ Datum.toTag (beginn geb aufnahme) + 92 := by
  have hb : (beginn geb aufnahme).gueltig = true ∧ 2000 ≤ (beginn geb aufnahme).jahr := by
    simp only [beginn, spaeteres]
    split
    · exact plusMonate_gueltig_2000 geb 6 hg hg2
    · exact ⟨ha, ha2⟩
  exact Datum.monate_laenge _ 3 hb.1 hb.2

/-- Beispiel zu `halterfrist_laenge`: Ein Hund, der bei der Aufnahme am 30. November 2026 schon älter als sechs Monate ist: Die Frist endet am
    28. Februar 2027, 90 Tage später. -/
example : halterFristEnde ⟨2025, 1, 10⟩ ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    Datum.toTag ⟨2027, 2, 28⟩ = Datum.toTag ⟨2026, 11, 30⟩ + 90 := by
  decide

/-- **Befund (Spannung, siehe Kopf): die Lesarten beim Welpen.** Geboren am 1. März 2026, aufgenommen am 15. Mai 2026: Der Hund ist ab
    dem 1. September 2026 sechs Monate alt. Nach dem Verwaltungsgericht endet die Frist am 1. Dezember 2026; nach der Gegenlesart am
    15. August 2026, also vor dem Tag, an dem der Hund überhaupt unter Abs 1 fällt. -/
theorem welpe_lesarten :
    sechsMonateAlt ⟨2026, 3, 1⟩ = ⟨2026, 9, 1⟩ ∧
    halterFristEnde ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ = ⟨2026, 12, 1⟩ ∧
    halterFristEndeAbAufnahme ⟨2026, 5, 15⟩ = ⟨2026, 8, 15⟩ ∧
    halterFristFrueh ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ = ⟨2026, 9, 1⟩ ∧
    Datum.lt (halterFristEndeAbAufnahme ⟨2026, 5, 15⟩) (sechsMonateAlt ⟨2026, 3, 1⟩) = true := by
  decide

/-- Beispiel zu `frist_nie_frueher_als_ab_aufnahme`, an den Daten von `welpe_lesarten`: 15. August 2026 liegt nicht nach dem
    1. Dezember 2026. -/
example : Datum.toTag (halterFristEndeAbAufnahme ⟨2026, 5, 15⟩) ≤ Datum.toTag (halterFristEnde ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩) :=
  frist_nie_frueher_als_ab_aufnahme _ _ (by decide) (by decide) (by decide)

/-- Beispiel zu `gleich_wenn_schon_sechs_monate`: Ein Hund, geboren am 10. Jänner 2025, aufgenommen am 30. November 2026: beide Lesarten
    enden am 28. Februar 2027. -/
example : halterFristEnde ⟨2025, 1, 10⟩ ⟨2026, 11, 30⟩ = halterFristEndeAbAufnahme ⟨2026, 11, 30⟩ :=
  gleich_wenn_schon_sechs_monate _ _ (by decide)

/-- **Grenzen (§ 5a Abs 4 Satz 1):** Welpe aus `welpe_lesarten`: Prüfung am 1. September 2026 rechtzeitig, vom 2. September bis
    1. Dezember 2026 offen, ab dem 2. Dezember 2026 nicht mehr; ebenso, ob der Hundeführschein „erforderlich“ ist. -/
theorem halter_frist_grenze :
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 9, 1⟩ = some .ja ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 9, 2⟩ = some .offen ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 12, 1⟩ = some .offen ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 12, 2⟩ = some .nein ∧
    erforderlichAm ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 9, 1⟩ = some .nein ∧
    erforderlichAm ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 12, 1⟩ = some .offen ∧
    erforderlichAm ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 12, 2⟩ = some .ja := by
  decide +kernel

/-- **Befund (VGW-001/042/9497/2025): Erforderlich erst nach Ablauf.** Für beliebige Daten: Ist der Hundeführschein an einem Tag
    sicher „erforderlich“, ist eine Prüfung an diesem Tag sicher nicht mehr rechtzeitig. (Definitionssatz, ausgewiesen: wertet die
    Definition aus.) -/
theorem erforderlich_erst_nach_ablauf (geb aufnahme tag : Datum) (h : erforderlichAm geb aufnahme tag = some .ja) :
    rechtzeitig geb aufnahme tag = some .nein := by
  unfold erforderlichAm at h
  cases hr : rechtzeitig geb aufnahme tag with
  | none => rw [hr] at h; exact absurd h (by simp)
  | some w => rw [hr] at h; cases w <;> simp_all [Grundlagen.Wertung.Wertung.nicht]

/-! ## Wiederholungsfenster (§ 5a Abs 8) -/

/-- § 5a Abs 8 Satz 1 und 2: erster Tag des Fensters, `beginnMonate` Monate nach der ersten positiven Prüfung; in der Regel 21, die
    Prüferin kann die Frist durch Auflage verkürzen oder verlängern (Annahme 6). -/
def fensterBeginn (erste : Datum) (beginnMonate : Nat) : Datum := erste.plusMonate beginnMonate

/-- § 5a Abs 8 Satz 1: letzter Tag des Fensters, 24 Monate nach der ersten positiven Prüfung. -/
def fensterEnde (erste : Datum) : Datum := erste.plusMonate 24

/-- § 5a Abs 8 Satz 1: Liegt die Wiederholung am Tag `w` im Fenster? Beide Enden zählen mit (Annahme 4, Lesart); nach dem rechnerischen
    Ende an einem freien Tag `offen`. `none` bei unmöglichen Angaben, einer ersten Prüfung vor dem `geltungsbeginn` oder einer Auflage
    über 24 Monate (Annahme 6). -/
def imFenster (erste : Datum) (beginnMonate : Nat) (w : Datum) : Option Grundlagen.Wertung.Wertung :=
  if zulaessig erste && w.gueltig && decide (2000 ≤ w.jahr) && decide (beginnMonate ≤ 24) then
    some (if Datum.lt w (fensterBeginn erste beginnMonate) then .nein else urteil (fensterEnde erste) (fensterEnde erste) w)
  else none

/-- **Satz: Das Fenster ist nie leer**, solange die Auflage nicht über 24 Monate hinausgeht: Für jeden gültigen Tag der ersten Prüfung ab
    2000 und jede Zahl `beginnMonate ≤ 24` liegt der Beginn nicht nach dem Ende (aus `Grundlagen.Datum.plusMonate_mono_monate`). -/
theorem fenster_nie_leer (erste : Datum) (beginnMonate : Nat) (he : erste.gueltig = true) (he2 : 2000 ≤ erste.jahr)
    (hm : beginnMonate ≤ 24) :
    Datum.toTag (fensterBeginn erste beginnMonate) ≤ Datum.toTag (fensterEnde erste) :=
  Datum.plusMonate_mono_monate erste beginnMonate 24 he he2 hm

/-- Eine verkürzende Auflage lässt das Fenster nie später beginnen (für jeden gültigen Tag der ersten Prüfung ab 2000). -/
theorem fenster_auflage_verkuerzt (erste : Datum) (m m' : Nat) (he : erste.gueltig = true) (he2 : 2000 ≤ erste.jahr)
    (h : m ≤ m') : Datum.toTag (fensterBeginn erste m) ≤ Datum.toTag (fensterBeginn erste m') :=
  Datum.plusMonate_mono_monate erste m m' he he2 h

/-- Beispiel zu `fenster_nie_leer` und `fenster_auflage_verkuerzt`: Erste Prüfung am 31. Mai 2026; mit einer Auflage von 18 Monaten
    beginnt das Fenster am 30. November 2027, nicht nach dem Beginn mit 21 Monaten (29. Februar 2028) und nicht nach dem Ende
    (31. Mai 2028). -/
example : fensterBeginn ⟨2026, 5, 31⟩ 18 = ⟨2027, 11, 30⟩ ∧
    Datum.toTag (fensterBeginn ⟨2026, 5, 31⟩ 18) ≤ Datum.toTag (fensterBeginn ⟨2026, 5, 31⟩ 21) ∧
    Datum.toTag (fensterBeginn ⟨2026, 5, 31⟩ 21) ≤ Datum.toTag (fensterEnde ⟨2026, 5, 31⟩) :=
  ⟨by decide, fenster_auflage_verkuerzt _ _ _ (by decide) (by decide) (by decide),
    fenster_nie_leer _ _ (by decide) (by decide) (by decide)⟩

/-- **Befund: Das Wiederholungsfenster ist 89 bis 92 Tage lang.** Für jeden gültigen Tag der ersten positiven Prüfung ab 2000 liegt das Ende
    (24 Monate) mindestens 89 und höchstens 92 Tage nach dem Beginn (21 Monate). Das Fenster ist kein Dreimonatszeitraum ab seinem Beginn,
    weil beide Enden von der ersten Prüfung aus gerechnet und einzeln geklemmt werden (31. Mai 2026: Beginn 29. Februar 2028, Ende
    31. Mai 2028). Der Beweis geht die zwölf Monate der ersten Prüfung durch, mit und ohne Schaltjahr in den beiden Folgejahren. -/
theorem fenster_laenge (erste : Datum) (he : erste.gueltig = true) (he2 : 2000 ≤ erste.jahr) :
    Datum.toTag (fensterBeginn erste 21) + 89 ≤ Datum.toTag (fensterEnde erste) ∧
    Datum.toTag (fensterEnde erste) ≤ Datum.toTag (fensterBeginn erste 21) + 92 := by
  obtain ⟨j, m, t⟩ := erste
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at he
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := he
  simp only at h1 h2 h3 h4 he2
  have hs1 := Datum.tageVorJahr_succ (j + 1) (by omega)
  have hs0 := Datum.tageVorJahr_succ j he2
  simp only [fensterBeginn, fensterEnde]
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
    omega
  all_goals
    simp only [Datum.plusMonate, Nat.reduceAdd, Nat.reduceSub, Nat.reduceDiv, Nat.reduceMod] at h4 ⊢
    simp only [Datum.toTag, Datum.tageVorMonat, Datum.tageImMonat] at h4 ⊢
    rw [show j + 1 + 1 = j + 2 by omega] at hs1
    generalize Datum.schaltjahr j = s0 at *
    generalize Datum.schaltjahr (j + 1) = s1 at *
    generalize Datum.schaltjahr (j + 2) = s2 at *
    cases s0 <;> cases s1 <;> cases s2 <;> simp at hs0 hs1 h4 ⊢ <;> omega

/-- Beide Werte von `fenster_laenge` werden erreicht: erste Prüfung am 1. Mai 2025, Fenster vom 1. Februar 2027 bis 1. Mai 2027, 89 Tage;
    erste Prüfung am 1. Jänner 2026, Fenster vom 1. Oktober 2027 bis 1. Jänner 2028, 92 Tage. -/
theorem fenster_laenge_scharf :
    fensterBeginn ⟨2025, 5, 1⟩ 21 = ⟨2027, 2, 1⟩ ∧ fensterEnde ⟨2025, 5, 1⟩ = ⟨2027, 5, 1⟩ ∧
    Datum.toTag (fensterEnde ⟨2025, 5, 1⟩) = Datum.toTag (fensterBeginn ⟨2025, 5, 1⟩ 21) + 89 ∧
    fensterBeginn ⟨2026, 1, 1⟩ 21 = ⟨2027, 10, 1⟩ ∧ fensterEnde ⟨2026, 1, 1⟩ = ⟨2028, 1, 1⟩ ∧
    Datum.toTag (fensterEnde ⟨2026, 1, 1⟩) = Datum.toTag (fensterBeginn ⟨2026, 1, 1⟩ 21) + 92 := by
  decide

/-- **Grenzen des Fensters (§ 5a Abs 8 Satz 1):** Erste Prüfung am 31. Mai 2026: Das Fenster beginnt am 29. Februar 2028 (Klemmregel im
    Schaltjahr) und endet am 31. Mai 2028. Am 28. Februar 2028 ist es zu früh, am 29. Februar 2028 und am 31. Mai 2028 im Fenster, am
    1. Juni 2028 zu spät. -/
theorem fenster_31_mai :
    fensterBeginn ⟨2026, 5, 31⟩ 21 = ⟨2028, 2, 29⟩ ∧ fensterEnde ⟨2026, 5, 31⟩ = ⟨2028, 5, 31⟩ ∧
    imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 2, 28⟩ = some .nein ∧ imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 2, 29⟩ = some .ja ∧
    imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 5, 31⟩ = some .ja ∧ imFenster ⟨2026, 5, 31⟩ 21 ⟨2028, 6, 1⟩ = some .nein := by
  decide +kernel

/-- **Grenzfall Sonntag (§ 5a Abs 8 Satz 1):** Erste Prüfung am 4. Juni 2026: Das Fenster endet am Sonntag, 4. Juni 2028; der Montag ist
    Pfingstmontag. Am 4. Juni rechtzeitig, am 5. und 6. Juni offen, am 7. Juni 2028 nicht mehr. -/
theorem fenster_sonntag :
    imFenster ⟨2026, 6, 4⟩ 21 ⟨2028, 6, 4⟩ = some .ja ∧ imFenster ⟨2026, 6, 4⟩ 21 ⟨2028, 6, 5⟩ = some .offen ∧
    imFenster ⟨2026, 6, 4⟩ 21 ⟨2028, 6, 6⟩ = some .offen ∧ imFenster ⟨2026, 6, 4⟩ 21 ⟨2028, 6, 7⟩ = some .nein := by
  decide +kernel

/-- Keine Antwort für eine erste Prüfung vor der Geltung oder eine Auflage über 24 Monate. -/
theorem fenster_ohne_antwort :
    imFenster ⟨2024, 2, 7⟩ 21 ⟨2025, 12, 1⟩ = none ∧ imFenster ⟨2024, 2, 8⟩ 21 ⟨2025, 12, 1⟩ = some .ja ∧
    imFenster ⟨2026, 5, 31⟩ 25 ⟨2028, 5, 1⟩ = none := by
  decide +kernel

/-- Beispiel zu `fenster_laenge`: Für die erste Prüfung am 31. Mai 2026 liegen zwischen Beginn und Ende des Fensters 92 Tage. -/
example : Datum.toTag (fensterBeginn ⟨2026, 5, 31⟩ 21) + 89 ≤ Datum.toTag (fensterEnde ⟨2026, 5, 31⟩) ∧
    Datum.toTag (fensterEnde ⟨2026, 5, 31⟩) ≤ Datum.toTag (fensterBeginn ⟨2026, 5, 31⟩ 21) + 92 :=
  fenster_laenge _ (by decide) (by decide)

/-! ## Wiederholung nach Nichtbestehen (§ 5a Abs 8a) -/

/-- § 5a Abs 8a Satz 2 und 5: letzter Tag für die Wiederholungen nach einem Nichtbestehen am Tag `d`: Halter sechs Monate, Verwahrer drei
    Monate (Annahme 3). -/
def wiederholungBis (halter : Bool) (d : Datum) : Datum := d.plusMonate (if halter then 6 else 3)

/-- § 5a Abs 8a: Ist eine Wiederholung am Tag `w` nach einem Nichtbestehen am Tag `d` noch in der Frist? `none` bei unmöglichen
    Angaben (auch `w` vor `d`) oder einem Nichtbestehen vor dem `geltungsbeginn`. -/
def wiederholungRechtzeitig (halter : Bool) (d w : Datum) : Option Grundlagen.Wertung.Wertung :=
  if zulaessig d && w.gueltig && Datum.le d w then some (urteil (wiederholungBis halter d) (wiederholungBis halter d) w) else none

/-- **Grenzfall Sonntag (§ 5a Abs 8a):** Nichtbestehen am 15. Mai 2026: Die sechs Monate des Halters enden am Sonntag, 15. November 2026.
    Am 16. November offen, am 17. November nicht mehr; eine Wiederholung vor dem Nichtbestehen ist keine Eingabe. -/
theorem wiederholung_sonntag :
    wiederholungRechtzeitig true ⟨2026, 5, 15⟩ ⟨2026, 11, 15⟩ = some .ja ∧
    wiederholungRechtzeitig true ⟨2026, 5, 15⟩ ⟨2026, 11, 16⟩ = some .offen ∧
    wiederholungRechtzeitig true ⟨2026, 5, 15⟩ ⟨2026, 11, 17⟩ = some .nein ∧
    wiederholungRechtzeitig false ⟨2026, 5, 15⟩ ⟨2026, 11, 16⟩ = some .nein ∧
    wiederholungRechtzeitig true ⟨2026, 5, 15⟩ ⟨2026, 5, 14⟩ = none ∧
    wiederholungRechtzeitig true ⟨2024, 2, 7⟩ ⟨2024, 3, 1⟩ = none := by
  decide +kernel

/-- **Befund (§ 5a Abs 8a): Der Verwahrer hat nie mehr Zeit als der Halter**, für jeden gültigen Tag des Nichtbestehens ab 2000. -/
theorem verwahrer_nie_laenger (d : Datum) (hd : d.gueltig = true) (hd2 : 2000 ≤ d.jahr) :
    Datum.toTag (wiederholungBis false d) ≤ Datum.toTag (wiederholungBis true d) :=
  Datum.plusMonate_mono_monate d 3 6 hd hd2 (by decide)

/-- Beispiel zu `verwahrer_nie_laenger`: Nichtbestehen am 31. August 2026: Verwahrer bis 30. November 2026, Halter bis 28. Februar 2027. -/
example : wiederholungBis false ⟨2026, 8, 31⟩ = ⟨2026, 11, 30⟩ ∧ wiederholungBis true ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ ∧
    Datum.toTag (wiederholungBis false ⟨2026, 8, 31⟩) ≤ Datum.toTag (wiederholungBis true ⟨2026, 8, 31⟩) :=
  ⟨by decide, by decide, verwahrer_nie_laenger _ (by decide) (by decide)⟩

/-! ## Maulkorbverstoß (§ 5a Abs 12 Satz 5 und 6) -/

/-- § 5a Abs 12 Satz 5: letzter Tag für den Nachweis der sechs Trainingsstunden, drei Monate nach dem ersten Verstoß (Annahme 3). -/
def nachweisBis (erster : Datum) : Datum := erster.plusMonate 3

/-- § 5a Abs 12 Satz 6: Liegt der weitere Verstoß am Tag `zweiter` „binnen 2 Jahren“ nach dem ersten (nach ihm und spätestens am Tag
    gleicher Benennung zwei Jahre später, Annahme 3)? -/
def binnenZweiJahren (erster zweiter : Datum) : Bool :=
  Datum.lt erster zweiter && !Datum.lt (erster.plusMonate 24) zweiter

/-- § 5a Abs 12 Satz 5 und 6 im Kalender: erster Verstoß am Tag `erster`, ein weiterer Verstoß (`zweiter`, `none`: keiner), der Nachweis
    der Trainingsstunden (`nachweis`, `none`: noch keiner) und der Tag der Beurteilung (`stichtag`). Ein weiterer Verstoß zählt nur, wenn
    er „binnen 2 Jahren“ und nicht nach dem Stichtag liegt; dann steht die Wiederholung fest. Ein Nachweis zählt nur, wenn er nicht vor
    dem ersten Verstoß und nicht nach dem Stichtag liegt. Ein weiterer Verstoß nach mehr als zwei Jahren löst keine Wiederholung nach
    Satz 6 aus; ob er als neuer „erster“ Verstoß wieder Trainingsstunden verlangt, sagt das Modell nicht.

    `none`: unmögliche Angaben, erster Verstoß vor dem `geltungsbeginn`, offen, ob der Nachweis noch rechtzeitig ist (freier letzter
    Tag), oder ein weiterer Verstoß am selben Tag, bei dem offen ist, ob es ein „weiteres Mal“ ist. -/
def maulkorbFolgeAm (erster : Datum) (zweiter nachweis : Option Datum) (stichtag : Datum) :
    Option Hundefuehrschein.MaulkorbFolge :=
  if !(zulaessig erster && stichtag.gueltig && Datum.le erster stichtag &&
      zweiter.all (fun z => z.gueltig && Datum.le erster z) && nachweis.all Datum.gueltig) then none
  else if zweiter.any (fun z => binnenZweiJahren erster z && Datum.le z stichtag) then
    some (Hundefuehrschein.maulkorbFolge 1 true)
  else
    let gezaehlt := (nachweis.filter (fun n => Datum.le erster n && Datum.le n stichtag)).getD stichtag
    match urteil (nachweisBis erster) (nachweisBis erster) gezaehlt with
    | .ja => if zweiter == some erster then none else some (Hundefuehrschein.maulkorbFolge 0 true)
    | .nein => some (Hundefuehrschein.maulkorbFolge 0 false)
    | .offen => none

/-- Erster Verstoß am 14. März 2026: Das Ende, 14. Juni, ist ein Sonntag; ein Nachweis am Montag ist nicht sicher verspätet. Ein
    weiterer Verstoß am 1. April entscheidet trotzdem; ein Nachweis nach dem Stichtag wird nicht herangezogen. -/
theorem maulkorb_offen_und_weiterer :
    maulkorbFolgeAm ⟨2026, 3, 14⟩ none (some ⟨2026, 6, 15⟩) ⟨2026, 7, 1⟩ = none ∧
    maulkorbFolgeAm ⟨2026, 3, 14⟩ (some ⟨2026, 4, 1⟩) none ⟨2026, 6, 15⟩ = some .fuehrscheinWiederholen ∧
    maulkorbFolgeAm ⟨2026, 3, 14⟩ none (some ⟨2026, 6, 15⟩) ⟨2026, 6, 1⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 14⟩ (some ⟨2026, 3, 14⟩) none ⟨2026, 6, 1⟩ = none ∧
    maulkorbFolgeAm ⟨2026, 3, 14⟩ (some ⟨2026, 3, 14⟩) none ⟨2026, 6, 17⟩ = some .fuehrscheinWiederholen ∧
    maulkorbFolgeAm ⟨2026, 3, 14⟩ none none ⟨2026, 3, 13⟩ = none ∧
    maulkorbFolgeAm ⟨2026, 3, 14⟩ (some ⟨2026, 3, 13⟩) none ⟨2026, 6, 1⟩ = none ∧
    maulkorbFolgeAm ⟨2024, 2, 7⟩ none none ⟨2024, 3, 1⟩ = none := by
  decide +kernel

/-- **Befund (§ 5a Abs 12 Satz 6): „binnen 2 Jahren“ in Tagen.** Für jeden gültigen ersten und zweiten Verstoß ab 2000: Liegt der zweite
    nach dem ersten und höchstens 730 Tage danach, ist er „binnen 2 Jahren“; liegt er 732 Tage oder mehr danach, nicht (aus
    `Grundlagen.Datum.zwei_jahre_laenge`). -/
theorem zweiter_verstoss_tage (erster zweiter : Datum) (he : erster.gueltig = true) (he2 : 2000 ≤ erster.jahr)
    (hz : zweiter.gueltig = true) (hz2 : 2000 ≤ zweiter.jahr) :
    (Datum.toTag erster < Datum.toTag zweiter → Datum.toTag zweiter ≤ Datum.toTag erster + 730 →
      binnenZweiJahren erster zweiter = true) ∧
    (Datum.toTag erster + 732 ≤ Datum.toTag zweiter → binnenZweiJahren erster zweiter = false) := by
  have hl := Datum.zwei_jahre_laenge erster he he2
  have hp := plusMonate_gueltig_2000 erster 24 he he2
  constructor
  · intro h1 h2
    have hlt : Datum.lt erster zweiter = true := Datum.lt_of_toTag_lt _ _ he hz hz2 h1
    have hnlt : Datum.lt (erster.plusMonate 24) zweiter = false := by
      cases hc : Datum.lt (erster.plusMonate 24) zweiter with
      | false => rfl
      | true => have := Datum.toTag_lt _ _ hp.1 hz hp.2 hc; omega
    simp [binnenZweiJahren, hlt, hnlt]
  · intro h
    have hlt : Datum.lt (erster.plusMonate 24) zweiter = true :=
      Datum.lt_of_toTag_lt _ _ hp.1 hz hz2 (by omega)
    simp [binnenZweiJahren, hlt]

/-- Grenzen (§ 5a Abs 12 Satz 6): Erster Verstoß am 15. März 2026: ein weiterer am 15. März 2028 ist „binnen 2 Jahren“, am 16. März 2028
    nicht mehr; am selben Tag wie der erste liefert `binnenZweiJahren`
    `false`; was dann gilt, entscheidet `maulkorbFolgeAm` (offen). Erster Verstoß am 29. Februar 2028: am 28. Februar 2030 noch, am
    1. März 2030 nicht mehr (Klemmregel). -/
theorem zweiter_verstoss_grenze :
    binnenZweiJahren ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ = true ∧ binnenZweiJahren ⟨2026, 3, 15⟩ ⟨2028, 3, 16⟩ = false ∧
    binnenZweiJahren ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ = false ∧
    binnenZweiJahren ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = true ∧ binnenZweiJahren ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = false := by
  decide

/-- Beispiel zu `zweiter_verstoss_tage`: Erster Verstoß am 15. März 2026, zweiter am 14. März 2028 (730 Tage danach): binnen zwei Jahren. -/
example : binnenZweiJahren ⟨2026, 3, 15⟩ ⟨2028, 3, 14⟩ = true :=
  (zweiter_verstoss_tage _ _ (by decide) (by decide) (by decide) (by decide)).1 (by decide) (by decide)

/-- Beispiel zum zweiten Teil von `zweiter_verstoss_tage`: zweiter Verstoß am 17. März 2028 (733 Tage danach): nicht binnen zwei Jahren. -/
example : binnenZweiJahren ⟨2026, 3, 15⟩ ⟨2028, 3, 17⟩ = false :=
  (zweiter_verstoss_tage _ _ (by decide) (by decide) (by decide) (by decide)).2 (by decide)

/-- Am 731. Tag kommen beide Ausgänge vor: Vom 15. März 2026 zum 15. März 2028 sind es 731 Tage (mit dem 29. Februar 2028), binnen zwei
    Jahren; vom 15. März 2028 zum 16. März 2030 sind es ebenfalls 731 Tage, nicht mehr binnen zwei Jahren. -/
theorem zweiter_verstoss_tag_731 :
    Datum.toTag ⟨2028, 3, 15⟩ = Datum.toTag ⟨2026, 3, 15⟩ + 731 ∧ binnenZweiJahren ⟨2026, 3, 15⟩ ⟨2028, 3, 15⟩ = true ∧
    Datum.toTag ⟨2030, 3, 16⟩ = Datum.toTag ⟨2028, 3, 15⟩ + 731 ∧ binnenZweiJahren ⟨2028, 3, 15⟩ ⟨2030, 3, 16⟩ = false := by
  decide

/-- Beispiele für jeden Ausgang von `maulkorbFolgeAm`: erster Verstoß am 15. März 2026, Nachweis am 15. Juni 2026 (letzter Tag):
    Trainingsstunden genügen; Nachweis am 16. Juni 2026: Wiederholung; ohne Nachweis am 15. Juni 2026 noch Trainingsstunden, am
    16. Juni 2026 Wiederholung; weiterer Verstoß am 1. Februar 2028 trotz rechtzeitigem Nachweis: Wiederholung; weiterer Verstoß am
    1. April 2028: keine Wiederholung nach Satz 6. Grenzen des Stichtags: Am 1. Juni 2026 zählt ein weiterer Verstoß vom 1. Jänner 2027
    noch nicht; ein „Nachweis“ vom 1. Jänner 2025, vor dem ersten Verstoß, zählt nicht, am 1. Juli 2026 ist die Frist daher versäumt. -/
theorem maulkorb_kalender_beispiele :
    maulkorbFolgeAm ⟨2026, 3, 15⟩ none (some ⟨2026, 6, 15⟩) ⟨2026, 7, 1⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ none (some ⟨2026, 6, 16⟩) ⟨2026, 7, 1⟩ = some .fuehrscheinWiederholen ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ none none ⟨2026, 6, 15⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ none none ⟨2026, 6, 16⟩ = some .fuehrscheinWiederholen ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ (some ⟨2028, 2, 1⟩) (some ⟨2026, 5, 1⟩) ⟨2028, 2, 1⟩ = some .fuehrscheinWiederholen ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ (some ⟨2028, 4, 1⟩) (some ⟨2026, 5, 1⟩) ⟨2028, 4, 1⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ (some ⟨2027, 1, 1⟩) (some ⟨2026, 5, 1⟩) ⟨2026, 6, 1⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ (some ⟨2027, 1, 1⟩) (some ⟨2026, 5, 1⟩) ⟨2027, 1, 1⟩ = some .fuehrscheinWiederholen ∧
    maulkorbFolgeAm ⟨2026, 3, 15⟩ none (some ⟨2025, 1, 1⟩) ⟨2026, 7, 1⟩ = some .fuehrscheinWiederholen := by
  decide +kernel

/-- Ränder der Eingaben: Aufnahme am Tag der Geburt, Prüfung oder Wiederholung vor 2000, Auflage von 24 Monaten, Wiederholung am
    Tag des Nichtbestehens, Beurteilung und Nachweis am Tag des Verstoßes; ein Fristende am Karfreitag. -/
example :
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = some .ja ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2000, 1, 1⟩ = some .ja ∧
    rechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨1999, 12, 31⟩ = none ∧
    imFenster ⟨2026, 5, 31⟩ 24 ⟨2028, 5, 31⟩ = some .ja ∧
    imFenster ⟨2026, 5, 31⟩ 21 ⟨2000, 1, 1⟩ = some .nein ∧
    imFenster ⟨2026, 5, 31⟩ 21 ⟨1999, 12, 31⟩ = none ∧
    wiederholungRechtzeitig true ⟨2026, 5, 15⟩ ⟨2026, 5, 15⟩ = some .ja ∧
    wiederholungRechtzeitig true ⟨2026, 9, 26⟩ ⟨2027, 3, 29⟩ = some .offen ∧
    maulkorbFolgeAm ⟨2026, 3, 16⟩ none none ⟨2026, 3, 16⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 16⟩ none (some ⟨2026, 3, 16⟩) ⟨2026, 7, 1⟩ = some .sechsTrainingsstunden ∧
    maulkorbFolgeAm ⟨2026, 3, 16⟩ none (some ⟨2026, 6, 16⟩) ⟨2026, 6, 16⟩ = some .sechsTrainingsstunden := by
  decide +kernel

end AustrianLawLean.WrTHG.HundefuehrscheinFristen
