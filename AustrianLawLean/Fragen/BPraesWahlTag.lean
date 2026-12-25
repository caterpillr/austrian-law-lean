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

/-- **Frage:** Sie haben bei der Bundespräsidentenwahl zwei Kandidaten angekreuzt. Zählt Ihr Stimmzettel?
    **Antwort:** Nein, mit zwei angekreuzten Namen ist er ungültig. -/
theorem frage_zwei_kreuze : urteil .namen { musterZettel with werber := [0, 1] } = .ungueltig := by decide

/-- **Frage:** Sie haben bei der Bundespräsidentenwahl kein Kreuz gemacht, aber alle Namen bis auf einen
    durchgestrichen. Ist Ihr Stimmzettel gültig?
    **Antwort:** Ja, wenn eindeutig zu erkennen ist, wen Sie wählen wollten. Das beurteilt die Wahlbehörde. -/
theorem frage_durchgestrichen :
    urteil .namen { musterZettel with werber := [2] } = .gueltig (.werber 2) ∧
    urteil .namen { musterZettel with werber := [2], eindeutig := .offen } = .offen := by decide

/-- **Frage:** Sie haben neben Ihr Kreuz etwas auf den Stimmzettel für die Bundespräsidentenwahl geschrieben. Ist er
    damit ungültig?
    **Antwort:** Nein, zusätzliche Worte oder Zeichen schaden nicht, solange sich daraus kein Grund für Ungültigkeit
    ergibt. -/
theorem frage_bemerkung : urteil .namen { musterZettel with bemerkungen := true } = .gueltig (.werber 0) := by
  decide

/-- **Frage:** Sie haben bei der Bundespräsidentenwahl Ihr blaues Wahlkuvert beschriftet. Zählt Ihre Stimme?
    **Antwort:** Nein, sie zählt nicht. Bei der Briefwahl ist die Stimmabgabe dann nichtig, sie zählt also gar nicht
    mit. Im Wahllokal zählt sie als ungültige Stimme. -/
theorem frage_kuvert_beschriftet :
    kuvertUrteil .erster .namen ⟨true, true, [musterZettel]⟩ = .nichtig ∧
    kuvertUrteil .erster .namen ⟨false, true, [musterZettel]⟩ = .ungueltig := by decide

/-- **Frage:** Sie kreuzen in der Stichwahl auf einem Stimmzettel aus dem ersten Durchgang jemanden an, der
    ausgeschieden ist. Zählt das?
    **Antwort:** Nein, ein Stimmzettel aus dem falschen Durchgang ist ungültig. Stimmen für ausgeschiedene
    Kandidaten sind ebenfalls ungültig. -/
theorem frage_stichwahl_ausgeschieden :
    urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [2], richtigerWahlgang := false } = .ungueltig ∧
    urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [2] } = .ungueltig := by decide

/-- **Frage:** Sie können nicht zum Gemeindeamt. Kann Ihr Bruder die Wahlkarte für Sie beantragen?
    **Antwort:** Nein, den Antrag müssen Sie selbst stellen. -/
theorem frage_vertreter :
    antragZulaessig beispielWahltag beispielAusschreibung { beispielAntrag with selbst := false } = some .nein := by
  decide

/-- **Frage:** Es ist Freitag vor der Bundespräsidentenwahl, 11 Uhr, und Sie haben noch keine Wahlkarte. Bekommen
    Sie noch eine?
    **Antwort:** Ja, wenn Sie Anspruch haben, den Grund nennen und sie bis 12 Uhr selbst mündlich beantragen.
    Schriftlich geht es nur, wenn eine Person mit Ihrer Vollmacht die Karte persönlich übernehmen kann. Ob es
    reicht, wenn Sie die Karte selbst abholen, ist offen. -/
theorem frage_freitag :
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with form := .muendlich, tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 } = some .ja ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 } = some .nein ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with uebergabeAnBevollmaechtigte := true, tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 }
      = some .ja ∧
    antragZulaessig beispielWahltag beispielAusschreibung
      { beispielAntrag with selbstabholung := true, tag := AVG.Fristen.tagNr 2028 4 21, minute := 660 }
      = some .offen := by decide

/-- **Frage:** Sie haben Ihre Wahlkarte verloren. Bekommen Sie eine neue?
    **Antwort:** Nein, für verlorene Wahlkarten gibt es kein Duplikat. -/
theorem frage_verloren :
    duplikat beispielWahltag true false false false false = some .ausgeschlossen := by decide

/-- **Frage:** Sie haben bei der Bundespräsidentenwahl Einwände gegen die Zahlen der Landeswahlbehörde. Können Sie
    als Wählerin oder Wähler selbst Einspruch erheben?
    **Antwort:** Nein, Einspruch kann nur die Person erheben, die einen veröffentlichten Wahlvorschlag offiziell
    vertritt. Dafür sind 48 Stunden nach der Bekanntgabe Zeit. -/
theorem frage_einspruch :
    einspruchsweg beispielVerlautbarung { beispielEinspruch with vomVertreter := false } .ja = .unzulaessig ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with eingang := beispielVerlautbarung + 2881 } .ja =
      .unzulaessig := by
  decide

end AustrianLawLean.Fragen.BPraesWahlTag
