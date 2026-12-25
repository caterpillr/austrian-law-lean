import AustrianLawLean.BPraesWG.Stimmzettel
import AustrianLawLean.BPraesWG.Wahlkarte
import AustrianLawLean.BPraesWG.Verfahren

/-!
# Fragen: Wahlkarte, Stimmzettel und Einspruch bei der Bundespräsidentenwahl

Beispielfragen an die Module `BPraesWG/Stimmzettel.lean`, `BPraesWG/Wahlkarte.lean` und `BPraesWG/Verfahren.lean`.
Die Antworten gelten im Modell (siehe Dateikopf der Module) für Wahlen ab 1. Jänner 2024; die Beispiele nehmen
einen Wahlsonntag am 23. April 2028 an. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BPraesWahlTag

open AustrianLawLean.BPraesWG.Stimmzettel
open AustrianLawLean.BPraesWG.Wahlkarte
open AustrianLawLean.BPraesWG.Verfahren
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich habe zwei Kandidaten angekreuzt. Zählt mein Stimmzettel?
    **Antwort:** Nein, er ist ungültig (§ 13 Abs 1 Z 4 BPräsWG). -/
theorem frage_zwei_kreuze : urteil .namen { musterZettel with werber := [0, 1] } = .ungueltig := by decide

/-- **Frage:** Ich habe kein Kreuz gemacht, sondern alle Namen bis auf einen durchgestrichen. Ist das gültig?
    **Antwort:** Ja, wenn daraus eindeutig zu erkennen ist, wen Sie wählen wollten (§ 12 Abs 2 BPräsWG); das beurteilt die
    Wahlbehörde. -/
theorem frage_durchgestrichen :
    urteil .namen { musterZettel with werber := [2] } = .gueltig (.werber 2) ∧
    urteil .namen { musterZettel with werber := [2], eindeutig := .offen } = .offen := by decide

/-- **Frage:** Ich habe neben meinem Kreuz etwas auf den Stimmzettel geschrieben. Ist er damit ungültig?
    **Antwort:** Nein, sonstige Worte oder Zeichen schaden nicht, solange sich daraus kein Ungültigkeitsgrund
    ergibt (§ 13 Abs 3 BPräsWG). -/
theorem frage_bemerkung : urteil .namen { musterZettel with bemerkungen := true } = .gueltig (.werber 0) := by
  decide

/-- **Frage:** Ich habe mein blaues Wahlkuvert beschriftet. Zählt meine Stimme?
    **Antwort:** Nein. In der Briefwahl ist die Stimmabgabe dann nichtig (§ 10 Abs 5 Z 12 BPräsWG), im Wahllokal
    zählt das Kuvert als ungültiger Stimmzettel (§ 13 Abs 2 BPräsWG, nach dem Wortlaut). -/
theorem frage_kuvert_beschriftet :
    kuvertUrteil .erster .namen ⟨true, true, [musterZettel]⟩ = .nichtig ∧
    kuvertUrteil .erster .namen ⟨false, true, [musterZettel]⟩ = .ungueltig := by decide

/-- **Frage:** In der Stichwahl kreuze ich auf einem Stimmzettel aus dem ersten Wahlgang einen ausgeschiedenen
    Kandidaten an. Zählt das?
    **Antwort:** Nein, der Stimmzettel eines anderen Wahlgangs ist ungültig (§ 13 Abs 1 Z 1 BPräsWG), und Stimmen für
    ausgeschiedene Wahlwerber sind es in der Stichwahl ebenfalls (§ 20 Abs 2 BPräsWG). -/
theorem frage_stichwahl_ausgeschieden :
    urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [2], richtigerWahlgang := false } = .ungueltig ∧
    urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [2] } = .ungueltig := by decide

/-- **Frage:** Kann mein Bruder die Wahlkarte für mich beantragen?
    **Antwort:** Nein, Rechtshandlungen eines Vertreters beim Antrag sind nicht zulässig (§ 5a Abs 4 BPräsWG). -/
theorem frage_vertreter :
    antragZulaessig beispielWahltag beispielAusschreibung { beispielAntrag with selbst := false } = some false := by
  decide

/-- **Frage:** Es ist Freitag vor der Wahl, 11 Uhr. Bekomme ich noch eine Wahlkarte?
    **Antwort:** Ja, mündlich bis Freitag 12.00 Uhr, mit Grund und durch Sie selbst (§ 5a Abs 4 BPräsWG), wenn Sie
    Anspruch haben; schriftlich nur, wenn die Karte persönlich an eine bevollmächtigte Person übergeben werden
    kann (ob es genügt, dass Sie die Karte selbst abholen, sagt das Gesetz
    nicht). -/
theorem frage_freitag :
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with form := .muendlich, tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 } = some true ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 } = some false ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with uebergabeAnBevollmaechtigte := true, tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 }
      = some true := by decide

/-- **Frage:** Meine Wahlkarte ist verloren gegangen. Bekomme ich eine neue?
    **Antwort:** Nein, Duplikate für abhanden gekommene Wahlkarten gibt es nicht (§ 5a Abs 10 BPräsWG). -/
theorem frage_verloren :
    duplikat beispielWahltag true false false false false = some .ausgeschlossen := by decide

/-- **Frage:** Ich habe als Wahlberechtigter gegen die Zahlen der Landeswahlbehörde etwas einzuwenden. Kann ich
    selbst Einspruch erheben?
    **Antwort:** Nein, Einspruch kann nur der zustellungsbevollmächtigte Vertreter eines veröffentlichten
    Wahlvorschlags erheben, binnen 48 Stunden nach der Verlautbarung (§ 16 Abs 1 BPräsWG). -/
theorem frage_einspruch :
    einspruchsweg beispielVerlautbarung { beispielEinspruch with vomVertreter := false } .ja = .unzulaessig ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with eingang := beispielVerlautbarung + 2881 } .ja =
      .unzulaessig := by
  decide

end AustrianLawLean.Fragen.BPraesWahlTag
