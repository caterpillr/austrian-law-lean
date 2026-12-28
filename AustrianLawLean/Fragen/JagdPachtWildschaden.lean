import AustrianLawLean.StmkJagdG.Vorkehrungen
import AustrianLawLean.StmkJagdG.Schadensverfahren
import AustrianLawLean.StmkJagdG.Pachtbindung
import AustrianLawLean.TirJagdG.Verhuetung
import AustrianLawLean.TirJagdG.Pachtbindung

/-!
# Fragen: Wildschaden und Jagdpacht in Steiermark und Tirol

Beispielfragen an `StmkJagdG.Vorkehrungen`, `StmkJagdG.Schadensverfahren`, `StmkJagdG.Pachtbindung`, `TirJagdG.Verhuetung` und
`TirJagdG.Pachtbindung`. Die Antworten gelten im Modell unter den dort genannten Annahmen. Alle Zahlen und Daten sind erfunden.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdPachtWildschaden

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich habe in der Steiermark eine Aufforstung mit einem Wildzaun geschützt. Die Bäumchen sind inzwischen gesichert.
    Darf der Zaun bleiben (Stand Juni 2026)?
    **Antwort:** Nein: Sobald die Kultursicherung eingetreten ist, ist er zu entfernen (§ 62 Abs 1 Stmk. Jagdgesetz). Für Zäune,
    die schon am 6. Februar 2024 auf anderen Waldflächen standen, gilt eine eigene Übergangsregel (§ 82g Z 3). -/
theorem frage_zaun_nach_kultursicherung :
    StmkJagdG.Vorkehrungen.zaunBefugnis ⟨2026, 6, 1⟩
      { wald := true, wiederbewaldung := true, verjuengungEingeleitet := true, kulturGesichert := true } = some false := by
  decide

/-- **Frage:** Darf ich in der Steiermark am 1. August in meinem Ribiselgarten mit blinden Schreckschüssen Wild vertreiben?
    **Antwort:** Nein, nicht nach § 62: In Beerenobstanlagen ist das vom 15. März bis 31. Juli erlaubt (§ 62 Abs 2 Stmk. Jagdgesetz), in
    Weingärten vom 1. September bis 15. November; außerhalb dieser Zeit gibt § 62 die Befugnis nicht. Angenommen ist, dass
    kein artenschutzrechtlich geschütztes Wild betroffen ist. Klappern und Wildscheuchen bleiben erlaubt. -/
theorem frage_schreckschuss_ribisel :
    StmkJagdG.Vorkehrungen.schreckschuss ⟨2026, 8, 1⟩ .beerenobst true false false = some false ∧
    StmkJagdG.Vorkehrungen.schreckschuss ⟨2026, 7, 31⟩ .beerenobst true false false = some true := by
  decide

/-- **Frage:** Der Schiedsrichter hat in der Steiermark keinen Wildschaden festgestellt. Muss die Jagd seine Kosten bezahlen?
    **Antwort:** Nein: Dann trägt sie, wer den Antrag gestellt hat (§ 71 Abs 4 Stmk. Jagdgesetz), außer die Tragung ist einvernehmlich
    geregelt. -/
theorem frage_schiedsrichterkosten :
    StmkJagdG.Schadensverfahren.kosten ⟨2026, 6, 1⟩ false false = some .antragsteller := by
  decide

/-- **Frage:** Aus einem Wildgatter in der Steiermark ist am 1. August 2026 ein Damhirsch ausgebrochen, der Halter hat es am
    selben Tag gemeldet. Muss die Jagd ihn schon am 1. September erlegen?
    **Antwort:** Nein: Erst nach Ablauf der 42 Tage (§ 66 Stmk. Jagdgesetz), hier ab dem 13. September. Angenommen ist, dass der
    Ausbruch nachweislich ist; Stein- und Gamswild ist ausgenommen, innehabende und führende Stücke sind zu schonen. -/
theorem frage_damhirsch :
    StmkJagdG.Schadensverfahren.abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 1⟩ true false false = some .nein ∧
    StmkJagdG.Schadensverfahren.abschussPflicht ⟨2026, 8, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 9, 13⟩ true false false = some .ja := by
  decide +kernel

/-- **Frage:** Unsere Jagdgesellschaft hat eine Gemeindejagd in der Steiermark gepachtet. Ich bin ausgeschieden, die Genehmigung
    des Wechsels steht noch aus. Hafte ich weiter mit?
    **Antwort:** Ja: Bis zur Genehmigung bleibt die solidarische Haftung aller im Gesellschaftsvertrag angeführten Mitglieder
    aufrecht (§ 15 Abs 8 Stmk. Jagdgesetz). Wird die Zustimmung oder Genehmigung versagt, erlischt das Pachtverhältnis. -/
theorem frage_ausgeschieden_haftung :
    StmkJagdG.Pachtbindung.ausgeschiedenHaftet ⟨2026, 1, 1⟩ .gemeindejagd false = some .ja ∧
    StmkJagdG.Pachtbindung.auswechslung ⟨2026, 1, 1⟩ false .erteilt .versagt = some .pachtErlischt := by
  decide

/-- **Frage:** In Tirol reißt gerade ein Wolf auf meiner Weide Schafe. Darf der Jäger ihn erlegen, ohne auf eine Verständigung
    der Landesregierung zu warten?
    **Antwort:** Ja, wenn er zum berechtigten Kreis gehört (Jagdausübungsberechtigte, Jagdschutzorgane, Jagdkarte mit
    ganzjähriger Erlaubnis), das Leben oder die Gesundheit der Tiere gegenwärtig gefährdet oder unmittelbar bedroht ist und nur zugelassene Methoden
    verwendet werden (§ 52b Abs 1 Tir. Jagdgesetz, seit 1. April 2026). Bauern ohne diese Stellung nennt die Bestimmung nicht. -/
theorem frage_wolf_auf_der_weide :
    TirJagdG.Verhuetung.entnahmeAkut ⟨2026, 6, 1⟩ .jagdausuebungsberechtigt true true .ja = some .ja ∧
    TirJagdG.Verhuetung.entnahmeAkut ⟨2026, 6, 1⟩ .sonstige true true .ja = some .nein := by
  decide

/-- **Frage:** Ein Wolf hat am 1. Mai 2026 in Tirol Schafe gerissen. Die Behörde hat die Jäger verständigt. Darf er auch am
    1. Juli noch nach diesem Ereignis erlegt werden?
    **Antwort:** Nein: Die Entnahme nach einem Ereignis ist nur acht Wochen zulässig, hier bis 26. Juni (§ 52b Abs 2 Tir.
    Jagdgesetz; die Frist ist als bloßer Zeitablauf gerechnet). Eine neue akute Gefahr ist davon unberührt (Abs 1). -/
theorem frage_acht_wochen :
    TirJagdG.Verhuetung.entnahmeNachEreignis ⟨2026, 7, 1⟩ .jagdschutzorgan false TirJagdG.Verhuetung.musterEreignis .ja =
      some .nein := by
  decide +kernel

/-- **Frage:** Ich verpachte in Tirol eine Jagd. Mein Pächter gibt mir auf Nachfrage keine Auskunft über den Abschussplan. Kann
    ich nach vier Wochen zur Bezirksbehörde?
    **Antwort:** Ja: Nach drei Wochen ohne Auskunft erteilt sie die Behörde auf Antrag (§ 18 Abs 2 Tir. Jagdgesetz). -/
theorem frage_auskunft :
    TirJagdG.Pachtbindung.auskunftBeiBehoerde ⟨2026, 6, 1⟩ none false ⟨2026, 6, 29⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Darf ich in Tirol meine gepachtete Jagd an einen Freund weiterverpachten?
    **Antwort:** Nein: Die Unterverpachtung ist unzulässig (§ 19 Abs 2 Tir. Jagdgesetz). Auch ein Wildabschussvertrag darf weder
    Jagdleitung noch Jagdschutz noch die Haftung für Wildschäden übertragen (§ 20a Abs 1). -/
theorem frage_unterverpachtung :
    TirJagdG.Pachtbindung.unterverpachtungZulaessig ⟨2026, 6, 1⟩ = some false ∧
    TirJagdG.Pachtbindung.uebertragungZulaessig ⟨2026, 6, 1⟩ .haftung false false .nein .nein = some .nein := by
  decide

end AustrianLawLean.Fragen.JagdPachtWildschaden
