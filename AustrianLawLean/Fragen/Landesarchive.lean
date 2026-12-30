import AustrianLawLean.KLAG.Schutzfrist
import AustrianLawLean.NOeAG.Schutzfrist
import AustrianLawLean.OOeAG.Schutzfrist
import AustrianLawLean.WrAG.Schutzfrist

/-!
# Fragen: Schutzfristen in den Landesarchiven

Beispielfragen an die Module `KLAG.Schutzfrist`, `NOeAG.Schutzfrist`, `OOeAG.Schutzfrist` und `WrAG.Schutzfrist`. Die Antworten
gelten im Modell (Fassung am 30. Dezember 2026; Geltungsbeginn je Gesetz im Kopf des Moduls). Die Antwort „offen“ heißt: der Text
oder die Rechtslage lässt den Fall offen, oder eine Tatsache fehlt.
Die Antworten nennen die Schutzfrist und den Weg zum Zugang vor ihrem Ablauf. Ein Ausschluss vom Zugang nach ihrem Ablauf ist
nicht geprüft.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesarchive

open AustrianLawLean.Grundlagen AustrianLawLean.Landesarchive

/-- **Frage (Kärnten):** Ihre Akte mit dem Land Kärnten stammt vom 1. März 2005, sie ist nicht personenbezogen und war vor der
    Übergabe nicht öffentlich. Dürfen Sie sie am 28. Februar 2025 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Nach § 12 Abs 1 und 2 K-LAG läuft die Schutzfrist bis zum 1. März 2025, ob
    Sie schon an diesem Tag hinein dürfen, ist offen. Sie können vorher beim Kärntner Landesarchiv den Zugang im Einzelfall
    beantragen. Er kann gewährt werden, wenn keine Geheimhaltungsgründe entgegenstehen und die Akte schon aufbereitet ist (§ 12
    Abs 4 und 5 K-LAG). -/
theorem frage_lar_klag_akte :
    KLAG.lage KLAG.beispielAkte ⟨2025, 2, 28⟩ = .laeuft ⟨2025, 3, 1⟩ ∧ KLAG.lage KLAG.beispielAkte ⟨2025, 3, 1⟩ = .offen ∧
    KLAG.lage KLAG.beispielAkte ⟨2025, 3, 2⟩ = .abgelaufen ∧
    KLAG.zugangVorAblauf KLAG.beispielAntrag ⟨2025, 2, 28⟩ = .moeglich ∧
    KLAG.zugangVorAblauf { KLAG.beispielAntrag with geheimhaltung := .ja } ⟨2025, 2, 28⟩ = .versagt ∧
    KLAG.zugangVorAblauf { KLAG.beispielAntrag with nichtAufbereitet := true } ⟨2025, 2, 28⟩ = .versagt := by
  decide

/-- **Frage (Kärnten, Person):** Das Kärntner Landesarchiv verwahrt Unterlagen über eine Person, die 1930 geboren wurde und am
    10. Mai 2024 verstorben ist; die Akte stammt aus dem Jahr 2000. Dürfen Sie die Unterlagen am 9. Mai 2024 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Nach § 12 Abs 3 K-LAG sind Unterlagen über Personen erst mit dem Tod
    zugänglich, am Todestag selbst ist das offen, ab dem 11. Mai 2024 ist die Frist vorbei. Sie können vorher beim Kärntner
    Landesarchiv den Zugang beantragen. Dafür muss die betroffene Person (nach dem Tod die Angehörigen) zustimmen, oder Ihr
    Interesse muss überwiegen und anders nicht erfüllbar sein, und die Interessen der Person müssen gewahrt bleiben (§ 12 Abs 4
    bis 6 K-LAG). -/
theorem frage_lar_klag_person :
    KLAG.lage KLAG.beispielPerson ⟨2024, 5, 9⟩ = .laeuft ⟨2024, 5, 10⟩ ∧ KLAG.lage KLAG.beispielPerson ⟨2024, 5, 11⟩ = .abgelaufen ∧
    KLAG.lage KLAG.beispielPersonEingewilligt ⟨2024, 5, 9⟩ = .abgelaufen ∧
    KLAG.zugangVorAblauf { KLAG.beispielAntrag with personenbezogen := true } ⟨2024, 5, 9⟩ = .versagt ∧
    KLAG.zugangVorAblauf { KLAG.beispielAntrag with personenbezogen := true, zustimmung := true } ⟨2024, 5, 9⟩ = .moeglich ∧
    KLAG.zugangVorAblauf { KLAG.beispielAntrag with personenbezogen := true, interesseUeberwiegt := .ja } ⟨2024, 5, 9⟩ = .moeglich := by
  decide

/-- **Frage (Niederösterreich):** Ein Akt des Landesarchivs stammt vom 1. März 2000 und enthält keine besonderen Kategorien
    personenbezogener Daten. Dürfen Sie ihn am 1. September 2025 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Die Schutzfrist von 30 Jahren endet am 1. März 2030 (§ 12 Abs 1 und 2 NÖ AG).
    Zur wissenschaftlichen Forschung oder aus besonders berücksichtigungswürdigen persönlichen Gründen können Sie beim Landesarchiv
    schriftlich die Nutzung davor beantragen. Sie kann gestattet werden, wenn keine gesetzlichen Vorschriften und keine
    überwiegenden schutzwürdigen Interessen entgegenstehen und kein Ausschlussgrund vorliegt (§ 13 Abs 4 und 6 NÖ AG). -/
theorem frage_lar_noe_akte :
    NOeAG.lage NOeAG.beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧ NOeAG.lage NOeAG.beispielAkte ⟨2030, 3, 2⟩ = .abgelaufen ∧
    NOeAG.zugangVorAblauf NOeAG.beispielAntrag ⟨2025, 9, 1⟩ = .moeglich ∧
    NOeAG.zugangVorAblauf { NOeAG.beispielAntrag with zweck := .nein } ⟨2025, 9, 1⟩ = .versagt := by
  decide

/-- **Frage (Niederösterreich, besondere Daten):** Unterlagen mit besonderen Kategorien personenbezogener Daten über eine Person,
    die am 1. Juni 1930 geboren wurde, deren Todestag nicht feststellbar ist; die Akte stammt aus dem Jahr 1994. Dürfen Sie sie am
    1. September 2025 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Die Schutzfrist endet 110 Jahre nach der Geburt, also am 1. Juni 2040 (§ 12
    Abs 3 NÖ AG). Sie können vorher schriftlich die Nutzung beantragen, etwa für die Forschung; dabei zählen auch die
    schutzwürdigen Interessen der betroffenen Person (§ 13 Abs 4 und 6 NÖ AG). -/
theorem frage_lar_noe_besonders :
    NOeAG.lage NOeAG.beispielBesonders ⟨2025, 9, 1⟩ = .laeuft ⟨2040, 6, 1⟩ ∧
    NOeAG.zugangVorAblauf NOeAG.beispielAntrag ⟨2025, 9, 1⟩ = .moeglich ∧
    NOeAG.zugangVorAblauf { NOeAG.beispielAntrag with interessenEntgegen := .ja } ⟨2025, 9, 1⟩ = .versagt := by
  decide

/-- **Frage (Niederösterreich, eigene Daten):** Sie wollen wissen, was über Sie selbst in einem Akt des NÖ Landesarchivs steht. Bekommen
    Sie Auskunft?
    **Antwort:** Ja, auf schriftlichen Antrag, soweit kein anderes gesetzliches Auskunftsrecht greift, das Archivgut erschlossen ist,
    Ihre Angaben das Auffinden ermöglichen und der Aufwand im Verhältnis zu Ihrem Interesse steht (§ 11 Abs 1 NÖ AG). Keine
    Auskunft gibt es, soweit überwiegende Interessen Dritter oder der Öffentlichkeit entgegenstehen (§ 11 Abs 3). -/
theorem frage_lar_noe_auskunft :
    NOeAG.auskunftsanspruch true true true .ja .nein ⟨2026, 12, 30⟩ = .ja ∧
    NOeAG.auskunftsanspruch true true true .ja .ja ⟨2026, 12, 30⟩ = .nein ∧
    NOeAG.auskunftsanspruch false true true .ja .nein ⟨2026, 12, 30⟩ = .nein ∧
    NOeAG.auskunftsanspruch true false true .ja .nein ⟨2026, 12, 30⟩ = .nein := by
  decide

/-- **Frage (Oberösterreich):** Eine Vereinbarung zwischen dem Land und einer Gemeinde über ein öffentliches Archivgut vom
    1. März 2000 setzt nach § 5 Abs 1 Oö. Archivgesetz eine andere Frist. Darf das Archivgut am 1. Januar 2026 eingesehen werden?
    **Antwort:** Das ist offen, solange der Inhalt der Vereinbarung nicht bekannt ist. Unabhängig davon können Sie vor Ablauf der
    Schutzfrist zur Forschung oder aus besonderen persönlichen Gründen schriftlich die Benutzung verlangen; sie ist zu ermöglichen,
    wenn nichts Überwiegendes entgegensteht (§ 6 Abs 3 und 5). -/
theorem frage_lar_ooe_vereinbarung :
    OOeAG.lage { OOeAG.beispielAkte with vereinbarung := true } ⟨2026, 1, 1⟩ = .offen ∧
    OOeAG.lage OOeAG.beispielAkte ⟨2026, 1, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧
    OOeAG.zugangVorAblauf OOeAG.beispielAntrag ⟨2026, 1, 1⟩ = .zuErmoeglichen := by
  decide

/-- **Frage (Oberösterreich, besondere Daten):** Unterlagen mit Daten über strafrechtliche Verurteilungen über eine Person, die
    am 1. Juni 1930 geboren wurde, deren Todestag nicht feststellbar ist; die Akte stammt aus dem Jahr 1994. Dürfen Sie sie am
    1. September 2025 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Die Schutzfrist endet 100 Jahre nach der Geburt, am 1. Juni 2030 (§ 5 Abs 3
    Oö. Archivgesetz); eine Einwilligung der Person zu Lebzeiten hebt diese Regel auf. Vorher können Sie zur Forschung oder aus
    besonderen persönlichen Gründen schriftlich die Benutzung verlangen; sie ist zu ermöglichen, wenn keine gesetzlichen
    Vorschriften und keine überwiegenden Interessen entgegenstehen und kein Verbot greift (§ 6 Abs 3 und 5). Das soll innerhalb von
    acht Wochen geschehen. -/
theorem frage_lar_ooe_besonders :
    OOeAG.lage OOeAG.beispielBesonders ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 6, 1⟩ ∧
    OOeAG.lage { OOeAG.beispielBesonders with eingewilligt := true } ⟨2025, 9, 1⟩ = .abgelaufen ∧
    OOeAG.zugangVorAblauf OOeAG.beispielAntrag ⟨2025, 9, 1⟩ = .zuErmoeglichen ∧
    OOeAG.zugangVorAblauf { OOeAG.beispielAntrag with interessenEntgegen := .ja } ⟨2025, 9, 1⟩ = .versagt ∧
    OOeAG.benutzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧ OOeAG.benutzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- **Frage (Oberösterreich, eigene Daten):** Sie wollen wissen, was über Sie selbst in öffentlichem Archivgut steht. Bekommen Sie
    Auskunft?
    **Antwort:** Ja, auf schriftliches Begehren binnen acht Wochen, soweit kein anderes gesetzliches Auskunftsrecht greift, das
    Archivgut erschlossen ist, Ihre Angaben das Auffinden ermöglichen und der Aufwand im Verhältnis zu Ihrem Interesse steht (§ 7
    Abs 1). Keine Auskunft gibt es, soweit überwiegende Interessen Dritter oder der Öffentlichkeit entgegenstehen (§ 7 Abs 3). -/
theorem frage_lar_ooe_auskunft :
    OOeAG.auskunftsanspruch true true true .ja .nein ⟨2026, 12, 30⟩ = .ja ∧
    OOeAG.auskunftsanspruch true true true .ja .ja ⟨2026, 12, 30⟩ = .nein ∧
    OOeAG.auskunftsanspruch true true true .nein .nein ⟨2026, 12, 30⟩ = .nein := by
  decide

/-- **Frage (Wien):** Ein Akt des Wiener Stadt- und Landesarchivs stammt vom 1. März 2000. Ob er schutzwürdige personenbezogene
    Daten enthält, ist noch nicht geklärt. Dürfen Sie ihn am 1. September 2025 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Die Frist von 30 Jahren läuft bis zum 1. März 2030, und die offene Frage
    nach der Schutzwürdigkeit kann sie nur verlängern. Zur Forschung oder aus besonders berücksichtigungswürdigen persönlichen
    Gründen können Sie beim Magistrat die Verkürzung beantragen; sie kann mit Bescheid bewilligt werden, wenn keine gesetzlichen
    Vorschriften und keine überwiegenden Interessen entgegenstehen (§ 10 Abs 3). -/
theorem frage_lar_wr_wertung :
    WrAG.lage { WrAG.beispielAkte with schutzwuerdig := .offen } ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧
    WrAG.lage WrAG.beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧
    WrAG.zugangVorAblauf WrAG.beispielAntrag ⟨2025, 9, 1⟩ = .moeglich ∧
    WrAG.zugangVorAblauf { WrAG.beispielAntrag with zweck := .nein } ⟨2025, 9, 1⟩ = .versagt := by
  decide

/-- **Frage (Wien, Person):** Schutzwürdige personenbezogene Daten über eine Person, die 1930 geboren wurde und am 10. Mai 2024
    verstorben ist; die Akte stammt aus dem Jahr 2000. Dürfen Sie die Unterlagen am 1. September 2025 einsehen?
    **Antwort:** Ohne besondere Erlaubnis noch nicht: Die Frist von 30 Jahren läuft bis zum 1. März 2030, sie ist später als der
    Tod und gilt deshalb (§ 10 Abs 1 und 2). Sie können beim Magistrat die Verkürzung für die Forschung oder aus besonderen
    persönlichen Gründen beantragen; dabei zählen die Interessen der betroffenen Person (§ 10 Abs 3). -/
theorem frage_lar_wr_person :
    WrAG.lage WrAG.beispielPerson ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧
    WrAG.lage { WrAG.beispielPerson with tod := .nichtFeststellbar } ⟨2025, 9, 1⟩ = .laeuft ⟨2040, 6, 1⟩ ∧
    WrAG.zugangVorAblauf WrAG.beispielAntrag ⟨2025, 9, 1⟩ = .moeglich ∧
    WrAG.zugangVorAblauf { WrAG.beispielAntrag with interessenEntgegen := .ja } ⟨2025, 9, 1⟩ = .versagt := by
  decide

/-- **Frage (Wien, eigene Daten):** Sie wollen wissen, was über Sie selbst im Wiener Stadt- und Landesarchiv steht. Bekommen Sie
    Auskunft?
    **Antwort:** Ja, auf Antrag, wenn das Archivgut erschlossen ist, Ihre Angaben das Auffinden ermöglichen und der Aufwand im
    Verhältnis zu Ihrem Interesse steht (§ 11 Abs 1). Keine Auskunft gibt es, soweit die öffentliche Sicherheit oder andere
    überwiegende öffentliche Interessen oder Rechte Dritter entgegenstehen (§ 11 Abs 3); in strittigen Fällen entscheidet der
    Magistrat mit Bescheid. -/
theorem frage_lar_wr_auskunft :
    WrAG.auskunftsanspruch true true true .ja .nein ⟨2026, 12, 30⟩ = .ja ∧
    WrAG.auskunftsanspruch true true true .ja .ja ⟨2026, 12, 30⟩ = .nein ∧
    WrAG.auskunftsanspruch true true false .ja .nein ⟨2026, 12, 30⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.Landesarchive
