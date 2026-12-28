import AustrianLawLean.OoeLVBG.Geschenke
import AustrianLawLean.OoeLVBG.Ueberstellung
import AustrianLawLean.OoeLVBG.Freijahr
import AustrianLawLean.OoeLVBG.Urlaubsvorgriff
import AustrianLawLean.OoeLVBG.Pflegekarenz
import AustrianLawLean.OoeLVBG.Praktikum

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Geschenke, Überstellung, Freijahr, Urlaubsvorgriff, Pflegekarenz, Praktikum)

Beispielfragen an die Module des Oö. Landes-Vertragsbedienstetengesetzes. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesdienstOoeKarenzPraktikum

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.OoeLVBG

/-- **Frage:** Darf ich als Vertragsbedienstete des Landes Oberösterreich einen Werbekalender von geringem Wert annehmen, den eine
Firma ortsüblich verschenkt? **Antwort:** Ja, das ist keine verbotene Geschenkannahme (§ 9a Abs 2), solange du damit keine
fortlaufende Einnahme anstrebst. -/
theorem frage_kalender :
    Geschenke.bewerten ⟨2026, 12, 1⟩ Geschenke.musterKalender = some .nein := by decide

/-- **Frage:** Darf ich in Oberösterreich eine Geldzuwendung eines Antragstellers annehmen? **Antwort:** Nein, § 9a Abs 1 verbietet
es (im Modell: keine der Ausnahmen der Abs 2, 6 und 7). -/
theorem frage_geld : Geschenke.bewerten ⟨2026, 12, 1⟩ Geschenke.musterGeld = some .ja := by decide

/-- **Frage:** Ich wechsle in Oberösterreich nach acht Jahren in der Entlohnungsgruppe c mit abgeschlossenem Studium in die Gruppe a.
Bleiben mir die acht Jahre? **Antwort:** Nein, vier Jahre werden abgezogen (§ 19 Abs 4 Oö. LVBG, wenn das Oö. GG 2001 nicht gilt). -/
theorem frage_ueberstellung :
    Ueberstellung.ueberstellungZeit ⟨2026, 9, 1⟩ .c .a false true 96 = some 48 := by decide

/-- **Frage:** Ich werde auf eigenen Wunsch in Oberösterreich in eine niedrigere Entlohnungsgruppe überstellt und habe kein
besonderes dienstliches Interesse dahinter. Bekomme ich eine Ergänzungszulage? **Antwort:** Nein (§ 19 Abs 9 Oö. LVBG). -/
theorem frage_zulage :
    Ueberstellung.ergaenzungszulage ⟨2026, 9, 1⟩ 280000 260000 true true false .nein = some .keine := by decide

/-- **Frage:** Habe ich als unbefristet Vertragsbedienstete des Landes Oberösterreich Anspruch auf ein Freijahr? **Antwort:** Nein,
es gibt keinen Anspruch; der Dienstgeber kann die Freistellung gewähren (§ 25b Abs 1 Oö. LVBG). Vier Jahre Rahmenzeit mit
zwölf Monaten Freistellung nach drei Jahren liegen innerhalb der Grenzen. -/
theorem frage_freijahr :
    Freijahr.gewaehrbar ⟨2026, 12, 1⟩ Freijahr.musterSabbatical = some .imErmessen := by decide

/-- **Frage:** Ich will mein Freijahr in Oberösterreich schon nach drei Monaten einer 48-monatigen Rahmenzeit antreten. Geht das?
**Antwort:** Nein, frühestens nach einem Drittel, außer der Dienstgeber sieht aus wichtigen Gründen davon ab (§ 25b Abs 2). -/
theorem frage_antritt :
    Freijahr.gewaehrbar ⟨2026, 12, 1⟩ { Freijahr.musterSabbatical with antrittNachMonaten := 3 } =
      some (.ausgeschlossen .zuFrueh) := by decide

/-- **Frage:** Ich habe mit Erlaubnis in Oberösterreich Urlaub aus dem nächsten Jahr verbraucht und kündige selbst, bevor der
Anspruch entsteht. Muss ich zahlen? **Antwort:** Ja, den für diese Tage bezogenen Teil des Entgelts (§ 40 Abs 2 und 3). -/
theorem frage_vorgriff :
    Urlaubsvorgriff.entschaedigung ⟨2026, 11, 1⟩ .vertragsbediensteter true true .eigeneKuendigung 150000 = some 150000 := by
  decide

/-- **Frage:** Ich werde aus dem Urlaub zurückgerufen (Land Oberösterreich). Bekomme ich Mehrauslagen ersetzt? **Antwort:** Ja,
die unvermeidlichen, soweit sie nicht schon nach den Reisegebühren zu ersetzen sind (§ 43 Abs 2). -/
theorem frage_rueckruf :
    Urlaubsvorgriff.mehrauslagen ⟨2026, 8, 1⟩ .vertragsbediensteter true 30000 0 0 .nein = some 30000 := by decide

/-- **Frage:** Bekomme ich in Oberösterreich Pflegekarenz für meine Mutter mit Pflegegeld der Stufe 2? **Antwort:** Nein, § 49 Abs 1a
verlangt mindestens Stufe 3 (für andere Freistellungen gelten andere Regeln). -/
theorem frage_stufe :
    Pflegekarenz.anspruchAngehoerige ⟨2026, 12, 1⟩ .ja .geradeLinie 2 .ja .ja = some .nein := by decide

/-- **Frage:** Wird meine Pflegekarenz nach § 49 Oö. LVBG für die Vorrückung berücksichtigt? **Antwort:** Ja, zur Hälfte, ab dem
Wiederantritt; für andere dienstzeitabhängige Rechte nicht (§ 49 Abs 5). -/
theorem frage_vorrueckung : Pflegekarenz.fuerVorrueckung 730 = 365 ∧ Pflegekarenz.fuerDienstzeitrechte 730 = 0 :=
  Pflegekarenz.haelfte_beispiel

/-- **Frage:** Ich mache ein Verwaltungspraktikum beim Land Oberösterreich. Habe ich nach zwei Monaten schon 20 Urlaubstage?
**Antwort:** Nein, in den ersten vier Monaten zwei Arbeitstage je begonnenem Monat, also vier (§ 72b Abs 3). -/
theorem frage_praktikum_urlaub : Praktikum.urlaubTage ⟨2026, 3, 1⟩ false 2 = some 4 := by decide

/-- **Frage:** Kann ich als Verwaltungspraktikantin in Oberösterreich Pflegekarenz nach § 49 nehmen? **Antwort:** Nein, § 72a Abs 3
nimmt die §§ 48 bis 50 aus. -/
theorem frage_praktikum_pflegekarenz : Praktikum.ausgenommen 49 "" = .ja := by decide

end AustrianLawLean.Fragen.LandesdienstOoeKarenzPraktikum
