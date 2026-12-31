import AustrianLawLean.OoeLVBG.Teilzeit
import AustrianLawLean.OoeLVBG.Zeitwertkonto
import AustrianLawLean.OoeLVBG.Bildungskarenz
import AustrianLawLean.OoeLVBG.Aufnahme
import AustrianLawLean.OoeLVBG.Folgebeschaeftigung

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Teilzeit, Zeitwertkonto, Bildungskarenz, Aufnahme, Folgebeschäftigung)

Beispielfragen an die Module des Oö. Landes-Vertragsbedienstetengesetzes. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteOoeZeit

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.OoeLVBG

/-- **Frage:** Sie arbeiten als Vertragsbedienstete beim Land Oberösterreich und Ihr Kind ist sechs Jahre alt. Steht Ihnen Teilzeit
zur Betreuung zu?
**Antwort:** Ja, bis zum achten Geburtstag oder einem späteren Schuleintritt, wenn Sie auf einem passenden Arbeitsplatz arbeiten
können (§ 25a Abs 3 und 6 Oö. LVBG). -/
theorem frage_teilzeit : Teilzeit.teilzeit Teilzeit.musterLage = some .zuGewaehren := by decide +kernel

/-- **Frage:** Sie arbeiten beim Land Oberösterreich und Ihr Teilzeitwunsch zur Kinderbetreuung scheitert, weil es keinen passenden
Arbeitsplatz gibt. Muss der Dienstgeber sie trotzdem gewähren?
**Antwort:** Nein, dann ist die Teilzeit nicht zu gewähren (§ 25a Abs 6 Oö. LVBG). -/
theorem frage_teilzeit_platz :
    Teilzeit.teilzeit { Teilzeit.musterLage with verwendbar := .nein } = some .nichtZuGewaehren := by decide +kernel

/-- **Frage:** Können Sie als Vertragsbedienstete des Landes Oberösterreich bis zu 25 Prozent Ihres Bezugs auf ein Zeitwertkonto
legen?
**Antwort:** Ja, wenn ein Zeitwertkonto genehmigt ist: je nach Ansuchen 2 bis 25 ganze Prozentpunkte des Bezugs ohne
Kinderbeihilfe. Einen Anspruch auf die Genehmigung haben Sie nicht (§ 25c Abs 1 und 2 Oö. LVBG). -/
theorem frage_abzug : Zeitwertkonto.abzugZulaessig ⟨2027, 1, 1⟩ 25 = some .ja := by decide

/-- **Frage:** Sie sind 60 Jahre alt und arbeiten beim Land Oberösterreich. Können Sie noch ein Zeitwertkonto beginnen?
**Antwort:** Nein, das geht nur, solange Sie das 60. Lebensjahr noch nicht vollendet haben (§ 25c Abs 1 Oö. LVBG). -/
theorem frage_konto_alter :
    Zeitwertkonto.genehmigung { Zeitwertkonto.musterAnsuchen with geburt := ⟨1967, 1, 15⟩ } =
      some (.ausgeschlossen .zuAlt) := by decide +kernel

/-- **Frage:** Haben Sie als Vertragsbedienstete des Landes Oberösterreich Anspruch auf Bildungskarenz?
**Antwort:** Nein, sie kann nach sechs Monaten Dienst gewährt werden, wenn dienstliche Interessen nicht entgegenstehen; eine neue
frühestens vier Jahre nach Antritt der letzten (§ 48a Abs 1 Oö. LVBG). -/
theorem frage_bildungskarenz :
    Bildungskarenz.gewaehrbar Bildungskarenz.musterKarenz = some .imErmessen := by decide +kernel

/-- **Frage:** Sie arbeiten in Oberösterreich 40 Stunden beim Land. Kann Ihre Bildungsteilzeit auf 15 Stunden herabgesetzt werden?
**Antwort:** Nein, herabgesetzt werden darf höchstens um die Hälfte, also nicht unter 20 Stunden (§ 48a Abs 3 Oö. LVBG). -/
theorem frage_vertragsbediensteteooezeit_bildungsteilzeit : Bildungskarenz.herabsetzungZulaessig 2400 900 = false := by decide

/-- **Frage:** Kann das Land Oberösterreich Sie ohne österreichische Staatsbürgerschaft als Vertragsbedienstete aufnehmen, wenn Sie auch
nicht gleichgestellt sind und sich niemand Geeigneter mit Staatsbürgerschaft findet?
**Antwort:** Ja, wenn Sie die übrigen Voraussetzungen erfüllen: Auf einem nicht vorbehaltenen Arbeitsplatz kann von der Staatsbürgerschaft abgesehen werden; einen Anspruch haben Sie
darauf nicht. Wer nach § 3 Abs 2 gleichgestellt ist, braucht diese Nachsicht auf einem solchen Arbeitsplatz nicht (§§ 3 und 11 Oö. LVBG). -/
theorem frage_vertragsbediensteteooezeit_aufnahme :
    Aufnahme.aufnahme { Aufnahme.musterBewerbung with staat := .sonst, absehensGrund := .ja } = some .nurMitAbsehen := by
  decide +kernel

/-- **Frage:** Sie haben beim Land Oberösterreich Bescheide über eine Firma erlassen und wollen gleich danach dort arbeiten. Ist das
erlaubt?
**Antwort:** Das kommt darauf an. Sechs Monate nach dem Ende Ihres Dienstes ist es verboten, wenn alles zusammentrifft: Ihre Entscheidungen
der letzten zwölf Monate hatten Einfluss auf die Stellung der Firma, die Tätigkeit kann das Vertrauen in Ihre frühere Arbeit beeinträchtigen,
die Firma unterliegt keiner Kontrolle durch einen Rechnungshof, und keine Ausnahme greift. Ausnahmen sind: Das Verbot erschwert Ihr
Fortkommen unbillig, Ihr letztes Monatsentgelt liegt nicht über 17 Dreißigsteln der Höchstbeitragsgrundlage, der Dienstgeber hat Ihnen
einen Grund zum vorzeitigen Austritt gegeben oder aus bestimmten Gründen gekündigt, oder Ihr befristetes Dienstverhältnis ist ausgelaufen.
Bei Verstoß schulden Sie dem Land das Dreifache Ihres letzten Monatsentgelts (§ 51a Oö. LVBG). -/
theorem frage_vertragsbediensteteooezeit_folgebeschaeftigung :
    Folgebeschaeftigung.untersagt Folgebeschaeftigung.musterFall = some .ja ∧
      Folgebeschaeftigung.untersagt { Folgebeschaeftigung.musterFall with befristungAbgelaufen := true } = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.VertragsbediensteteOoeZeit
