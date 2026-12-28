import AustrianLawLean.FSGPV.Theoriepruefung1
import AustrianLawLean.FSGPV.Praxispruefung6
import AustrianLawLean.FSGPV.Pruefungsgebuehr15

/-!
# Fragen: Theorieprüfung und praktische Prüfung für den Führerschein

Beispielfragen an die Module zur Fahrprüfungsverordnung (`FSGPV/`). Die Antworten gelten im Modell (siehe Kopf der Dateien). Zu Wartefristen nach einer nicht bestandenen Prüfung siehe `Fragen/FuehrerscheinMachen`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fuehrerscheinpruefung

open AustrianLawLean.FSGPV
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie machen in Österreich Ihren ersten Führerschein, haben das Grundwissen bestanden und das Modul B nicht. Müssen Sie beides wiederholen?
    **Antwort:** Nein, nur das Modul B. Jedes Modul ist eine eigene Prüfung, und bei einem nicht bestandenen Modul ist nur dieses zu wiederholen (§ 1 Abs 3 Fahrprüfungsverordnung). Wie lange das bestandene Modul gilt, regelt die Verordnung an dieser Stelle nicht; lassen Sie nicht zu viel Zeit vergehen. -/
theorem frage_nur_ein_modul :
    Theoriepruefung1.noetigeModule ⟨2026, 12, 28⟩ [.B] [] [.GW] = some [.B] ∧
    Theoriepruefung1.noetigeModule ⟨2026, 12, 28⟩ [.B] [] [] = some [.GW, .B] := by
  decide +kernel

/-- **Frage:** Sie erreichen in Österreich bei der Theorieprüfung in einem Modul 79 von 100 Punkten. Sind Sie in diesem Modul durchgefallen?
    **Antwort:** Ja. Ein Modul ist mit mindestens 80 Prozent der höchstmöglichen Punkte bestanden (§ 2 Abs 2 Fahrprüfungsverordnung). Eine Frage zählt nur, wenn Sie alle richtigen Antworten und keine falsche angekreuzt haben. -/
theorem frage_punkte :
    Theoriepruefung1.modulBestanden ⟨2026, 12, 28⟩ 79 100 = some false ∧ Theoriepruefung1.modulBestanden ⟨2026, 12, 28⟩ 80 100 = some true ∧
    Theoriepruefung1.frageRichtig 2 1 0 = some false := by
  decide +kernel

/-- **Frage:** Sie können schlecht lesen. Können Sie die Theorieprüfung in Österreich mündlich ablegen?
    **Antwort:** Ja, wenn Sie das beantragen und ein psychologisches Gutachten bestätigt, dass Sie nicht lesen oder Gelesenes nicht verstehen können (§ 3 Abs 6 Fahrprüfungsverordnung). Schlecht zu lesen allein genügt ohne dieses Gutachten nicht. Die zusätzlichen Kosten des Fahrprüfers müssen Sie selbst tragen. -/
theorem frage_muendlich :
    Theoriepruefung1.anspruchMuendlich ⟨2026, 12, 28⟩ .ja .ja = .ja ∧ Theoriepruefung1.anspruchMuendlich ⟨2026, 12, 28⟩ .ja .nein = .nein ∧
    Theoriepruefung1.kostenDesPrueferZuErsetzen ⟨2026, 12, 28⟩ true = .ja := by
  decide +kernel

/-- **Frage:** Sie werden in Österreich am Tag Ihrer praktischen Prüfung für den B-Führerschein krank und kommen nicht. Müssen Sie trotzdem zahlen?
    **Antwort:** Ja, die halbe Prüfungsgebühr, also 30 Euro (§ 15 Abs 2 Fahrprüfungsverordnung). Gebührenfrei bleiben Sie nach dieser Regel nur, wenn Sie bis zwölf Uhr am Vortag bei Fahrschule, Behörde oder der bestellten Stelle absagen; eine Ausnahme für Krankheit nennt die Verordnung nicht.
    Das ist nur die Gebühr der Behörde; was die Fahrschule zusätzlich verlangt, steht in Ihrem Vertrag. -/
theorem frage_krank_am_pruefungstag :
    Pruefungsgebuehr15.absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 420 true = .nein ∧
    Pruefungsgebuehr15.geschuldetCent ⟨2026, 12, 28⟩ .B false .nichtRechtzeitigAbgesagt = some 3000 ∧
    Pruefungsgebuehr15.absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ 720 true = .ja := by
  decide +kernel

/-- **Frage:** Während Ihrer praktischen Prüfung in Österreich hat das Auto eine Panne, und die Fahrt wird abgebrochen. Müssen Sie beim nächsten Mal alles wiederholen?
    **Antwort:** Nicht unbedingt. Kann Ihnen die Weiterfahrt wegen eines unvorhergesehenen Ereignisses wie eines Fahrzeugdefekts nicht zugemutet werden, ist abzubrechen; waren Überprüfung am Fahrzeug und Übungen schon abgelegt, dürfen Sie verlangen, nur das Fahren im Verkehr zu wiederholen (§ 6 Abs 10 Fahrprüfungsverordnung).
    Die halbe Prüfungsgebühr ist trotzdem zu zahlen (§ 15 Abs 2). -/
theorem frage_panne :
    Praxispruefung6.abbruchlage ⟨2026, 12, 28⟩ .B [] .ja = .muss ∧ Praxispruefung6.nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true true = .ja ∧
    Praxispruefung6.nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true false = .nein ∧
    Pruefungsgebuehr15.geschuldetCent ⟨2026, 12, 28⟩ .B false .abbruchAbs10 = some 3000 := by
  decide +kernel

/-- **Frage:** Der Fahrprüfer sagt Ihnen bei der Prüfung in Österreich, Sie sollen verkehrt in eine Einbahn abbiegen, und Sie tun es. Wird Ihnen das als Fehler angerechnet?
    **Antwort:** Nein. Wer eine Weisung zu einem verbotenen Verhalten befolgt, darf deshalb nicht schlechter beurteilt werden (§ 6 Abs 5 Fahrprüfungsverordnung). Der Prüfer darf außerdem nur Weisungen geben, bei deren richtiger Befolgung voraussichtlich niemand gefährdet wird. -/
theorem frage_falsche_weisung :
    Praxispruefung6.zuUngunstenWertbar ⟨2026, 12, 28⟩ true true = .nein := by
  decide +kernel

/-- **Frage:** Sie machen in Österreich die Prüfung für A und B gemeinsam und bestehen nur B. Bekommen Sie trotzdem den Führerschein für B?
    **Antwort:** Ja, wenn Sie das wünschen: Sie erhalten den vorläufigen Führerschein für die bestandene Klasse (§ 6 Abs 11 Fahrprüfungsverordnung). Wird dann der Auftrag zur Herstellung des Führerscheins erteilt, gilt Ihr Antrag für die Klasse A als zurückgezogen. Wünschen Sie keinen Führerschein, wird vorerst nichts ausgehändigt. -/
theorem frage_nur_b_bestanden :
    Praxispruefung6.vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.A, .B] [.B] true = some [.B] ∧
    Praxispruefung6.vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.A, .B] [.B] false = some [] ∧
    Praxispruefung6.antragZurueckgezogen ⟨2026, 12, 28⟩ true true = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Fuehrerscheinpruefung
