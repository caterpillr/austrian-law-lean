import AustrianLawLean.SbgLSRG.Gesetz
import AustrianLawLean.NOeLSRG.Gesetz

/-!
# Fragen: Landessanitätsrat (Salzburg und Niederösterreich)

Beispielfragen an `SbgLSRG/Gesetz.lean` (Landessanitätsrats-Gesetz Salzburg, Gesetzesnummer 10000911) und `NOeLSRG/Gesetz.lean`
(NÖ Landessanitätsratsgesetz, Gesetzesnummer 20001269). Wo der Text schweigt oder eine Lesart offen ist, lautet die Antwort „Das ist offen“.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landessanitaetsrat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie wurden im Land Salzburg am 15. März 2026 in den Landessanitätsrat bestellt. Endet Ihre Funktion am 15. März 2031?
    **Antwort:** Ja, bei der ersten Bestellung gilt sie für fünf Jahre (§ 3 des Landessanitätsrats-Gesetzes Salzburg). Sie können vorher abberufen
    werden; eine Nachbestellung endet mit dem Vorgänger, das ist hier nicht gerechnet. -/
theorem frage_sbg_funktionsende :
    AustrianLawLean.SbgLSRG.Gesetz.funktionsendeAm ⟨2026, 3, 15⟩ = some ⟨2031, 3, 15⟩ := by
  decide +kernel

/-- **Frage:** Im Land Salzburg beantragen zwei Mitglieder am 31. Jänner 2026 eine Sitzung. Ist es noch fristgerecht, wenn sie am 30. März 2026
    stattfindet?
    **Antwort:** Ja, die Sitzung muss längstens innerhalb von zwei Monaten stattfinden (§ 5 Abs 2 des Landessanitätsrats-Gesetzes Salzburg).
    Liegt das Ende auf einem Samstag, Sonntag oder Feiertag, kann es bis zum nächsten Werktag laufen (§ 33 AVG als äußerste Grenze; das
    Landesgesetz sagt dazu nichts). Nach dieser äußersten Grenze wäre die Sitzung zu spät. -/
theorem frage_sbg_sitzung_frist :
    AustrianLawLean.SbgLSRG.Gesetz.sitzungFristgerecht ⟨2026, 1, 31⟩ ⟨2026, 3, 30⟩ = .ja := by
  decide +kernel

/-- **Frage:** Im Land Salzburg nehmen außer dem Vorsitz sechs Mitglieder an einer Sitzung teil. Ist der Landessanitätsrat beschlussfähig?
    **Antwort:** Nein, der Landessanitätsrat braucht außer dem Vorsitz mindestens sieben Teilnehmer (§ 8 Abs 1 des Landessanitätsrats-Gesetzes
    Salzburg). -/
theorem frage_sbg_beschlussfaehig_sechs :
    AustrianLawLean.SbgLSRG.Gesetz.beschlussfaehig true true 6 = some false := by
  decide

/-- **Frage:** Im Land Salzburg stimmen bei einer Abstimmung drei Mitglieder mit Ja und drei mit Nein, der Vorsitz stimmt mit Nein. Wie ist es
    ausgegangen?
    **Antwort:** Nein, der Antrag ist abgelehnt: bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden (§ 8 Abs 3 des Landessanitätsrats-Gesetzes
    Salzburg). Das setzt voraus, dass die Sitzung beschlussfähig war und niemand befangen war (§ 8 Abs 1 und 4). -/
theorem frage_sbg_gleichstand :
    AustrianLawLean.SbgLSRG.Gesetz.beschluss 3 3 false = some false := by
  decide

/-- **Frage:** Ist im Land Niederösterreich Ihre Amtszeit im Landessanitätsrat mit drei Jahren vorbei, wenn Sie am 31. Jänner 2025 bestellt
    wurden?
    **Antwort:** Ja, nach drei Jahren, also am 31. Jänner 2028 (§ 2 Abs 5 des NÖ Landessanitätsratsgesetzes). Eine Wiederbestellung ist zulässig. -/
theorem frage_noe_amtsdauer :
    AustrianLawLean.NOeLSRG.Gesetz.amtsendeAm ⟨2025, 1, 31⟩ = some ⟨2028, 1, 31⟩ := by
  decide +kernel

/-- **Frage:** Im Land Niederösterreich sind sieben ordentliche Mitglieder bestellt, vier davon sind anwesend. Ist die Sitzung beschlussfähig?
    **Antwort:** Ja, es muss die Hälfte der ordentlichen Mitglieder anwesend sein, bei sieben also vier (§ 5 Abs 1 des NÖ Landessanitätsratsgesetzes).
    Ob eine übertragene Stimme eines verhinderten Mitglieds mitzählt, sagt das Gesetz nicht; das ist hier nicht gerechnet. -/
theorem frage_noe_beschlussfaehig :
    AustrianLawLean.NOeLSRG.Gesetz.beschlussfaehig 4 7 = some true := by
  decide

/-- **Frage:** Im Land Niederösterreich stimmen drei Mitglieder mit Ja, eines mit Nein, bei sieben ordentlichen Mitgliedern. Ist der Antrag
    angenommen?
    **Antwort:** Das ist offen. Nach § 5 Abs 2 braucht es die einfache Stimmenmehrheit der ordentlichen Mitglieder; drei von sieben sind keine
    Mehrheit der Mitglieder. Der Text sagt nicht eindeutig, ob die Stimmen der Anwesenden genügen. -/
theorem frage_noe_drei_zu_eins :
    AustrianLawLean.NOeLSRG.Gesetz.beschlussNoe 3 1 7 false = .offen := by
  decide +kernel

/-- **Frage:** Ich habe mir im Land Niederösterreich keine Begründung vorbehalten. Darf ich meine Begründung trotzdem nachreichen?
    **Antwort:** Das ist offen. Nach § 5 Abs 5 kann sich das Mitglied die Begründung vorbehalten; der Text sagt nicht, wann und wie der Vorbehalt
    zu erklären ist. Sicher ist nur: Wer sich vorbehalten hat, hat acht Tage Zeit. -/
theorem frage_noe_ohne_vorbehalt :
    AustrianLawLean.NOeLSRG.Gesetz.begruendungInFrist false ⟨2026, 5, 4⟩ ⟨2026, 5, 5⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Landessanitaetsrat
