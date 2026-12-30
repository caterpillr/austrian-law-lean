import AustrianLawLean.KLAG.Schutzfrist
import AustrianLawLean.NOeAG.Schutzfrist
import AustrianLawLean.OOeAG.Schutzfrist
import AustrianLawLean.WrAG.Schutzfrist

/-!
# Fragen: Schutzfristen in den Landesarchiven

Beispielfragen an die Module `KLAG.Schutzfrist`, `NOeAG.Schutzfrist`, `OOeAG.Schutzfrist` und `WrAG.Schutzfrist`. Die Antworten
gelten im Modell (Fassung am 30. Dezember 2026; Geltungsbeginn je Gesetz im Kopf des Moduls). Die Antwort „offen“ heißt: der Text
oder die Rechtslage lässt den Fall offen, oder eine Tatsache fehlt.
Jede Antwort betrifft nur die Schutzfrist. Zugang auf Antrag vor ihrem Ablauf und ein Ausschluss vom Zugang nach ihrem Ablauf sind
nicht geprüft.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesarchive

open AustrianLawLean.Grundlagen AustrianLawLean.Landesarchive

/-- **Frage (Kärnten):** Ihre Akte mit dem Land Kärnten stammt vom 1. März 2005, sie ist nicht personenbezogen und war vor der
    Übergabe nicht öffentlich. Dürfen Sie sie am 28. Februar 2025 einsehen lassen?
    **Antwort:** Nein. Nach § 12 Abs 1 und 2 K-LAG sind solche Unterlagen 20 Jahre nach der letzten inhaltlichen Bearbeitung
    gesperrt; die Sperre endet am 1. März 2025 (Jahrestag, Lesart; am 1. März selbst steht die Antwort offen). -/
theorem frage_lar_klag_akte :
    KLAG.lage KLAG.beispielAkte ⟨2025, 2, 28⟩ = .laeuft ⟨2025, 3, 1⟩ ∧ KLAG.lage KLAG.beispielAkte ⟨2025, 3, 1⟩ = .offen ∧
    KLAG.lage KLAG.beispielAkte ⟨2025, 3, 2⟩ = .abgelaufen := by
  decide

/-- **Frage (Kärnten, Person):** Das Kärntner Landesarchiv verwahrt Unterlagen über eine Person, die 1930 geboren wurde und am
    10. Mai 2024 verstorben ist; die Akte stammt aus dem Jahr 2000. Dürfen Sie die Unterlagen am 9. Mai 2024 einsehen?
    **Antwort:** Nein. Nach § 12 Abs 3 K-LAG dürfen personenbezogene Archivalien erst mit dem Tod zugänglich gemacht werden; die
    allgemeine Frist (20 Jahre ab 2000) ist daneben ebenfalls abgelaufen, aber erst der Tod gibt sie frei. Ab dem Todestag steht
    die Antwort offen; am 11. Mai 2024 ist die Schutzfrist nach dem Modell
    abgelaufen. -/
theorem frage_lar_klag_person :
    KLAG.lage KLAG.beispielPerson ⟨2024, 5, 9⟩ = .laeuft ⟨2024, 5, 10⟩ ∧ KLAG.lage KLAG.beispielPerson ⟨2024, 5, 11⟩ = .abgelaufen ∧
    KLAG.lage KLAG.beispielPersonEingewilligt ⟨2024, 5, 9⟩ = .abgelaufen := by
  decide

/-- **Frage (Niederösterreich):** Ein Akt des Landesarchivs stammt vom 1. März 2000 und enthält keine besonderen Kategorien
    personenbezogener Daten. Dürfen Sie ihn am 1. September 2025 einsehen?
    **Antwort:** Nein. Nach § 12 Abs 1 und 2 NÖ AG gilt eine allgemeine Schutzfrist von 30 Jahren ab der letzten inhaltlichen
    Bearbeitung; die Sperre endet am 1. März 2030. -/
theorem frage_lar_noe_akte :
    NOeAG.lage NOeAG.beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧ NOeAG.lage NOeAG.beispielAkte ⟨2030, 3, 2⟩ = .abgelaufen := by
  decide

/-- **Frage (Niederösterreich, besondere Daten):** Unterlagen mit besonderen Kategorien personenbezogener Daten über eine Person,
    die am 1. Juni 1930 geboren wurde, deren Todestag nicht feststellbar ist; die Akte stammt aus dem Jahr 1994. Dürfen Sie sie am
    1. September 2025 einsehen?
    **Antwort:** Nein. Nach § 12 Abs 3 NÖ AG endet die Schutzfrist 110 Jahre nach der Geburt, also am 1. Juni 2040. Der Wortlaut
    seit 1. September 2025 nennt nur besondere Kategorien; sonstige personenbezogene Daten unterliegen nach dem Modell nur der
    allgemeinen Frist (Lesart). -/
theorem frage_lar_noe_besonders :
    NOeAG.lage NOeAG.beispielBesonders ⟨2025, 9, 1⟩ = .laeuft ⟨2040, 6, 1⟩ ∧
    NOeAG.lage { NOeAG.beispielBesonders with kategorie := .sonstigePersonenbezogen } ⟨2025, 9, 1⟩ = .abgelaufen := by
  decide

/-- **Frage (Oberösterreich):** Eine Vereinbarung zwischen dem Land und einer Gemeinde über ein öffentliches Archivgut vom
    1. März 2000 setzt nach § 5 Abs 1 Oö. Archivgesetz eine andere Frist. Darf das Archivgut am 1. Januar 2026 eingesehen werden?
    **Antwort:** Das ist offen. Der Wortlaut lässt die Vereinbarung zu; ihr Inhalt liegt dem Modell nicht vor, deshalb steht die
    Antwort offen, bis die Vereinbarung gelesen ist. -/
theorem frage_lar_ooe_vereinbarung :
    OOeAG.lage { OOeAG.beispielAkte with vereinbarung := true } ⟨2026, 1, 1⟩ = .offen ∧
    OOeAG.lage OOeAG.beispielAkte ⟨2026, 1, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by
  decide

/-- **Frage (Oberösterreich, besondere Daten):** Unterlagen mit Daten über strafrechtliche Verurteilungen über eine Person, die
    am 1. Juni 1930 geboren wurde, deren Todestag nicht feststellbar ist; die Akte stammt aus dem Jahr 1994. Dürfen Sie sie am 1. September 2025 einsehen?
    **Antwort:** Nein. Nach § 5 Abs 3 Oö. Archivgesetz endet die Schutzfrist 100 Jahre nach der Geburt, am 1. Juni 2030. Hat die
    betroffene Person zu Lebzeiten ausdrücklich in die Einsicht eingewilligt, fällt diese Regel weg. -/
theorem frage_lar_ooe_besonders :
    OOeAG.lage OOeAG.beispielBesonders ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 6, 1⟩ ∧
    OOeAG.lage { OOeAG.beispielBesonders with eingewilligt := true } ⟨2025, 9, 1⟩ = .abgelaufen := by
  decide

/-- **Frage (Wien):** Ein Akt des Wiener Stadt- und Landesarchivs stammt vom 1. März 2000. Ob er schutzwürdige personenbezogene
    Daten enthält, ist noch nicht geklärt. Dürfen Sie ihn am 1. September 2025 einsehen?
    **Antwort:** Nein. Die allgemeine Frist von 30 Jahren läuft bis zum 1. März 2030; eine offene Frage nach der Schutzwürdigkeit
    kann sie nur verlängern. Erst wenn die allgemeine Frist abgelaufen ist, bleibt die Antwort offen. -/
theorem frage_lar_wr_wertung :
    WrAG.lage { WrAG.beispielAkte with schutzwuerdig := .offen } ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧
    WrAG.lage WrAG.beispielAkte ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ := by
  decide

/-- **Frage (Wien, Person):** Schutzwürdige personenbezogene Daten über eine Person, die 1930 geboren wurde und am 10. Mai 2024
    verstorben ist; die Akte stammt aus dem Jahr 2000. Dürfen Sie die Unterlagen am 1. September 2025 einsehen?
    **Antwort:** Nein. Die allgemeine Frist (30 Jahre) endet am 1. März 2030; sie ist später als der Tod, deshalb gilt sie. Nach
    § 10 Abs 2 Wiener Archivgesetz gilt zusätzlich, dass die Unterlagen erst mit dem Tod zugänglich werden: der spätere Tag zählt. -/
theorem frage_lar_wr_person :
    WrAG.lage WrAG.beispielPerson ⟨2025, 9, 1⟩ = .laeuft ⟨2030, 3, 1⟩ ∧
    WrAG.lage { WrAG.beispielPerson with tod := .nichtFeststellbar } ⟨2025, 9, 1⟩ = .laeuft ⟨2040, 6, 1⟩ := by
  decide

end AustrianLawLean.Fragen.Landesarchive
