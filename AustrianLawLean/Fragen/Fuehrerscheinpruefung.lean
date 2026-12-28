import AustrianLawLean.FSG.Pruefung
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
    **Antwort:** Nein, nur das Modul B, denn jedes Modul ist eine eigene Prüfung. Die theoretische Prüfung ist aber neu abzulegen, wenn Sie die praktische Prüfung nicht innerhalb von 18 Monaten nach Bestehen der Theorie bestehen. Ab welchem Modul die 18 Monate laufen, ist nicht geklärt. -/
theorem frage_nur_ein_modul :
    Theoriepruefung1.noetigeModule ⟨2026, 12, 28⟩ [.B] [] [.GW] = some [.B] ∧
    Theoriepruefung1.noetigeModule ⟨2026, 12, 28⟩ [.B] [] [] = some [.GW, .B] ∧
    FSG.Pruefung.theorieGiltNoch ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja ∧ FSG.Pruefung.theorieGiltNoch ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie erreichen in Österreich bei der Theorieprüfung in einem Modul 79 von 100 Punkten. Sind Sie in diesem Modul durchgefallen?
    **Antwort:** Ja. Ein Modul ist mit mindestens 80 Prozent der höchstmöglichen Punkte bestanden. Eine Frage zählt nur, wenn Sie alle richtigen Antworten und keine falsche angekreuzt haben. -/
theorem frage_punkte :
    Theoriepruefung1.modulBestanden ⟨2026, 12, 28⟩ 79 100 = some false ∧ Theoriepruefung1.modulBestanden ⟨2026, 12, 28⟩ 80 100 = some true ∧
    Theoriepruefung1.frageRichtig 2 1 0 = some false := by
  decide +kernel

/-- **Frage:** Sie können schlecht lesen. Können Sie die Theorieprüfung in Österreich mündlich ablegen?
    **Antwort:** Nicht unbedingt. Nur wenn Sie es beantragen und ein psychologisches Gutachten zeigt, dass Sie nicht lesen oder Gelesenes nicht verstehen können, muss die Behörde das bewilligen. Schlecht zu lesen allein genügt nicht. Die zusätzlichen Kosten des Fahrprüfers zahlen Sie selbst, derzeit wohl 90 Euro. -/
theorem frage_theorie_muendlich :
    Theoriepruefung1.anspruchMuendlich ⟨2026, 12, 28⟩ .ja .ja = .ja ∧ Theoriepruefung1.anspruchMuendlich ⟨2026, 12, 28⟩ .ja .nein = .nein ∧
    Theoriepruefung1.kostenDesPrueferZuErsetzen ⟨2026, 12, 28⟩ true = .ja ∧ Theoriepruefung1.kostenDesPrueferCent ⟨2026, 12, 28⟩ true = some 9000 := by
  decide +kernel

/-- **Frage:** Sie werden in Österreich am Tag Ihrer praktischen Prüfung für den B-Führerschein krank und kommen nicht. Müssen Sie trotzdem zahlen?
    **Antwort:** Ja, die halbe Prüfungsgebühr, also 30 Euro. Gebührenfrei bleiben Sie nur, wenn Sie bis zwölf Uhr am Vortag bei Fahrschule, Behörde oder Prüfungsstelle absagen, eine Ausnahme für Krankheit gibt es nicht. Ist der Tag davor ein Sonntag oder Feiertag, ist ungeklärt, ob eine spätere Absage noch reicht.
    Das ist nur die Gebühr der Behörde; was die Fahrschule zusätzlich verlangt, steht in Ihrem Vertrag. -/
theorem frage_krank_am_pruefungstag :
    Pruefungsgebuehr15.absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 10⟩ 420 true = .nein ∧
    Pruefungsgebuehr15.geschuldetCent ⟨2026, 12, 28⟩ .B false .nichtRechtzeitigAbgesagt = some 3000 ∧
    Pruefungsgebuehr15.absageRechtzeitig ⟨2026, 12, 10⟩ ⟨2026, 12, 9⟩ 720 true = .ja ∧
    Pruefungsgebuehr15.absageRechtzeitig ⟨2026, 12, 7⟩ ⟨2026, 12, 7⟩ 420 true = .offen := by
  decide +kernel

/-- **Frage:** Während Ihrer praktischen Prüfung in Österreich hat das Auto eine Panne, und die Fahrt wird abgebrochen. Müssen Sie beim nächsten Mal alles wiederholen?
    **Antwort:** Nicht unbedingt. Kann Ihnen die Weiterfahrt wegen eines unvorhergesehenen Ereignisses wie eines Fahrzeugdefekts nicht zugemutet werden, ist die Prüfung abzubrechen. Waren Überprüfung am Fahrzeug und Übungen schon abgelegt, können Sie verlangen, beim nächsten Mal nur das Fahren im Verkehr zu wiederholen.
    Die halbe Prüfungsgebühr ist trotzdem zu zahlen. -/
theorem frage_panne :
    Praxispruefung6.abbruchlage ⟨2026, 12, 28⟩ .B [] .ja = .muss ∧ Praxispruefung6.nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true true = .ja ∧
    Praxispruefung6.nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true false = .nein ∧
    Praxispruefung6.ablaufZulaessig ⟨2026, 12, 28⟩ [.verkehr] false (Praxispruefung6.nurVerkehrWiederholbar ⟨2026, 12, 28⟩ true true true) = .ja ∧
    Pruefungsgebuehr15.geschuldetCent ⟨2026, 12, 28⟩ .B false .abbruchAbs10 = some 3000 := by
  decide +kernel

/-- **Frage:** Der Fahrprüfer sagt Ihnen bei der Prüfung in Österreich, Sie sollen verkehrt in eine Einbahn abbiegen, und Sie tun es. Wird Ihnen das als Fehler angerechnet?
    **Antwort:** Nein. Wer eine Weisung zu einem verbotenen Verhalten befolgt, darf deshalb nicht schlechter beurteilt werden. Der Prüfer darf außerdem nur Weisungen geben, bei deren richtiger Befolgung voraussichtlich niemand gefährdet wird. -/
theorem frage_falsche_weisung :
    Praxispruefung6.zuUngunstenWertbar ⟨2026, 12, 28⟩ true true = .nein := by
  decide +kernel

/-- **Frage:** Sie machen in Österreich die Prüfung für A und B gemeinsam und bestehen nur B. Bekommen Sie trotzdem den Führerschein für B?
    **Antwort:** Ja, wenn Sie das wünschen: Sie erhalten den vorläufigen Führerschein für die bestandene Klasse. Wird dann der Auftrag zur Herstellung des Führerscheins erteilt, gilt Ihr Antrag für die Klasse A als zurückgezogen. Wünschen Sie keinen Führerschein, bekommen Sie kein Kostenblatt, und ob Sie den vorläufigen Führerschein trotzdem erhalten, ist nicht geklärt. -/
theorem frage_nur_b_bestanden :
    Praxispruefung6.vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.A, .B] [.B] true = some [.B] ∧
    Praxispruefung6.vorlaeufigeFuehrerscheine ⟨2026, 12, 28⟩ [.A, .B] [.B] false = none ∧
    Pruefungsgebuehr15.kostenblattAushaendigen [.A, .B] [.B] false = .nein ∧
    Praxispruefung6.antragZurueckgezogen ⟨2026, 12, 28⟩ true true = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Fuehrerscheinpruefung
